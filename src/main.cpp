#include "waveformviewmodel.h"

#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>

int main(int argc, char* argv[])
{
    QGuiApplication app(argc, argv);
    WaveformViewModel waveformViewModel;
    QQmlApplicationEngine engine;
    engine.rootContext()->setContextProperty("waveformViewModel", &waveformViewModel);
    QObject::connect(
        &engine, &QQmlApplicationEngine::objectCreationFailed, &app, []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("Draft", "Main");

    return QGuiApplication::exec();
}
