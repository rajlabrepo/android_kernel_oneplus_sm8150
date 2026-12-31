// SPDX-License-Identifier: GPL-2.0-only
/*
 * Copyright (C) 2020 Oplus. All rights reserved.
 * Donor: vendor/oplus/kernel/oplus_performance/oplus_healthinfo/ion/oplus_ion.c
 * Adapt: donor included ion.h by relative path; only atomic/bool types
 * are used here, so include those headers directly (4.14 tree layout).
 */
#include <linux/atomic.h>
#include <linux/types.h>

atomic_long_t ion_total_size;
bool ion_cnt_enable = true;

unsigned long ion_total(void)
{
	if (!ion_cnt_enable)
		return 0;
	return (unsigned long)atomic_long_read(&ion_total_size);
}
