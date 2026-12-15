/* WASIp1 host for the tagged mruby compiler, VM and core library. */
#include <mruby.h>
#include <mruby/array.h>
#include <mruby/compile.h>
#include <mruby/debug.h>
#include <mruby/error.h>
#include <mruby/hash.h>
#include <mruby/irep.h>
#include <mruby/proc.h>
#include <mruby/string.h>
#include <mruby/variable.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include "ruby_library.inc"

#ifdef WROS_ROBOT_STATE
#include "../../../platform/robot_state/projection.c"
#include "../../../platform/robot_state/session.c"
#include "../../../include/u2rosv2/platform/robot_state/ruby/guest.c"
#endif
extern void wrruby_project_read(void *, uint32_t offset, uint32_t count);

static uint32_t read_word(uint32_t *offset)
{
  uint32_t word;
  wrruby_project_read(&word, *offset, sizeof(word));
  *offset += sizeof(word);
  return word;
}

static mrb_value read_string(mrb_state *mrb, uint32_t *offset, uint32_t count)
{
  mrb_value str = mrb_str_new(mrb, NULL, count);
  wrruby_project_read(RSTRING_PTR(str), *offset, count);
  *offset += count;
  return str;
}

static mrb_value evaluate(mrb_state *mrb, mrb_value self)
{
  mrb_value name, source;
  mrb_get_args(mrb, "SS", &name, &source);
  mrb_ccontext *ctx = mrb_ccontext_new(mrb);
  mrb_ccontext_filename(mrb, ctx, mrb_str_to_cstr(mrb, name));
  ctx->capture_errors = TRUE;
  ctx->no_exec = TRUE;
  mrb_value code = mrb_load_nstring_cxt(mrb, RSTRING_PTR(source), RSTRING_LEN(source), ctx);
  mrb_ccontext_free(mrb, ctx);
  if (mrb->exc) mrb_exc_raise(mrb, mrb_obj_value(mrb->exc));
  if (!mrb_proc_p(code)) mrb_raise(mrb, E_SCRIPT_ERROR, "cannot compile project file");
  /* Each required source has independent locals and executes on top-level self.
     Yield adds a call frame, preserving the locals of the importing method. */
  return mrb_yield_with_class(mrb, code, 0, NULL, mrb_top_self(mrb), mrb->object_class);
}

static mrb_value require_feature(mrb_state *mrb, mrb_value self)
{
  mrb_value feature = mrb_get_arg1(mrb);
  return mrb_funcall(mrb, mrb_obj_value(mrb_module_get(mrb, "WrosRuby")), "load_feature", 2,
                     feature, mrb_nil_value());
}

static mrb_value require_relative_feature(mrb_state *mrb, mrb_value self)
{
  mrb_value feature = mrb_get_arg1(mrb);
  const char *name = NULL;
  for (mrb_callinfo *ci = mrb->c->ci; ci > mrb->c->cibase && !name; ) {
    --ci;
    if (ci->proc && !MRB_PROC_CFUNC_P(ci->proc) && ci->pc) {
      const mrb_irep *irep = ci->proc->body.irep;
      if (irep && ci->pc > irep->iseq)
        name = mrb_debug_get_filename(mrb, irep, (uint32_t)(ci->pc - irep->iseq - 1));
    }
  }
  if (!name) mrb_raise(mrb, mrb_class_get(mrb, "LoadError"), "cannot determine calling Ruby filename");
  return mrb_funcall(mrb, mrb_obj_value(mrb_module_get(mrb, "WrosRuby")), "load_feature", 2,
                     feature, mrb_str_new_cstr(mrb, name));
}

struct arguments { int argc; char **argv; };

static mrb_value run(mrb_state *mrb, void *data)
{
  struct arguments *command = data;
  struct RClass *loader = mrb_module_get(mrb, "WrosRuby");
  mrb_define_class_method(mrb, loader, "evaluate", evaluate, MRB_ARGS_REQ(2));
  mrb_define_private_method(mrb, mrb->kernel_module, "require", require_feature, MRB_ARGS_REQ(1));
  mrb_define_private_method(mrb, mrb->kernel_module, "require_relative", require_relative_feature, MRB_ARGS_REQ(1));
  mrb_value loader_obj = mrb_obj_value(loader), args = mrb_ary_new(mrb);
  for (int i = 1; i < command->argc; ++i)
    mrb_ary_push(mrb, args, mrb_str_new_cstr(mrb, command->argv[i]));
  mrb_define_global_const(mrb, "ARGV", args);
  uint32_t offset = 0, count = read_word(&offset);
  mrb_value sources = mrb_hash_new(mrb), loaded = mrb_hash_new(mrb), entry = mrb_nil_value();
  mrb_iv_set(mrb, loader_obj, mrb_intern_lit(mrb, "@sources"), sources);
  mrb_iv_set(mrb, loader_obj, mrb_intern_lit(mrb, "@loaded"), loaded);
  for (uint32_t i = 0; i < count; ++i) {
    int arena = mrb_gc_arena_save(mrb);
    uint32_t name_size = read_word(&offset), source_size = read_word(&offset);
    mrb_value name = read_string(mrb, &offset, name_size);
    mrb_value content = read_string(mrb, &offset, source_size);
    mrb_hash_set(mrb, sources, name, content);
    mrb_gc_arena_restore(mrb, arena);
    if (!i) {
      entry = name;
      mrb_gc_protect(mrb, entry);
    }
  }
  if (count) {
    mrb_gv_set(mrb, mrb_intern_lit(mrb, "$0"), entry);
    mrb_funcall(mrb, loader_obj, "load_feature", 2, entry, mrb_nil_value());
  } else {
    mrb_ccontext *ctx = mrb_ccontext_new(mrb);
    mrb_ccontext_filename(mrb, ctx, "-");
    mrb_gv_set(mrb, mrb_intern_lit(mrb, "$0"), mrb_str_new_lit(mrb, "-"));
    mrb_load_file_cxt(mrb, stdin, ctx);
    mrb_ccontext_free(mrb, ctx);
  }
  return mrb_nil_value();
}

int main(int argc, char **argv)
{
  mrb_state *mrb = mrb_open();
  if (!mrb) {
    fputs("mruby: failed to allocate interpreter\n", stderr);
    return EXIT_FAILURE;
  }
#ifdef WROS_ROBOT_STATE
  if (!mrb->exc) wros_guest_init(mrb);
#endif
  if (!mrb->exc) {
    struct arguments command = {argc, argv};
    mrb_bool failed = FALSE;
    mrb_value result = mrb_protect_error(mrb, run, &command, &failed);
    if (failed) mrb->exc = mrb_obj_ptr(result);
  }
  int status = mrb->exc ? EXIT_FAILURE : EXIT_SUCCESS;
  if (mrb->exc) mrb_print_error(mrb);
  mrb_close(mrb);
  return status;
}
