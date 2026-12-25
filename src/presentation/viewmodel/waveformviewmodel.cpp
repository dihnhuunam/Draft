#include "waveformviewmodel.h"

#include <type_traits>
#include <utility>

WaveformViewModel::WaveformViewModel(QObject* parent) : QObject(parent), model(this)
{
    connect(&model, &WaveformModel::modelReset, this, &WaveformViewModel::parametersChanged);
    connect(&model, &WaveformModel::dataChanged, this, &WaveformViewModel::parametersChanged);
    connect(&model, &WaveformModel::valueEdited, this,
            [this](const QString& key, const QVariant& value)
            {
                const auto setter = setters.constFind(key);
                if (setter != setters.cend())
                {
                    setter.value()(value);
                }
            });
    loadParameters();
}

WaveformType WaveformViewModel::type() const
{
    return currentType;
}

void WaveformViewModel::setType(WaveformType type)
{
    if (type == currentType || waveforms.find(type) == waveforms.end())
    {
        return;
    }

    currentType = type;
    loadParameters();
    emit typeChanged();
}

int WaveformViewModel::typeValue() const
{
    return static_cast<int>(type());
}

void WaveformViewModel::setTypeValue(int value)
{
    setType(static_cast<WaveformType>(value));
}

QStringList WaveformViewModel::waveformTypes() const
{
    return {tr("Rectangular"), tr("Linear FM"), tr("Stepped FM"), tr("Phase Coded"), tr("FMCW")};
}

QStringList WaveformViewModel::channels() const
{
    return {tr("TX 1"), tr("TX 2"), tr("TX 3"), tr("TX 4")};
}

QVariantList WaveformViewModel::parameters() const
{
    QVariantList items;
    items.reserve(model.rowCount());
    for (int row = 0; row < model.rowCount(); ++row)
    {
        const auto index = model.index(row);
        items.append(QVariantMap{{"key", model.data(index, WaveformModel::KeyRole)},
                                 {"value", model.data(index, WaveformModel::ValueRole)},
                                 {"options", model.data(index, WaveformModel::OptionsRole)}});
    }
    return items;
}

bool WaveformViewModel::setParameter(int row, const QVariant& value)
{
    return model.setValue(row, value);
}

void WaveformViewModel::loadParameters()
{
    QVector<WaveformItem> items;
    setters.clear();

    auto add = [&](const QString& key, auto& field, const QStringList& options = {})
    {
        using T = std::decay_t<decltype(field)>;
        if constexpr (std::is_enum_v<T>)
        {
            items.append(WaveformItem{key, static_cast<int>(field), options});
            setters.insert(key, [&field](const QVariant& value) { field = static_cast<T>(value.toInt()); });
        }
        else
        {
            items.append(WaveformItem{key, field, options});
            setters.insert(key, [&field](const QVariant& value) { field = value.value<T>(); });
        }
    };

    auto addPulse = [&](PulseWaveform& pulse)
    {
        add("sampleRate", pulse.sample_rate);
        add("pulseRepetitionInterval", pulse.pulse_repitition_interval);
        add("pulseRepetitionFrequency", pulse.pulse_repitition_frequency);
        add("dutyCycle", pulse.duty_cycle);
        add("numberOfPulses", pulse.number_of_pulses);
        add("pulseWidth", pulse.pulse_width);
        add("propagationSpeed", pulse.propagtion_speed);
        add("frequencyOffset", pulse.frequency_offset);
    };

    auto addSweep = [&](auto& sweep)
    {
        add("sweepBandwidth", sweep.sweep_bandwidth);
        add("sweepDirection", sweep.sweep_direction, {"Down", "Up"});
        add("sweepInterval", sweep.sweep_interval, {"Positive", "Symmetric"});
    };

    auto addParameters = [&](auto& waveform)
    {
        add("channel", waveform.channel, channels());
        using T = std::decay_t<decltype(waveform)>;
        if constexpr (std::is_base_of_v<PulseWaveform, T>)
        {
            addPulse(waveform);
        }

        if constexpr (std::is_same_v<T, LFM>)
        {
            addSweep(waveform);
            add("envelope", waveform.evelope, {"Rectangular", "Gaussian"});
        }
        else if constexpr (std::is_same_v<T, SteppedFM>)
        {
            add("numberOfSteps", waveform.number_of_steps);
        }
        else if constexpr (std::is_same_v<T, PhasedCode>)
        {
            add("code", waveform.code, {"Frank", "P4", "Barker"});
            add("chipWidth", waveform.chip_width);
            add("numberOfChips", waveform.number_of_chips);
        }
        else if constexpr (std::is_same_v<T, FMCW>)
        {
            add("sweepTime", waveform.sweep_time);
            addSweep(waveform);
            add("numSweeps", waveform.num_sweeps);
        }
    };

    std::visit(addParameters, waveforms.at(currentType));
    model.setItems(std::move(items));
}
