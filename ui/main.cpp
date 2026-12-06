#include <QGuiApplication>
#include <QImage>
#include <QQmlApplicationEngine>
#include <QQuickWindow>
#include <QTimer>

int main(int argc, char *argv[]) {
    QGuiApplication app(argc, argv);
    QGuiApplication::setOrganizationName(QStringLiteral("getby"));
    QGuiApplication::setApplicationName(QStringLiteral("Доживём"));

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        [] { QCoreApplication::exit(1); },
        Qt::QueuedConnection);

    engine.loadFromModule("GetBy", "Main");
    if (engine.rootObjects().isEmpty()) {
        return 1;
    }

    if (qEnvironmentVariableIsSet("GETBY_SCREEN")) {
        engine.rootObjects().constFirst()->setProperty("screen", qEnvironmentVariable("GETBY_SCREEN"));
    }

    if (qEnvironmentVariableIsSet("GETBY_OVERLAY")) {
        engine.rootObjects().constFirst()->setProperty("overlay", qEnvironmentVariable("GETBY_OVERLAY"));
    }

    if (qEnvironmentVariableIsSet("GETBY_SCREENSHOT")) {
        const QString path = qEnvironmentVariable("GETBY_SCREENSHOT");
        QTimer::singleShot(900, &app, [&app, &engine, path] {
            if (auto *window = qobject_cast<QQuickWindow *>(engine.rootObjects().constFirst())) {
                window->grabWindow().save(path);
            }
            app.quit();
        });
    } else if (qEnvironmentVariableIsSet("GETBY_SMOKE")) {
        QTimer::singleShot(600, &app, &QCoreApplication::quit);
    }

    return app.exec();
}
