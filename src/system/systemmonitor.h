/*
 * SPDX-FileCopyrightText: 2026 The Atoll contributors
 * SPDX-License-Identifier: GPL-3.0-or-later
 */
#pragma once

#include <QObject>
#include <QtQml/qqmlregistration.h>

class QTimer;

class SystemMonitor : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("Accessed through App.systemWatch")

    Q_PROPERTY(bool active READ active WRITE setActive NOTIFY activeChanged)
    Q_PROPERTY(double cpu READ cpu NOTIFY updated)
    Q_PROPERTY(qint64 memUsed READ memUsed NOTIFY updated)
    Q_PROPERTY(qint64 memTotal READ memTotal NOTIFY updated)
    Q_PROPERTY(qint64 storageUsed READ storageUsed NOTIFY updated)
    Q_PROPERTY(qint64 storageTotal READ storageTotal NOTIFY updated)

public:
    explicit SystemMonitor(QObject *parent = nullptr);

    bool active() const { return m_active; }
    void setActive(bool active);
    double cpu() const { return m_cpu; }
    qint64 memUsed() const { return m_memUsed; }
    qint64 memTotal() const { return m_memTotal; }
    qint64 storageUsed() const { return m_storageUsed; }
    qint64 storageTotal() const { return m_storageTotal; }

    Q_INVOKABLE void sampleOnce();

Q_SIGNALS:
    void activeChanged();
    void updated();

private:
    void sample();
    void readCpu();
    void readMemory();
    void readStorage();

    QTimer *m_timer = nullptr;
    bool m_active = false;
    double m_cpu = 0;
    qint64 m_memUsed = 0;
    qint64 m_memTotal = 0;
    qint64 m_storageUsed = 0;
    qint64 m_storageTotal = 0;
    qint64 m_previousCpuIdle = 0;
    qint64 m_previousCpuTotal = 0;
};
