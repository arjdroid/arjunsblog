// The post manifest.
//
// Typst has no way to list a directory, so every post is registered here.
// To add a post: create the file in posts/, then add an import and the module
// name to the list below. Order does not matter — `all` is sorted newest first.

#import "/src/util.typ": by-date-desc

//#import "posts/2026-12-01-graphics-fun.typ" as graphics-fun
//#import "posts/2026-11-24-silicon-swill.typ" as silicon-swill
#import "posts/logic-lean.typ" as logic-lean
#import "posts/typst-sitegen.typ" as typst-sitegen
#import "posts/data-portability.typ" as data-portability
#import "posts/satan-apple.typ" as satan-apple
#import "posts/greedy-tragedy.typ" as greedy-tragedy
#import "posts/linux-desktop.typ" as linux-desktop

// List the modules themselves; `.post` is unwrapped here so it cannot be
// forgotten at a call site.
#let all = by-date-desc((
  //graphics-fun,
  //silicon-swill,
  logic-lean,
  typst-sitegen,
  data-portability,
  satan-apple,
  greedy-tragedy,
  linux-desktop,
).map(m => m.post))
