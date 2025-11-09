#ifndef CALCULATORLOGIC_H
#define CALCULATORLOGIC_H

#include <QObject>
#include <QString>

class CalculatorLogic : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString displayText READ displayText WRITE setDisplayText NOTIFY displayTextChanged)

public:
    explicit CalculatorLogic(QObject *parent = nullptr);

    QString displayText() const { return m_displayText; }
    void setDisplayText(const QString &text);

signals:
    void displayTextChanged();

public slots:
    void appendNumber(const QString &number);
    void appendOperator(const QString &op);
    void clear();
    void calculate();

private:
    QString m_displayText;
    QString m_currentNumber;
    QString m_operator;
    double m_result;

    double performOperation(double left, double right, const QString &op);
};

#endif // CALCULATORLOGIC_H
