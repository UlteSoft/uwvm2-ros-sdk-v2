;;; SBCL. Load the compiled projection library with sb-alien:load-shared-object.
(defpackage :wros-state (:use :cl) (:export :read-state))
(in-package :wros-state)
(sb-alien:define-alien-routine ("wros_state_read" %read-state) sb-alien:double
  (ptr sb-alien:system-area-pointer) (size sb-alien:unsigned-int)
  (profile sb-alien:unsigned-int) (field sb-alien:unsigned-int)
  (index sb-alien:unsigned-int) (octet sb-alien:unsigned-int))

(defun read-state (data profile field &optional (index 0) (octet 0))
  (check-type data (simple-array (unsigned-byte 8) (*)))
  (check-type profile (unsigned-byte 32))
  (check-type index (unsigned-byte 32))
  (check-type octet (unsigned-byte 32))
  (let ((id (position field #(:kind :count :position :velocity :effort :name-length :name-byte :frame-length :frame-byte :sec :nanosec :stamp-low :stamp-high :time :error :battery-charge :base-translation :base-orientation :base-linear-velocity :base-angular-velocity :imu-orientation :imu-angular-velocity :imu-linear-acceleration :imu-magnetic-field :motor-position :motor-velocity :motor-torque :joint-position :joint-velocity))))
    (when (and id (<= 8 (length data) 15380))
      (sb-sys:with-pinned-objects (data)
        (let ((value (%read-state (sb-sys:vector-sap data) (length data) profile id index octet)))
          (unless (sb-ext:float-nan-p value) value))))))
