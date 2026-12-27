/*
 * SPDX-FileCopyrightText: 2026 The Atoll contributors
 * SPDX-License-Identifier: GPL-3.0-or-later
 */
#pragma once

#include <QDBusConnection>
#include <QObject>
#include <QStringList>
#include <QtQml/qqmlregistration.h>

/**
 * The scriptable side of Atoll: `org.atoll.Atoll` on the session bus.
 *
 * The island is usable as a general-purpose heads-up display for scripts,
 * hotkeys, and other desktop tooling.
 */
class IpcService : public QObject
{
    Q_OBJECT
    Q_CLASSINFO("D-Bus Interface", "org.atoll.Atoll")
    QML_ELEMENT
    QML_UNCREATABLE("Accessed through App.ipc")

    Q_PROPERTY(bool windowActive READ windowActive NOTIFY windowActiveChanged)

public:
    explicit IpcService(QObject *parent = nullptr);

    bool windowActive() const { return m_windowActive; }

    Q_INVOKABLE void setDodgeHelper(bool enabled);
    bool registerOnBus();
    bool registerSettingsOnBus();

public Q_SLOTS:
    Q_SCRIPTABLE void setWindowActive(bool active);
    Q_SCRIPTABLE QString audioOutputs() const;
    Q_SCRIPTABLE void selectAudioOutput(const QString &id);
    Q_SCRIPTABLE void releaseAudio();
    Q_SCRIPTABLE QString focus(const QString &action);
    Q_SCRIPTABLE void expand();
    Q_SCRIPTABLE void collapse();
    Q_SCRIPTABLE void toggle();
    Q_SCRIPTABLE void showText(const QString &icon, const QString &text);
    Q_SCRIPTABLE void showProgress(const QString &icon, int percent, const QString &text);
    Q_SCRIPTABLE void share(const QStringList &paths);
    Q_SCRIPTABLE void dismiss();
    Q_SCRIPTABLE void action(const QString &id);
    Q_SCRIPTABLE void reloadConfig();
    Q_SCRIPTABLE void settings();
    Q_SCRIPTABLE void raise();
    Q_SCRIPTABLE QString version() const;
    Q_SCRIPTABLE void quit();

Q_SIGNALS:
    void expandRequested();
    void collapseRequested();
    void toggleRequested();
    void dismissRequested();
    void actionRequested(const QString &id);
    void textRequested(const QString &icon, const QString &text);
    void progressRequested(const QString &icon, int percent, const QString &text);
    void shareRequested(const QStringList &paths);
    void reloadRequested();
    void settingsRequested();
    void raiseRequested();
    void windowActiveChanged(bool active);

private:
    bool m_windowActive = false;
    int m_dodgeHelper = -1;
};
