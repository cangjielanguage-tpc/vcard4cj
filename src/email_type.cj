package com.wqy.vcard

public enum EmailType <: ToString {
    AOL | AppleLink | ATTMail | CIS | eWorld | INTERNET | IBMMail | MCIMail | POWERSHARE | PRODIGY | TLX | X400

    public override func toString(){
        match (this) {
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
    }
}
