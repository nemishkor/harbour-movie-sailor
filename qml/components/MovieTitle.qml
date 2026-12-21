import QtQuick 2.0
import Sailfish.Silica 1.0

PageHeader {
    id: pageTitle

    title: movie.title
    description: movie.title !== movie.originalTitle ? movie.originalTitle : ""
}
