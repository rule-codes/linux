# linux

Use this package when your code runs on Linux and needs what only Linux has, such as io_uring, epoll, futexes or `getrandom`, or the Linux variants of POSIX calls. Start from `POSIX.Kernel`, with the Linux additions, and `Linux`. The product `Linux` gives all of it, the loader and the memory statistics of linux-kernel included. The areas that add code of their own are also products, so you can depend on one: `Linux Kernel File`, `Linux Kernel IO Uring`, `Linux Kernel Process`, `Linux Kernel Thread` and `Linux Kernel Random`. For code that must also build on other systems, use kernel. For the plain POSIX layer, use posix. For the system call declarations alone, use linux-kernel.

## Laws

- `Linux.Kernel.IO.Uring.isSupported` is worked out once per process by setting up and closing a one-entry ring, so later calls give the same answer. Setting `IO_URING_DISABLED` to exactly `1` makes it false.
- `Random.fill(_:)` fills the whole buffer: it calls `getrandom` again after a short read and after an interruption. A call that returns no bytes is treated as a system error. An empty buffer returns at once.
- `` ISO.`9945`.Kernel.File.Flush.data(_:) `` syncs a file's data with `fdatasync` and retries when interrupted.
- `Linux.Process.Map(parsing:)` reads `/proc/<pid>/maps` text as proc(5) gives it. The path is everything after the blanks that follow the inode, so it keeps its spaces and a ` (deleted)` suffix. A blank path is `nil`. The first line that is not a mapping throws `.malformed(line:)`.
- `Linux.Thread.Stack.Layout` finds the thread stacks. A guard is a mapping with no permissions, or a run of guard pages that `/proc/<pid>/pagemap` marks inside a mapping (`madvise(MADV_GUARD_INSTALL)`, used by glibc 2.42 and later on Linux 6.14 and later). A candidate is the anonymous, readable and writable memory from the end of a guard to the next guard or the end of its mapping. The stacks are the candidates within four pages of the most common candidate size. The main thread's `[stack]` is not one of them.
- `Linux.Thread.Stack.Use(of:)` gives the number of stacks, their common size and the peak use. The use of a stack runs from its first non-zero byte, read through `/proc/<pid>/mem`, to the top of the stack. A page that cannot be read counts as unused. A process the caller may not read throws `.denied`, and a process that does not exist throws `.missing`.
