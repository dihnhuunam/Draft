#include "waveformmodel.h"

#include <cmath>
#include <limits>
#include <utility>

WaveformModel::WaveformModel(QObject* parent) : QAbstractListModel(parent)
{
}

void WaveformModel::setItems(QVector<WaveformItem> items)
{
    beginResetModel();
    parameters = std::move(items);
    endResetModel();
}

int WaveformModel::rowCount(const QModelIndex& parent) const
{
    return parent.isValid() ? 0 : parameters.size();
}

QHash<int, QByteArray> WaveformModel::roleNames() const
{
    return {{KeyRole, "key"}, {ValueRole, "value"}, {OptionsRole, "options"}};
}

QVariant WaveformModel::data(const QModelIndex& index, int role) const
{
    if (!index.isValid() || !checkIndex(index))
    {
        return {};
    }

    const auto& item = parameters.at(index.row());
    switch (role)
    {
        case KeyRole:
            return item.key;
        case ValueRole:
            return item.value;
        case OptionsRole:
            return item.options;
        default:
            return {};
    }
}

Qt::ItemFlags WaveformModel::flags(const QModelIndex& index) const
{
    return index.isValid() ? QAbstractListModel::flags(index) | Qt::ItemIsEditable : Qt::NoItemFlags;
}

bool WaveformModel::setValue(int row, const QVariant& value)
{
    return setData(index(row), value);
}

bool WaveformModel::setData(const QModelIndex& index, const QVariant& value, int role)
{
    if (role != ValueRole || !index.isValid() || !checkIndex(index))
    {
        return false;
    }

    bool ok = false;
    const double number = value.toDouble(&ok);
    if (!ok || !std::isfinite(number))
    {
        return false;
    }

    auto& item = parameters[index.row()];
    QVariant converted = number;
    if (item.value.typeId() == QMetaType::Int)
    {
        if (std::trunc(number) != number || number < std::numeric_limits<int>::min() ||
            number > std::numeric_limits<int>::max())
        {
            return false;
        }
        if (!item.options.isEmpty() && (number < 0 || number >= item.options.size()))
        {
            return false;
        }
        converted = static_cast<int>(number);
    }

    if (item.value != converted)
    {
        item.value = converted;
        emit valueEdited(item.key, converted);
        emit dataChanged(index, index, {ValueRole});
    }
    return true;
}
