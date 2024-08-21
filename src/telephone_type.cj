/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2022-2024. All rights resvered.
 */

/**
 * @file
 * The file declars the TelephoneType class.
 */
 
package vcard4cj

public enum TelephoneType <: ToString {
    PREF | WORK | HOME | VOICE | FAX | MSG | CELL | PAGER | BBS | MODEM | CAR | ISDN | VIDEO

    /**
     * The Function is toString
     *
     * 
     * @since 0.35.6
     */
    public override func toString() {
        match (this) {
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
    }
}
