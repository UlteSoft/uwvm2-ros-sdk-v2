(defpackage :wros-guest
  (:use :cl)
  (:shadow :read)
  (:export :connect :poll :disconnect :size :byte-at :read))
(in-package :wros-guest)
#+ecl (ffi:clines "#include <session.h>")
#+sbcl
(sb-alien:define-alien-routine ("wros_guest_connect" connect) sb-alien:int
  (profile sb-alien:unsigned-int)
  (frame_bytes sb-alien:unsigned-int))
#+ecl
(defun connect (profile frame_bytes)
  (check-type profile (unsigned-byte 32))
  (check-type frame_bytes (unsigned-byte 32))
  (ffi:c-inline (profile frame_bytes) (:unsigned-int :unsigned-int) :int
                "wros_guest_connect(#0, #1)" :one-liner t))
#+sbcl
(sb-alien:define-alien-routine ("wros_guest_poll" poll) sb-alien:int)
#+ecl
(defun poll ()
  (ffi:c-inline () () :int
                "wros_guest_poll()" :one-liner t))
#+sbcl
(sb-alien:define-alien-routine ("wros_guest_disconnect" disconnect) sb-alien:int)
#+ecl
(defun disconnect ()
  (ffi:c-inline () () :int
                "wros_guest_disconnect()" :one-liner t))
#+sbcl
(sb-alien:define-alien-routine ("wros_guest_size" size) sb-alien:int)
#+ecl
(defun size ()
  (ffi:c-inline () () :int
                "wros_guest_size()" :one-liner t))
#+sbcl
(sb-alien:define-alien-routine ("wros_guest_byte" byte-at) sb-alien:int
  (index sb-alien:unsigned-int))
#+ecl
(defun byte-at (index)
  (check-type index (unsigned-byte 32))
  (ffi:c-inline (index) (:unsigned-int) :int
                "wros_guest_byte(#0)" :one-liner t))
#+sbcl
(sb-alien:define-alien-routine ("wros_guest_read" read) sb-alien:double
  (field sb-alien:unsigned-int)
  (index sb-alien:unsigned-int)
  (octet sb-alien:unsigned-int))
#+ecl
(defun read (field index octet)
  (check-type field (unsigned-byte 32))
  (check-type index (unsigned-byte 32))
  (check-type octet (unsigned-byte 32))
  (ffi:c-inline (field index octet) (:unsigned-int :unsigned-int :unsigned-int) :double
                "wros_guest_read(#0, #1, #2)" :one-liner t))
