Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D909606A6AE
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sfO8aM0a;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=qILizAgd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QhQLCxa3vJPc14rUdiHEfb8YzVj58VmmFRStCqChPU8=; b=sfO8aM0a7gSnvc
	L1nITeO46Fbicb29xqgguLeT0RgGBJzU6GV5FV7GGbwONa1nFA+6EBvXaDFBXKPpo8HoUQ/+zNpA1
	dGOuBqOcZv5e4xTMVrjur4Y4DWJsqn3PRXLc66O2yIsfBLF2YqyK10Msv8dNhBAbu30ILmAkEV3Ea
	J/V+yj84W5jeRxFfFN4p/BeteIRSck7IiJxbdxxTq+mnarJyaCpJKUIg+5InPawB30OWzfWyYxQxr
	5cdOLe7zNOShaDrI/kk8YQBJuRpyXSIILAI3gWHqIU7WtYcAiVCylpVDmWoT/aX0cmvcmPKzf9cFs
	ttsFfZ5zE5TVdEWh8v8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd44m-00000007Ja7-08Nc;
	Mon, 14 Dec 2026 11:18:40 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd44X-00000007JSt-4823
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:18:28 +0000
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id 3A36F20B716F;
	Mon, 14 Dec 2026 03:18:19 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 3A36F20B716F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797247099;
	bh=QhQLCxa3vJPc14rUdiHEfb8YzVj58VmmFRStCqChPU8=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=qILizAgd5OsyvogcPsuvKRheDYmpcbzfxD2Do0weZJ+iDonUriZgAtbePKQd9criS
	 naTWMVGdk3ch/kbcHGJQkd/YeR86sz1p/3L3ItXVXOc8+ZlCgl9dmYduCLB8fDSlOq
	 LSOWdPw4FfBmkgw+2OIiPqdq30F1jzsO9P71om7c=
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
To: ptsm@linux.microsoft.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	akpm@linux-foundation.org,
	dianders@chromium.org,
	mrungta@google.com,
	pmladek@suse.com,
	ruanjinjie@huawei.com,
	kas@kernel.org,
	vladimir.murzin@arm.com,
	fuad.tabba@linux.dev,
	zhangpengjie2@huawei.com,
	sean@starlabs.systems,
	tzungbi@kernel.org,
	tzimmermann@suse.de,
	wenst@chromium.org,
	jonathan.cameron@oss.qualcomm.com,
	suzuki.poulose@arm.com,
	aneesh.kumar@kernel.org,
	steven.price@arm.com,
	edcr1790@gmail.com,
	feng.tang@linux.alibaba.com,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	ssengar@linux.microsoft.com,
	asdesai@microsoft.com,
	tgopinath@linux.microsoft.com
Subject: [RFC PATCH 3/3] firmware: report EL3 residency after an arm64 backtrace timeout
Date: Mon, 14 Dec 2026 03:18:17 -0800
Message-ID: <20261214111817.1971632-4-ptsm@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261214111817.1971632-1-ptsm@linux.microsoft.com>
References: <20261214111817.1971632-1-ptsm@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_031826_073540_EC267599 
X-CRM114-Status: GOOD (  24.80  )
X-Spam-Score: -4.4 (----)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>

A backtrace timeout alone does not tell whether the target CPU was
executing firmware. Query the optional EL3 statistics service from the
requesting CPU to report the target CPU’s residency at query time.
If the target is in EL3, report the duration of its current visit and
its saved PC and PSTATE provide context for investigating the timeout.

Report an ongoing visit separately: its duration is not yet included
in the total for completed visits.

Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
---
 .../admin-guide/lockup-watchdogs.rst          |  29 +++
 MAINTAINERS                                   |   6 +
 drivers/firmware/Kconfig                      |  12 ++
 drivers/firmware/Makefile                     |   1 +
 drivers/firmware/el3_stall_check.c            | 180 ++++++++++++++++++
 5 files changed, 228 insertions(+)
 create mode 100644 drivers/firmware/el3_stall_check.c

diff --git a/Documentation/admin-guide/lockup-watchdogs.rst b/Documentation/admin-guide/lockup-watchdogs.rst
index 8f245f4a95b7..a6a26b7028c4 100644
--- a/Documentation/admin-guide/lockup-watchdogs.rst
+++ b/Documentation/admin-guide/lockup-watchdogs.rst
@@ -177,3 +177,32 @@ In either case, the set of cores excluded from running the watchdog
 may be adjusted via the kernel.watchdog_cpumask sysctl.  For
 nohz_full cores, this may be useful for debugging a case where the
 kernel seems to be hanging on the nohz_full cores.
+
+Arm64 EL3 firmware diagnosis
+============================
+
+A CPU that remains in EL3 cannot answer a kernel backtrace request, even
+one delivered through SDEI. A timeout alone does not establish that the
+CPU was in EL3.
+
+With ``CONFIG_EL3_STALL_CHECK``, the NMI backtrace framework queries
+EL3 residency for CPUs still pending after its 10-second wait. The
+query runs on the requesting CPU without interrupting the target. TF-A
+must be built with ``ENABLE_EL3_STATS=1``.
+
+The report describes the target at query time:
+
+- In EL3 firmware: how long the current EL3 visit has lasted and the saved
+  lower-EL PC and PSTATE (``ELR_EL3`` and ``SPSR_EL3``).
+- Not in EL3 firmware.
+- Target MPIDR rejected: firmware cannot distinguish an invalid MPIDR from
+  a CPU that is not powered on in its return code.
+
+The count and total time for completed EL3 visits exclude any visit still
+in progress. That visit is reported separately with its entry number and
+elapsed time so far. If firmware does not support the service, nothing is
+reported.
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..2d5ec3382dda 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9829,6 +9829,12 @@ L:	linux-fbdev@vger.kernel.org
 S:	Maintained
 F:	drivers/video/fbdev/efifb.c
 
+EL3 STALL CHECK DRIVER (TF-A)
+M:	Prasanna Kumar T S M <ptsm@linux.microsoft.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	drivers/firmware/el3_stall_check.c
+
 ELM327 CAN NETWORK DRIVER
 M:	Max Staudt <max@enpas.org>
 L:	linux-can@vger.kernel.org
diff --git a/drivers/firmware/Kconfig b/drivers/firmware/Kconfig
index 43e2e2a64594..04a59179e2a4 100644
--- a/drivers/firmware/Kconfig
+++ b/drivers/firmware/Kconfig
@@ -60,6 +60,18 @@ config ARM_SDEI_NMI
 
 	  If unsure, say N.
 
+config EL3_STALL_CHECK
+	bool "TF-A EL3 firmware stall diagnosis"
+	depends on ARM64 && HAVE_ARM_SMCCC_DISCOVERY
+	select NMI_BACKTRACE_STALL_CHECK
+	help
+	  When a CPU fails to answer a backtrace request, e.g. from the
+	  hardlockup detector, query the optional Trusted Firmware-A EL3
+	  statistics service to report whether the CPU is in EL3 at
+	  query time and, if so, for how long.
+
+	  If unsure, say N.
+
 config EDD
 	tristate "BIOS Enhanced Disk Drive calls determine boot disk"
 	depends on X86
diff --git a/drivers/firmware/Makefile b/drivers/firmware/Makefile
index 50b338313152..e41d3b110d8d 100644
--- a/drivers/firmware/Makefile
+++ b/drivers/firmware/Makefile
@@ -8,6 +8,7 @@ obj-$(CONFIG_ARM_SDEI_NMI)	+= arm_sdei_nmi.o
 obj-$(CONFIG_DMI)		+= dmi_scan.o
 obj-$(CONFIG_DMI_SYSFS)		+= dmi-sysfs.o
 obj-$(CONFIG_EDD)		+= edd.o
+obj-$(CONFIG_EL3_STALL_CHECK)	+= el3_stall_check.o
 obj-$(CONFIG_DMIID)		+= dmi-id.o
 obj-$(CONFIG_INTEL_STRATIX10_SERVICE) += stratix10-svc.o
 obj-$(CONFIG_INTEL_STRATIX10_RSU)     += stratix10-rsu.o
diff --git a/drivers/firmware/el3_stall_check.c b/drivers/firmware/el3_stall_check.c
new file mode 100644
index 000000000000..a49ab7fb8e79
--- /dev/null
+++ b/drivers/firmware/el3_stall_check.c
@@ -0,0 +1,180 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * TF-A EL3 residency statistics, queried via SMCCC.
+ *
+ * The query executes on the calling CPU and reads the target CPU's EL3
+ * bookkeeping without interrupting the target. It reports residency at
+ * query time, not necessarily when the backtrace was requested.
+ */
+
+#define pr_fmt(fmt) "el3-stall: " fmt
+
+#include <linux/arm-smccc.h>
+#include <linux/cpumask.h>
+#include <linux/errno.h>
+#include <linux/init.h>
+#include <linux/kernel.h>
+#include <linux/math64.h>
+#include <linux/nmi.h>
+#include <linux/printk.h>
+#include <linux/types.h>
+#include <linux/uuid.h>
+
+#include <asm/arch_timer.h>
+#include <asm/irq.h>
+#include <asm/smp_plat.h>
+
+#include <clocksource/arm_arch_timer.h>
+
+#define VEN_EL3_SVC_UID			0x8700ff01
+#define TFA_EL3_STATS_GET_64		0xc7000050
+#define TFA_EL3_STATS_GET_VERSION_64	0xc7000051
+#define TFA_EL3_STATS_VERSION		1
+#define TFA_SMC_DENIED			(-3)
+#define TFA_SMC_INVALID_PARAM		(-4)
+
+static const uuid_t tfa_el3_uuid __initconst =
+	UUID_INIT(0xb6011dca, 0x57c4, 0x407e, 0x83, 0xf0,
+		  0xa7, 0xed, 0xda, 0xf0, 0xdf, 0x6c);
+
+struct el3_stats {
+	u64 entry_count;
+	u64 last_entry_ts; /* CNTPCT at the last EL3 entry */
+	u64 total_el3_time;
+	bool in_el3;
+	u64 elr_el3;
+	u64 spsr_el3;
+};
+
+static int el3_query(unsigned int cpu, struct el3_stats *stats)
+{
+	struct arm_smccc_1_2_regs args = {
+		.a0 = TFA_EL3_STATS_GET_64,
+		.a1 = cpu_logical_map(cpu),
+	};
+	struct arm_smccc_1_2_regs res;
+
+	/* Results are returned in X1-X6, beyond what arm_smccc_res holds. */
+	arm_smccc_1_2_smc(&args, &res);
+
+	switch ((long)res.a0) {
+	case SMCCC_RET_SUCCESS:
+		break;
+	case SMCCC_RET_NOT_SUPPORTED:
+		return -EOPNOTSUPP;
+	case TFA_SMC_DENIED:
+		return -EACCES;
+	case TFA_SMC_INVALID_PARAM:
+		return -EINVAL;
+	default:
+		return -EIO;
+	}
+
+	if (res.a4 > 1 || (res.a4 && !res.a1))
+		return -EIO;
+
+	*stats = (struct el3_stats) {
+		.entry_count = res.a1,
+		.last_entry_ts = res.a2,
+		.total_el3_time = res.a3,
+		.in_el3 = res.a4,
+		.elr_el3 = res.a5,
+		.spsr_el3 = res.a6,
+	};
+
+	return 0;
+}
+
+static u64 el3_ticks_to_ms(u64 ticks)
+{
+	u32 rate = arch_timer_get_rate();
+
+	return rate ? mul_u64_u32_div(ticks, MSEC_PER_SEC, rate) : 0;
+}
+
+static void el3_report_residency(unsigned int cpu, const struct el3_stats *s)
+{
+	u64 now = __arch_counter_get_cntpct_stable();
+	u64 ms = now > s->last_entry_ts ?
+		 el3_ticks_to_ms(now - s->last_entry_ts) : 0;
+
+	pr_alert("CPU%u: still in EL3 firmware at query time, visit #%llu: %llu ms so far (ELR_EL3 0x%llx, SPSR_EL3 0x%llx)\n",
+		 cpu, s->entry_count, ms, s->elr_el3, s->spsr_el3);
+}
+
+static void el3_report_completed(unsigned int cpu, const struct el3_stats *s)
+{
+	u64 visits = s->entry_count - s->in_el3;
+	u64 ms = el3_ticks_to_ms(s->total_el3_time);
+	bool sub_ms = s->total_el3_time && !ms;
+
+	if (!visits) {
+		pr_alert("CPU%u: no completed EL3 visits\n", cpu);
+		return;
+	}
+
+	pr_alert("CPU%u: %llu completed EL3 visit%s: %s%llu ms total\n",
+		 cpu, visits, visits == 1 ? "" : "s",
+		 sub_ms ? "<" : "", sub_ms ? 1ULL : ms);
+}
+
+/* A CPU can enter or leave EL3 between the timeout and the query. */
+static void el3_stall_check(const struct cpumask *btp)
+{
+	struct el3_stats s;
+	unsigned int cpu;
+	int err;
+
+	for_each_cpu(cpu, btp) {
+		err = el3_query(cpu, &s);
+		switch (err) {
+		case 0:
+			break;
+		case -EOPNOTSUPP:
+			return;
+		case -EINVAL:
+			pr_alert("CPU%u: firmware rejected target MPIDR (invalid or CPU not powered on)\n",
+				 cpu);
+			continue;
+		default:
+			pr_alert("CPU%u: EL3 stats query failed: %d\n", cpu, err);
+			continue;
+		}
+
+		if (s.in_el3)
+			el3_report_residency(cpu, &s);
+		else
+			pr_alert("CPU%u: not in EL3 firmware at query time\n", cpu);
+		el3_report_completed(cpu, &s);
+	}
+}
+
+static int __init el3_stall_check_init(void)
+{
+	struct arm_smccc_res res;
+	uuid_t uuid;
+	int err;
+
+	if (arm_smccc_1_1_get_conduit() != SMCCC_CONDUIT_SMC ||
+	    arm_smccc_get_version() < ARM_SMCCC_VERSION_1_2)
+		return 0;
+
+	arm_smccc_1_1_smc(VEN_EL3_SVC_UID, &res);
+	uuid = smccc_res_to_uuid(res.a0, res.a1, res.a2, res.a3);
+	if (!uuid_equal(&uuid, &tfa_el3_uuid))
+		return 0;
+
+	arm_smccc_1_1_smc(TFA_EL3_STATS_GET_VERSION_64, &res);
+	if (res.a0 != SMCCC_RET_SUCCESS || res.a1 != TFA_EL3_STATS_VERSION)
+		return 0;
+
+	err = arm64_register_nmi_stall_check(el3_stall_check);
+	if (err) {
+		pr_warn("failed to register stall check: %d\n", err);
+		return err;
+	}
+
+	pr_info("TF-A EL3 residency statistics available\n");
+	return 0;
+}
+device_initcall(el3_stall_check_init);
-- 
2.49.0


