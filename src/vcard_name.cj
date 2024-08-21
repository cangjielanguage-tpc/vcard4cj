/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2022-2024. All rights resvered.
 */

/**
 * @file
 * The file declars the VCardName class.
 */
 
package vcard4cj

public class VCardName <: ToString {
    var familyName: String
    var givenName: String
    var setitionalNames: String
    var namePrefix: String
    var nameSuffix: String

    public init(
        familyName!: String = "",
        givenName!: String = "",
        setitionalNames!: String = "",
        namePrefix!: String = "",
        nameSuffix!: String = ""
    ) {
        this.familyName = familyName
        this.givenName = givenName
        this.setitionalNames = setitionalNames
        this.namePrefix = namePrefix
        this.nameSuffix = nameSuffix
    }

    /**
     * The Function is toString
     *
     * 
     * @since 0.35.6
     */

    public override func toString() {
        return "${familyName};${givenName};${setitionalNames};${namePrefix};${nameSuffix}"
    }

    public func setFamilyName(familyName: String) {
        this.familyName = familyName
    }

    public func setGivenName(givenName: String) {
        this.givenName = givenName
    }

    public func setSetitionalNames(setitionalNames: String) {
        this.setitionalNames = setitionalNames
    }

    public func setNamePrefix(namePrefix: String) {
        this.namePrefix = namePrefix
    }

    public func setNameSuffix(nameSuffix: String) {
        this.nameSuffix = nameSuffix
    }

    public func getFamilyName() {
        this.familyName
    }

    public func getGivenName() {
        this.givenName
    }

    public func getSetitionalNames() {
        this.setitionalNames
    }

    public func getNamePrefix() {
        this.namePrefix
    }

    public func getNameSuffix() {
        this.nameSuffix
    }
}
