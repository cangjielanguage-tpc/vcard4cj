package vcard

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

    public func addPhotograph(path: String) {
        let img = MediaUtility.encodeImageToBase64(path)
        content.put("PHOTO;ENCODING=BASE64;TYPE=JPEG:", img)
    }

    public func addBirthdate(birthDate: Time) {
        let dateTime = birthDate.toString("yyyyMMdd")
        content.put("BDAY:", dateTime)
    }

    public func addAddress(address: VCardAddress) {
        content.put("ADR;" + address.getType() + ':', address.toString())
    }

    public func addTelephoneNumber(telType: TelephoneType, number: String) {
        content.put("TEL;" + telType.toString() + ':', number)
    }

    public func addEmail(mailType: EmailType, email: String) {
        content.put("EMAIL;" + mailType.toString() + ':', email)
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

    public func addOrganizationalLogo(path: String) {
        let img = MediaUtility.encodeImageToBase64(path)
        content.put("LOGO;ENCODING=BASE64;TYPE=JPEG:", img)
    }

    public func addOrganizationalName(name: String) {
        content.put("ORG:", name)
    }

    public func getFormattedName() {
        content.get("FN")
    }

    public func getName() {
        let fn = content.get("N").getOrThrow()
        let fns = fn.split(';')
        try {
            VCardName(
                familyName: fns[0],
                givenName: fns[1],
                setitionalNames: fns[2],
                namePrefix: fns[3],
                nameSuffix: fns[4]
            )
        } catch (ex: IndexOutOfBoundsException) {
            throw Exception("Name Format Error : " + ex.getMessage())
        }
    }

    public func getPhotograph(path!: String = "image.jpg") {
        MediaUtility.decodeBase64ToImage(content.get("PHOTO;ENCODING=BASE64;TYPE=JPEG").getOrThrow(), path: path)
    }

    public func getBirthdate() {
        let dateStr = content.get("BDAY").getOrThrow()
        Time.parse(dateStr, "yyyyMMdd")
    }

    public func getAddress(addressType: DeliveryType) {
        let addr = content.get("ADR;" + addressType.toString()).getOrThrow()
        let addrs = addr.split(';')
        try {
            VCardAddress(
                addressType,
                postOfficeAddress: addrs[0],
                extendedAddress: addrs[1],
                street: addrs[2],
                locality: addrs[3],
                region: addrs[4],
                postalCode: addrs[5],
                country: addrs[6]
            )
        } catch (ex: IndexOutOfBoundsException) {
            throw Exception("Address Format Error")
        }
    }

    public func getTelephoneNumber(telType: TelephoneType) {
        content.get("TEL;" + telType.toString())
    }

    public func getEmail(emailType: EmailType) {
        content.get("EMAIL;" + emailType.toString())
    }

    public func getMailer() {
        content.get("MAILER")
    }

    public func getTimeZone() {
        content.get("TZ")
    }

    public func getGeographicPosition() {
        content.get("GEO")
    }

    public func getOrganizationTitle() {
        content.get("TITLE")
    }

    public func getOrganizationRole() {
        content.get("ROLE")
    }

    public func getOrganizationLogo(path!: String = "image.jpg") {
        MediaUtility.decodeBase64ToImage(content.get("LOGO;ENCODING=BASE64;TYPE=JPEG").getOrThrow(), path: path)
    }

    public func getOrganizationName() {
        content.get("ORG")
    }

    public func clear() {
        content.clear()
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
                stream.write(begin + "\r\n" + version + "\r\n" + sb.toString() + "\r\n" + end)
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
        let stream = FileStream(path, AccessMode.Read, OpenMode.Open)
        if (stream.openFile()) {
            if (stream.canRead()) {
                let temp = stream.readAllText()
                let items = temp.split("\r\n", removeEmpty: true)
                content.clear()
                for (item in items) {
                    let keyValue = item.split(':')
                    content.put(keyValue[0], keyValue[1])
                }
                stream.flush()
                stream.close()
            } else {
                throw IOException("Can not read vcf file")
            }
        } else {
            throw IOException("Can not open vcf file")
        }
    }
}
