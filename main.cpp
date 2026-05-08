#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QFont>
#include <QIcon>
int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    QFont font("Microsoft YaHei");
    font.setPointSize(10);
    app.setFont(font);

    app.setWindowIcon(QIcon(":/images/images/logo.jpeg"));

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    engine.loadFromModule("deskCard", "Main");
    engine.loadFromModule("deskCard","SplashWindow");

    return app.exec();
}
