#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "CalculatorLogic.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    qmlRegisterType<CalculatorLogic>("Calculator", 1, 0, "CalculatorLogic");

    QQmlApplicationEngine engine;
    engine.load(QUrl(QStringLiteral("qrc:/new/prefix1/main.qml")));

    if (engine.rootObjects().isEmpty())
        return -1;

    return app.exec();
}
