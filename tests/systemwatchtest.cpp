// SPDX-License-Identifier: GPL-3.0-or-later
#include "system/systemmonitor.h"

#include <QCoreApplication>
#include <QSignalSpy>
#include <QTest>

class SystemWatchTest : public QObject
{
    Q_OBJECT

private Q_SLOTS:
    void samplesLocalMetrics()
    {
        SystemMonitor watch;
        QSignalSpy updated(&watch, &SystemMonitor::updated);
        watch.sampleOnce();

        QCOMPARE(updated.count(), 1);
        QVERIFY(watch.cpu() >= 0.0 && watch.cpu() <= 100.0);
        QVERIFY(watch.memUsed() >= 0);
        QVERIFY(watch.memTotal() >= watch.memUsed());
        QVERIFY(watch.storageUsed() >= 0);
        QVERIFY(watch.storageTotal() >= watch.storageUsed());
    }

    void activeSamplingCanStop()
    {
        SystemMonitor watch;
        QSignalSpy updated(&watch, &SystemMonitor::updated);

        watch.setActive(true);
        QVERIFY(watch.active());
        QVERIFY(updated.count() >= 1);
        watch.setActive(false);
        QVERIFY(!watch.active());
    }
};

int main(int argc, char **argv)
{
    QCoreApplication app(argc, argv);
    SystemWatchTest test;
    return QTest::qExec(&test, argc, argv);
}

#include "systemwatchtest.moc"
