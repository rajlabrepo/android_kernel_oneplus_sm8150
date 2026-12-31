#include <linux/fs.h>
#include <linux/pm.h>
#include <linux/types.h>
struct qpnp_pon; struct platform_device; struct task_struct;
int oplus_mount_block(const char *a,unsigned long b){return 0;} int oplus_exec_block(void *a){return 0;}
struct task_struct; struct rq; struct ctl_table; bool is_unlocked(void){return false;} void oplus_root_check_succ(unsigned long long a,unsigned long long b,unsigned long long c,unsigned int d){} void oplus_root_reboot(void){}

/* Stock F.22 symvers exports OPPO-named aliases; tree renamed them to
 * OPLUS. Vendor modules built against stock reference the OPPO names,
 * so provide exported aliases with identical signatures. */
#include <linux/export.h>
#include <linux/notifier.h>
struct notifier_block;
unsigned int get_Oplus_Boot_Mode(void);
uint32_t get_oplus_feature(int index);
bool oplus_daily_build(void);
int oplus_display_register_client(struct notifier_block *nb);
int oplus_display_unregister_client(struct notifier_block *nb);
int get_oplus_display_power_status(void);
int get_oplus_display_scene(void);
int oplus_display_get_resolution(unsigned int *xres, unsigned int *yres);
unsigned int get_Oppo_Boot_Mode(void) { return get_Oplus_Boot_Mode(); }
EXPORT_SYMBOL(get_Oppo_Boot_Mode);
uint32_t get_oppo_feature(int index) { return get_oplus_feature(index); }
EXPORT_SYMBOL(get_oppo_feature);
bool oppo_daily_build(void) { return oplus_daily_build(); }
EXPORT_SYMBOL(oppo_daily_build);
int oppo_display_register_client(struct notifier_block *nb) { return oplus_display_register_client(nb); }
EXPORT_SYMBOL(oppo_display_register_client);
int oppo_display_unregister_client(struct notifier_block *nb) { return oplus_display_unregister_client(nb); }
EXPORT_SYMBOL(oppo_display_unregister_client);
int get_oppo_display_power_status(void) { return get_oplus_display_power_status(); }
EXPORT_SYMBOL(get_oppo_display_power_status);
int get_oppo_display_scene(void) { return get_oplus_display_scene(); }
EXPORT_SYMBOL(get_oppo_display_scene);
int oppo_display_get_resolution(unsigned int *xres, unsigned int *yres) { return oplus_display_get_resolution(xres, yres); }
EXPORT_SYMBOL(oppo_display_get_resolution);
