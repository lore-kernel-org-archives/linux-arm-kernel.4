Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84179606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 11:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YbQht3Iw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kjCXh19/zw7WArrt0ntT8gOq+5ZxjezKsWDdpTUEPwQ=; b=YbQht3IwqpqA5c
	pqpcHSWsuuicIrFAEsw4lzK2WNd191Vk42AY5I8XU5IHLmMOIb8FDtgeeM9HKHcawR7UhkeflwxAu
	vU0xpNav+gsHmKUNhPuphn8IbSMM09qzj1DBOrd/+8fsNRXl30w9EEIj2SZvGRmNbTqA9oWj4vmpF
	V3hCdNFlLwTVCriYP1jnKWYTxwhUI7JxZI4tFVHj6zPvEqyv3ylGUwjgs0jL67jnRmM1Ow8CbKDNz
	U3U8loyq1Fq1fdIQooiyvfdMk67KOmmKi+IWH2WiVlf3oAnwiptqB3IAlQ6t+z6QijtJrtQTLDBKT
	gjCVt4QKTvebU9CHfcDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8sc-000000027KF-3mBB;
	Mon, 28 Dec 2026 11:27:06 +0000
Received: from mail-pf1-f178.google.com ([209.85.210.178])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8sY-000000027Hs-3QIX
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 11:27:05 +0000
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f29820c39fso1205353b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 03:27:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457222; x=1799062022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kjCXh19/zw7WArrt0ntT8gOq+5ZxjezKsWDdpTUEPwQ=;
        b=H/TWNhEV7OzpRjoBoxSF0ceJn9KZOcgIsOKcMatvFeQUntk9ZkxX4J0F/DM9KB7yXc
         Vmk48yhylkmionwgJONhRZMqyvVulYSIDbTmbKrhk0Ve7+UKTo9j6SJmBZH8Sb4oQrWh
         E7Hi4a8RQ+e5GV2tN0S8EhHsEQUbY8GyGusexKMyAzjAmg142bzCxy81aqPzxntaGkF1
         DfY7mpNFvKv9qrUPbQUOzhkmKK5CAAm3R8Ym58qDJ0l+rMw9OZgUUZ8iuEOTQG25r7yS
         GcLZ/Cif9b8awTOJtB//tbFS8i713viQt2UXX/fPWnC5mRMC6mWciVcdSucKjCr5/3Mw
         Cr2w==
X-Forwarded-Encrypted: i=1; AL+hErHZSV5C0KJSkyAkpZA/CJxuxI+aWGaCI6Qx1khkQ0APP16RtwjjWTHf8tPOEjjST2HwoM2rLknFacocFCvOaL6W@lists.infradead.org
X-Gm-Message-State: AB4q+uGSe/m5NjyfGIo6B3Zakf1qkLvp1U9LyAKVJ8Z8aTo4KhuyAcRz
	kVkQQISHPxgmD7j+wKU1o7L5GqX8pMrmrnty0qAAY5l01BJEYtzzvaZ+
X-Gm-Gg: AZFdTZcZF/11kGTqmpwMCqbMunPgmDGMHIQMhHco8RNEYAFDcZFqCPlz3+LLJM7ISEg
	xaBmH/uJEoheIhZAycfEFPp/QvHm6adq8xHRAK3TA0hLsYDA4zxgNAzRS7XAiXfBZJEaX3n360k
	ZUEhOSjUUp7LZ3V2TD6U7fXgSUIf+j0fIxHjBot/Mj45ZO9viYBHh+VXNgWAPKVTstybUngGPGc
	gQSTMW8cRyNTojlxANt1qYi4wANkc7yEzUq/grJeiXuCukUAEnncbqPlYX+qOQTMIFsE1HXNdWs
	BB0XRKVmr0yoKf3h7AoHVFJNzVXuJ7RAjRuIey+CAl55pa5zSiBH9FS/1YgGlnzX0fAnQj08srf
	mHmmjBQBbxIQZB+4cC2ASyCmc7s7h0TdFgPu4wzsQkzF/PHlbv+PCWNM1eSiftR+gCgPvjWEqgJ
	Pj3QZxswmX1C7lCZZ60NTV29WZwnvU261EogZ1+bi0uVqJ+Ry+5U4JUTrucQ0jHBsA00DJDNVmL
	a1BVg1AhxBI5hQxx/f+rYCnaMKwOYY8+TDZWl2EvsR/lQXYz1Hwnsx4OLoDRERHNxztQf4Txl76
	u/5B0KCBIBH+9s8ihGPx+vli1bCtMbq9TRpbMzOF2Jl8HscksmWdIKShs31av1GyFJ6G/xgc9if
	U
X-Received: by 2002:a17:90b:3ecd:b0:3bb:82b8:4225 with SMTP id 98e67ed59e1d1-3bbbb7e09f2mr14713546a91.50.1798457221364;
        Mon, 28 Dec 2026 03:27:01 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm15611552a91.7.2026.12.28.03.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:27:01 -0800 (PST)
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
Subject: [PATCH v2 7/7] lkdtm/bugs & watchdog: add KUnit white-box and arm64 hardlockup fault-injection tests
Date: Mon, 28 Dec 2026 19:23:09 +0800
Message-Id: <20261228112309.71726-8-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228112309.71726-1-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-1-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_032702_918524_C88C30B5 
X-CRM114-Status: GOOD (  24.03  )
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

Add per-patch KUnit unit/white-box tests, primitive microbenchmark
instrumentation, and deterministic LKDTM fault-injection triggers for
all arm64 hardlockup blind-spot mitigations:

- kernel/watchdog_kunit.c (CONFIG_WATCHDOG_KUNIT_TEST): 12 KUnit unit
  and white-box tests covering Patch 1 (touch budget), Patch 2 (arm64
  PV_TIME_ST threshold & pause detection), Patch 3 (WDOG_STOP_ON_PANIC
  policy & atomic panic stop handler), Patch 4 (cpuhp stall state &
  step name resolution), Patch 5 (arm_pmuv3 watchdog cycle counter
  filter), and Patch 6 (illegal-WFI classifier & nohz_full per-CPU
  heartbeat APIs), plus debugfs watchdog_bench microbenchmark readout.
- drivers/misc/lkdtm/bugs.c: add HARDLOCKUP_TOUCH, HARDLOCKUP_DAIF,
  HARDLOCKUP_WFI, HARDLOCKUP_ALLCPU, CPUHP_AP_STALL, and NOHZ_HB_STALL
  crash types.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 drivers/misc/lkdtm/bugs.c | 103 ++++++++
 kernel/Makefile           |   1 +
 kernel/watchdog_kunit.c   | 521 ++++++++++++++++++++++++++++++++++++++
 lib/Kconfig.debug         |  14 +
 4 files changed, 639 insertions(+)
 create mode 100644 kernel/watchdog_kunit.c

diff --git a/drivers/misc/lkdtm/bugs.c b/drivers/misc/lkdtm/bugs.c
index 7c799fef89a8..985423d63102 100644
--- a/drivers/misc/lkdtm/bugs.c
+++ b/drivers/misc/lkdtm/bugs.c
@@ -7,9 +7,12 @@
  */
 #include "lkdtm.h"
 #include <linux/cpu.h>
+#include <linux/cpuhotplug.h>
+#include <linux/delay.h>
 #include <linux/efi.h>
 #include <linux/list.h>
 #include <linux/hrtimer.h>
+#include <linux/nmi.h>
 #include <linux/sched.h>
 #include <linux/sched/signal.h>
 #include <linux/sched/task_stack.h>
@@ -338,6 +341,100 @@ static void lkdtm_HARDLOCKUP(void)
 		cpu_relax();
 }
 
+static void lkdtm_HARDLOCKUP_TOUCH(void)
+{
+	local_irq_disable();
+	for (;;) {
+		touch_nmi_watchdog();
+		mdelay(100);
+	}
+}
+
+static void lkdtm_HARDLOCKUP_DAIF(void)
+{
+#ifdef CONFIG_ARM64
+	asm volatile("msr daifset, #2" ::: "memory");
+#else
+	local_irq_disable();
+#endif
+	for (;;)
+		cpu_relax();
+}
+
+static void lkdtm_HARDLOCKUP_WFI(void)
+{
+	local_irq_disable();
+	for (;;) {
+#ifdef CONFIG_ARM64
+		asm volatile("wfi" ::: "memory");
+#else
+		cpu_relax();
+#endif
+	}
+}
+
+static void lkdtm_allcpu_lockup_fn(void *unused)
+{
+	local_irq_disable();
+	for (;;)
+		cpu_relax();
+}
+
+static void lkdtm_HARDLOCKUP_ALLCPU(void)
+{
+	on_each_cpu(lkdtm_allcpu_lockup_fn, NULL, 0);
+}
+
+static int lkdtm_cpuhp_stall_cb(unsigned int cpu)
+{
+	unsigned long flags;
+
+	if (cpu == 0)
+		return 0;
+
+	local_irq_save(flags);
+	pr_info("lkdtm: CPU%u stalling inside cpuhp AP callback for 7s\n", cpu);
+	mdelay(7000);
+	local_irq_restore(flags);
+	return 0;
+}
+
+static void lkdtm_CPUHP_AP_STALL(void)
+{
+	int state;
+
+	state = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
+				  "lkdtm/cpuhp_ap_stall:online",
+				  lkdtm_cpuhp_stall_cb, NULL);
+	if (state < 0) {
+		pr_err("lkdtm: failed to register cpuhp stall state (%d)\n",
+		       state);
+		return;
+	}
+	cpuhp_remove_state_nocalls(state);
+}
+
+static void lkdtm_NOHZ_HB_STALL(void)
+{
+	unsigned int cpu = get_cpu();
+	int i;
+
+	pr_info("lkdtm: registering nohz_full heartbeat on CPU%u\n", cpu);
+	watchdog_nohz_heartbeat_register(cpu);
+	for (i = 0; i < 20; i++) {
+		watchdog_nohz_heartbeat_kick();
+		mdelay(50);
+	}
+	pr_info("lkdtm: stopping nohz_full heartbeat kicks on CPU%u for 4500ms\n",
+		cpu);
+	mdelay(4500);
+	watchdog_nohz_heartbeat_kick();
+	watchdog_nohz_heartbeat_unregister(cpu);
+	pr_info("lkdtm: unregistered nohz_full heartbeat on CPU%u cleanly\n",
+		cpu);
+	put_cpu();
+}
+
 static void __lkdtm_SMP_CALL_LOCKUP(void *unused)
 {
 	for (;;)
@@ -894,6 +991,12 @@ static struct crashtype crashtypes[] = {
 	CRASHTYPE(UNALIGNED_LOAD_STORE_WRITE),
 	CRASHTYPE(SOFTLOCKUP),
 	CRASHTYPE(HARDLOCKUP),
+	CRASHTYPE(HARDLOCKUP_TOUCH),
+	CRASHTYPE(HARDLOCKUP_DAIF),
+	CRASHTYPE(HARDLOCKUP_WFI),
+	CRASHTYPE(HARDLOCKUP_ALLCPU),
+	CRASHTYPE(CPUHP_AP_STALL),
+	CRASHTYPE(NOHZ_HB_STALL),
 	CRASHTYPE(SMP_CALL_LOCKUP),
 	CRASHTYPE(SPINLOCKUP),
 	CRASHTYPE(HUNG_TASK),
diff --git a/kernel/Makefile b/kernel/Makefile
index 68dd69072462..d74e368ac93e 100644
--- a/kernel/Makefile
+++ b/kernel/Makefile
@@ -143,6 +143,7 @@ obj-$(CONFIG_RESOURCE_KUNIT_TEST) += resource_kunit.o
 obj-$(CONFIG_CRED_KUNIT_TEST) += cred_kunit.o
 obj-$(CONFIG_SYSCTL_KUNIT_TEST) += sysctl-test.o
 obj-$(CONFIG_USER_NS_MAP_KUNIT_TEST) += tests/user_ns_map_kunit.o
+obj-$(CONFIG_WATCHDOG_KUNIT_TEST) += watchdog_kunit.o
 
 CFLAGS_kstack_erase.o += $(DISABLE_KSTACK_ERASE)
 CFLAGS_kstack_erase.o += $(call cc-option,-mgeneral-regs-only)
diff --git a/kernel/watchdog_kunit.c b/kernel/watchdog_kunit.c
new file mode 100644
index 000000000000..1078e525ae66
--- /dev/null
+++ b/kernel/watchdog_kunit.c
@@ -0,0 +1,521 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Per-patch KUnit unit & white-box tests and debugfs primitive microbenchmarks
+ * for arm64 hardlockup detection and debuggability extensions (Patches 1..6).
+ */
+
+#include <kunit/test.h>
+#include <kunit/visibility.h>
+#include <linux/cpuhotplug.h>
+#include <linux/cpumask.h>
+#include <linux/debugfs.h>
+#include <linux/errno.h>
+#include <linux/init.h>
+#include <linux/jiffies.h>
+#include <linux/ktime.h>
+#include <linux/kvm_para.h>
+#include <linux/module.h>
+#include <linux/nmi.h>
+#include <linux/perf_event.h>
+#include <linux/seq_file.h>
+#include <linux/types.h>
+#include <linux/watchdog.h>
+#ifdef CONFIG_ARM64
+#include <asm/paravirt.h>
+#endif
+#if IS_ENABLED(CONFIG_ARM_PMUV3)
+#include <linux/perf/arm_pmuv3.h>
+#endif
+
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
+
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
+/* Patch 1: Normal hrtimer progress resets consecutive touch counter */
+static void p1_touch_budget_normal_advance_test(struct kunit *test)
+{
+	unsigned int consec = 2;
+
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(true, &consec, 3, false));
+	KUNIT_EXPECT_EQ(test, consec, 0U);
+}
+
+/* Patch 1: Consecutive touches without hrtimer progress exhaust budget */
+static void p1_touch_budget_exhaustion_test(struct kunit *test)
+{
+	unsigned int consec = 0;
+
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(false, &consec, 3, false));
+	KUNIT_EXPECT_EQ(test, consec, 1U);
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(false, &consec, 3, false));
+	KUNIT_EXPECT_EQ(test, consec, 2U);
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(false, &consec, 3, false));
+	KUNIT_EXPECT_EQ(test, consec, 3U);
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_touch_budget_allow(false, &consec, 3, false));
+	KUNIT_EXPECT_EQ(test, consec, 4U);
+}
+
+/* Patch 1: Budget == 0 preserves legacy unlimited touch exemptions */
+static void p1_touch_budget_zero_unlimited_test(struct kunit *test)
+{
+	unsigned int consec = 0;
+	int i;
+
+	for (i = 0; i < 10; i++)
+		KUNIT_EXPECT_TRUE(test,
+				  watchdog_touch_budget_allow(false, &consec,
+							      0, false));
+	KUNIT_EXPECT_EQ(test, consec, 0U);
+}
+
+/* Patch 1: Active KGDB debugger session stays exempt past budget */
+static void p1_touch_budget_debugger_exempt_test(struct kunit *test)
+{
+	unsigned int consec = 5;
+
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_touch_budget_allow(false, &consec, 2, true));
+	KUNIT_EXPECT_EQ(test, consec, 5U);
+}
+#endif /* CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
+
+#if defined(CONFIG_ARM64) && defined(CONFIG_PARAVIRT)
+/* Patch 2: Steal-time pause threshold (2/5 * watchdog_thresh) & 1s floor */
+static void p2_arm64_pv_steal_thresh_calc_test(struct kunit *test)
+{
+	KUNIT_EXPECT_EQ(test, arm64_pv_steal_thresh_ns(0), NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, arm64_pv_steal_thresh_ns(1), NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, arm64_pv_steal_thresh_ns(2), NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, arm64_pv_steal_thresh_ns(10),
+			4ULL * NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, arm64_pv_steal_thresh_ns(20),
+			8ULL * NSEC_PER_SEC);
+}
+
+/* Patch 2: Split-burst steal accumulation, trickle decay & rollback */
+static void p2_arm64_pv_steal_pause_detection_test(struct kunit *test)
+{
+	u64 last_steal = 0, last_mono = 0, accum = 0;
+	bool inited = false;
+	u64 thresh = 4ULL * NSEC_PER_SEC;
+	int i;
+
+	/* First sample initializes baseline without false positive */
+	KUNIT_EXPECT_FALSE(test,
+			   arm64_pv_steal_check_pause(20ULL * NSEC_PER_SEC,
+						      100ULL * NSEC_PER_SEC,
+						      &last_steal, &last_mono,
+						      &accum, &inited, thresh));
+	KUNIT_EXPECT_TRUE(test, inited);
+	KUNIT_EXPECT_EQ(test, last_steal, 20ULL * NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, accum, 0ULL);
+
+	/* Steady 5% trickle steal (0.2s per 4s tick) stays below 80% burst gate */
+	for (i = 1; i <= 30; i++) {
+		u64 s = (20ULL * NSEC_PER_SEC) + (u64)i * 200000000ULL;
+		u64 m = (100ULL * NSEC_PER_SEC) + (u64)i * 4ULL * NSEC_PER_SEC;
+
+		KUNIT_EXPECT_FALSE(test,
+				   arm64_pv_steal_check_pause(s, m, &last_steal,
+							      &last_mono,
+							      &accum, &inited,
+							      thresh));
+	}
+	KUNIT_EXPECT_EQ(test, accum, 0ULL);
+
+	/* Sustained 50% overcommit must not accumulate into a false pause */
+	for (i = 1; i <= 5; i++) {
+		u64 s = last_steal + 2ULL * NSEC_PER_SEC;
+		u64 m = last_mono + 4ULL * NSEC_PER_SEC;
+
+		KUNIT_EXPECT_FALSE(test,
+				   arm64_pv_steal_check_pause(s, m, &last_steal,
+							      &last_mono,
+							      &accum, &inited,
+							      thresh));
+	}
+	KUNIT_EXPECT_EQ(test, accum, 0ULL);
+
+	/* Split host pause across two callers (2.2s + 2.2s >= 4.0s) triggers */
+	KUNIT_EXPECT_FALSE(test,
+			   arm64_pv_steal_check_pause(last_steal + 2200000000ULL,
+						      last_mono + 2210000000ULL,
+						      &last_steal, &last_mono,
+						      &accum, &inited, thresh));
+	KUNIT_EXPECT_TRUE(test,
+			  arm64_pv_steal_check_pause(last_steal + 2200000000ULL,
+						     last_mono + 2210000000ULL,
+						     &last_steal, &last_mono,
+						     &accum, &inited, thresh));
+	KUNIT_EXPECT_EQ(test, accum, 0ULL);
+
+	/* Back-to-back caller in same tick observes zero remaining delta */
+	KUNIT_EXPECT_FALSE(test,
+			   arm64_pv_steal_check_pause(last_steal, last_mono + 1000ULL,
+						      &last_steal, &last_mono,
+						      &accum, &inited, thresh));
+
+	/* Live-migration steal counter rollback resets baseline cleanly */
+	KUNIT_EXPECT_FALSE(test,
+			   arm64_pv_steal_check_pause(1ULL * NSEC_PER_SEC,
+						      last_mono + NSEC_PER_SEC,
+						      &last_steal, &last_mono,
+						      &accum, &inited, thresh));
+	KUNIT_EXPECT_EQ(test, last_steal, 1ULL * NSEC_PER_SEC);
+	KUNIT_EXPECT_EQ(test, accum, 0ULL);
+}
+#endif
+
+#if IS_REACHABLE(CONFIG_WATCHDOG_CORE)
+struct mock_wdt_ctx {
+	int stop_calls;
+	int ret_code;
+};
+
+static int mock_wdt_start(struct watchdog_device *wdd)
+{
+	return 0;
+}
+
+static int mock_wdt_stop(struct watchdog_device *wdd)
+{
+	struct mock_wdt_ctx *ctx = watchdog_get_drvdata(wdd);
+
+	ctx->stop_calls++;
+	return ctx->ret_code;
+}
+
+static const struct watchdog_ops mock_wdt_ops = {
+	.owner = THIS_MODULE,
+	.start = mock_wdt_start,
+	.stop = mock_wdt_stop,
+};
+
+/* Patch 3: WDOG_STOP_ON_PANIC bit & module-parameter override policy */
+static void p3_watchdog_stop_on_panic_policy_test(struct kunit *test)
+{
+	struct watchdog_device wdd = { };
+
+	KUNIT_EXPECT_FALSE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+	watchdog_stop_on_panic(&wdd);
+	KUNIT_EXPECT_TRUE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+
+	/* -1 preserves driver opt-in */
+	watchdog_apply_stop_on_panic_policy(&wdd, -1);
+	KUNIT_EXPECT_TRUE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+
+	/* 0 forces policy off */
+	watchdog_apply_stop_on_panic_policy(&wdd, 0);
+	KUNIT_EXPECT_FALSE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+
+	/* 1 forces policy on for atomic-safe drivers */
+	watchdog_apply_stop_on_panic_policy(&wdd, 1);
+	KUNIT_EXPECT_TRUE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+
+	/* 1 must not enable non-atomic drivers */
+	clear_bit(WDOG_STOP_ON_PANIC, &wdd.status);
+	clear_bit(WDOG_ATOMIC_PANIC_STOP, &wdd.status);
+	watchdog_apply_stop_on_panic_policy(&wdd, 1);
+	KUNIT_EXPECT_FALSE(test, test_bit(WDOG_STOP_ON_PANIC, &wdd.status));
+}
+
+/* Patch 3: Atomic panic stop handler clears WDOG_HW_RUNNING on success */
+static void p3_watchdog_panic_handler_mock_test(struct kunit *test)
+{
+	struct mock_wdt_ctx ctx = { .stop_calls = 0, .ret_code = 0 };
+	struct watchdog_device wdd = { .ops = &mock_wdt_ops };
+
+	watchdog_set_drvdata(&wdd, &ctx);
+
+	/* Inactive hardware watchdog is not stopped */
+	KUNIT_EXPECT_EQ(test, watchdog_handle_panic_device(&wdd), 0);
+	KUNIT_EXPECT_EQ(test, ctx.stop_calls, 0);
+
+	/* Running hardware watchdog is stopped and WDOG_HW_RUNNING cleared */
+	set_bit(WDOG_HW_RUNNING, &wdd.status);
+	KUNIT_EXPECT_EQ(test, watchdog_handle_panic_device(&wdd), 0);
+	KUNIT_EXPECT_EQ(test, ctx.stop_calls, 1);
+	KUNIT_EXPECT_FALSE(test, watchdog_hw_running(&wdd));
+
+	/* Failed stop preserves WDOG_HW_RUNNING bit */
+	ctx.ret_code = -EIO;
+	set_bit(WDOG_HW_RUNNING, &wdd.status);
+	KUNIT_EXPECT_EQ(test, watchdog_handle_panic_device(&wdd), -EIO);
+	KUNIT_EXPECT_EQ(test, ctx.stop_calls, 2);
+	KUNIT_EXPECT_TRUE(test, watchdog_hw_running(&wdd));
+
+	/* Active window during watchdog_stop() still triggers panic stop */
+	ctx.ret_code = 0;
+	clear_bit(WDOG_HW_RUNNING, &wdd.status);
+	set_bit(WDOG_ACTIVE, &wdd.status);
+	KUNIT_EXPECT_EQ(test, watchdog_handle_panic_device(&wdd), 0);
+	KUNIT_EXPECT_EQ(test, ctx.stop_calls, 3);
+	clear_bit(WDOG_ACTIVE, &wdd.status);
+}
+#endif /* CONFIG_WATCHDOG_CORE */
+
+#ifdef CONFIG_SMP
+/* Patch 4: CPU hotplug AP stall state selector & step name lookup */
+static void p4_cpuhp_ap_stall_state_and_name_test(struct kunit *test)
+{
+	const char *name;
+
+	/* Active callback overrides post-decremented teardown st->state */
+	KUNIT_EXPECT_EQ(test,
+			cpuhp_ap_stall_state(false, CPUHP_AP_ONLINE_DYN,
+					     CPUHP_INVALID,
+					     CPUHP_AP_ONLINE_DYN - 1),
+			CPUHP_AP_ONLINE_DYN);
+
+	/* Idle multi-step fallback when no callback is currently active */
+	KUNIT_EXPECT_EQ(test,
+			cpuhp_ap_stall_state(false, CPUHP_INVALID,
+					     CPUHP_AP_ONLINE_DYN,
+					     CPUHP_TEARDOWN_CPU),
+			CPUHP_TEARDOWN_CPU);
+
+	/* Single-callback mode fallback when no callback is currently active */
+	KUNIT_EXPECT_EQ(test,
+			cpuhp_ap_stall_state(true, CPUHP_INVALID,
+					     CPUHP_AP_ONLINE_DYN,
+					     CPUHP_TEARDOWN_CPU),
+			CPUHP_AP_ONLINE_DYN);
+
+	name = cpuhp_ap_stall_step_name(CPUHP_TEARDOWN_CPU);
+	KUNIT_ASSERT_NOT_NULL(test, name);
+	KUNIT_EXPECT_NE(test, strcmp(name, "unnamed"), 0);
+
+	/* Out-of-bounds state safely falls back to "unnamed" */
+	KUNIT_EXPECT_STREQ(test,
+			   cpuhp_ap_stall_step_name((enum cpuhp_state)9999),
+			   "unnamed");
+}
+#endif /* CONFIG_SMP */
+
+#if IS_ENABLED(CONFIG_ARM_PMUV3)
+static void dummy_wdog_overflow(struct perf_event *event,
+				struct perf_sample_data *data,
+				struct pt_regs *regs)
+{
+}
+
+/* Patch 5: arm_pmuv3 watchdog cycle counter reservation predicate */
+static void p5_arm_pmuv3_watchdog_event_filter_test(struct kunit *test)
+{
+	struct perf_event *ev;
+
+	ev = kunit_kzalloc(test, sizeof(*ev), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ev);
+
+	/* Exact kernel hardlockup watchdog CPU_CYCLES signature -> true */
+	ev->attach_state = 0;
+	ev->attr.pinned = 1;
+	ev->overflow_handler = dummy_wdog_overflow;
+	ev->attr.type = PERF_TYPE_HARDWARE;
+	ev->attr.config = PERF_COUNT_HW_CPU_CYCLES;
+	KUNIT_EXPECT_TRUE(test, armv8pmu_is_watchdog_cycle_event(ev));
+
+	/* Task-attached userspace pinned cycle event -> false */
+	ev->attach_state = PERF_ATTACH_TASK;
+	KUNIT_EXPECT_FALSE(test, armv8pmu_is_watchdog_cycle_event(ev));
+	ev->attach_state = 0;
+
+	/* Unpinned kernel cycle event -> false */
+	ev->attr.pinned = 0;
+	KUNIT_EXPECT_FALSE(test, armv8pmu_is_watchdog_cycle_event(ev));
+	ev->attr.pinned = 1;
+
+	/* Counting-only kernel event without overflow handler -> false */
+	ev->overflow_handler = NULL;
+	KUNIT_EXPECT_FALSE(test, armv8pmu_is_watchdog_cycle_event(ev));
+	ev->overflow_handler = dummy_wdog_overflow;
+
+	/* Non-cycle hardware event (e.g. instructions) -> false */
+	ev->attr.config = PERF_COUNT_HW_INSTRUCTIONS;
+	KUNIT_EXPECT_FALSE(test, armv8pmu_is_watchdog_cycle_event(ev));
+
+	/* Raw cycle event (nmi_watchdog=r11) -> true */
+	ev->attr.type = PERF_TYPE_RAW;
+	ev->attr.config = ARMV8_PMUV3_PERFCTR_CPU_CYCLES;
+	KUNIT_EXPECT_TRUE(test, armv8pmu_is_watchdog_cycle_event(ev));
+}
+#endif /* CONFIG_ARM_PMUV3 */
+
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
+/* Patch 6: 2x2 truth table for active/possible-illegal-WFI classification */
+static void p6_s0_illegal_wfi_classify_test(struct kunit *test)
+{
+	KUNIT_EXPECT_TRUE(test, watchdog_is_illegal_wfi_suspect(0, false));
+	KUNIT_EXPECT_FALSE(test, watchdog_is_illegal_wfi_suspect(1, false));
+	KUNIT_EXPECT_FALSE(test, watchdog_is_illegal_wfi_suspect(1, true));
+	KUNIT_EXPECT_FALSE(test, watchdog_is_illegal_wfi_suspect(0, true));
+}
+#endif /* CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
+
+#ifdef CONFIG_LOCKUP_DETECTOR
+/* Patch 6: nohz_full heartbeat FSM & live per-CPU register/kick/unregister */
+static void p6_s4_nohz_heartbeat_stall_and_api_test(struct kunit *test)
+{
+	u64 saved = 10;
+	unsigned long last_j = 1000;
+	unsigned long thresh = 5 * HZ;
+	bool warned = false;
+	unsigned int cpu;
+	u64 b0, b1;
+
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_nohz_hb_check_one(11, &saved, &last_j,
+						      &warned, 1000 + 2 * HZ,
+						      thresh));
+	KUNIT_EXPECT_EQ(test, saved, 11ULL);
+	KUNIT_EXPECT_EQ(test, last_j, 1000UL + 2 * HZ);
+	KUNIT_EXPECT_FALSE(test, warned);
+
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_nohz_hb_check_one(11, &saved, &last_j,
+						      &warned, 1000 + 6 * HZ,
+						      thresh));
+	KUNIT_EXPECT_FALSE(test, warned);
+
+	KUNIT_EXPECT_TRUE(test,
+			  watchdog_nohz_hb_check_one(11, &saved, &last_j,
+						     &warned, 1000 + 7 * HZ,
+						     thresh));
+	KUNIT_EXPECT_TRUE(test, warned);
+
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_nohz_hb_check_one(11, &saved, &last_j,
+						      &warned, 1000 + 8 * HZ,
+						      thresh));
+
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_nohz_hb_check_one(12, &saved, &last_j,
+						      &warned, 1000 + 9 * HZ,
+						      thresh));
+	KUNIT_EXPECT_FALSE(test, warned);
+
+	/* Live per-CPU API & out-of-range CPU safety check */
+	watchdog_nohz_heartbeat_register(nr_cpu_ids + 4);
+	KUNIT_EXPECT_FALSE(test,
+			   watchdog_nohz_heartbeat_is_registered(nr_cpu_ids));
+
+	cpu = get_cpu();
+	b0 = watchdog_nohz_heartbeat_read_beats(cpu);
+	watchdog_nohz_heartbeat_register(cpu);
+	KUNIT_EXPECT_TRUE(test, watchdog_nohz_heartbeat_is_registered(cpu));
+	watchdog_nohz_heartbeat_kick();
+	b1 = watchdog_nohz_heartbeat_read_beats(cpu);
+	KUNIT_EXPECT_EQ(test, b1, b0 + 1);
+	watchdog_nohz_heartbeat_unregister(cpu);
+	KUNIT_EXPECT_FALSE(test, watchdog_nohz_heartbeat_is_registered(cpu));
+	put_cpu();
+}
+#endif /* CONFIG_LOCKUP_DETECTOR */
+
+static struct kunit_case watchdog_kunit_cases[] = {
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
+	KUNIT_CASE(p1_touch_budget_normal_advance_test),
+	KUNIT_CASE(p1_touch_budget_exhaustion_test),
+	KUNIT_CASE(p1_touch_budget_zero_unlimited_test),
+	KUNIT_CASE(p1_touch_budget_debugger_exempt_test),
+#endif
+#if defined(CONFIG_ARM64) && defined(CONFIG_PARAVIRT)
+	KUNIT_CASE(p2_arm64_pv_steal_thresh_calc_test),
+	KUNIT_CASE(p2_arm64_pv_steal_pause_detection_test),
+#endif
+#if IS_REACHABLE(CONFIG_WATCHDOG_CORE)
+	KUNIT_CASE(p3_watchdog_stop_on_panic_policy_test),
+	KUNIT_CASE(p3_watchdog_panic_handler_mock_test),
+#endif
+#ifdef CONFIG_SMP
+	KUNIT_CASE(p4_cpuhp_ap_stall_state_and_name_test),
+#endif
+#if IS_ENABLED(CONFIG_ARM_PMUV3)
+	KUNIT_CASE(p5_arm_pmuv3_watchdog_event_filter_test),
+#endif
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
+	KUNIT_CASE(p6_s0_illegal_wfi_classify_test),
+#endif
+#ifdef CONFIG_LOCKUP_DETECTOR
+	KUNIT_CASE(p6_s4_nohz_heartbeat_stall_and_api_test),
+#endif
+	{}
+};
+
+static struct kunit_suite watchdog_kunit_suite = {
+	.name = "watchdog-hardlockup-debug",
+	.test_cases = watchdog_kunit_cases,
+};
+
+kunit_test_suite(watchdog_kunit_suite);
+
+#if defined(CONFIG_DEBUG_FS) && defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
+static int watchdog_bench_show(struct seq_file *m, void *v)
+{
+	const int iters = 200000;
+	unsigned int consec = 0;
+	u64 saved = 0, t0, dt;
+	unsigned long last_j = jiffies;
+	bool warned = false, acc = false;
+	int i;
+
+	t0 = ktime_get_ns();
+	for (i = 0; i < iters; i++)
+		acc ^= watchdog_touch_budget_allow((i & 1) != 0, &consec,
+						   3, false);
+	dt = ktime_get_ns() - t0;
+	seq_printf(m, "KBENCH touch_budget_allow_ns_x100=%llu iters=%d acc=%d\n",
+		   div_u64(dt * 100ULL, iters), iters, (int)acc);
+
+#ifdef CONFIG_ARM64
+	t0 = ktime_get_ns();
+	for (i = 0; i < iters; i++)
+		acc ^= kvm_check_and_clear_guest_paused();
+	dt = ktime_get_ns() - t0;
+	seq_printf(m, "KBENCH kvm_guest_paused_ns_x100=%llu iters=%d acc=%d\n",
+		   div_u64(dt * 100ULL, iters), iters, (int)acc);
+#endif
+
+	t0 = ktime_get_ns();
+	for (i = 0; i < iters; i++)
+		watchdog_nohz_heartbeat_kick();
+	dt = ktime_get_ns() - t0;
+	seq_printf(m, "KBENCH nohz_hb_kick_ns_x100=%llu iters=%d\n",
+		   div_u64(dt * 100ULL, iters), iters);
+
+	t0 = ktime_get_ns();
+	for (i = 0; i < iters; i++)
+		acc ^= watchdog_nohz_hb_check_one((u64)i, &saved, &last_j,
+						  &warned, last_j + 1, 5 * HZ);
+	dt = ktime_get_ns() - t0;
+	seq_printf(m, "KBENCH nohz_hb_check_one_ns_x100=%llu iters=%d acc=%d\n",
+		   div_u64(dt * 100ULL, iters), iters, (int)acc);
+
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(watchdog_bench);
+
+static struct dentry *watchdog_bench_dentry;
+
+static int __init watchdog_bench_debugfs_init(void)
+{
+	watchdog_bench_dentry = debugfs_create_file("watchdog_bench", 0444,
+						    NULL, NULL,
+						    &watchdog_bench_fops);
+	return 0;
+}
+late_initcall(watchdog_bench_debugfs_init);
+
+static void __exit watchdog_bench_debugfs_exit(void)
+{
+	debugfs_remove(watchdog_bench_dentry);
+}
+module_exit(watchdog_bench_debugfs_exit);
+#endif /* CONFIG_DEBUG_FS && CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
+
+MODULE_DESCRIPTION("KUnit tests for hardlockup debuggability extensions");
+MODULE_LICENSE("GPL");
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index ad803ac4bd3a..7dd480b99c8e 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2860,6 +2860,20 @@ config SYSCTL_KUNIT_TEST
 
 	  If unsure, say N.
 
+config WATCHDOG_KUNIT_TEST
+	tristate "KUnit test for hardlockup watchdog debuggability extensions" if !KUNIT_ALL_TESTS
+	depends on KUNIT
+	depends on WATCHDOG_CORE || !WATCHDOG_CORE
+	default KUNIT_ALL_TESTS
+	help
+	  This builds the per-patch KUnit unit and white-box test suite
+	  covering hardlockup touch budget limits, arm64 PV_TIME_ST guest
+	  pause detection, WDOG_STOP_ON_PANIC policy, CPU hotplug AP stall
+	  diagnostics, arm_pmuv3 cycle counter reservation, and cross-CPU
+	  idle / nohz_full heartbeat monitoring.
+
+	  If unsure, say N.
+
 config ERRSEQ_KUNIT_TEST
 	tristate "KUnit test for errseq" if !KUNIT_ALL_TESTS
 	depends on KUNIT
-- 
2.32.0


