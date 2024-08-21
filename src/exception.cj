/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2022-2024. All rights resvered.
 */

/**
 * @file
 * The file declars the ReadException class.
 */

package vcard4cj

public class ReadException <: Exception {

    /**
     * The Function is init constructor
     *
     * @since 0.35.6
     */
    public init(){
        this("")
    }
    /**
     * The Function is init constructor
     *
     * @param string of String
     * @since 0.35.6
     */
    public init(string: String) {
        super("ReadException: \n${string}")
    }
}

/**
 * @file
 * The file declars the WriteException class.
 */

public class WriteException <: Exception {

    /**
     * The Function is init constructor
     *
     * @since 0.35.6
     */
    public init(){
        this("")
    }
    /**
     * The Function is init constructor
     *
     * @param string of String
     * @since 0.35.6
     */
    public init(string: String) {
        super("WriteException: \n${string}")
    }
}

