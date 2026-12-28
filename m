Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E7C606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 22:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q+FPV0eX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yEt/wE0NEddI6b1s+VnPxHvLIzTDraTDHPgJ3Lw2RQg=; b=Q+FPV0eX/6D533
	xac1H1CXcPTI5HcMitjVpBeW1WBoNHd2JnUN/lcJYqgnBMaIunv1WN/4Bc5Xvol5dGFZsXZVhyEzR
	BQX97C5gnY9VTBpZ9jqLsiN8e+4li/UExhU8yP7pX0Q24IPnknCPsovccExi4yNXydoI9NjbhtcUC
	rB/28Rn6I5MGWHwNnj+0hZY6sbaugGPLtuKLwZthMIZgk8sOl6rcaACuLAEmbsnTMIId1qXsYeNMr
	Du3cYQYjsO4cd57DaHYvTf5okc/J7ljD8lbrIE6QOfCb4zwzcsR1GTVMxMMhZG47C/QuJYqdcwDbv
	845uDlOikq1YOz0QmZcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJdc-000000036zv-23NE;
	Mon, 28 Dec 2026 22:56:21 +0000
Received: from mail-pl1-f169.google.com ([209.85.214.169])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJdW-000000036w0-3avf
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 22:56:17 +0000
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f47a86637fso29244185ad.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 14:56:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498574; x=1799103374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yEt/wE0NEddI6b1s+VnPxHvLIzTDraTDHPgJ3Lw2RQg=;
        b=GSuel3SIsP+vtzC6f43VFHk8GKnSNkSl1r0JG7MWsjYt5I8FQHZ/8A10Ioq4wIBOA3
         Vfdwv+YeJqX6ykECWXTkyqZyhaSsKBBynlKwINFnjGJcZp/o5JALpEhWwyC3bVejzljA
         wyczArupQe1zak+moLmYTPBVzS+OmgUDi1hmXgUaaGC4svnGTTyRw9YICPrtYkv/Zrjx
         sARTgSwMhtn8mItNNKzae4H+arKHAZuoVwdClwTiHuJXFw071nC4+goW+gx/+CBvdBel
         EfU7Ah70wadRr8YQf/qgNx7YFpe4ABz6PA8RyZY5SzughSHZFxUDD9drcdhNpnt16Ng0
         fLnw==
X-Forwarded-Encrypted: i=1; AL+hErHhuHpC7LCVSGKu0+b22JxMKKtoo5crnCXhdlICoHVYKgp13RD+ohl3mSo23T4EIH9cnxy4A+I5E8RFm5ewEKd+@lists.infradead.org
X-Gm-Message-State: AB4q+uGtczHeQr950jv6oG/SqEd/fRaIBK8UVG3utJq4P3ya9/0IJn7v
	ICwLWqoBhK0VdJkR67p33siJGqRom88esupZYTlaZkYK4F88Pt/Bgaxc
X-Gm-Gg: AZFdTZf34Xf8Bel/9k9iWTreFaDT73t9qT5lDRFQw9KWvW1q5dYeSNT9RSL9E/SdcCr
	P9qipnKsGHPpvwsEH6e8WPhYj430Jla2QPYKNHonbfMXoOZcjQRX5/tJF5Eq0lKdSNX6WxemWy4
	VJMv4+wv2HUJ8CCtJgBGq2ExEy/4HRsX46MoNe89CeOb6jOlFUbV9CoKiHIBhK/ilAHKQzNT/Sn
	13BCrxT45FP4HfHSnoLTwX8v1QmJ5sNLdEy/pV03Qm1gQsnFe8YZw0l5+tXt69sKoF9bby2jNHr
	jyXS8Qpu9R/0C784A+kJFXwe5M1kZSE4Cmklh7mj+MuEeqhL+W47RzjCZoxR5L41CSonGB6TG1U
	8keHKYdsqCisoSrcFqFKSDbnoppFeOVhUwgb3PNAbRkoMvjOaXCu2ebG41xQbSxIV2c+wHCcHwv
	w8iRiOuAS7Rcr+T1aL2+mb+IROqF8ecXSdnrZELYJ1duc78yvuC/jdLB/pyOMMEdihwmIUZc17U
	IO2CqMTdJer9qhd1EthkNDQ7Xnt2+oHvJvpGtlpLneD5g1/aLn2YyEussWy9UJsHzEduv2axPIy
	QtDMhKWb2k5GSTkd183ppiic7jKbKca0YTJ0rkDjCwRjkA7yprfJpHMV/Sei1fqU4uy/4DW1RCB
	x
X-Received: by 2002:a17:902:da8b:b0:2f7:6f9b:7526 with SMTP id d9443c01a7336-2f77236ec85mr166415755ad.36.1798498573464;
        Mon, 28 Dec 2026 14:56:13 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm178314165ad.53.2026.12.28.14.56.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:56:13 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Juergen Gross <jgross@suse.com>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org,
	kvmarm@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hongyu Xie <xiehongyu1@kylinos.cn>
Subject: [PATCH v3 5/7] perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog
Date: Tue, 29 Dec 2026 06:55:10 +0800
Message-Id: <20261228225512.92926-6-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228225512.92926-1-xiehongyu1@kylinos.cn>
References: <20261228225512.92926-1-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_145614_936683_CEE8077D 
X-CRM114-Status: GOOD (  26.40  )
X-Spam-Score: -1.6 (-)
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On arm64 platforms using CONFIG_HARDLOCKUP_DETECTOR_PERF with NMI-capable
PMU interrupts, pinned userspace or profiling CPU_CYCLES events can
occupy PMCCNTR_EL0 and exhaust hardware counters, causing hardlockup
watchdog scheduling or hotplug re-enablement to fail with -EAGAIN and
move into PERF_EVENT_STATE_ERROR.

Add a read-only (0444) module parameter reserve_cycle_for_watchdog
(enabled by default when CONFIG_HARDLOCKUP_DETECTOR_PERF=y) in
arm_pmuv3 and document arm_pmuv3.reserve_cycle_for_watchdog= in
kernel-parameters.txt. Record per-PMU NMI delivery capability in
armpmu->irq_is_nmi across supported CPUs upon PMU registration and ACPI
CPU association. When reservation is enabled on an NMI-capable PMU with
sufficient general-purpose counters (requiring at least 2 GP counters
when redirecting 64-bit cycle events to a chained even/odd counter pair
on pre-FEAT_PMUv3p5 PMUs) and the perf hardlockup watchdog uses
CPU_CYCLES (hardlockup_detector_perf_uses_cycles()), non-watchdog
CPU_CYCLES events (identified via
hardlockup_detector_perf_is_watchdog_event()) decline PMCCNTR_EL0 in
armv8pmu_can_use_pmccntr() and fall back to general-purpose
programmable counters (while rejecting 64-bit direct user-access cycle
events on pre-ARMv8.5 PMUs lacking FEAT_PMUv3p5 long event counters),
keeping PMCCNTR_EL0 available for the kernel hardlockup watchdog.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         | 11 +++
 drivers/perf/arm_pmu.c                        | 39 +++++++++--
 drivers/perf/arm_pmu_acpi.c                   |  1 +
 drivers/perf/arm_pmuv3.c                      | 69 +++++++++++++++++--
 include/linux/nmi.h                           | 19 +++++
 include/linux/perf/arm_pmu.h                  |  2 +
 include/linux/perf/arm_pmuv3.h                |  5 ++
 kernel/watchdog_perf.c                        | 62 +++++++++++++++++
 8 files changed, 196 insertions(+), 12 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index a6869aca7697..73a2abd2fc04 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -595,6 +595,17 @@ Kernel parameters
 	arm64.nowfxt    [ARM64] Unconditionally disable Wait For Event with
 			Timeout and Wait For Interrupt with Timeout support
 
+	arm_pmuv3.reserve_cycle_for_watchdog=
+			[ARM64,PERF]
+			Format: <bool>
+			Reserve the dedicated 64-bit cycle counter
+			(PMCCNTR_EL0) for the kernel perf hardlockup
+			watchdog when CONFIG_HARDLOCKUP_DETECTOR_PERF is
+			enabled so non-watchdog CPU_CYCLES events allocate
+			general-purpose programmable counters instead
+			(default: Y if CONFIG_HARDLOCKUP_DETECTOR_PERF=y,
+			otherwise N).
+
 	ataflop=	[HW,M68k]
 
 	atkbd.extra=	[HW] Enable extra LEDs and keys on IBM RapidAccess,
diff --git a/drivers/perf/arm_pmu.c b/drivers/perf/arm_pmu.c
index 115069565389..d392461fa07f 100644
--- a/drivers/perf/arm_pmu.c
+++ b/drivers/perf/arm_pmu.c
@@ -614,6 +614,35 @@ armpmu_find_irq_ops(const struct cpumask *affinity, int irq)
 	return ops;
 }
 
+static int armpmu_get_cpu_irq(struct arm_pmu *pmu, int cpu)
+{
+	struct pmu_hw_events __percpu *hw_events = pmu->hw_events;
+
+	return per_cpu(hw_events->irq, cpu);
+}
+
+void armpmu_update_irq_nmi(struct arm_pmu *pmu)
+{
+	bool has_irq = false, all_nmi = true;
+	int cpu;
+
+	for_each_cpu(cpu, &pmu->supported_cpus) {
+		const struct pmu_irq_ops *ops;
+
+		if (!armpmu_get_cpu_irq(pmu, cpu)) {
+			all_nmi = false;
+			break;
+		}
+		has_irq = true;
+		ops = per_cpu(cpu_irq_ops, cpu);
+		if (ops != &pmunmi_ops && ops != &percpu_pmunmi_ops) {
+			all_nmi = false;
+			break;
+		}
+	}
+	WRITE_ONCE(pmu->irq_is_nmi, has_irq && all_nmi);
+}
+
 void armpmu_free_irq(struct arm_pmu * __percpu *armpmu, int irq, int cpu)
 {
 	if (per_cpu(cpu_irq, cpu) == 0)
@@ -625,6 +654,8 @@ void armpmu_free_irq(struct arm_pmu * __percpu *armpmu, int irq, int cpu)
 
 	per_cpu(cpu_irq, cpu) = 0;
 	per_cpu(cpu_irq_ops, cpu) = NULL;
+	if (*per_cpu_ptr(armpmu, cpu))
+		armpmu_update_irq_nmi(*per_cpu_ptr(armpmu, cpu));
 }
 
 int armpmu_request_irq(struct arm_pmu * __percpu *pcpu_armpmu, int irq, int cpu)
@@ -697,12 +728,6 @@ int armpmu_request_irq(struct arm_pmu * __percpu *pcpu_armpmu, int irq, int cpu)
 	return err;
 }
 
-static int armpmu_get_cpu_irq(struct arm_pmu *pmu, int cpu)
-{
-	struct pmu_hw_events __percpu *hw_events = pmu->hw_events;
-	return per_cpu(hw_events->irq, cpu);
-}
-
 bool arm_pmu_irq_is_nmi(void)
 {
 	return has_nmi;
@@ -942,6 +967,8 @@ int armpmu_register(struct arm_pmu *pmu)
 	if (!pmu->set_event_filter)
 		pmu->pmu.capabilities |= PERF_PMU_CAP_NO_EXCLUDE;
 
+	armpmu_update_irq_nmi(pmu);
+
 	ret = perf_pmu_register(&pmu->pmu, pmu->name, -1);
 	if (ret)
 		goto out_destroy;
diff --git a/drivers/perf/arm_pmu_acpi.c b/drivers/perf/arm_pmu_acpi.c
index ca6bf8f86cfe..2746f8289a76 100644
--- a/drivers/perf/arm_pmu_acpi.c
+++ b/drivers/perf/arm_pmu_acpi.c
@@ -305,6 +305,7 @@ static void arm_pmu_acpi_associate_pmu_cpu(struct arm_pmu *pmu,
 	}
 
 	cpumask_set_cpu(cpu, &pmu->supported_cpus);
+	armpmu_update_irq_nmi(pmu);
 }
 
 /*
diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 6dff978deca3..e5aaaf6d7ec7 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -18,19 +18,27 @@
 #include <linux/acpi.h>
 #include <linux/bitfield.h>
 #include <linux/clocksource.h>
+#include <kunit/visibility.h>
+#include <linux/moduleparam.h>
+#include <linux/nmi.h>
 #include <linux/of.h>
 #include <linux/perf/arm_pmu.h>
 #include <linux/perf/arm_pmuv3.h>
 #include <linux/platform_device.h>
 #include <linux/sched_clock.h>
 #include <linux/smp.h>
-#include <linux/nmi.h>
 
 #include "arm_brbe.h"
 
 /* ARMv8 Cortex-A53 specific event types. */
 #define ARMV8_A53_PERFCTR_PREF_LINEFILL				0xC2
 
+static bool reserve_cycle_for_watchdog =
+	IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF);
+module_param(reserve_cycle_for_watchdog, bool, 0444);
+MODULE_PARM_DESC(reserve_cycle_for_watchdog,
+		 "Reserve PMCCNTR_EL0 for kernel hardlockup watchdog cycle event");
+
 /* ARMv8 Cavium ThunderX specific event types. */
 #define ARMV8_THUNDER_PERFCTR_L1D_CACHE_MISS_ST			0xE9
 #define ARMV8_THUNDER_PERFCTR_L1D_CACHE_PREF_ACCESS		0xEA
@@ -983,16 +991,62 @@ static int armv8pmu_get_chain_idx(struct pmu_hw_events *cpuc,
 	return -EAGAIN;
 }
 
+VISIBLE_IF_KUNIT bool
+armv8pmu_is_watchdog_cycle_event(struct perf_event *event)
+{
+	if (hardlockup_detector_perf_is_watchdog_event(event))
+		return true;
+
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(armv8pmu_is_watchdog_cycle_event);
+
+static bool armv8pmu_cycle_reserved_for_watchdog(struct arm_pmu *armpmu,
+						 struct perf_event *event,
+						 int cpu)
+{
+	unsigned int min_gp;
+
+	if (!IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF) ||
+	    !reserve_cycle_for_watchdog || !READ_ONCE(armpmu->irq_is_nmi))
+		return false;
+
+	if (armv8pmu_is_watchdog_cycle_event(event))
+		return false;
+
+	if (!hardlockup_detector_perf_uses_cycles(cpu, &armpmu->supported_cpus,
+						  ARMV8_PMU_EVTYPE_EVENT,
+						  ARMV8_PMUV3_PERFCTR_CPU_CYCLES))
+		return false;
+
+	/*
+	 * Pre-FEAT_PMUv3p5 64-bit cycle events require an even/odd chainable
+	 * pair of general-purpose counters; only reserve PMCCNTR_EL0 if the
+	 * PMU has enough GP counters to host the redirected event.
+	 */
+	min_gp = (!armv8pmu_has_long_event(armpmu) &&
+		  armv8pmu_event_is_64bit(event)) ? 2 : 1;
+
+	return bitmap_weight(armpmu->cntr_mask, ARMV8_PMU_CYCLE_IDX) >= min_gp;
+}
+
 static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
 				     struct perf_event *event)
 {
 	struct arm_pmu *cpu_pmu = to_arm_pmu(event->pmu);
 	struct hw_perf_event *hwc = &event->hw;
 	unsigned long evtype = hwc->config_base & ARMV8_PMU_EVTYPE_EVENT;
+	int cpu = event->cpu;
 
 	if (evtype != ARMV8_PMUV3_PERFCTR_CPU_CYCLES)
 		return false;
 
+	if (cpu < 0 && cpuc == raw_cpu_ptr(cpu_pmu->hw_events))
+		cpu = raw_smp_processor_id();
+
+	if (armv8pmu_cycle_reserved_for_watchdog(cpu_pmu, event, cpu))
+		return false;
+
 	/*
 	 * A CPU_CYCLES event with threshold counting cannot use PMCCNTR_EL0
 	 * since it lacks threshold support.
@@ -1024,12 +1078,13 @@ static int armv8pmu_get_event_idx(struct pmu_hw_events *cpuc,
 	if (armv8pmu_can_use_pmccntr(cpuc, event)) {
 		if (!test_and_set_bit(ARMV8_PMU_CYCLE_IDX, cpuc->used_mask))
 			return ARMV8_PMU_CYCLE_IDX;
-		else if (armv8pmu_event_is_64bit(event) &&
-			   armv8pmu_event_want_user_access(event) &&
-			   !armv8pmu_has_long_event(cpu_pmu))
-				return -EAGAIN;
 	}
 
+	if (armv8pmu_event_is_64bit(event) &&
+	    armv8pmu_event_want_user_access(event) &&
+	    !armv8pmu_has_long_event(cpu_pmu))
+		return -EAGAIN;
+
 	/*
 	 * Always prefer to place a instruction counter into the instruction counter,
 	 * but don't expose the instruction counter to userspace access as userspace
@@ -1250,7 +1305,9 @@ static int __armv8_pmuv3_map_event(struct perf_event *event,
 			return -EINVAL;
 		if (armv8pmu_event_is_64bit(event) &&
 		    (hw_event_id != ARMV8_PMUV3_PERFCTR_CPU_CYCLES ||
-		     armpmu->avoid_pmccntr) &&
+		     armpmu->avoid_pmccntr ||
+		     armv8pmu_cycle_reserved_for_watchdog(armpmu, event,
+							  event->cpu)) &&
 		    !armv8pmu_has_long_event(armpmu))
 			return -EOPNOTSUPP;
 
diff --git a/include/linux/nmi.h b/include/linux/nmi.h
index 805449f1fa79..27c40e7f8bff 100644
--- a/include/linux/nmi.h
+++ b/include/linux/nmi.h
@@ -106,15 +106,34 @@ bool watchdog_touch_budget_allow(bool hrint_advanced, unsigned int *consec,
 #endif
 
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_PERF)
+struct cpumask;
+struct perf_event;
 extern void hardlockup_detector_perf_stop(void);
 extern void hardlockup_detector_perf_restart(void);
 extern void hardlockup_config_perf_event(const char *str);
 extern void hardlockup_detector_perf_adjust_period(u64 period);
+bool hardlockup_detector_perf_is_watchdog_event(const struct perf_event *event);
+bool hardlockup_detector_perf_uses_cycles(int cpu,
+					  const struct cpumask *pmu_cpus,
+					  u64 raw_mask, u64 raw_cycles);
 #else
+struct cpumask;
+struct perf_event;
 static inline void hardlockup_detector_perf_stop(void) { }
 static inline void hardlockup_detector_perf_restart(void) { }
 static inline void hardlockup_config_perf_event(const char *str) { }
 static inline void hardlockup_detector_perf_adjust_period(u64 period) { }
+static inline bool hardlockup_detector_perf_is_watchdog_event(const struct perf_event *event)
+{
+	return false;
+}
+
+static inline bool
+hardlockup_detector_perf_uses_cycles(int cpu, const struct cpumask *pmu_cpus,
+				     u64 raw_mask, u64 raw_cycles)
+{
+	return false;
+}
 #endif
 
 void watchdog_hardlockup_stop(void);
diff --git a/include/linux/perf/arm_pmu.h b/include/linux/perf/arm_pmu.h
index 02d2c7f45b52..d27cf3d01c74 100644
--- a/include/linux/perf/arm_pmu.h
+++ b/include/linux/perf/arm_pmu.h
@@ -110,6 +110,7 @@ struct arm_pmu {
 	int		(*map_pmuv3_event)(unsigned int eventsel);
 	DECLARE_BITMAP(cntr_mask, ARMPMU_MAX_HWEVENTS);
 	bool		secure_access; /* 32-bit ARM only */
+	bool		irq_is_nmi;
 	struct platform_device	*plat_device;
 	struct pmu_hw_events	__percpu *hw_events;
 	struct hlist_node	node;
@@ -191,6 +192,7 @@ void armpmu_free(struct arm_pmu *pmu);
 int armpmu_register(struct arm_pmu *pmu);
 int armpmu_request_irq(struct arm_pmu * __percpu *armpmu, int irq, int cpu);
 void armpmu_free_irq(struct arm_pmu * __percpu *armpmu, int irq, int cpu);
+void armpmu_update_irq_nmi(struct arm_pmu *pmu);
 
 #define ARMV8_PMU_PDEV_NAME "armv8-pmu"
 
diff --git a/include/linux/perf/arm_pmuv3.h b/include/linux/perf/arm_pmuv3.h
index d698efba28a2..500d256474cd 100644
--- a/include/linux/perf/arm_pmuv3.h
+++ b/include/linux/perf/arm_pmuv3.h
@@ -315,4 +315,9 @@
 
 #include <asm/arm_pmuv3.h>
 
+#if IS_ENABLED(CONFIG_KUNIT)
+struct perf_event;
+bool armv8pmu_is_watchdog_cycle_event(struct perf_event *event);
+#endif
+
 #endif
diff --git a/kernel/watchdog_perf.c b/kernel/watchdog_perf.c
index a4f677c16b20..443127850fec 100644
--- a/kernel/watchdog_perf.c
+++ b/kernel/watchdog_perf.c
@@ -12,6 +12,7 @@
 
 #define pr_fmt(fmt) "NMI watchdog: " fmt
 
+#include <linux/cpumask.h>
 #include <linux/panic.h>
 #include <linux/nmi.h>
 #include <linux/atomic.h>
@@ -118,6 +119,65 @@ static void watchdog_overflow_callback(struct perf_event *event,
 	watchdog_hardlockup_check(smp_processor_id(), regs);
 }
 
+bool hardlockup_detector_perf_is_watchdog_event(const struct perf_event *event)
+{
+	return event && event->overflow_handler == watchdog_overflow_callback;
+}
+EXPORT_SYMBOL_GPL(hardlockup_detector_perf_is_watchdog_event);
+
+static bool wd_attr_using_fallback __read_mostly;
+
+bool hardlockup_detector_perf_uses_cycles(int cpu,
+					  const struct cpumask *pmu_cpus,
+					  u64 raw_mask, u64 raw_cycles)
+{
+	const struct perf_event_attr *attr = READ_ONCE(wd_attr_using_fallback) ?
+					     &fallback_wd_hw_attr : &wd_hw_attr;
+	bool is_cycles;
+
+	if (attr->type == PERF_TYPE_HARDWARE &&
+	    attr->config == PERF_COUNT_HW_CPU_CYCLES)
+		is_cycles = true;
+	else if (raw_mask && attr->type == PERF_TYPE_RAW &&
+		 (attr->config & raw_mask) == raw_cycles)
+		is_cycles = true;
+	else
+		is_cycles = false;
+
+	if (!is_cycles || cpu >= nr_cpu_ids)
+		return false;
+
+	if (cpu >= 0) {
+		if (READ_ONCE(per_cpu(watchdog_ev, cpu)))
+			return true;
+		return (READ_ONCE(watchdog_enabled) &
+			WATCHDOG_HARDLOCKUP_ENABLED) &&
+		       READ_ONCE(watchdog_thresh) > 0 &&
+		       cpumask_test_cpu(cpu, &watchdog_cpumask);
+	}
+
+	if (pmu_cpus) {
+		unsigned int c;
+
+		for_each_cpu(c, pmu_cpus) {
+			if (READ_ONCE(per_cpu(watchdog_ev, c)))
+				return true;
+		}
+		return (READ_ONCE(watchdog_enabled) &
+			WATCHDOG_HARDLOCKUP_ENABLED) &&
+		       READ_ONCE(watchdog_thresh) > 0 &&
+		       cpumask_intersects(pmu_cpus, &watchdog_cpumask);
+	}
+
+	if (atomic_read(&watchdog_cpus) > 0)
+		return true;
+
+	return (READ_ONCE(watchdog_enabled) & WATCHDOG_HARDLOCKUP_ENABLED) &&
+	       READ_ONCE(watchdog_thresh) > 0 &&
+	       !cpumask_empty(&watchdog_cpumask);
+}
+EXPORT_SYMBOL_GPL(hardlockup_detector_perf_uses_cycles);
+
 static struct perf_event *hardlockup_detector_event_create(unsigned int cpu)
 {
 	struct perf_event_attr *wd_attr;
@@ -134,6 +194,8 @@ static struct perf_event *hardlockup_detector_event_create(unsigned int cpu)
 		wd_attr->sample_period = hw_nmi_get_sample_period(watchdog_thresh);
 		evt = perf_event_create_kernel_counter(wd_attr, cpu, NULL,
 						       watchdog_overflow_callback, NULL);
+		if (!IS_ERR(evt))
+			WRITE_ONCE(wd_attr_using_fallback, true);
 	}
 
 	return evt;
-- 
2.32.0


