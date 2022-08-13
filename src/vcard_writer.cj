package com.wqy.vcard

from std import io.*
from std import collection.*
from std import time.*

class VCardWriter {
    let CRLF = "\r\n"
    let fieldDelimiter = ';'
    let lineBreakChar = "=0A=0b="
    var content: StringBuilder
    public init() {
        content = StringBuilder()
    }
    public func saveFile(savePath!: String = "new_contact.vcf") {
        let begin = "BEGIN:VCARD"
        let version = "VERSION:2.1"
        let end = "END:VCARD"
        let stream = FileStream(savePath, AccessMode.Write, OpenMode.OpenOrCreate)
        if (stream.openFile()) {
            if (stream.canWrite()) {
                stream.write(begin + CRLF + version + CRLF + content.toString() + end)
                stream.flush()
                stream.close()
            } else {
                throw IOException("Can not write to vcf file")
            }
        } else {
            throw IOException("Can not open vcf file")
        }
    }
    public func setFormattedName(fn: String) {
        content.append("FN:" + fn + CRLF)
    }
    public func setName(
        familyName!: String = "",
        givenName!: String = "",
        setitionalNames!: String = "",
        namePrefix!: String = "",
        nameSuffix!: String = ""
    ) {
        content.append("N:")
        content.append(familyName + fieldDelimiter)
        content.append(givenName + fieldDelimiter)
        content.append(setitionalNames + fieldDelimiter)
        content.append(namePrefix + fieldDelimiter)
        content.append(nameSuffix + fieldDelimiter + CRLF)
    }
    public func setPhotograph(path: String) {
        // TODO: Read file to binary, get the extend name and encoding to base64
        // PHOTO;ENCODING=BASE64;TYPE=GIF:{BASE64 Content}
    }
    public func setBirthdate(birthDate: Time) {
        let dateTime = birthDate.toString("yyyyMMdd")
        content.append("BDAY:" + dateTime + CRLF)
    }
    public func setDeliveryAddress(
        addressType: DeliveryType,
        postOfficeAddress!: String = "",
        extendedAddress!: String = "",
        street!: String = "",
        locality!: String = "",
        region!: String = "",
        postalCode!: String = "",
        country!: String = ""
    ) {
        let aType = match (addressType) {
            case DOM => "DOM"
            case INTL => "INTL"
            case POSTAL => "POSTAL"
            case PARCEL => "PARCEL"
            case HOME => "HOME"
            case WORK => "WORK"
        }
        content.append("ADR;" + aType + ':')
        content.append(postOfficeAddress + fieldDelimiter)
        content.append(extendedAddress + fieldDelimiter)
        content.append(street + fieldDelimiter)
        content.append(region + fieldDelimiter)
        content.append(postalCode + fieldDelimiter)
        content.append(country + fieldDelimiter + CRLF)
    }
    public func setDeliveryLabel(labelType: DeliveryType, labelContent: String) {
        let lType = match (labelType) {
            case DOM => "DOM"
            case INTL => "INTL"
            case POSTAL => "POSTAL"
            case PARCEL => "PARCEL"
            case HOME => "HOME"
            case WORK => "WORK"
        }
        let labelArr = labelContent.toCharArray()
        var label = StringBuilder()
        for (item in labelArr) {
            if (item == '\n' || item == '\r') {
                label.append(lineBreakChar)
            } else {
                label.append(item)
            }
        }
        content.append("LABEL;" + lType + ':')
        content.append(label.toString() + CRLF)
    }
    public func setTelephoneNumber(telType: TelephoneType, number: String) {
        let tType = match (telType) {
            case PREF => "PREF"
            case WORK => "WORK"
            case HOME => "HOME"
            case VOICE => "VOICE"
            case FAX => "FAX"
            case MSG => "MSG"
            case CELL => "CELL"
            case PAGER => "PAGER"
            case BBS => "BBS"
            case MODEM => "MODEM"
            case CAR => "CAR"
            case ISDN => "ISDN"
            case VIDEO => "VIDEO"
        }
        content.append("TEL;" + tType + ':')
        content.append(number + CRLF)
    }
    public func setEmail(mailType: EmailType, email: String) {
        let eType = match (mailType) {
            case AOL => "AOL"
            case AppleLink => "AppleLink"
            case ATTMail => "ATTMail"
            case CIS => "CIS"
            case eWorld => "eWorld"
            case INTERNET => "INTERNET"
            case IBMMail => "IBMMail"
            case MCIMail => "MCIMail"
            case POWERSHARE => "POWERSHARE"
            case PRODIGY => "PRODIGY"
            case TLX => "TLX"
            case X400 => "X400"
        }
        content.append("EMAIL;" + eType + ':')
        content.append(email + CRLF)
    }
    public func setMailer(mailer: String) {
        content.append("MAILER:" + mailer + CRLF)
    }
    public func setTimeZone(offset: Int64) {
        if (offset > 12 || offset < -12) {
            throw Exception("Invalid offset value")
        }
        let str = offset.toString()
        let timeZone = if (offset >= 0) {
            if (str.size() == 1) {
                "0" + str + ":00"
            } else {
                str + ":00"
            }
        } else {
            if (str.size() == 2) {
                str[0].toString() + "0" + str[1].toString() + ":00"
            } else {
                str + ":00"
            }
        }
        content.append("TZ:" + timeZone + CRLF)
    }
    public func setGeographicPosition(longitude: Float64, latitude: Float64) {
        content.append("GEO:" + longitude.toString() + "," + latitude.toString() + CRLF)
    }
}

main() {
    let vcard = VCardWriter()
    vcard.setName(familyName: "武", givenName: "清云", namePrefix: "伟大的", nameSuffix: "大帝")
    vcard.setBirthdate(Time.now())
    vcard.setDeliveryAddress(
        DeliveryType.HOME,
        postOfficeAddress: "彬县",
        street: "滑稽街",
        locality: "CN",
        region: "陕西",
        postalCode: "713500",
        country: "中国"
    )
    vcard.setTelephoneNumber(TelephoneType.HOME, "15706036031")
    vcard.setTelephoneNumber(TelephoneType.WORK, "110")
    vcard.setEmail(EmailType.INTERNET, "EmperorWQY@outlook.com")
    vcard.setDeliveryLabel(DeliveryType.WORK, "陕西省，咸阳市，彬州市\n华宇珍品")
    vcard.saveFile()
}
