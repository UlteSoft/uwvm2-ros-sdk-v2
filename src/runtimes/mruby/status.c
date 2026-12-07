/* Each no-EH interpreter thread unwinds to the original mruby jump frame. */
#if defined(__wasm_atomics__)
static _Thread_local void *pending;
#else
static void *pending;
#endif

void wrruby_raise(void *frame) { pending = frame; }
void *wrruby_pending(void) { return pending; }

int wrruby_consume(void *frame)
{
  if (!frame || frame != pending) return 0;
  pending = 0;
  return 1;
}
