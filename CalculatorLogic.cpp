#include "CalculatorLogic.h"
#include <QString>
#include <QDebug>

CalculatorLogic::CalculatorLogic(QObject *parent)
    : QObject(parent), m_result(0.0)
{
    m_displayText = "0";
    m_currentNumber = "";
    m_operator = "";
}

void CalculatorLogic::setDisplayText(const QString &text)
{
    if (text != m_displayText) {
        m_displayText = text;
        emit displayTextChanged();
    }
}

void CalculatorLogic::appendNumber(const QString &number)
{
    if (number == "." && m_currentNumber.contains(".")) {
        return;
    }

    if (m_currentNumber == "0" && number != ".") {
        m_currentNumber = number;
    } else {
        m_currentNumber += number;
    }

    setDisplayText(m_currentNumber);
}

void CalculatorLogic::appendOperator(const QString &op)
{
    if (!m_currentNumber.isEmpty()) {
        double currentValue = m_currentNumber.toDouble();
        if (m_operator.isEmpty()) {
            m_result = currentValue;
        } else {
            m_result = performOperation(m_result, currentValue, m_operator);
        }
        setDisplayText(QString::number(m_result));
        m_currentNumber.clear();
    }

    m_operator = op;
}

void CalculatorLogic::calculate()
{
    if (m_currentNumber.isEmpty() || m_operator.isEmpty()) {
        return;
    }

    double currentValue = m_currentNumber.toDouble();
    m_result = performOperation(m_result, currentValue, m_operator);

    m_operator.clear();
    m_currentNumber = QString::number(m_result);

    setDisplayText(m_currentNumber);
}

void CalculatorLogic::clear()
{
    m_result = 0.0;
    m_currentNumber.clear();
    m_operator.clear();
    setDisplayText("0");
}

double CalculatorLogic::performOperation(double left, double right, const QString &op)
{
    if (op == "+") {
        return left + right;
    } else if (op == "-") {
        return left - right;
    } else if (op == "*") {
        return left * right;
    } else if (op == "/") {
        if (right == 0.0) {
            qDebug() << "Division by zero!";
            return 0.0;
        }
        return left / right;
    } else {
        return right;
    }
}
