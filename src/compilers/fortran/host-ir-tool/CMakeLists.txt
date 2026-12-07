set(LLVM_LINK_COMPONENTS BitWriter Core IRReader)

add_llvm_tool(wros-flang-mte ../mark_mte.cpp)
