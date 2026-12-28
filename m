Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A6F606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 05:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4WuhrZOT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wAw7EHQTxY2mrG0RNZuTpfgk5jlaIfQ4+bT+enKZW5o=; b=4WuhrZOTknTQAl
	0s8oKFmddxpapvylmBCU46RQcdjprbR6bwVZz5S54J8qUHvHBueVxxm5nvgiP2J9VyscY5FO7HKC+
	K96hgIvln8CpEDvfDG7iL2YDqDxrcnqbqP9KjQEcnqDI2/jAMSarxH2GvPbDovSf+imPVFVG67r8B
	9wGgJGyHbncDzUSUHp/k888p67JUc0ERfur1zeFmqzh0j/xAYwatPk0QQO/yFaktaZmGgdbgpIJq8
	9jrLtqh49FprsB4v3FdBsVOHbYDGLNwNK76steK3gGuklg7tHL0rmCIU0VeX8MSxV0/aa8X65E4Uh
	WM0lWdHIVBEkJZC3NRQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3jv-00000001ey8-2pN3;
	Mon, 28 Dec 2026 05:57:47 +0000
Received: from mail-pj1-f49.google.com ([209.85.216.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3jq-00000001eun-25oL
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 05:57:43 +0000
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bbfd658606so2643278a91.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 21:57:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437462; x=1799042262;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wAw7EHQTxY2mrG0RNZuTpfgk5jlaIfQ4+bT+enKZW5o=;
        b=vwWhTroElUM0zTxl7s2r38cYbCAiINyCZeVMDTUB/UBI1DzwPxgzTTCtAWpv0OTdpJ
         Z2kK8Yj9HlLi3DeAR72RTfynjlyakKXtALDRLOb7tvrh5DR8V6RcDk6NuFrdITDTDu/9
         ccfBeWmbstrM0Z4fyyk0RTYgDfSKXQ4TdDkX7gH050OYldadibmudAV59oxQi2qKNcIx
         r1LiYL60Hw4R6jQz7LXY5VF+eNkFh9qBTMv9ZA6b6XvEk8hkQuG24SQuw6jsEEbkM9Oe
         q65Toen6khU7s5cdaWrybKNpDGFI51UE+DYbCwtDkjA4nGK+CuwVcYkyMsvYzoa89LFE
         9jkg==
X-Forwarded-Encrypted: i=1; AL+hErEZ/ATJjvOTxK/WuX4CY7Mp98rL1tfCeJlAelXsfjuW9WvjnUnxy3xQzMID7Per3BUPnjGEGGUxTSIUmfzZvY6J@lists.infradead.org
X-Gm-Message-State: AB4q+uH88wn3boayV3xyukikAtTT/Ly8HZavEJJi0HLBYyyIhhcg1+h/
	jR4lr6BjEu/VJ0Q8BI/ePUb7Sn40C6Lonfig1yRq6BlDEqcUNZ45+Wb2
X-Gm-Gg: AZFdTZc6ttyUqUQOzwSv4s3XleTEtvNo2zSRjm8W9wobUxlizIMVA7cvP9HnoIBbevc
	iuLL6mxLYSOVjkkdvlJmGIf3jhKCG1ZJScRlprxoY2x0rsGae591RcspzSeYmtKetUOveo4MjaI
	v2F2YqLX9mzuhcUV1Vt7qhCQx0/KKlrWnkHXyeYAm0P49h/gAL4qxUYBk6eRpNhpr/uYM+wPm8f
	6B62GHkmRQ5wTVBge6L1TdvPIVjWZ4O3marWP49gOMVIW3O/5wojxd8ZJ9KgUZsOnvt7vO7dNuV
	3k2B/QieK906tnHJR0ztGxdRgrXGLxTTDis/oHggCVj8sqqeLSyOsioxbHMATKaPlyE8zz7enQD
	+AP3Ug1amUZLlSFNOtYC6yNtvDD3dnrgyV0Ziae+1fOCZSTdp7my315VLRDG7nRkKPyVxZK12im
	c1cBCA8f2egd4aVrWiayOxmv59oN8CI8Jmc7xAFWrbT9OrjDwlrByPqIRHg/1Mp858yilq4h6Dl
	wqEvs/09HrP83N1CWUb79zIBfLtYnz7nC26vsmswHtOdGz8kkcxrqVijQBpZ6Qq1AtAJ75aj2G0
	u9l12tnY1V0L+OzhrxYAgLA4kxHMxXiXi3xC4RPLJcv38MrD3IakJqTXS6dweIOWa/L57o+B2lt
	0
X-Received: by 2002:a17:90b:570e:b0:3bb:9909:b837 with SMTP id 98e67ed59e1d1-3bbbb7c6c97mr14544359a91.40.1798437461273;
        Sun, 27 Dec 2026 21:57:41 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm22276555a91.2.2026.12.27.21.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:57:40 -0800 (PST)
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
Subject: [PATCH 5/7] perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog
Date: Mon, 28 Dec 2026 13:56:44 +0800
Message-Id: <20261228055646.13626-6-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_215742_553976_47565D8D 
X-CRM114-Status: GOOD (  18.81  )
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

On arm64 platforms using CONFIG_HARDLOCKUP_DETECTOR_PERF, pinned
userspace or profiling CPU_CYCLES events can occupy PMCCNTR_EL0 and
exhaust hardware counters, causing hardlockup watchdog registration or
hotplug re-enablement to fail with -ENOSPC (Scenario S5).

Add a module parameter reserve_cycle_for_watchdog (enabled by default
when CONFIG_HARDLOCKUP_DETECTOR_PERF=y) in arm_pmuv3 and document
arm_pmuv3.reserve_cycle_for_watchdog= in kernel-parameters.txt. When
enabled, non-watchdog CPU_CYCLES events decline PMCCNTR_EL0 in
armv8pmu_can_use_pmccntr() and fall back to general-purpose programmable
counters (while rejecting 64-bit direct user-access cycle events on
pre-ARMv8.5 PMUs lacking FEAT_PMUv3p5 long event counters rather than
misplacing them onto a single 32-bit PMEVCNTR<n>_EL0 counter), keeping
PMCCNTR_EL0 available for the kernel hardlockup watchdog.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         | 11 +++++
 drivers/perf/arm_pmuv3.c                      | 41 ++++++++++++++++---
 include/linux/perf/arm_pmuv3.h                |  5 +++
 3 files changed, 52 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index a32aaaf75b5a..9316c5d04930 100644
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
diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 6dff978deca3..75f0d4fc700c 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -18,6 +18,8 @@
 #include <linux/acpi.h>
 #include <linux/bitfield.h>
 #include <linux/clocksource.h>
+#include <kunit/visibility.h>
+#include <linux/moduleparam.h>
 #include <linux/of.h>
 #include <linux/perf/arm_pmu.h>
 #include <linux/perf/arm_pmuv3.h>
@@ -31,6 +33,12 @@
 /* ARMv8 Cortex-A53 specific event types. */
 #define ARMV8_A53_PERFCTR_PREF_LINEFILL				0xC2
 
+static bool reserve_cycle_for_watchdog =
+	IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF);
+module_param(reserve_cycle_for_watchdog, bool, 0644);
+MODULE_PARM_DESC(reserve_cycle_for_watchdog,
+		 "Reserve PMCCNTR_EL0 for kernel hardlockup watchdog cycle event");
+
 /* ARMv8 Cavium ThunderX specific event types. */
 #define ARMV8_THUNDER_PERFCTR_L1D_CACHE_MISS_ST			0xE9
 #define ARMV8_THUNDER_PERFCTR_L1D_CACHE_PREF_ACCESS		0xEA
@@ -983,6 +991,24 @@ static int armv8pmu_get_chain_idx(struct pmu_hw_events *cpuc,
 	return -EAGAIN;
 }
 
+VISIBLE_IF_KUNIT bool
+armv8pmu_is_watchdog_cycle_event(const struct perf_event *event)
+{
+	return !(event->attach_state & PERF_ATTACH_TASK) &&
+	       event->attr.pinned &&
+	       event->overflow_handler &&
+	       event->attr.type == PERF_TYPE_HARDWARE &&
+	       event->attr.config == PERF_COUNT_HW_CPU_CYCLES;
+}
+EXPORT_SYMBOL_IF_KUNIT(armv8pmu_is_watchdog_cycle_event);
+
+static bool armv8pmu_cycle_reserved_for_watchdog(const struct perf_event *event)
+{
+	return IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF) &&
+	       READ_ONCE(reserve_cycle_for_watchdog) &&
+	       !armv8pmu_is_watchdog_cycle_event(event);
+}
+
 static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
 				     struct perf_event *event)
 {
@@ -993,6 +1019,9 @@ static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
 	if (evtype != ARMV8_PMUV3_PERFCTR_CPU_CYCLES)
 		return false;
 
+	if (armv8pmu_cycle_reserved_for_watchdog(event))
+		return false;
+
 	/*
 	 * A CPU_CYCLES event with threshold counting cannot use PMCCNTR_EL0
 	 * since it lacks threshold support.
@@ -1024,12 +1053,13 @@ static int armv8pmu_get_event_idx(struct pmu_hw_events *cpuc,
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
@@ -1250,7 +1280,8 @@ static int __armv8_pmuv3_map_event(struct perf_event *event,
 			return -EINVAL;
 		if (armv8pmu_event_is_64bit(event) &&
 		    (hw_event_id != ARMV8_PMUV3_PERFCTR_CPU_CYCLES ||
-		     armpmu->avoid_pmccntr) &&
+		     armpmu->avoid_pmccntr ||
+		     armv8pmu_cycle_reserved_for_watchdog(event)) &&
 		    !armv8pmu_has_long_event(armpmu))
 			return -EOPNOTSUPP;
 
diff --git a/include/linux/perf/arm_pmuv3.h b/include/linux/perf/arm_pmuv3.h
index d698efba28a2..ad0177be0549 100644
--- a/include/linux/perf/arm_pmuv3.h
+++ b/include/linux/perf/arm_pmuv3.h
@@ -315,4 +315,9 @@
 
 #include <asm/arm_pmuv3.h>
 
+#if IS_ENABLED(CONFIG_KUNIT)
+struct perf_event;
+bool armv8pmu_is_watchdog_cycle_event(const struct perf_event *event);
+#endif
+
 #endif
-- 
2.32.0


