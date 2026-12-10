Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C634606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 21:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tWlMY2Fx;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NYPqQ/dt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=U3RCKhXKJFANDcXD3q/zrv4FZrRAa5ktHX7BnfDVOW8=; b=tWlMY2FxUCAt67fUORUe+DoyGs
	4IeoHz0hPndMBJ0xDsGhKpvt9y/54yA0JdmW5EXIVTe7ghXmcu7wQG1E4jYKhIrxTl+InGZ8/qtB0
	BwLxSe9EBjRm91ump9fFFP1xPFMWwjjEJeKjm9Q24swrmRphkQlWQgnalws4mw5nm3d/OdgBg7jAj
	oNke8jkI078yCLaTtlERFG4eRUfZLUiZDKS48cGwnF/h+IcimYTD5pCtVW8az7Bt/tPuKwXI7SuYu
	qA/OrKhZmJT1Wz30NUxcOjMnpiPkrbi43Ks3AglNIenNk5d1WGLyLb4yaIdKvy78dDPI9+oIiFbu/
	MzxZ0Rxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblxX-0000000Gjpc-1ibt;
	Thu, 10 Dec 2026 21:45:51 +0000
Received: from mail-pj1-x1045.google.com ([2607:f8b0:4864:20::1045])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblxS-0000000Gjlo-06gF
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 21:45:47 +0000
Received: by mail-pj1-x1045.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so194215a91.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796939143; x=1797543943; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U3RCKhXKJFANDcXD3q/zrv4FZrRAa5ktHX7BnfDVOW8=;
        b=NYPqQ/dt1q9Y5+UIonxh/0Xw81a3XK5XyEJT1erDQYFBcqtRDGIamV2qP+DHXh3JkL
         0Z5FCrMnWGp7ISjlmJz8vz53naeRJAlfOBq5Fp10MmSrKg4yy6n4lhXhC1/bsK3EnS/O
         0A85uJ6/slt5yioPVInZiB/eY38hCGNspoONU6iA9EO0Mhp3A4xnqG51MfBfSHJSdDuv
         x/eY+0pDm0+4segkVatqFLRAkO9FlWynJZsUEanIE9bmsO1g/pgpABHiDevIwReUc/vJ
         V2lD4T2eaRs1jmEzIIJvnW6rnuC0olNluawclUD+K6dirdYwCMF4nlbiL09YaHOkXjqg
         Kjrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939143; x=1797543943;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U3RCKhXKJFANDcXD3q/zrv4FZrRAa5ktHX7BnfDVOW8=;
        b=cQDOf3P3MlZA4VOzLjbEkUe+0tP8LFjmvcaJReFm/PxZ84zrtlcOPZ44kkXQVVcUus
         FSJ2xbSsmey3mRbNURwFRqaY3h6gfOsvESA2PlX95eO7trD3psjziBJWu/k0uWzhvtoQ
         0/OOdZAXWmgssY37g3whdgWYn0XKABPgl5gbBKVsB1WKfzVyq6rAnoam/sIovk2y+hnk
         yR+4LN+6IAToDJRlN+W2s+q+dlIHBdd/yXMw90Wm3DSLRP3xl8Zt1DBq7lbHgmhy8XeX
         dqbGL4Vd4FqheLQYzDers8y2SApVfmyz/uTcCdKIJMXJSWFrWgUKPWoRNHqVsiAKHrL1
         eQQw==
X-Forwarded-Encrypted: i=1; AL+hErFvo6465nttTXpqWq0y6XoWOHFXXtssO01R4UwZHyASFm56cSeL8ol7gWKmjSOHv8tm92pyuKEl8MlnYi1GhBkp@lists.infradead.org
X-Gm-Message-State: AB4q+uERPtxp+TwvKODV1bV3Z4r9lFYhdUzAFapOlbv8Riir88U1hnol
	ITNFCOLGzRYvxENmMxghquzanttZXftVPPrPJ5YKUWrIVJ0BMV8oXbU7mpoV1Y9fWXpyk+9mFuc
	W4HFT7sgHEZfU8MOgzApvdoACkJy5XQ==
X-Received: from pfwp56.prod.google.com ([2002:a05:6a00:26f8:b0:898:802d:e5fa])
 (user=willmcvicker job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:5291:b0:3b5:348b:9322 with SMTP id 98e67ed59e1d1-3b8ba836af3mr341473a91.30.1796939143359;
 Thu, 10 Dec 2026 13:45:43 -0800 (PST)
Date: Thu, 10 Dec 2026 13:45:36 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210214539.127240-1-willmcvicker@google.com>
Subject: [PATCH v1] arm64: errata: Work around Cortex-A520 STALL_BACKEND PMU
 erratum 3006395
From: Will McVicker <willmcvicker@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
Cc: Will McVicker <willmcvicker@google.com>, kernel-team@android.com, 
	linux-arm-kernel@lists.infradead.org, linux-doc@vger.kernel.org, 
	linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_134546_155175_BEFB6CAB 
X-CRM114-Status: GOOD (  25.21  )
X-Spam-Score: -8.5 (--------)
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
X-Spam-Status: No, score=-26.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Arm Cortex-A520 cores (r0p0 and r0p1) affected by erratum 3006395
("PMU Events might be inaccurate"), the STALL_BACKEND (0x0024) PMU event,
which backs generic PERF_COUNT_HW_STALLED_CYCLES_BACKEND, can fail to
count and read as 0 unless at least one event in OP_RETIRED..STALL_SLOT
(0x003A..0x003F) is concurrently enabled in PMCNTENSET_EL0 on the same
CPU. As a result, portable userspace profiling tools requesting
stalled-cycles-backend silently observe zero counts on affected
Cortex-A520 cores.

Erratum 3006395 is a Category C erratum affecting 17 PMU events on
Cortex-A520 r0p0 and r0p1 (fixed in r0p2). This workaround only addresses
STALL_BACKEND (0x0024), which is the only affected event mapped to a
generic perf hardware event (PERF_COUNT_HW_STALLED_CYCLES_BACKEND) and
the only one with an available software workaround.

Hardware testing on affected Cortex-A520 r0p1 silicon confirms that
enabling an event in 0x003A..0x003F in PMCNTENSET_EL0 ungates
STALL_BACKEND regardless of its PMEVTYPERn EL filter bits, including when
all exception levels are excluded.

Register ARM64_ERRATUM_3006395 / ARM64_WORKAROUND_3006395 through the
arm64 cpu_errata framework (matching Cortex-A520 r0p0-r0p1) and work
around the erratum in arm_pmuv3:

 - Whenever STALL_BACKEND is active on an affected CPU without another
   reliable (non-sampling) ungating event in 0x003A..0x003F, program one
   spare general-purpose counter to STALL_SLOT_BACKEND (0x003D) with its
   overflow interrupt masked and all exception levels excluded, and tear
   it down when the PMU stops.
 - Because all exception levels are excluded, the helper counter stays at
   zero (preventing EL0 exposure under perf_user_access and avoiding VHE
   EL0 filter switching) while preserving per-domain KVM host/guest
   tracking on nVHE.
 - Skip helper teardown and setup in the PMU overflow interrupt handler
   so GICv3 pseudo-NMIs cannot re-enter and race on the per-CPU helper
   state, and do not rely on sampling ungating events (or groups
   containing them) that can be throttled while retaining their counter
   slot.
 - Reserve one spare general-purpose counter on affected CPUs when needed
   so ungrouped workloads multiplex instead of starving the workaround.
   Note that a simultaneous N-event group containing STALL_BACKEND
   without a reliable ungating event will not fit on an affected
   N-counter Cortex-A520 core while enabled.

Errata notice: https://support.arm.com/documentation/SDEN-2444153/0000/Errata-descriptions/Category-C/3006395-PMU-Events-might-be-inaccurate

Signed-off-by: Will McVicker <willmcvicker@google.com>
---
 Documentation/arch/arm64/silicon-errata.rst |   2 +
 arch/arm64/Kconfig                          |  19 ++
 arch/arm64/kernel/cpu_errata.c              |   8 +
 arch/arm64/tools/cpucaps                    |   1 +
 drivers/perf/arm_pmuv3.c                    | 287 +++++++++++++++++++-
 5 files changed, 308 insertions(+), 9 deletions(-)

diff --git a/Documentation/arch/arm64/silicon-errata.rst b/Documentation/arch/arm64/silicon-errata.rst
index bffaa46c664b..338b28e29cda 100644
--- a/Documentation/arch/arm64/silicon-errata.rst
+++ b/Documentation/arch/arm64/silicon-errata.rst
@@ -87,6 +87,8 @@ stable kernels.
 +----------------+-----------------+-----------------+-----------------------------+
 | ARM            | Cortex-A520     | #2966298        | ARM64_ERRATUM_2966298       |
 +----------------+-----------------+-----------------+-----------------------------+
+| ARM            | Cortex-A520     | #3006395        | ARM64_ERRATUM_3006395       |
++----------------+-----------------+-----------------+-----------------------------+
 | ARM            | Cortex-A53      | #826319         | ARM64_ERRATUM_826319        |
 +----------------+-----------------+-----------------+-----------------------------+
 | ARM            | Cortex-A53      | #827319         | ARM64_ERRATUM_827319        |
diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 9b08b2457a55..746ffdaa1268 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -1176,6 +1176,25 @@ config ARM64_ERRATUM_3117295
 
 	  If unsure, say Y.
 
+config ARM64_ERRATUM_3006395
+	bool "Cortex-A520: 3006395: workaround for STALL_BACKEND PMU event not counting"
+	depends on ARM_PMUV3
+	default y
+	help
+	  This option adds a workaround for ARM Cortex-A520 erratum 3006395.
+
+	  On affected Cortex-A520 cores (r0p0 and r0p1), the STALL_BACKEND (0x0024)
+	  PMU event might not count unless one of the OP_RETIRED..STALL_SLOT
+	  (0x003A..0x003F) events is concurrently enabled on the same CPU.
+
+	  Work around this problem by programming a spare general-purpose PMU
+	  counter to STALL_SLOT_BACKEND (0x003D) whenever STALL_BACKEND is
+	  active without another ungating event on an affected CPU. Note that
+	  this only addresses the STALL_BACKEND event; other PMU event
+	  inaccuracies listed under erratum 3006395 are unaffected.
+
+	  If unsure, say Y.
+
 config ARM64_ERRATUM_3194386
 	bool "Cortex-*/Neoverse-*: workaround for MSR SSBS not self-synchronizing"
 	default y
diff --git a/arch/arm64/kernel/cpu_errata.c b/arch/arm64/kernel/cpu_errata.c
index 0ded97d7cbec..b11f40262dd5 100644
--- a/arch/arm64/kernel/cpu_errata.c
+++ b/arch/arm64/kernel/cpu_errata.c
@@ -1079,6 +1079,14 @@ const struct arm64_cpu_capabilities arm64_errata[] = {
 		ERRATA_MIDR_RANGE_LIST(erratum_spec_unpriv_load_list),
 	},
 #endif
+#ifdef CONFIG_ARM64_ERRATUM_3006395
+	{
+		.desc = "ARM erratum 3006395",
+		.capability = ARM64_WORKAROUND_3006395,
+		/* Cortex-A520 r0p0 - r0p1 */
+		ERRATA_MIDR_REV_RANGE(MIDR_CORTEX_A520, 0, 0, 1),
+	},
+#endif
 #ifdef CONFIG_AMPERE_ERRATUM_AC03_CPU_38
 	{
 		.desc = "AmpereOne erratum AC03_CPU_38",
diff --git a/arch/arm64/tools/cpucaps b/arch/arm64/tools/cpucaps
index a0a0ee33fd09..45563933537f 100644
--- a/arch/arm64/tools/cpucaps
+++ b/arch/arm64/tools/cpucaps
@@ -108,6 +108,7 @@ WORKAROUND_2064142
 WORKAROUND_2077057
 WORKAROUND_2645198
 WORKAROUND_2658417
+WORKAROUND_3006395
 WORKAROUND_4193714
 WORKAROUND_4311569
 WORKAROUND_AMPERE_AC03_CPU_38
diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 03359e078301..268eaed10ad7 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -18,6 +18,7 @@
 #include <linux/acpi.h>
 #include <linux/bitfield.h>
 #include <linux/clocksource.h>
+#include <linux/cpufeature.h>
 #include <linux/of.h>
 #include <linux/perf/arm_pmu.h>
 #include <linux/perf/arm_pmuv3.h>
@@ -838,7 +839,247 @@ static void armv8pmu_disable_event(struct perf_event *event)
 	armv8pmu_disable_event_irq(event);
 }
 
-static void armv8pmu_start(struct arm_pmu *cpu_pmu)
+#ifdef CONFIG_ARM64_ERRATUM_3006395
+/*
+ * ARM Cortex-A520 erratum 3006395: STALL_BACKEND (0x0024) might not count
+ * unless at least one of OP_RETIRED..STALL_SLOT (0x003A..0x003F) is enabled
+ * concurrently in PMCNTENSET_EL0 on the same CPU. On affected hardware
+ * (Cortex-A520 r0p0-r0p1), enabling an ungating event in PMCNTENSET_EL0
+ * ungates STALL_BACKEND regardless of its PMEVTYPERn EL filter bits.
+ *
+ * Work around this by programming a spare general-purpose counter (with its
+ * overflow interrupt masked and all ELs excluded so it never increments) to
+ * STALL_SLOT_BACKEND (0x003D) while STALL_BACKEND is active without another
+ * reliable ungating event on an affected CPU.
+ */
+static DEFINE_PER_CPU(int, a520_stall_helper_idx) = -1;
+static DEFINE_PER_CPU(u32, a520_stall_ungater_mask);
+
+static bool armv8pmu_needs_a520_stall_wa(void)
+{
+	return cpus_have_final_cap(ARM64_WORKAROUND_3006395) &&
+	       this_cpu_has_cap(ARM64_WORKAROUND_3006395);
+}
+
+/*
+ * A sampling event (or any member of a group containing a sampling event) can
+ * be throttled in IRQ/NMI context via perf_event_throttle_group(), clearing
+ * PMCNTENSET_EL0 while keeping its bit in cpuc->used_mask. Don't rely on such
+ * an event to ungate STALL_BACKEND or waive spare-counter reservation.
+ *
+ * Must only be called with @event->ctx->lock held (from armpmu_add()) so
+ * @leader->sibling_list can be traversed safely.
+ */
+static bool armv8pmu_is_a520_reliable_ungater(struct perf_event *event)
+{
+	unsigned long evtype = event->hw.config_base & ARMV8_PMU_EVTYPE_EVENT;
+	struct perf_event *leader = event->group_leader;
+	struct perf_event *sibling;
+
+	if (evtype < ARMV8_PMUV3_PERFCTR_OP_RETIRED ||
+	    evtype > ARMV8_PMUV3_PERFCTR_STALL_SLOT)
+		return false;
+
+	if (is_sampling_event(event) || is_sampling_event(leader))
+		return false;
+
+	for_each_sibling_event(sibling, leader) {
+		if (is_sampling_event(sibling))
+			return false;
+	}
+
+	return true;
+}
+
+static void armv8pmu_clear_a520_stall_ungater(int idx)
+{
+	if (idx >= 0 && idx < ARMV8_PMU_MAX_GENERAL_COUNTERS &&
+	    armv8pmu_needs_a520_stall_wa())
+		*this_cpu_ptr(&a520_stall_ungater_mask) &= ~BIT(idx);
+}
+
+static void armv8pmu_reset_a520_stall_wa(void)
+{
+	*this_cpu_ptr(&a520_stall_helper_idx) = -1;
+}
+
+static void armv8pmu_stop_a520_stall_wa(void)
+{
+	int *helper_idx = this_cpu_ptr(&a520_stall_helper_idx);
+
+	if (*helper_idx >= 0) {
+		u64 mask = BIT_ULL(*helper_idx);
+
+		kvm_clr_pmu_events(mask);
+		armv8pmu_disable_counter(mask);
+		armv8pmu_disable_intens(mask);
+		armv8pmu_write_evcntr(*helper_idx, 0);
+		*helper_idx = -1;
+	}
+}
+
+static void armv8pmu_start_a520_stall_wa(struct arm_pmu *cpu_pmu)
+{
+	struct pmu_hw_events *cpuc = this_cpu_ptr(cpu_pmu->hw_events);
+	int *helper_idx = this_cpu_ptr(&a520_stall_helper_idx);
+	bool need_host = false, need_guest = false;
+	bool ungated_host = false, ungated_guest = false;
+	struct perf_event_attr attr = { .exclude_user = 1 };
+	u32 ungater_mask;
+	u64 cnten, mask;
+	int i, spare = -1;
+
+	armv8pmu_stop_a520_stall_wa();
+	if (!armv8pmu_needs_a520_stall_wa())
+		return;
+
+	ungater_mask = *this_cpu_ptr(&a520_stall_ungater_mask);
+	cnten = read_sysreg(pmcntenset_el0);
+	for_each_set_bit(i, cpu_pmu->cntr_mask, ARMV8_PMU_MAX_GENERAL_COUNTERS) {
+		struct perf_event *ev;
+		unsigned long t;
+
+		if (!test_bit(i, cpuc->used_mask)) {
+			if (spare < 0)
+				spare = i;
+			continue;
+		}
+		ev = cpuc->events[i];
+		if (!ev || (ev->hw.state & PERF_HES_STOPPED))
+			continue;
+		if (!(cnten & BIT_ULL(i)) &&
+		    !kvm_pmu_counter_deferred(&ev->attr))
+			continue;
+
+		t = ev->hw.config_base & ARMV8_PMU_EVTYPE_EVENT;
+		if (t == ARMV8_PMUV3_PERFCTR_STALL_BACKEND) {
+			if (!ev->attr.exclude_host)
+				need_host = true;
+			if (!ev->attr.exclude_guest)
+				need_guest = true;
+		} else if (ungater_mask & BIT(i)) {
+			if (!ev->attr.exclude_host)
+				ungated_host = true;
+			if (!ev->attr.exclude_guest)
+				ungated_guest = true;
+		}
+	}
+
+	if (spare < 0 ||
+	    ((!need_host || ungated_host) && (!need_guest || ungated_guest)))
+		return;
+
+	attr.exclude_host = !(need_host && !ungated_host);
+	attr.exclude_guest = !(need_guest && !ungated_guest);
+
+	mask = BIT_ULL(spare);
+	armv8pmu_disable_counter(mask);
+	armv8pmu_disable_intens(mask);
+	/*
+	 * Exclude all ELs so the helper stays at 0 (preventing EL0 counter
+	 * leaks under perf_user_access and avoiding VHE EL0 filter switching).
+	 * On VHE, attr.exclude_user = 1 leaves the counter untouched in
+	 * PMCNTENSET_EL0 across guest entry/exit; on nVHE, kvm_set_pmu_events()
+	 * still toggles PMCNTENSET_EL0 per host/guest domain as needed.
+	 */
+	armv8pmu_write_evtype(spare, ARMV8_PMUV3_PERFCTR_STALL_SLOT_BACKEND |
+				     ARMV8_PMU_EXCLUDE_EL0 |
+				     ARMV8_PMU_EXCLUDE_EL1);
+	armv8pmu_write_evcntr(spare, 0);
+	kvm_set_pmu_events(mask, &attr);
+	if (!kvm_pmu_counter_deferred(&attr))
+		armv8pmu_enable_counter(mask);
+	*helper_idx = spare;
+}
+
+static bool armv8pmu_a520_stall_has_headroom(struct pmu_hw_events *cpuc,
+					     struct arm_pmu *cpu_pmu,
+					     struct perf_event *event,
+					     int idx, bool chained)
+{
+	unsigned long evtype = event->hw.config_base & ARMV8_PMU_EVTYPE_EVENT;
+	bool need_host = false, need_guest = false;
+	bool ungated_host = false, ungated_guest = false;
+	bool reliable_ungater;
+	u32 *ungater_mask;
+	int i;
+
+	/*
+	 * Skip validate_group()'s stack-allocated fake_pmu: its events[]
+	 * array is uninitialized, validate_group() may run in preemptible
+	 * context, and task-bound groups on heterogeneous systems may
+	 * schedule on unaffected CPUs.
+	 */
+	if (cpuc != raw_cpu_ptr(cpu_pmu->hw_events) ||
+	    !armv8pmu_needs_a520_stall_wa())
+		return true;
+
+	ungater_mask = this_cpu_ptr(&a520_stall_ungater_mask);
+	reliable_ungater = armv8pmu_is_a520_reliable_ungater(event);
+
+	/* If any GP counter is still free, headroom is guaranteed. */
+	if (find_first_andnot_bit(cpu_pmu->cntr_mask, cpuc->used_mask,
+				  ARMV8_PMU_MAX_GENERAL_COUNTERS) <
+	    ARMV8_PMU_MAX_GENERAL_COUNTERS)
+		goto accept;
+
+	if (evtype == ARMV8_PMUV3_PERFCTR_STALL_BACKEND) {
+		need_host = !event->attr.exclude_host;
+		need_guest = !event->attr.exclude_guest;
+	} else if (reliable_ungater) {
+		ungated_host = !event->attr.exclude_host;
+		ungated_guest = !event->attr.exclude_guest;
+	}
+
+	for_each_set_bit(i, cpu_pmu->cntr_mask, ARMV8_PMU_MAX_GENERAL_COUNTERS) {
+		struct perf_event *ev;
+		unsigned long t;
+
+		if (i == idx || (chained && i == idx - 1))
+			continue;
+		ev = cpuc->events[i];
+		if (!ev)
+			continue;
+		t = ev->hw.config_base & ARMV8_PMU_EVTYPE_EVENT;
+		if (t == ARMV8_PMUV3_PERFCTR_STALL_BACKEND) {
+			if (!ev->attr.exclude_host)
+				need_host = true;
+			if (!ev->attr.exclude_guest)
+				need_guest = true;
+		} else if ((*ungater_mask & BIT(i)) &&
+			   !(ev->hw.state & PERF_HES_STOPPED)) {
+			if (!ev->attr.exclude_host)
+				ungated_host = true;
+			if (!ev->attr.exclude_guest)
+				ungated_guest = true;
+		}
+	}
+
+	if ((need_host && !ungated_host) || (need_guest && !ungated_guest))
+		return false;
+
+accept:
+	if (reliable_ungater)
+		*ungater_mask |= BIT(idx);
+	else
+		*ungater_mask &= ~BIT(idx);
+	return true;
+}
+#else
+static inline void armv8pmu_clear_a520_stall_ungater(int idx) { }
+static inline void armv8pmu_reset_a520_stall_wa(void) { }
+static inline void armv8pmu_stop_a520_stall_wa(void) { }
+static inline void armv8pmu_start_a520_stall_wa(struct arm_pmu *cpu_pmu) { }
+static inline bool armv8pmu_a520_stall_has_headroom(struct pmu_hw_events *cpuc,
+						    struct arm_pmu *cpu_pmu,
+						    struct perf_event *event,
+						    int idx, bool chained)
+{
+	return true;
+}
+#endif
+
+static void __armv8pmu_start(struct arm_pmu *cpu_pmu, bool update_wa)
 {
 	struct perf_event_context *ctx;
 	struct pmu_hw_events *hw_events = this_cpu_ptr(cpu_pmu->hw_events);
@@ -853,6 +1094,8 @@ static void armv8pmu_start(struct arm_pmu *cpu_pmu)
 	else
 		armv8pmu_disable_user_access();
 
+	if (update_wa)
+		armv8pmu_start_a520_stall_wa(cpu_pmu);
 	kvm_vcpu_pmu_resync_el0();
 
 	if (hw_events->branch_users)
@@ -862,7 +1105,12 @@ static void armv8pmu_start(struct arm_pmu *cpu_pmu)
 	armv8pmu_pmcr_write(armv8pmu_pmcr_read() | ARMV8_PMU_PMCR_E);
 }
 
-static void armv8pmu_stop(struct arm_pmu *cpu_pmu)
+static void armv8pmu_start(struct arm_pmu *cpu_pmu)
+{
+	__armv8pmu_start(cpu_pmu, true);
+}
+
+static void __armv8pmu_stop(struct arm_pmu *cpu_pmu, bool update_wa)
 {
 	struct pmu_hw_events *hw_events = this_cpu_ptr(cpu_pmu->hw_events);
 
@@ -871,6 +1119,13 @@ static void armv8pmu_stop(struct arm_pmu *cpu_pmu)
 
 	/* Disable all counters */
 	armv8pmu_pmcr_write(armv8pmu_pmcr_read() & ~ARMV8_PMU_PMCR_E);
+	if (update_wa)
+		armv8pmu_stop_a520_stall_wa();
+}
+
+static void armv8pmu_stop(struct arm_pmu *cpu_pmu)
+{
+	__armv8pmu_stop(cpu_pmu, true);
 }
 
 static void read_branch_records(struct pmu_hw_events *cpuc,
@@ -909,9 +1164,11 @@ static irqreturn_t armv8pmu_handle_irq(struct arm_pmu *cpu_pmu)
 
 	/*
 	 * Stop the PMU while processing the counter overflows
-	 * to prevent skews in group events.
+	 * to prevent skews in group events. Skip erratum helper
+	 * teardown/setup here because this handler may run as a
+	 * pseudo-NMI and preempt armv8pmu_{stop,start}().
 	 */
-	armv8pmu_stop(cpu_pmu);
+	__armv8pmu_stop(cpu_pmu, false);
 	for_each_set_bit(idx, cpu_pmu->cntr_mask, ARMPMU_MAX_HWEVENTS) {
 		struct perf_event *event = cpuc->events[idx];
 		struct hw_perf_event *hwc;
@@ -943,7 +1200,7 @@ static irqreturn_t armv8pmu_handle_irq(struct arm_pmu *cpu_pmu)
 		 */
 		perf_event_overflow(event, &data, regs);
 	}
-	armv8pmu_start(cpu_pmu);
+	__armv8pmu_start(cpu_pmu, false);
 
 	return IRQ_HANDLED;
 }
@@ -1019,6 +1276,8 @@ static int armv8pmu_get_event_idx(struct pmu_hw_events *cpuc,
 	struct arm_pmu *cpu_pmu = to_arm_pmu(event->pmu);
 	struct hw_perf_event *hwc = &event->hw;
 	unsigned long evtype = hwc->config_base & ARMV8_PMU_EVTYPE_EVENT;
+	bool chained;
+	int idx;
 
 	/* Always prefer to place a cycle counter into the cycle counter. */
 	if (armv8pmu_can_use_pmccntr(cpuc, event)) {
@@ -1046,10 +1305,18 @@ static int armv8pmu_get_event_idx(struct pmu_hw_events *cpuc,
 	/*
 	 * Otherwise use events counters
 	 */
-	if (armv8pmu_event_is_chained(event))
-		return	armv8pmu_get_chain_idx(cpuc, cpu_pmu);
-	else
-		return armv8pmu_get_single_idx(cpuc, cpu_pmu);
+	chained = armv8pmu_event_is_chained(event);
+	idx = chained ? armv8pmu_get_chain_idx(cpuc, cpu_pmu) :
+			armv8pmu_get_single_idx(cpuc, cpu_pmu);
+	if (idx >= 0 &&
+	    !armv8pmu_a520_stall_has_headroom(cpuc, cpu_pmu, event, idx,
+					      chained)) {
+		clear_bit(idx, cpuc->used_mask);
+		if (chained)
+			clear_bit(idx - 1, cpuc->used_mask);
+		return -EAGAIN;
+	}
+	return idx;
 }
 
 static void armv8pmu_clear_event_idx(struct pmu_hw_events *cpuc,
@@ -1058,6 +1325,7 @@ static void armv8pmu_clear_event_idx(struct pmu_hw_events *cpuc,
 	int idx = event->hw.idx;
 
 	clear_bit(idx, cpuc->used_mask);
+	armv8pmu_clear_a520_stall_ungater(idx);
 	if (armv8pmu_event_is_chained(event))
 		clear_bit(idx - 1, cpuc->used_mask);
 }
@@ -1169,6 +1437,7 @@ static void armv8pmu_reset(void *info)
 	/* The counter and interrupt enable registers are unknown at reset. */
 	armv8pmu_disable_counter(mask);
 	armv8pmu_disable_intens(mask);
+	armv8pmu_reset_a520_stall_wa();
 
 	/* Clear the counters we flip at guest entry/exit */
 	kvm_clr_pmu_events(mask);

base-commit: 17e6e84b2d0a9fe8d44fb3bf491cfea0729ebc19
-- 
2.56.1.987.g2ec0ab4260-goog


