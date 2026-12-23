#include <QtQuick>

#include <sailfishapp.h>

#include "src/app.h"
#include "src/logger.h"
#include "src/models/requestinfo.h"
#include "src/models/discovertvform.h"

static App *g_app = nullptr;

// Called by QML the first time the App singleton is requested
static QObject* appSingletonProvider(QQmlEngine *, QJSEngine *)
{
    return g_app;
}

int main(int argc, char *argv[])
{
    // Set up QML engine.
    QScopedPointer<QGuiApplication> guiApp(SailfishApp::application(argc, argv));
    QScopedPointer<QQuickView> view(SailfishApp::createView());

    guiApp->setOrganizationName("nemishkor");

//    Logger::get().init();
    Logger::logSystemInfo();

    qInfo() << "applicationName" << guiApp->applicationName();
    qInfo() << "organizationName" << guiApp->organizationName();

    App app(view.data()->rootContext());
    g_app = &app;

    // Register types BEFORE loading any QML
    qmlRegisterSingletonType<App>("nemishkor.MovieSailor", 1, 0, "App", appSingletonProvider);
    qmlRegisterUncreatableType<Settings>("nemishkor.MovieSailor", 1, 0, "Settings", "");
    qmlRegisterUncreatableType<Achievements>("nemishkor.MovieSailor", 1, 0, "Achievements", "");
    qmlRegisterUncreatableType<HistoryService>("nemishkor.MovieSailor", 1, 0, "HistoryService", "");
    qmlRegisterUncreatableType<DiscoverMovieService>("nemishkor.MovieSailor", 1, 0, "DiscoverMovieService", "");
    qmlRegisterUncreatableType<PersonsListService>("nemishkor.MovieSailor", 1, 0, "PersonsListService", "");
    qmlRegisterUncreatableType<CompaniesService>("nemishkor.MovieSailor", 1, 0, "CompaniesService", "");
    qmlRegisterUncreatableType<ReleaseDate>("nemishkor.MovieSailor", 1, 0, "ReleaseDate", "");

    qmlRegisterType<Movie>("nemishkor.MovieSailor", 1, 0, "Movie");
    qmlRegisterType<Tv>("nemishkor.MovieSailor", 1, 0, "Tv");
    qmlRegisterType<DiscoverTvForm>("nemishkor.MovieSailor", 1, 0, "DiscoverTvForm");
    qmlRegisterType<Person>("nemishkor.MovieSailor", 1, 0, "Person");

    QQmlEngine::setObjectOwnership(&app, QQmlEngine::CppOwnership);

    view->setSource(SailfishApp::pathTo("qml/harbour-movie-sailor.qml"));
    view->show();

    return guiApp->exec();
}
