#ifndef FIREBASEAUTH_H
#define FIREBASEAUTH_H

#include <QObject>
#include <QString>
#include <QNetworkAccessManager>

class FirebaseAuth : public QObject
{
    Q_OBJECT

public:
    explicit FirebaseAuth(QObject *parent = nullptr);

    Q_INVOKABLE void registerUser(
        const QString &email,
        const QString &password
        );

    Q_INVOKABLE void login(
        const QString &email,
        const QString &password
        );

    Q_INVOKABLE void logout();

signals:
    void authSucceeded(
        const QString &uid,
        const QString &idToken,
        const QString &refreshToken
        );

    void authError(const QString &message);

    void authSignedOut();

private:
    QNetworkAccessManager networkManager;

    void sendAuthRequest(
        const QString &operation,
        const QString &email,
        const QString &password
        );
};

#endif // FIREBASEAUTH_H
