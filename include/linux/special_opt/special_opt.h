/* SPDX-License-Identifier: GPL-2.0-only */
/*
 * Copyright (C) 2020 Oplus. All rights reserved.
 * Donor: vendor/oplus/kernel/oplus_performance/special_opt/special_opt.h
 * Adapt: #ifndef guard on HEAVY_LOAD_RUNTIME (compat header defines
 * the same proven value 1024000000 first via force-include).
 */
#ifndef _SPECIAL_OPT_H
#define _SPECIAL_OPT_H
#ifndef HEAVY_LOAD_RUNTIME
#define HEAVY_LOAD_RUNTIME (1024000000)
#endif
#define HEAVY_LOAD_SCALE (80)
extern bool is_heavy_load_task(struct task_struct *p);
extern bool specopt_skip_balance(void);
#endif /* _SPECIAL_OPT_H */
