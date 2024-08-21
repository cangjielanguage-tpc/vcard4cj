/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2022-2024. All rights resvered.
 */

/**
 * @file
 * The file declars the EmailType class.
 */

package vcard4cj

public enum EmailType <: ToString {
    AOL | AppleLink | ATTMail | CIS | EWorld | INTERNET | IBMMail | MCIMail | POWERSHARE | PRODIGY | TLX | X400

    /**
     * The Function is toString
     *
     * 
     * @since 0.35.6
     */
    public override func toString(){
        match (this) {
            case AOL => "AOL"
            case AppleLink => "AppleLink"
            case ATTMail => "ATTMail"
            case CIS => "CIS"
            case EWorld => "eWorld"
            case INTERNET => "INTERNET"
            case IBMMail => "IBMMail"
            case MCIMail => "MCIMail"
            case POWERSHARE => "POWERSHARE"
            case PRODIGY => "PRODIGY"
            case TLX => "TLX"
            case X400 => "X400"
        }
    }
}
