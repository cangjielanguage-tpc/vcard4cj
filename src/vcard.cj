/*
 * Copyright (c) Cangjie Library Team 2022-2022. All rights resvered.
 */

/**
 * @file
 * The file declars the VCard class.
 */

package vcard

from std import collection.*
from std import time.*

public class VCard {

    /**
     * let member content type is HashMap<String, String>
     * @since 0.35.6
     */
    public var content: HashMap<String, String>

    public init() {
        content = HashMap<String, String>()
    }

    /**
     * The Function is addFormattedName
     *
     * @param fn of String
     * @since 0.35.6
     */
    public func addFormattedName(fn: String) {
        content.put("FN:", fn)
    }

    /**
     * The Function is addName
     *
     * @param name of VCardName
     * @since 0.35.6
     */
    public func addName(name: VCardName) {
        content.put("N:", name.toString())
    }

    /**
     * The Function is addPhotograph
     *
     * @param path of String
     * @since 0.35.6
     */
    public func addPhotograph(path: String) {
        let img = MediaUtility.encodeImageToBase64(path)
        content.put("PHOTO;ENCODING=BASE64;TYPE=JPEG:", img)
    }

    /**
     * The Function is addBirthdate
     *
     * @param birthDate of DateTime
     * @since 0.35.6
     */
    public func addBirthdate(birthDate: DateTime) {
        let dateTime = birthDate.toString("yyyyMMdd")
        content.put("BDAY:", dateTime)
    }

    /**
     * The Function is addAddress
     *
     * @param address of VCardAddress
     * @since 0.35.6
     */
    public func addAddress(address: VCardAddress) {
        content.put("ADR;" + address.getType() + ':', address.toString())
    }

    /**
     * The Function is addTelephoneNumber
     *
     * @param telType of TelephoneType
     * @param number of String
     * @since 0.35.6
     */
    public func addTelephoneNumber(telType: TelephoneType, number: String) {
        content.put("TEL;" + telType.toString() + ':', number)
    }

    /**
     * The Function is addEmail
     *
     * @param mailType of EmailType
     * @param email of String
     * @since 0.35.6
     */
    public func addEmail(mailType: EmailType, email: String) {
        content.put("EMAIL;" + mailType.toString() + ':', email)
    }

    /**
     * The Function is addMailer
     *
     * @param mailer of String
     * @since 0.35.6
     */
    public func addMailer(mailer: String) {
        content.put("MAILER:", mailer)
    }

    /**
     * The Function is addTimeZone
     *
     * @param timezone of String
     * @since 0.35.6
     */
    public func addTimeZone(timezone: String) {
        content.put("TZ:", timezone)
    }

    /**
     * The Function is addGeographicPosition
     *
     * @param longitude of Float64
     * @param latitude of Float64
     * @since 0.35.6
     */
    public func addGeographicPosition(longitude: Float64, latitude: Float64) {
        content.put("GEO:", longitude.toString() + "," + latitude.toString())
    }

    /**
     * The Function is addOrganizationalTitle
     *
     * @param title of String
     * @since 0.35.6
     */
    public func addOrganizationalTitle(title: String) {
        content.put("TITLE:", title)
    }

    /**
     * The Function is addOrganizationalRole
     *
     * @param role of String
     * @since 0.35.6
     */
    public func addOrganizationalRole(role: String) {
        content.put("ROLE:", role)
    }

    /**
     * The Function is addOrganizationalLogo
     *
     * @param path of String
     * @since 0.35.6
     */
    public func addOrganizationalLogo(path: String) {
        let img = MediaUtility.encodeImageToBase64(path)
        content.put("LOGO;ENCODING=BASE64;TYPE=JPEG:", img)
    }

    /**
     * The Function is addOrganizationalName
     *
     * @param name of String
     * @since 0.35.6
     */
    public func addOrganizationalName(name: String) {
        content.put("ORG:", name)
    }

    /**
     * The Function is getFormattedName
     *
     * @since 0.35.6
     */
    public func getFormattedName() {
        content.get("FN:").getOrThrow()
    }

    /**
     * The Function is getName
     *
     * @since 0.35.6
     */
    public func getName() : VCardName {

        let fn = content.get("N:").getOrThrow()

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
            throw Exception("Name Format Error : IndexOutOfBoundsException" )
        }
    }

    /**
     * The Function is getPhotograph
     *
     * @param path! of String = "image.jpg"
     * @since 0.35.6
     */
    public func getPhotograph(path!: String = "image.jpg") {
        MediaUtility.decodeBase64ToImage(content.get("PHOTO;ENCODING=BASE64;TYPE=JPEG:").getOrThrow(), path: path)
        
    }

    /**
     * The Function is getBirthdate
     *
     * @since 0.35.6
     */
    public func getBirthdate() {
        let dateStr = content.get("BDAY:").getOrThrow()
        DateTime.parse(dateStr, "yyyyMMdd")
    }

    /**
     * The Function is getAddress
     *
     * @param addressType of DeliveryType
     * @since 0.35.6
     */
    public func getAddress(addressType: DeliveryType): VCardAddress {
        let addr = content.get("ADR;" + addressType.toString() + ":").getOrThrow()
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

    /**
     * The Function is getTelephoneNumber
     *
     * @param telType of TelephoneType
     * @since 0.35.6
     */
    public func getTelephoneNumber(telType: TelephoneType) {
        content.get("TEL;" + telType.toString() + ':').getOrThrow()
    }

    /**
     * The Function is getEmail
     *
     * @param emailType of EmailType
     * @since 0.35.6
     */
    public func getEmail(emailType: EmailType) {
        content.get("EMAIL;" + emailType.toString() + ':').getOrThrow()
    }

    /**
     * The Function is getMailer
     *
     * @since 0.35.6
     */
    public func getMailer() {
        content.get("MAILER:").getOrThrow()
    }

    /**
     * The Function is getTimeZone
     *
     * @since 0.35.6
     */
    public func getTimeZone() {
        content.get("TZ:").getOrThrow()
    }

    /**
     * The Function is getGeographicPosition
     *
     * @since 0.35.6
     */
    public func getGeographicPosition() {
        content.get("GEO:").getOrThrow()
    }

    /**
     * The Function is getOrganizationTitle
     *
     * @since 0.35.6
     */
    public func getOrganizationTitle() {
        content.get("TITLE:").getOrThrow()
    }

    /**
     * The Function is getOrganizationRole
     *
     * @since 0.35.6
     */
    public func getOrganizationRole() {
        content.get("ROLE:").getOrThrow()
    }

    /**
     * The Function is getOrganizationLogo
     *
     * @param path! of String = "image.jpg"
     * @since 0.35.6
     */
    public func getOrganizationLogo(path!: String = "image.jpg") {
        MediaUtility.decodeBase64ToImage(content.get("LOGO;ENCODING=BASE64;TYPE=JPEG:").getOrThrow(), path: path)
    }

    /**
     * The Function is getOrganizationName
     *
     * @since 0.35.6
     */
    public func getOrganizationName() {
        content.get("ORG:").getOrThrow()
    }

    /**
     * The Function is clear
     *
     * @since 0.35.6
     */
    public func clear() {
        content.clear()
    }

    /**
     * The Function is saveToVCF
     *
     * @param path of String
     * @since 0.35.6
     */
    public func saveToVCF(path: String) {
        let begin = "BEGIN:VCARD"
        let version = "VERSION:2.1"
        let end = "END:VCARD"
        let stream = File(path,OpenOption.Open(true,true))
        if (stream.canRead()) {
            if (stream.canWrite()) {
                var sb = StringBuilder()
                for((k,v)in content){
                    sb.append(k+v+"\r\n")
                } 
                let sbString = begin + "\r\n" + version + "\r\n" + sb.toString() + "\r\n" + end
                
                let sbBytes = sbString.toUtf8Array()
                
                stream.write(sbBytes)
                stream.flush()
                stream.close()
            } else {
                throw WriteException("Can not write to vcf file")
            }
        } else {
            throw ReadException("Can not read vcf file")
        }
    }

    /**
     * The Function is readFromVCF
     *
     * @param path of String
     * @since 0.35.6
     */
    public func readFromVCF(path: String) {

        let stream = File(path,OpenOption.Open(true,false))
            if (stream.canRead()) {
                let temp: Array<Byte>
                try {
                    try {
                temp = File.readFrom(path)
                    }catch(e: IllegalArgumentException){
                        throw IllegalArgumentException("the file path contains a null character")
                    }
                } catch(e: FSException) {
                    throw ReadException("The file path is empty & the file is unreadable & the file failed to read")
                }
                let temp1 = unsafe { String.fromUtf8Unchecked(temp) }
                let items = temp1.split("\r\n", removeEmpty: true)
                content.clear()
                for (item in items) {
                    let keyValue = item.split(':',2)
                    content.put(keyValue[0]+":", keyValue[1])
                }
                stream.flush()
                stream.close()
            } else {
                throw ReadException("Can not read vcf file")
            }
    }
}
