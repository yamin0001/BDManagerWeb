#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>

#include "firebaseauth.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;

    FirebaseAuth firebaseAuth;

    engine.rootContext()->setContextProperty(
        "firebaseAuth",
        &firebaseAuth
        );

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection
        );

    engine.loadFromModule("BDManagerWeb", "Main");

    return app.exec();
}
