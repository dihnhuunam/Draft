#pragma once

#include "domain/waveform.h"
#include "waveformmodel.h"

#include <QHash>
#include <QtQml/qqmlregistration.h>
#include <functional>
#include <map>

class WaveformViewModel : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    Q_PROPERTY(int type READ typeValue WRITE setTypeValue NOTIFY typeChanged)
    Q_PROPERTY(QStringList waveformTypes READ waveformTypes CONSTANT)
    Q_PROPERTY(QStringList channels READ channels CONSTANT)
    Q_PROPERTY(QVariantList parameters READ parameters NOTIFY parametersChanged)

  public:
    WaveformViewModel(QObject* parent = nullptr);
    WaveformType type() const;
    void setType(WaveformType type);
    QStringList waveformTypes() const;
    QStringList channels() const;
    QVariantList parameters() const;
    Q_INVOKABLE bool setParameter(int row, const QVariant& value);

  signals:
    void typeChanged();
    void parametersChanged();

  private:
    int typeValue() const;
    void setTypeValue(int value);
    void loadParameters();

    WaveformType currentType{WaveformType::LFM};
    std::map<WaveformType, Waveform> waveforms{
        {WaveformType::Rectangular, Rectangular{}},
        {WaveformType::LFM, LFM{}},
        {WaveformType::SteppedFM, SteppedFM{}},
        {WaveformType::PhasedCode, PhasedCode{}},
        {WaveformType::FMCW, FMCW{}}};
    WaveformModel model;
    QHash<QString, std::function<void(const QVariant&)>> setters;
};
