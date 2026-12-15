"""Storage for owned, allocation-free observation records."""

def wire_capacity(record):
    # Fixed records need only the CDR alignment tail. Variable records use
    # the SDK's inline buffer size. Never truncate a larger valid frame.
    if any(not field.width or field.repeat <= 0 for field in record.fields):
        return 2048
    return len(record.example()) + (3 if record.mode in (1,3) else 0)
