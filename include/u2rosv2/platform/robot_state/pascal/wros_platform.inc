{ ISO Pascal declarations for the scalar Guest session API. }
function wros_pas_connect(profileId: Real; frameBytes: Integer): Integer; external;
function wros_guest_poll: Integer; external;
function wros_guest_disconnect: Integer; external;
function wros_guest_size: Integer; external;
function wros_guest_byte(index: Integer): Integer; external;
function wros_guest_read(fieldId, index, byteIndex: Integer): Real; external;
