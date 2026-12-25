#pragma once

#include <QAbstractListModel>
#include <QStringList>
#include <QVariant>
#include <QVector>

struct WaveformItem
{
    QString key;
    QVariant value;
    QStringList options;
};

class WaveformModel : public QAbstractListModel
{
    Q_OBJECT

  public:
    enum Role
    {
        KeyRole = Qt::UserRole + 1,
        ValueRole,
        OptionsRole
    };
    Q_ENUM(Role)

    WaveformModel(QObject* parent = nullptr);
    int rowCount(const QModelIndex& parent = {}) const override;
    QVariant data(const QModelIndex& index, int role) const override;
    QHash<int, QByteArray> roleNames() const override;
    Qt::ItemFlags flags(const QModelIndex& index) const override;
    bool setData(const QModelIndex& index, const QVariant& value, int role = ValueRole) override;
    bool setValue(int row, const QVariant& value);

    void setItems(QVector<WaveformItem> items);

  signals:
    void valueEdited(const QString& key, const QVariant& value);

  private:
    QVector<WaveformItem> parameters;
};
