#ifndef _LINUX_TASK_CPUSTATS_H
#define _LINUX_TASK_CPUSTATS_H
#include <linux/sched.h>
#define MAX_CTP_WINDOW 64
struct task_cpustat { int pid; int tgid; unsigned long begin; unsigned long end; unsigned int freq; char comm[TASK_COMM_LEN]; };
struct kernel_task_cpustat { struct task_cpustat cpustat[MAX_CTP_WINDOW]; };
#endif
