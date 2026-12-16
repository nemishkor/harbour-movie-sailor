import QtQuick 2.0
import Sailfish.Silica 1.0

Dialog {
    id: dialog

    property string key

    canAccept: true
    allowedOrientations: Orientation.All
    clip: true

    ListModel {
        id: model

        ListElement {
            key: ""
            label: qsTr("Account's country")
        }
        ListElement {
            key: "AE"
            label: "United Arab Emirates (AE)"
        }
        ListElement {
            key: "AL"
            label: "Albania (AL)"
        }
        ListElement {
            key: "AR"
            label: "Argentina (AR)"
        }
        ListElement {
            key: "AT"
            label: "Austria (AT)"
        }
        ListElement {
            key: "AU"
            label: "Australia (AU)"
        }
        ListElement {
            key: "BA"
            label: "Bosnia and Herzegovina (BA)"
        }
        ListElement {
            key: "BB"
            label: "Barbados (BB)"
        }
        ListElement {
            key: "BE"
            label: "Belgium (BE)"
        }
        ListElement {
            key: "BG"
            label: "Bulgaria (BG)"
        }
        ListElement {
            key: "BH"
            label: "Bahrain (BH)"
        }
        ListElement {
            key: "BO"
            label: "Bolivia (BO)"
        }
        ListElement {
            key: "BR"
            label: "Brazil (BR)"
        }
        ListElement {
            key: "BS"
            label: "Bahamas (BS)"
        }
        ListElement {
            key: "CA"
            label: "Canada (CA)"
        }
        ListElement {
            key: "CH"
            label: "Switzerland (CH)"
        }
        ListElement {
            key: "CL"
            label: "Chile (CL)"
        }
        ListElement {
            key: "CO"
            label: "Colombia (CO)"
        }
        ListElement {
            key: "CR"
            label: "Costa Rica (CR)"
        }
        ListElement {
            key: "CV"
            label: "Cape Verde (CV)"
        }
        ListElement {
            key: "CZ"
            label: "Czech Republic (CZ)"
        }
        ListElement {
            key: "DE"
            label: "Germany (DE)"
        }
        ListElement {
            key: "DK"
            label: "Denmark (DK)"
        }
        ListElement {
            key: "DO"
            label: "Dominican Republic (DO)"
        }
        ListElement {
            key: "EC"
            label: "Ecuador (EC)"
        }
        ListElement {
            key: "EE"
            label: "Estonia (EE)"
        }
        ListElement {
            key: "EG"
            label: "Egypt (EG)"
        }
        ListElement {
            key: "ES"
            label: "Spain (ES)"
        }
        ListElement {
            key: "FI"
            label: "Finland (FI)"
        }
        ListElement {
            key: "FJ"
            label: "Fiji (FJ)"
        }
        ListElement {
            key: "FR"
            label: "France (FR)"
        }
        ListElement {
            key: "GB"
            label: "United Kingdom (GB)"
        }
        ListElement {
            key: "GF"
            label: "French Guiana (GF)"
        }
        ListElement {
            key: "GI"
            label: "Gibraltar (GI)"
        }
        ListElement {
            key: "GR"
            label: "Greece (GR)"
        }
        ListElement {
            key: "GT"
            label: "Guatemala (GT)"
        }
        ListElement {
            key: "HK"
            label: "Hong Kong (HK)"
        }
        ListElement {
            key: "HN"
            label: "Honduras (HN)"
        }
        ListElement {
            key: "HR"
            label: "Croatia (HR)"
        }
        ListElement {
            key: "HU"
            label: "Hungary (HU)"
        }
        ListElement {
            key: "ID"
            label: "Indonesia (ID)"
        }
        ListElement {
            key: "IE"
            label: "Ireland (IE)"
        }
        ListElement {
            key: "IL"
            label: "Israel (IL)"
        }
        ListElement {
            key: "IN"
            label: "India (IN)"
        }
        ListElement {
            key: "IQ"
            label: "Iraq (IQ)"
        }
        ListElement {
            key: "IS"
            label: "Iceland (IS)"
        }
        ListElement {
            key: "IT"
            label: "Italy (IT)"
        }
        ListElement {
            key: "JM"
            label: "Jamaica (JM)"
        }
        ListElement {
            key: "JO"
            label: "Jordan (JO)"
        }
        ListElement {
            key: "JP"
            label: "Japan (JP)"
        }
        ListElement {
            key: "KR"
            label: "South Korea (KR)"
        }
        ListElement {
            key: "KW"
            label: "Kuwait (KW)"
        }
        ListElement {
            key: "LB"
            label: "Lebanon (LB)"
        }
        ListElement {
            key: "LI"
            label: "Liechtenstein (LI)"
        }
        ListElement {
            key: "LT"
            label: "Lithuania (LT)"
        }
        ListElement {
            key: "LV"
            label: "Latvia (LV)"
        }
        ListElement {
            key: "MD"
            label: "Moldova (MD)"
        }
        ListElement {
            key: "MK"
            label: "North Macedonia (MK)"
        }
        ListElement {
            key: "MT"
            label: "Malta (MT)"
        }
        ListElement {
            key: "MU"
            label: "Mauritius (MU)"
        }
        ListElement {
            key: "MX"
            label: "Mexico (MX)"
        }
        ListElement {
            key: "MY"
            label: "Malaysia (MY)"
        }
        ListElement {
            key: "MZ"
            label: "Mozambique (MZ)"
        }
        ListElement {
            key: "NL"
            label: "Netherlands (NL)"
        }
        ListElement {
            key: "NO"
            label: "Norway (NO)"
        }
        ListElement {
            key: "NZ"
            label: "New Zealand (NZ)"
        }
        ListElement {
            key: "OM"
            label: "Oman (OM)"
        }
        ListElement {
            key: "PA"
            label: "Panama (PA)"
        }
        ListElement {
            key: "PE"
            label: "Peru (PE)"
        }
        ListElement {
            key: "PH"
            label: "Philippines (PH)"
        }
        ListElement {
            key: "PK"
            label: "Pakistan (PK)"
        }
        ListElement {
            key: "PL"
            label: "Poland (PL)"
        }
        ListElement {
            key: "PS"
            label: "Palestine (PS)"
        }
        ListElement {
            key: "PT"
            label: "Portugal (PT)"
        }
        ListElement {
            key: "PY"
            label: "Paraguay (PY)"
        }
        ListElement {
            key: "QA"
            label: "Qatar (QA)"
        }
        ListElement {
            key: "RO"
            label: "Romania (RO)"
        }
        ListElement {
            key: "RS"
            label: "Serbia (RS)"
        }
        ListElement {
            key: "SA"
            label: "Saudi Arabia (SA)"
        }
        ListElement {
            key: "SE"
            label: "Sweden (SE)"
        }
        ListElement {
            key: "SG"
            label: "Singapore (SG)"
        }
        ListElement {
            key: "SI"
            label: "Slovenia (SI)"
        }
        ListElement {
            key: "SK"
            label: "Slovakia (SK)"
        }
        ListElement {
            key: "SM"
            label: "San Marino (SM)"
        }
        ListElement {
            key: "SV"
            label: "El Salvador (SV)"
        }
        ListElement {
            key: "TH"
            label: "Thailand (TH)"
        }
        ListElement {
            key: "TR"
            label: "Turkey (TR)"
        }
        ListElement {
            key: "TT"
            label: "Trinidad and Tobago (TT)"
        }
        ListElement {
            key: "TW"
            label: "Taiwan (TW)"
        }
        ListElement {
            key: "UA"
            label: "Ukraine (UA)"
        }
        ListElement {
            key: "UG"
            label: "Uganda (UG)"
        }
        ListElement {
            key: "US"
            label: "United States (US)"
        }
        ListElement {
            key: "UY"
            label: "Uruguay (UY)"
        }
        ListElement {
            key: "VE"
            label: "Venezuela (VE)"
        }
        ListElement {
            key: "YE"
            label: "Yemen (YE)"
        }
        ListElement {
            key: "ZA"
            label: "South Africa (ZA)"
        }
    }

    SilicaListView {
        id: grid

        model: model
        anchors.fill: parent
        currentIndex: -1 // otherwise currentItem will steal focus
        header:  Column {
            width: parent.width
            PageHeader {
                title: qsTr("JustWatch country code")
                description: qsTr("streaming/rental/purchase")
            }
        }

        delegate: BackgroundItem {
            onClicked: {
                dialog.key = model.key
                dialog.label = model.label
                dialog.accept()
            }
            highlighted: down || dialog.key === model.key

            Label {
                anchors.verticalCenter: parent.verticalCenter
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * Theme.horizontalPageMargin
                color: highlighted ? Theme.highlightColor : Theme.primaryColor
                text: model.label
                truncationMode: TruncationMode.Fade
                wrapMode: "WordWrap"
            }
        }

        VerticalScrollDecorator {}

    }
}
