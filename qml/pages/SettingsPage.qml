import QtQuick 2.0
import QtGraphicalEffects 1.0
import Sailfish.Silica 1.0
import nemishkor.MovieSailor 1.0
import "../languages.js" as Languages
import "../components"

BasePage {
    id: root

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: column.height

        PullDownMenu {
            MenuItem {
                text: qsTr("About")
                onClicked: pageStack.animatorPush("./AboutPage.qml")
            }
        }

        Column {
            id: column

            width: parent.width
            spacing: Theme.paddingMedium

            PageHeader {
                title: qsTr("Settings")
            }

            ValueButton {
                function openLanguageDialog() {
                    var obj = pageStack.animatorPush(
                                "../components/LanguageDialog.qml", {
                                    "languageId": App.settings.language
                                })
                    obj.pageCompleted.connect(function (page) {
                        page.accepted.connect(function () {
                            App.settings.language = page.languageId
                        })
                    })
                }

                visible: App.account.id === 0
                label: qsTr("Content language")
                value: qsTr(Languages.getLanguageName(App.settings.language))
                onClicked: openLanguageDialog()
            }

            SectionHeader {
                text: qsTr("Account")
            }

            BusyIndicator {
                visible: accountRequestInfo.state === 1
                running: true
                size: BusyIndicatorSize.Medium
                anchors.verticalCenter: parent.verticalCenter
            }

            Label {
                visible: accountRequestInfo.state === 3
                text: accountRequestInfo.error === "" ? "Unable to load account. Unknown error" : ("Unable to load account. " + accountRequestInfo.error)
                color: Theme.errorColor
                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.Wrap
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * Theme.horizontalPageMargin
            }

            Image {
                visible: App.account.gavatar !== ""
                source: "https://www.gravatar.com/avatar/" + App.account.gavatar
                        + "?s=" + Theme.itemSizeMedium
                width: Theme.itemSizeMedium
                height: Theme.itemSizeMedium
                anchors.horizontalCenter: parent.horizontalCenter
                layer.enabled: true
                layer.effect: OpacityMask {
                    maskSource: gavatarMask
                }
                Rectangle {
                    id: gavatarMask

                    anchors.fill: parent
                    visible: false
                    radius: 10 * Theme.pixelRatio
                }
            }

            KeyValue {
                key: qsTr("ID")
                value: App.account.id
                visible: App.account.id !== 0
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
            }
            KeyValue {
                key: qsTr("Name")
                value: App.account.name
                visible: App.account.id !== 0
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
            }
            KeyValue {
                key: qsTr("Language")
                value: App.account.language
                visible: App.account.id !== 0
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
            }
            KeyValue {
                key: qsTr("Country")
                value: App.account.country
                visible: App.account.id !== 0
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
            }
            KeyValue {
                key: qsTr("Include adult")
                value: App.account.includeAdult
                visible: App.account.id !== 0
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
            }
            KeyValue {
                key: qsTr("Username")
                value: App.account.username
                visible: App.account.id !== 0
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
            }

            Button {
                anchors.horizontalCenter: parent.horizontalCenter
                visible: App.settings.sessionId === ""
                text: qsTr("Login")
                onClicked: {
                    App.accountService.createRequestToken()
                    pageStack.animatorPush("./LoginPage.qml")
                }
            }

            Button {
                anchors.horizontalCenter: parent.horizontalCenter
                visible: App.settings.sessionId !== "" && App.account.id !== 0
                text: qsTr("Logout")
                onClicked: {
                    App.accountService.logout()
                }
            }

            SectionHeader {
                text: qsTr("History")
            }

            TextSwitch {
                text: qsTr("Enable viewed media history")
                description: qsTr("Local history that contains viewed movie, TV series and person pages. It does not sync with your TMDB account")
                checked: App.settings.viewedMediaHistoryEnabled
                onCheckedChanged: {
                    App.settings.viewedMediaHistoryEnabled = checked
                }
            }

            Slider {
                visible: App.settings.viewedMediaHistoryEnabled
                width: parent.width
                anchors.horizontalCenter: parent.horizontalCenter
                minimumValue: 5
                maximumValue: 30
                value: App.settings.viewedMediaHistoryDaysLimit
                onValueChanged: {
                    App.settings.viewedMediaHistoryDaysLimit = value
                }
                stepSize: 1
                valueText: value + " " + qsTr("days")
                label: qsTr("Viewed media history expiration")
            }

            TextSwitch {
                text: qsTr("Enable media search history")
                description: qsTr("Save search history locally")
                checked: App.settings.mediaSearchHistoryEnabled
                onCheckedChanged: {
                    App.settings.mediaSearchHistoryEnabled = checked
                }
            }

            SectionHeader {
                text: qsTr("Preferences")
            }

            ValueButton {
                function openJustWatchCoutryCodeDialog() {
                    var obj = pageStack.animatorPush(
                                "../components/JustWatchCoutryCodeDialog.qml", {
                                    "key": App.settings.justWatchCustomCountryCode
                                })

                    obj.pageCompleted.connect(function (page) {
                        page.accepted.connect(function () {
                            value = page.key
                            App.settings.justWatchCustomCountryCode = page.key
                        })
                    })
                }

                label: qsTr("JustWatch country code")
                description: qsTr("streaming/rental/purchase")
                value: App.settings.justWatchCustomCountryCode
                onClicked: openJustWatchCoutryCodeDialog()
            }

            ComboBox {
                label: qsTr("Media layout")
                visible: false
                currentIndex: {
                    switch (App.settings.mediaLayout) {
                    case Settings.DEFAULT_MEDIA_LAYOUT:
                        return 0
                    case Settings.OVERLAPPING_MEDIA_LAYOUT:
                        return 1
                    }
                }
                onCurrentIndexChanged: {
                    switch (currentIndex) {
                    case 0:
                        App.settings.mediaLayout = Settings.DEFAULT_MEDIA_LAYOUT
                        break
                    case 1:
                        App.settings.mediaLayout = Settings.OVERLAPPING_MEDIA_LAYOUT
                        break
                    }
                }
                menu: ContextMenu {
                    MenuItem {
                        text: "Default"
                    }
                    MenuItem {
                        text: "Overlapping"
                    }
                }
            }

            SectionHeader {
                text: qsTr("Cache")
            }

            KeyValue {
                id: usedMemory

                key: qsTr("Used memory")
                value: App.cache.usedMemory()
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
            }

            Button {
                anchors.horizontalCenter: parent.horizontalCenter
                text: qsTr("Clear cache")
                onClicked: {
                    App.cache.clear()
                    usedMemory.value = App.cache.usedMemory()
                }
            }

            Item {
                width: parent.width
                height: Theme.paddingMedium
            }
        }
    }
}
