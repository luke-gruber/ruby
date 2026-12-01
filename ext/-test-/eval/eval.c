#include "ruby/ruby.h"

static VALUE
eval_string(VALUE self, VALUE str)
{
    return rb_eval_string(StringValueCStr(str));
}

static VALUE
iseq_load_from_binary(VALUE self, VALUE str, VALUE fname, VALUE path)
{
    return rb_iseq_load_from_binary(RSTRING_PTR(str), RSTRING_LEN(str), fname, path);
}

void
Init_eval(void)
{
#ifdef HAVE_RB_EXT_RACTOR_SAFE
    rb_ext_ractor_safe(true);
#endif
    rb_define_global_function("rb_eval_string", eval_string, 1);
    rb_define_global_function("rb_iseq_load_from_binary", iseq_load_from_binary, 3);
}
