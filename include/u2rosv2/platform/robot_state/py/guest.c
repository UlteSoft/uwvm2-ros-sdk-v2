/* Register PyInit_wros_guest before Py_Initialize for a static guest. */
#define PY_SSIZE_T_CLEAN
#include <Python.h>
#include "../../../../../platform/robot_state/session.h"
static int word(PyObject *value, void *dest) {
    if (PyLong_Check(value)) {
        unsigned long long n = PyLong_AsUnsignedLongLong(value);
        if (n <= UINT32_MAX) {
            *(uint32_t *)dest = (uint32_t)n;
            return 1;
        }
    }
    PyErr_SetString(PyExc_ValueError, "expected an unsigned 32-bit argument");
    return 0;
}
static PyObject *guest_connect(PyObject *self, PyObject *args) {
    (void)self;
    uint32_t profile, frame_bytes;
    if (!PyArg_ParseTuple(args, "O&O&:connect", word, &profile, word, &frame_bytes)) return NULL;
    return PyLong_FromLong(wros_guest_connect(profile, frame_bytes));
}
static PyObject *guest_poll(PyObject *self, PyObject *args) {
    (void)self; (void)args;
    return PyLong_FromLong(wros_guest_poll());
}
static PyObject *guest_disconnect(PyObject *self, PyObject *args) {
    (void)self; (void)args;
    return PyLong_FromLong(wros_guest_disconnect());
}
static PyObject *guest_size(PyObject *self, PyObject *args) {
    (void)self; (void)args;
    return PyLong_FromLong(wros_guest_size());
}
static PyObject *guest_byte(PyObject *self, PyObject *args) {
    (void)self;
    uint32_t index;
    if (!PyArg_ParseTuple(args, "O&:byte", word, &index)) return NULL;
    return PyLong_FromLong(wros_guest_byte(index));
}
static PyObject *guest_read(PyObject *self, PyObject *args) {
    (void)self;
    uint32_t field, index, octet;
    if (!PyArg_ParseTuple(args, "O&O&O&:read", word, &field, word, &index, word, &octet)) return NULL;
    return PyFloat_FromDouble(wros_guest_read(field, index, octet));
}
static PyMethodDef methods[] = {
    {"connect", guest_connect, METH_VARARGS, NULL},
    {"poll", guest_poll, METH_NOARGS, NULL},
    {"disconnect", guest_disconnect, METH_NOARGS, NULL},
    {"size", guest_size, METH_NOARGS, NULL},
    {"byte_at", guest_byte, METH_VARARGS, NULL},
    {"read", guest_read, METH_VARARGS, NULL},
    {NULL, NULL, 0, NULL}
};
static struct PyModuleDef module = {
    PyModuleDef_HEAD_INIT, "wros_guest", NULL, -1, methods, NULL, NULL, NULL, NULL
};
PyMODINIT_FUNC PyInit_wros_guest(void) { return PyModule_Create(&module); }
