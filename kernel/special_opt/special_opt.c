// SPDX-License-Identifier: GPL-2.0-only
/*
 * Copyright (C) 2020 Oplus. All rights reserved.
 * Donor: vendor/oplus/kernel/oplus_performance/special_opt/special_opt.c
 * Adapt for stock 4.14: only the core functions stock actually has
 * (specopt_skip_balance in stock kallsyms, is_heavy_load_task called
 * from fair.c check_preempt_tick, HEAVY_LOAD_RUNTIME 1024000000
 * proven from stock disasm in safai kadam 2). The donor GKI
 * trace/hooks (CONFIG_OPLUS_FEATURE_UIFRIST_HEAVYLOAD) part is not
 * in stock 4.14 config and is not brought in. sysctl_cpu_multi_thread
 * is the stock extern (kernel/sysctl.c), default 0, so behaviour is
 * unchanged until userspace enables it, as stock.
 */
#include <linux/sched.h>
#include <linux/reciprocal_div.h>
#include "../sched/sched.h"
#include <linux/special_opt/special_opt.h>

bool specopt_skip_balance(void)
{
	return (1 == sysctl_cpu_multi_thread) ? true : false;
}

bool is_heavy_load_task(struct task_struct *p)
{
	int cpu;
	unsigned long thresh_load;
	struct reciprocal_value spc_rdiv = reciprocal_value(100);
	if (!sysctl_cpu_multi_thread || !p)
		return false;
	cpu = task_cpu(p);
	thresh_load = capacity_orig_of(cpu) * HEAVY_LOAD_SCALE;
	if (task_util(p) > reciprocal_divide(thresh_load, spc_rdiv))
		return true;
	return false;
}
