import QtQuick 2.0
import Sailfish.Silica 1.0

PageHeader {
    title: tv.name
    description: tv.name !== tv.originName ? tv.originName : ""
}
