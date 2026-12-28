Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A18606A698
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 11:26:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nONTCjWX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZamRFQn+TH4bOS0cGZ9qzxrw45VNMI67p3QVFyS0ARs=; b=nONTCjWXC5mDZ1
	mOKBogU0Tl8RLvKPSRNNeQsfy5re4BlxS3pme7k5Ikq90VGisnQlxZ7Hs0zPpbTRbhovhg6WzT4+8
	7t3z/gJDvR6DM03u5I+q0C2XEng1EQxsRR3VZtG/nPcDZeypHF2jdbJXCkdiY1q2qCi9unKp2NwSP
	wUU4J6pGjljh453sBLvztoHfw8qJh9P/WPOzwLa+lAjQZzlSFGnP78iNKXLPCnw3yv9fP2PHT0Zor
	/AQuShQtiN5X9jN7i55hmyRIfh/khZg30h7sKwYb1oEOyKyoSmX5zpVYcybPd0erRsIPM3fx8Q7h9
	sJqd5CrM1sqZbQYCERTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8s1-0000000274L-1Kvq;
	Mon, 28 Dec 2026 11:26:29 +0000
Received: from mail-pj1-f46.google.com ([209.85.216.46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8rw-00000002737-3C3G
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 11:26:27 +0000
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so2284995a91.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 03:26:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457184; x=1799061984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZamRFQn+TH4bOS0cGZ9qzxrw45VNMI67p3QVFyS0ARs=;
        b=FhIUbpuSB/jF5NXDfGjd4cZIIHHIBy8HuF5wtaEVg8eY6bzpebu3qd2wgT7bM61FHJ
         aQNYXRvJJKdFNz/kw4H2rcDfXKjfFDTuM4fmrtqjjuLv7AxE8dRzugxsuAczDzURAURl
         oJMU8Q2cCBbc0epcHawhNff6+yntOjBfJ6JAZTUyjUuHSVf64lCHrsea4EtV+4qUzQl4
         ww2SkuJpG9lSbpzG7hd6FzEF0RF2qJs+ixAzwCmKMiDScp4DasEP9Htxx/HYejIqpFau
         Y1o2kJa1oiKPDZz7e8n/EHmPT9zS4xr6eNnMr194aqKYtLQR7QsSU1kWgb2AaDNwW6N2
         ttWg==
X-Forwarded-Encrypted: i=1; AL+hErFfjThs9Nk5UoG0rSQVgxmTdx3WeEc65J/aGjVpT4IgmfNSGFdmmxEsfmN2TSDdCHSx1W+IJnBL56dAy412Ho/d@lists.infradead.org
X-Gm-Message-State: AB4q+uHLd3qRIbKTH52b9hOuaBEao+d7Tj/2t0Lm2m0zbIb9cb9O2Xfl
	XL9gxLi5169/ICI+3qTg7GiNwZAvlJAXqKLKExI8m54cQPNGe7hMWbR2GUQUTKqT
X-Gm-Gg: AZFdTZfk+MinNhqquh67wA7JmLC7GNHJvkWuqJKJZYhqbOxlaysiJ8IIcSeDTLGG1eN
	K/YXE1OU3Rim7JfI61efwar0/EknmdwUXNBd8iMJl4qvQGF2NUbZbdl5FiuWnpPwaLCWd21DfiG
	jcBaABo12r8yC27QXL27bbKnSYulSCFenTNbTjWtbYBx2LsLXWWMkH2D4FPS8ERggakbkP9yNVc
	En0GuYlX9MX1dx/sWLn7HJ4RPpijANr6BML+QW6zVMJMU/m9UsntJjaOywEtewwcuycNMH4C9bi
	90svN5u3IBaH8y+9M7yXSUW+MvZCJqD1xmTAPGDH22pmqLtNoODWKfALhg0uzA+SZ/JqgLXmALG
	xRPaEgkUtzJEXcAGrX6u5/pCQzLs3jb5J1cp4D05Yfu0Ds+GzJlAHTLBlbQBRowLOJAn3UkOGCb
	To+oRsNHgiimX90nrnsLRQKh2iw27jHrUYLX8RpBf04cgAz7rsv7zdWdJQKGuKDyL27X9iqq7le
	+kz6V34mlQHi8oLG7KUG0678x4LpmgKNr8g46HK8o6ogF1I2B972rvHJF3Xrcucxt28e8ddaZ+K
	rEg6F7O7V77HWh+vMImCowb15bYE3ttxP2fjtpNQ8KGzRnTNbX1D0TgZ9vJQpV/BWAOgWi2e8+s
	x
X-Received: by 2002:a17:90b:3144:b0:3bb:7591:4a9a with SMTP id 98e67ed59e1d1-3bbbb7bf3a4mr15320869a91.33.1798457183980;
        Mon, 28 Dec 2026 03:26:23 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm15611552a91.7.2026.12.28.03.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:26:23 -0800 (PST)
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
Subject: [PATCH v2 5/7] perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog
Date: Mon, 28 Dec 2026 19:23:07 +0800
Message-Id: <20261228112309.71726-6-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228112309.71726-1-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-1-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_032624_806779_57D94188 
X-CRM114-Status: GOOD (  19.11  )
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
kernel-parameters.txt. When enabled and arm_pmu_irq_is_nmi() is true
on PMUs with general-purpose counters available, non-watchdog
CPU_CYCLES events (distinguished via !is_default_overflow_handler()
while permitting both PERF_TYPE_HARDWARE and PERF_TYPE_RAW watchdog
events) decline PMCCNTR_EL0 in armv8pmu_can_use_pmccntr() and fall back
to general-purpose programmable counters (while rejecting 64-bit
direct user-access cycle events on pre-ARMv8.5 PMUs lacking
FEAT_PMUv3p5 long event counters rather than misplacing them onto a
single 32-bit PMEVCNTR<n>_EL0 counter), keeping PMCCNTR_EL0 available
for the kernel hardlockup watchdog.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         | 11 ++++
 drivers/perf/arm_pmuv3.c                      | 53 +++++++++++++++++--
 include/linux/perf/arm_pmuv3.h                |  5 ++
 3 files changed, 64 insertions(+), 5 deletions(-)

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
diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 6dff978deca3..92b42d4368d1 100644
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
+module_param(reserve_cycle_for_watchdog, bool, 0444);
+MODULE_PARM_DESC(reserve_cycle_for_watchdog,
+		 "Reserve PMCCNTR_EL0 for kernel hardlockup watchdog cycle event");
+
 /* ARMv8 Cavium ThunderX specific event types. */
 #define ARMV8_THUNDER_PERFCTR_L1D_CACHE_MISS_ST			0xE9
 #define ARMV8_THUNDER_PERFCTR_L1D_CACHE_PREF_ACCESS		0xEA
@@ -983,6 +991,36 @@ static int armv8pmu_get_chain_idx(struct pmu_hw_events *cpuc,
 	return -EAGAIN;
 }
 
+VISIBLE_IF_KUNIT bool
+armv8pmu_is_watchdog_cycle_event(struct perf_event *event)
+{
+	if ((event->attach_state & PERF_ATTACH_TASK) || !event->attr.pinned ||
+	    !event->overflow_handler || is_default_overflow_handler(event))
+		return false;
+
+	if (event->attr.type == PERF_TYPE_HARDWARE &&
+	    event->attr.config == PERF_COUNT_HW_CPU_CYCLES)
+		return true;
+
+	if (event->attr.type == PERF_TYPE_RAW &&
+	    event->attr.config == ARMV8_PMUV3_PERFCTR_CPU_CYCLES)
+		return true;
+
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(armv8pmu_is_watchdog_cycle_event);
+
+static bool armv8pmu_cycle_reserved_for_watchdog(struct arm_pmu *armpmu,
+						 struct perf_event *event)
+{
+	return IS_ENABLED(CONFIG_HARDLOCKUP_DETECTOR_PERF) &&
+	       reserve_cycle_for_watchdog &&
+	       arm_pmu_irq_is_nmi() &&
+	       (find_first_bit(armpmu->cntr_mask, ARMV8_PMU_CYCLE_IDX) <
+		ARMV8_PMU_CYCLE_IDX) &&
+	       !armv8pmu_is_watchdog_cycle_event(event);
+}
+
 static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
 				     struct perf_event *event)
 {
@@ -993,6 +1031,9 @@ static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
 	if (evtype != ARMV8_PMUV3_PERFCTR_CPU_CYCLES)
 		return false;
 
+	if (armv8pmu_cycle_reserved_for_watchdog(cpu_pmu, event))
+		return false;
+
 	/*
 	 * A CPU_CYCLES event with threshold counting cannot use PMCCNTR_EL0
 	 * since it lacks threshold support.
@@ -1024,12 +1065,13 @@ static int armv8pmu_get_event_idx(struct pmu_hw_events *cpuc,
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
@@ -1250,7 +1292,8 @@ static int __armv8_pmuv3_map_event(struct perf_event *event,
 			return -EINVAL;
 		if (armv8pmu_event_is_64bit(event) &&
 		    (hw_event_id != ARMV8_PMUV3_PERFCTR_CPU_CYCLES ||
-		     armpmu->avoid_pmccntr) &&
+		     armpmu->avoid_pmccntr ||
+		     armv8pmu_cycle_reserved_for_watchdog(armpmu, event)) &&
 		    !armv8pmu_has_long_event(armpmu))
 			return -EOPNOTSUPP;
 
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
-- 
2.32.0


