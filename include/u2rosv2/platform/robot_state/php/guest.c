#include <php.h>
#include "../../../../../platform/robot_state/session.h"
ZEND_BEGIN_ARG_INFO_EX(guest_args_connect, 0, 0, 2)
    ZEND_ARG_INFO(0, profile)
    ZEND_ARG_INFO(0, frame_bytes)
ZEND_END_ARG_INFO()
PHP_FUNCTION(wros_guest_connect) {
    double profile, frame_bytes;
    ZEND_PARSE_PARAMETERS_START(2, 2)
        Z_PARAM_DOUBLE(profile)
        Z_PARAM_DOUBLE(frame_bytes)
    ZEND_PARSE_PARAMETERS_END();
    if (!(profile >= 0 && profile <= UINT32_MAX) || (double)(uint32_t)profile != profile) {
        zend_argument_value_error(1, "must be uint32");
        RETURN_THROWS();
    }
    if (!(frame_bytes >= 0 && frame_bytes <= UINT32_MAX) || (double)(uint32_t)frame_bytes != frame_bytes) {
        zend_argument_value_error(2, "must be uint32");
        RETURN_THROWS();
    }
    RETURN_LONG(wros_guest_connect((uint32_t)profile, (uint32_t)frame_bytes));
}
ZEND_BEGIN_ARG_INFO_EX(guest_args_poll, 0, 0, 0)
ZEND_END_ARG_INFO()
PHP_FUNCTION(wros_guest_poll) {
    ZEND_PARSE_PARAMETERS_NONE();
    RETURN_LONG(wros_guest_poll());
}
ZEND_BEGIN_ARG_INFO_EX(guest_args_disconnect, 0, 0, 0)
ZEND_END_ARG_INFO()
PHP_FUNCTION(wros_guest_disconnect) {
    ZEND_PARSE_PARAMETERS_NONE();
    RETURN_LONG(wros_guest_disconnect());
}
ZEND_BEGIN_ARG_INFO_EX(guest_args_size, 0, 0, 0)
ZEND_END_ARG_INFO()
PHP_FUNCTION(wros_guest_size) {
    ZEND_PARSE_PARAMETERS_NONE();
    RETURN_LONG(wros_guest_size());
}
ZEND_BEGIN_ARG_INFO_EX(guest_args_byte, 0, 0, 1)
    ZEND_ARG_INFO(0, index)
ZEND_END_ARG_INFO()
PHP_FUNCTION(wros_guest_byte) {
    double index;
    ZEND_PARSE_PARAMETERS_START(1, 1)
        Z_PARAM_DOUBLE(index)
    ZEND_PARSE_PARAMETERS_END();
    if (!(index >= 0 && index <= UINT32_MAX) || (double)(uint32_t)index != index) {
        zend_argument_value_error(1, "must be uint32");
        RETURN_THROWS();
    }
    RETURN_LONG(wros_guest_byte((uint32_t)index));
}
ZEND_BEGIN_ARG_INFO_EX(guest_args_read, 0, 0, 3)
    ZEND_ARG_INFO(0, field)
    ZEND_ARG_INFO(0, index)
    ZEND_ARG_INFO(0, octet)
ZEND_END_ARG_INFO()
PHP_FUNCTION(wros_guest_read) {
    double field, index, octet;
    ZEND_PARSE_PARAMETERS_START(3, 3)
        Z_PARAM_DOUBLE(field)
        Z_PARAM_DOUBLE(index)
        Z_PARAM_DOUBLE(octet)
    ZEND_PARSE_PARAMETERS_END();
    if (!(field >= 0 && field <= UINT32_MAX) || (double)(uint32_t)field != field) {
        zend_argument_value_error(1, "must be uint32");
        RETURN_THROWS();
    }
    if (!(index >= 0 && index <= UINT32_MAX) || (double)(uint32_t)index != index) {
        zend_argument_value_error(2, "must be uint32");
        RETURN_THROWS();
    }
    if (!(octet >= 0 && octet <= UINT32_MAX) || (double)(uint32_t)octet != octet) {
        zend_argument_value_error(3, "must be uint32");
        RETURN_THROWS();
    }
    RETURN_DOUBLE(wros_guest_read((uint32_t)field, (uint32_t)index, (uint32_t)octet));
}
static const zend_function_entry guest_functions[] = {
    PHP_FE(wros_guest_connect, guest_args_connect)
    PHP_FE(wros_guest_poll, guest_args_poll)
    PHP_FE(wros_guest_disconnect, guest_args_disconnect)
    PHP_FE(wros_guest_size, guest_args_size)
    PHP_FE(wros_guest_byte, guest_args_byte)
    PHP_FE(wros_guest_read, guest_args_read)
    PHP_FE_END
};
zend_module_entry wrosguest_module_entry = {
    STANDARD_MODULE_HEADER, "wrosguest", guest_functions,
    NULL, NULL, NULL, NULL, NULL, "1.0", STANDARD_MODULE_PROPERTIES
};
#ifdef COMPILE_DL_WROSGUEST
ZEND_GET_MODULE(wrosguest)
#endif
