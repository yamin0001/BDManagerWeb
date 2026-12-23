#include "firebaseauth.h"

#include <QNetworkRequest>
#include <QNetworkReply>
#include <QJsonDocument>
#include <QJsonObject>
#include <QUrl>

FirebaseAuth::FirebaseAuth(QObject *parent)
    : QObject{parent}
{
}

void FirebaseAuth::registerUser(
    const QString &email,
    const QString &password)
{
    sendAuthRequest("signUp", email, password);
}

void FirebaseAuth::login(
    const QString &email,
    const QString &password)
{
    sendAuthRequest("signInWithPassword", email, password);
}

void FirebaseAuth::logout()
{
    emit authSignedOut();
}

void FirebaseAuth::sendAuthRequest(
    const QString &operation,
    const QString &email,
    const QString &password)
{
    const QString apiKey =
        "AIzaSyDHUGzeG-K7cQ4DQBQJr_phoUm99AbVG-4";

    const QString url =
        "https://identitytoolkit.googleapis.com/v1/accounts:"
        + operation + "?key=" + apiKey;

    QNetworkRequest request{QUrl(url)};

    request.setHeader(
        QNetworkRequest::ContentTypeHeader,
        "application/json"
        );

    QJsonObject data;
    data["email"] = email;
    data["password"] = password;
    data["returnSecureToken"] = true;

    QNetworkReply *reply = networkManager.post(
        request,
        QJsonDocument(data).toJson()
        );

    connect(reply, &QNetworkReply::finished,
            this, [this, reply]() {

                const QByteArray response = reply->readAll();

                QJsonObject result =
                    QJsonDocument::fromJson(response).object();

                if (result.contains("error")) {
                    QString message =
                        result["error"].toObject()["message"].toString();

                    emit authError(message);
                }
                else {
                    QString uid = result["localId"].toString();
                    QString idToken = result["idToken"].toString();
                    QString refreshToken =
                        result["refreshToken"].toString();

                    emit authSucceeded(uid, idToken, refreshToken);
                }

                reply->deleteLater();
            });
}
