/** @file Little-endian bounded record I/O. All backing storage belongs to the caller. */
#pragma once
#include "base.hpp"

namespace uwrosv2 { namespace wire {
inline bool valid_utf8(const char* s, size_t len) UWROSV2_CPP_NOEXCEPT {
    if (len && !s) return false;
    const uint8_t* p = reinterpret_cast<const uint8_t*>(s);
    size_t i = 0;
    while (i + 8 <= len) {
        if (detail::read_word(p + i) & 0x8080808080808080ULL) break;
        i += 8;
    }
    while (i < len) {
        const uint8_t b0 = p[i];
        if (b0 < 0x80u) { i += 1; continue; }
        if (b0 >= 0xc2u && b0 <= 0xdfu) {
            if (i + 2 > len || (p[i + 1] & 0xc0u) != 0x80u) return false;
            i += 2; continue;
        }
        if (b0 >= 0xe0u && b0 <= 0xefu) {
            if (i + 3 > len) return false;
            const uint8_t b1 = p[i + 1], b2 = p[i + 2];
            if ((b1 & 0xc0u) != 0x80u || (b2 & 0xc0u) != 0x80u) return false;
            if ((b0 == 0xe0u && b1 < 0xa0u) || (b0 == 0xedu && b1 > 0x9fu)) return false;
            i += 3; continue;
        }
        if (b0 >= 0xf0u && b0 <= 0xf4u) {
            if (i + 4 > len) return false;
            const uint8_t b1 = p[i + 1], b2 = p[i + 2], b3 = p[i + 3];
            if ((b1 & 0xc0u) != 0x80u || (b2 & 0xc0u) != 0x80u || (b3 & 0xc0u) != 0x80u) return false;
            if ((b0 == 0xf0u && b1 < 0x90u) || (b0 == 0xf4u && b1 > 0x8fu)) return false;
            i += 4; continue;
        }
        return false;
    }
    return true;
}

class writer {
    output storage_;
    size_t used_;
    uint32_t status_;
    bool room(size_t n) UWROSV2_CPP_NOEXCEPT {
        if (status_) return false;
        if (n <= storage_.size - used_) return true;
        status_ = 90;
        return false;
    }
public:
    explicit writer(output storage) UWROSV2_CPP_NOEXCEPT
        : storage_(storage), used_(0), status_(storage.size && !storage.data ? 22 : 0) {}
    uint32_t status() const UWROSV2_CPP_NOEXCEPT { return status_; }
    input written() const UWROSV2_CPP_NOEXCEPT { return input(storage_.data, status_ ? 0 : used_); }
    void reject() UWROSV2_CPP_NOEXCEPT { if (!status_) status_ = 22; }
    void word(uint64_t value) UWROSV2_CPP_NOEXCEPT {
        if (room(8)) { detail::write_word(storage_.data + used_, value); used_ += 8; }
    }
    /** Copy an already encoded field or raw payload, disjoint from the scratch space. */
    void raw(input bytes) UWROSV2_CPP_NOEXCEPT {
        if (bytes.size && !bytes.data) { reject(); return; }
        if (!room(bytes.size)) return;
        for (size_t i = 0; i < bytes.size; ++i) storage_.data[used_ + i] = bytes.data[i];
        used_ += bytes.size;
    }
    void blob(input bytes) UWROSV2_CPP_NOEXCEPT {
        if (bytes.size > static_cast<size_t>(-1) - 8 || (bytes.size && !bytes.data)) { reject(); return; }
        if (room(8 + bytes.size)) { word(bytes.size); raw(bytes); }
    }
    /** Supply valid UTF-8. Each VM decoder applies the field's own name or text constraints. */
    void text(text_view value) UWROSV2_CPP_NOEXCEPT {
        if ((value.size && !value.data) || !valid_utf8(value.data, value.size)) { reject(); return; }
        blob(input(reinterpret_cast<const uint8_t*>(value.data), value.size));
    }
};

class reader {
    input storage_;
    size_t pos_;
    bool good_;
public:
    explicit reader(input bytes) UWROSV2_CPP_NOEXCEPT : storage_(bytes), pos_(0), good_(bytes.data || !bytes.size) {}
    bool done() const UWROSV2_CPP_NOEXCEPT { return good_ && pos_ == storage_.size; }
    bool word(uint64_t& value) UWROSV2_CPP_NOEXCEPT {
        if (!good_ || storage_.size - pos_ < 8) { good_ = false; return false; }
        value = detail::read_word(storage_.data + pos_);
        pos_ += 8;
        return true;
    }
    bool blob(input& bytes) UWROSV2_CPP_NOEXCEPT {
        size_t saved = pos_;
        uint64_t n = 0;
        if (!word(n) || n > storage_.size - pos_) { pos_ = saved; good_ = false; return false; }
        bytes = input(storage_.data + pos_, static_cast<size_t>(n));
        pos_ += static_cast<size_t>(n);
        return true;
    }
    bool text(text_view& out) UWROSV2_CPP_NOEXCEPT {
        size_t saved = pos_;
        input bytes;
        if (!blob(bytes) || !valid_utf8(reinterpret_cast<const char*>(bytes.data), bytes.size)) {
            pos_ = saved; good_ = false; return false;
        }
        out = text_view(reinterpret_cast<const char*>(bytes.data), bytes.size);
        return true;
    }
};
} }
