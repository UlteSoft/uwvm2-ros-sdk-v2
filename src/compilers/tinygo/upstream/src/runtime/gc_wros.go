//go:build tinygo.wasm && wasip1 && u2ros_mte

package runtime

import "unsafe"

//export wros_gc_tag_mask
func mtTagMask() uintptr

//export wros_gc_address_limit
func mtAddressLimit() uintptr

var wrosHeapTagMask, wrosHeapAddressLimit uintptr

// The runtime chooses the position once for this memory. Cache its exact
// mask at heap initialization, including the zero mask for disabled checks.
func mtRaw(p uintptr) uintptr {
	return p &^ wrosHeapTagMask
}

//export wros_gc_tagged
func mtTagged(p uintptr) unsafe.Pointer

//export wros_gc_claim
func mtClaim(p, n uintptr) unsafe.Pointer

//export wros_gc_retire
func mtRetire(p, n uintptr)

const wrosTaggedHeap = true
