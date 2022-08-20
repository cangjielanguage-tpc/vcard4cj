package com.wqy.vcard

from std import io.*
from std import collection.*
from std import time.*

public class VCard {
    var content: HashMap<String, String>

    public init() {
        content = HashMap<String, String>()
    }

    public func addFormattedName(fn: String) {
        content.put("FN:", fn)
    }

    public func addName(name: VCardName) {
        content.put("N:", name.toString())
    }

    public func addPhotograph(photoType: PhotoType, path: String) {
        let img = MediaUtility.encodeImageToBase64(path)
        let pType = match (photoType) {
            case GIF => "GIF"
            case CGM => "CGM"
            case WMF => "WMF"
            case BMP => "BMP"
            case MET => "MET"
            case PMB => "PMB"
            case DIB => "DIB"
            case PICT => "PICT"
            case TIFF => "TIFF"
            case PS => "PS"
            case PDF => "PDF"
            case JPEG => "JPEG"
            case MPEG => "MPEG"
            case MPEG2 => "MPEG2"
            case AVI => "AVI"
        }
        content.put("PHOTO;", "ENCODING=BASE64;TYPE=" + pType + ":" + img)
    }

    public func addBirthdate(birthDate: Time) {
        let dateTime = birthDate.toString("yyyyMMdd")
        content.put("BDAY:", dateTime)
    }

    public func addAddress(address: VCardAddress) {
        content.put("ADR;", address.toString())
    }

    public func addLabel(labelType: DeliveryType, labelContent: String) {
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
                label.append("=0D=0A=")
            } else {
                label.append(item)
            }
        }
        content.put("LABEL;", lType + ':' + label.toString())
    }

    public func addTelephoneNumber(telType: TelephoneType, number: String) {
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
        content.put("TEL;", tType + ':' + number)
    }

    public func addEmail(mailType: EmailType, email: String) {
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
        content.put("EMAIL;", eType + ':' + email)
    }

    public func addMailer(mailer: String) {
        content.put("MAILER:", mailer)
    }

    public func addTimeZone(timezone: String) {
        content.put("TZ:", timezone)
    }

    public func addGeographicPosition(longitude: Float64, latitude: Float64) {
        content.put("GEO:", longitude.toString() + "," + latitude.toString())
    }

    public func addOrganizationalTitle(title: String) {
        content.put("TITLE:", title)
    }

    public func addOrganizationalRole(role: String) {
        content.put("ROLE:", role)
    }

    public func addOrganizationalLogo(photoType: PhotoType, path: String) {
        let img = MediaUtility.encodeImageToBase64(path)
        let pType = match (photoType) {
            case GIF => "GIF"
            case CGM => "CGM"
            case WMF => "WMF"
            case BMP => "BMP"
            case MET => "MET"
            case PMB => "PMB"
            case DIB => "DIB"
            case PICT => "PICT"
            case TIFF => "TIFF"
            case PS => "PS"
            case PDF => "PDF"
            case JPEG => "JPEG"
            case MPEG => "MPEG"
            case MPEG2 => "MPEG2"
            case AVI => "AVI"
        }
        content.put("LOGO;", "ENCODING=BASE64;TYPE=" + pType + ":" + img)
    }

    public func addOrganizationalName(name!: String = "", unit!: String = "", additionalUnits!: Array<String> = []) {
        let additional = StringBuilder()
        for (item in additionalUnits) {
            additional.append(item + ';')
        }
        content.put("ORG:", name + ';' + unit + ';' + additional.toString())
    }

    public func getName(){
        content.get("N:")
    }

    public func getFormattedName(){
        var fn = content.get("FN:")

    }

    public func getPhotograph(){
        // get value
        // split with ':'
        // get last index
        // base64 to byte
        // write and return path
    }

    public func getBirthdate(){
        let dateStr = content.get("BDAY:")
        // format time
    }

    public func getAddress(){

    }

    public func saveToVCF(path: String) {
        let begin = "BEGIN:VCARD"
        let version = "VERSION:2.1"
        let end = "END:VCARD"
        let stream = FileStream(path, AccessMode.Write, OpenMode.OpenOrCreate)
        if (stream.openFile()) {
            if (stream.canWrite()) {
                var sb = StringBuilder()
                for ((k, v) in content) {
                    sb.append(k + v + "\r\n")
                }

                stream.write(begin + "\r\n" + version + sb.toString() + "\r\n" + end)
                stream.flush()
                stream.close()
            } else {
                throw IOException("Can not write to vcf file")
            }
        } else {
            throw IOException("Can not open vcf file")
        }
    }

    public func readFromVCF(path: String) {
        // read 
        // split with CRLF
        // clear content
        // put to content
    }
}
