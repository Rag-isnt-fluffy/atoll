/*
 * SPDX-FileCopyrightText: 2026 The Atoll contributors
 * SPDX-License-Identifier: GPL-3.0-or-later
 */
#include "systemmonitor.h"

#include <QDir>
#include <QFile>
#include <QStorageInfo>
#include <QTimer>
#include <algorithm>

using namespace Qt::StringLiterals;

SystemMonitor::SystemMonitor(QObject *parent)
    : QObject(parent)
    , m_timer(new QTimer(this))
{
    m_timer->setInterval(1000);
    connect(m_timer, &QTimer::timeout, this, &SystemMonitor::sample);
}

void SystemMonitor::setActive(bool active)
{
    if (m_active == active) {
        return;
    }
    m_active = active;
    Q_EMIT activeChanged();
    if (active) {
        sample();
        m_timer->start();
    } else {
        m_timer->stop();
    }
}

void SystemMonitor::sampleOnce()
{
    sample();
}

void SystemMonitor::sample()
{
    readCpu();
    readMemory();
    readStorage();
    Q_EMIT updated();
}

void SystemMonitor::readCpu()
{
    QFile file(u"/proc/stat"_s);
    if (!file.open(QIODevice::ReadOnly)) {
        return;
    }

    const QByteArray line = file.readLine().simplified();
    const QList<QByteArray> fields = line.split(' ');
    if (fields.size() < 5 || fields.first() != "cpu") {
        return;
    }

    qint64 total = 0;
    for (qsizetype i = 1; i < fields.size(); ++i) {
        total += fields.at(i).toLongLong();
    }
    const qint64 idle = fields.at(4).toLongLong()
                        + (fields.size() > 5 ? fields.at(5).toLongLong() : 0);
    const qint64 totalDelta = total - m_previousCpuTotal;
    const qint64 idleDelta = idle - m_previousCpuIdle;
    if (m_previousCpuTotal > 0 && totalDelta > 0) {
        m_cpu = std::clamp(100.0 * double(totalDelta - idleDelta) / double(totalDelta), 0.0, 100.0);
    }
    m_previousCpuTotal = total;
    m_previousCpuIdle = idle;
}

void SystemMonitor::readMemory()
{
    QFile file(u"/proc/meminfo"_s);
    if (!file.open(QIODevice::ReadOnly)) {
        return;
    }

    qint64 total = 0;
    qint64 available = 0;
    qint64 free = 0;
    qint64 buffers = 0;
    qint64 cached = 0;
    const QList<QByteArray> lines = file.readAll().split('\n');
    for (const QByteArray &line : lines) {
        const QList<QByteArray> fields = line.simplified().split(' ');
        if (fields.size() < 2) {
            continue;
        }
        const qint64 bytes = fields.at(1).toLongLong() * 1024;
        if (fields.at(0) == "MemTotal:") total = bytes;
        else if (fields.at(0) == "MemAvailable:") available = bytes;
        else if (fields.at(0) == "MemFree:") free = bytes;
        else if (fields.at(0) == "Buffers:") buffers = bytes;
        else if (fields.at(0) == "Cached:") cached = bytes;
    }

    if (total > 0) {
        m_memTotal = total;
        const qint64 freeBasis = available > 0 ? available : free + buffers + cached;
        m_memUsed = std::clamp<qint64>(total - freeBasis, 0, total);
    }
}

void SystemMonitor::readStorage()
{
    QStorageInfo storage(QDir::homePath());
    storage.refresh();
    if (!storage.isValid() || !storage.isReady() || storage.bytesTotal() <= 0) {
        m_storageUsed = 0;
        m_storageTotal = 0;
        return;
    }
    m_storageTotal = storage.bytesTotal();
    m_storageUsed = std::clamp<qint64>(m_storageTotal - storage.bytesAvailable(), 0, m_storageTotal);
}
