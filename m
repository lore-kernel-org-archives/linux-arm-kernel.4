Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C51606A693
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 05:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l3U4fAli
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fKO4t+54p/JAe0+kdDvd+IS9lsOXPcg/ppe4UtcIGGY=; b=l3U4fAliijoZZl
	kztLUSxV/245j2I497TpKKq9zjEXVm7AWeleNlPJLEx7liqz7ReaPv/wkB9anqDwH8KtDf0QXmKtf
	oiU35OmZlju4oDmvjkGTYLMxQp8nBL0LssZQDQrVeL7L63KA9a85rmuq7bopjVi36Ibpbt3QQcxTq
	S9V38OiKpFetcFhgzd+2HCmdBXU7tKJyHYlBxNVAFjBmgVq7VHU/PCwi1ndBDHaZRqzMls66yontm
	EKQ6XElAz36pX9ziK2jqQ3sdE91pa1NtD7Q9uBhUL1aYdlkUPeJuNuhA5Jy2ui5uzCV6mLSv+RxT1
	S7KOYAl+3EcYcn5XMtng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3k4-00000001f4I-3Ic3;
	Mon, 28 Dec 2026 05:57:56 +0000
Received: from mail-pf1-f170.google.com ([209.85.210.170])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3jz-00000001f0X-3koP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 05:57:53 +0000
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so5104376b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 21:57:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437471; x=1799042271;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fKO4t+54p/JAe0+kdDvd+IS9lsOXPcg/ppe4UtcIGGY=;
        b=QkELR5zEGu9J+U7F7OoMffhDL97A/hdSBdTf8x5SmoG/1JsCQE0GU2331uCHDDQ+3Q
         o33rr8sniGe/6hJvuQH/wiTUb15ZA4zkrPhmVCw0olYpwAJGrvpLqJ1Swbf94k//WoFQ
         1HzEHhGEkkYLnFsyW4UtTyuArQDwA/SYg+RXzKxcoSruR5Wko9Jiv6qipUmiiVz79msb
         v7CyJtTLIPAKDFnarPQfkmfAI/YKc5bj5GUXmAoVp8KDjWK/cVUuL2N5IHJQ58LozTC2
         eeDSIazq16y6tlgZT/mr5fqJzzUcf69YOdSNqB1o9Ywsat8lh8AIPQZuQaxA+PzLAFrm
         T5yQ==
X-Forwarded-Encrypted: i=1; AL+hErGqPouHRIL2KO+vf7EM4yvLV0HXAj97HKj1XEHnbhTz+xvQzoqIcUf3sgiv7+LlZ7CAVUCvDG2yvn+nvB2ngLZE@lists.infradead.org
X-Gm-Message-State: AB4q+uEThJwwyeQQvAPB7XY3C4zqI1FDKjH7CDrRyKRDI9yPDbSJ96ar
	9b3JSqBlN4pB5ccM7IHvlsq2DzzmTKUV8UTquqpDD8sB+Xs5oNyAc+WJ
X-Gm-Gg: AZFdTZc2R+ZoGvCBtJqbPFXfY3YiOPSa7wx6qyvvYEJl1pDpafWnzPslGt+y9Kq+IyI
	4zidqf/tJqwHRe5ZmU9oI+/UA57kk4j1SG/zQ/mdZv9NF3WPO9BGYsKzdCTEP+10O3nuEa8mcuc
	yp2YvTG1VFyNQ1XtYk4SUxOrBmOgBaTPOmMhlwwzLl5RJw12kLg/U1YyLp1aAROKUU1QfimovuT
	Qx5Eu3CYE78hOFr4mZToJt4N6SKJT63vJUSXyceR9WVFDdM4jAsB2SmUdRI0nYBLNMHl4LxNnT8
	rhpCMqNM9W1GY9LRRUfUPjH+ow8zgz80KC8PrCMjGK7aveMhIEqGnUXl08gxEn62HgdnvOQYvsR
	9pt1xNNW6/iSXUzWaHFuGb8ATBXTtskemK+DcIan9vcHks7pHtUu67/GuicKCFIWMmlYkZyFrLK
	Id41KLvnBtwsrXXyYGv/0fWYeaX+k7cWHAYQeV3NZHya3bN2PxMMWuvePki5RlXruXQ837YAfTf
	MskHH2mNEF0MkAf2OUj+57UzcAXZRO+sfW7Y55sfV8ujyp6U0dQUJEWUlS+kQmZSpp8xbCD28Qy
	4gb06IuP3Ni7wGOWgM6OfnPAsPbT7gW7TR42jnZPfGF43S2ZPXAIcOBMq06hnU8IkvTOKTeSwS2
	iN+T1P5HqfQXzNrso3WwKpg==
X-Received: by 2002:a17:90b:3ec5:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3bbbb7dc339mr16205510a91.60.1798437470523;
        Sun, 27 Dec 2026 21:57:50 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm22276555a91.2.2026.12.27.21.57.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:57:50 -0800 (PST)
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
Subject: [PATCH 6/7] watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat monitor
Date: Mon, 28 Dec 2026 13:56:45 +0800
Message-Id: <20261228055646.13626-7-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_215751_954175_EFC37FF3 
X-CRM114-Status: GOOD (  21.40  )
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

Extend hardlockup diagnostics to address two arm64 blind spots:

1. Pseudo-cpuidle / illegal WFI lockups (Scenario S0): when a buddy CPU
   detects a remote hardlockup, log the target CPU's read-only
   idle_cpu() and tick_nohz_tick_stopped_cpu() state to distinguish
   legitimate deep cpuidle from an active kernel thread wedged in an
   IRQ-disabled WFI.
2. Isolated nohz_full cores (Scenario S4): provide cacheline-aligned
   per-CPU lockless heartbeat APIs (watchdog_nohz_heartbeat_register,
   unregister, kick) and /proc/sys/kernel/watchdog_nohz_thresh (default
   0, disabled) so housekeeping CPUs can externally monitor isolated
   polling loops with zero tick/NMI jitter and trigger a cross-CPU
   backtrace only when heartbeats stall past the threshold.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 Documentation/admin-guide/sysctl/kernel.rst |  13 ++
 include/linux/nmi.h                         |  14 ++
 kernel/watchdog.c                           | 209 +++++++++++++++++++-
 3 files changed, 235 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/sysctl/kernel.rst b/Documentation/admin-guide/sysctl/kernel.rst
index dfa9b06c03de..1ffb793676d4 100644
--- a/Documentation/admin-guide/sysctl/kernel.rst
+++ b/Documentation/admin-guide/sysctl/kernel.rst
@@ -1756,3 +1756,16 @@ The counter resets automatically whenever hrtimer interrupts advance.
 Valid values are 0 through 100 (default: 3). Setting this tunable to 0
 restores legacy unlimited exemptions. KGDB debugger sessions are
 exempted automatically.
+
+
+watchdog_nohz_thresh
+====================
+
+Timeout in seconds for external zero-jitter heartbeat monitoring of
+isolated (``nohz_full``) CPUs registered via
+``watchdog_nohz_heartbeat_register()``. Housekeeping CPUs periodically
+check registered per-CPU cacheline-aligned counters without injecting
+timer ticks or NMI interrupts onto the isolated CPU until a stall is
+detected, at which point a cross-CPU backtrace is triggered.
+
+Valid values are 0 through 600 (default: 0, disabled).
diff --git a/include/linux/nmi.h b/include/linux/nmi.h
index 805449f1fa79..b2c48ed3e82b 100644
--- a/include/linux/nmi.h
+++ b/include/linux/nmi.h
@@ -99,10 +99,24 @@ static inline void arch_touch_nmi_watchdog(void) { }
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
 void watchdog_hardlockup_touch_cpu(unsigned int cpu);
 void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs);
+void watchdog_nohz_heartbeat_register(unsigned int cpu);
+void watchdog_nohz_heartbeat_unregister(unsigned int cpu);
+void watchdog_nohz_heartbeat_kick(void);
 #if IS_ENABLED(CONFIG_KUNIT)
 bool watchdog_touch_budget_allow(bool hrint_advanced, unsigned int *consec,
 				 unsigned int budget, bool in_debugger);
+bool watchdog_is_illegal_wfi_suspect(int idle, bool tick_stopped);
+bool watchdog_nohz_hb_check_one(u64 cur_beats, u64 *saved_beats,
+				unsigned long *last_jiffies, bool *warned,
+				unsigned long now_jiffies,
+				unsigned long thresh_jiffies);
+bool watchdog_nohz_heartbeat_is_registered(unsigned int cpu);
+u64 watchdog_nohz_heartbeat_read_beats(unsigned int cpu);
 #endif
+#else
+static inline void watchdog_nohz_heartbeat_register(unsigned int cpu) { }
+static inline void watchdog_nohz_heartbeat_unregister(unsigned int cpu) { }
+static inline void watchdog_nohz_heartbeat_kick(void) { }
 #endif
 
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_PERF)
diff --git a/kernel/watchdog.c b/kernel/watchdog.c
index e665d567f775..23c6ac4544b3 100644
--- a/kernel/watchdog.c
+++ b/kernel/watchdog.c
@@ -24,6 +24,7 @@
 #include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/nmi.h>
+#include <linux/spinlock.h>
 #include <linux/stop_machine.h>
 #include <linux/sysctl.h>
 #include <linux/tick.h>
@@ -150,6 +151,7 @@ __setup("nmi_watchdog=", hardlockup_panic_setup);
  * Setting to 0 restores legacy unlimited touch exemptions.
  */
 static unsigned int __read_mostly sysctl_watchdog_touch_budget = 3;
+static unsigned int __read_mostly sysctl_watchdog_nohz_thresh;
 
 static int __init watchdog_touch_budget_setup(char *str)
 {
@@ -284,6 +286,13 @@ static bool watchdog_hardlockup_consume_touch(unsigned int cpu)
 	return false;
 }
 
+VISIBLE_IF_KUNIT bool watchdog_is_illegal_wfi_suspect(int idle,
+						      bool tick_stopped)
+{
+	return !idle && !tick_stopped;
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_is_illegal_wfi_suspect);
+
 static void watchdog_hardlockup_kick(void)
 {
 	int new_interrupts;
@@ -362,7 +371,19 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	 * get the message about the lockup out.
 	 */
 	this_cpu = smp_processor_id();
-	pr_emerg("CPU%u: Watchdog detected hard LOCKUP on cpu %u\n", this_cpu, cpu);
+	if (cpu != this_cpu) {
+		int idle = idle_cpu(cpu);
+		bool tick_stopped = tick_nohz_tick_stopped_cpu(cpu);
+		bool wfi_suspect = watchdog_is_illegal_wfi_suspect(idle,
+								   tick_stopped);
+
+		pr_emerg("CPU%u: Watchdog detected hard LOCKUP on cpu %u (idle_cpu=%d, tick_stopped=%d%s)\n",
+			 this_cpu, cpu, idle, tick_stopped,
+			 wfi_suspect ? ", active/possible-illegal-WFI" : "");
+	} else {
+		pr_emerg("CPU%u: Watchdog detected hard LOCKUP on cpu %u\n",
+			 this_cpu, cpu);
+	}
 	printk_cpu_sync_get_irqsave(flags);
 
 	print_modules();
@@ -391,10 +412,184 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	per_cpu(watchdog_hardlockup_warned, cpu) = true;
 }
 
+/*
+ * Split the isolated nohz_full writer counter (beats) from the housekeeping
+ * monitor state (lock, saved_beats, last_advance_jiffies, registered, warned)
+ * onto separate SMP cache lines so 1 Hz housekeeping updates never dirty or
+ * invalidate the isolated CPU's L1D cache line.
+ */
+struct watchdog_nohz_hb_cnt {
+	atomic64_t beats;
+} ____cacheline_aligned_in_smp;
+
+struct watchdog_nohz_hb_mon {
+	raw_spinlock_t lock;
+	u64 saved_beats;
+	unsigned long last_advance_jiffies;
+	bool registered;
+	bool warned;
+} ____cacheline_aligned_in_smp;
+
+static DEFINE_PER_CPU(struct watchdog_nohz_hb_cnt, watchdog_nohz_hb_cnts);
+static DEFINE_PER_CPU(struct watchdog_nohz_hb_mon, watchdog_nohz_hb_mons) = {
+	.lock = __RAW_SPIN_LOCK_UNLOCKED(watchdog_nohz_hb_mons.lock),
+};
+
+static atomic_long_t watchdog_nohz_last_scan =
+	ATOMIC_LONG_INIT(INITIAL_JIFFIES - HZ);
+
+void watchdog_nohz_heartbeat_register(unsigned int cpu)
+{
+	struct watchdog_nohz_hb_cnt *cnt;
+	struct watchdog_nohz_hb_mon *mon;
+	unsigned long flags;
+
+	if (cpu >= nr_cpu_ids)
+		return;
+	cnt = per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu);
+	mon = per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
+	raw_spin_lock_irqsave(&mon->lock, flags);
+	mon->saved_beats = atomic64_read(&cnt->beats);
+	mon->last_advance_jiffies = jiffies;
+	mon->warned = false;
+	WRITE_ONCE(mon->registered, true);
+	raw_spin_unlock_irqrestore(&mon->lock, flags);
+}
+EXPORT_SYMBOL_GPL(watchdog_nohz_heartbeat_register);
+
+void watchdog_nohz_heartbeat_unregister(unsigned int cpu)
+{
+	struct watchdog_nohz_hb_mon *mon;
+	unsigned long flags;
+
+	if (cpu >= nr_cpu_ids)
+		return;
+	mon = per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
+	raw_spin_lock_irqsave(&mon->lock, flags);
+	WRITE_ONCE(mon->registered, false);
+	mon->warned = false;
+	raw_spin_unlock_irqrestore(&mon->lock, flags);
+}
+EXPORT_SYMBOL_GPL(watchdog_nohz_heartbeat_unregister);
+
+static void watchdog_nohz_heartbeat_rearm_cpu(unsigned int cpu)
+{
+	struct watchdog_nohz_hb_cnt *cnt = per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu);
+	struct watchdog_nohz_hb_mon *mon = per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&mon->lock, flags);
+	if (mon->registered) {
+		mon->saved_beats = atomic64_read(&cnt->beats);
+		mon->last_advance_jiffies = jiffies;
+		mon->warned = false;
+	}
+	raw_spin_unlock_irqrestore(&mon->lock, flags);
+}
+
+void watchdog_nohz_heartbeat_kick(void)
+{
+	/*
+	 * Callers are pinned polling loops on an isolated nohz_full CPU;
+	 * use raw_cpu_ptr() like arch_touch_nmi_watchdog() so preemptible
+	 * task-context polling loops do not trip CONFIG_DEBUG_PREEMPT.
+	 */
+	atomic64_inc(raw_cpu_ptr(&watchdog_nohz_hb_cnts.beats));
+}
+EXPORT_SYMBOL_GPL(watchdog_nohz_heartbeat_kick);
+
+VISIBLE_IF_KUNIT bool watchdog_nohz_heartbeat_is_registered(unsigned int cpu)
+{
+	if (cpu >= nr_cpu_ids)
+		return false;
+	return READ_ONCE(per_cpu_ptr(&watchdog_nohz_hb_mons, cpu)->registered);
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_nohz_heartbeat_is_registered);
+
+VISIBLE_IF_KUNIT u64 watchdog_nohz_heartbeat_read_beats(unsigned int cpu)
+{
+	if (cpu >= nr_cpu_ids)
+		return 0;
+	return atomic64_read(&per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu)->beats);
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_nohz_heartbeat_read_beats);
+
+VISIBLE_IF_KUNIT bool watchdog_nohz_hb_check_one(u64 cur_beats, u64 *saved_beats,
+						 unsigned long *last_jiffies,
+						 bool *warned,
+						 unsigned long now_jiffies,
+						 unsigned long thresh_jiffies)
+{
+	if (cur_beats != *saved_beats) {
+		*saved_beats = cur_beats;
+		*last_jiffies = now_jiffies;
+		*warned = false;
+		return false;
+	}
+
+	if (!*warned && time_after_eq(now_jiffies, *last_jiffies + thresh_jiffies)) {
+		*warned = true;
+		return true;
+	}
+
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_nohz_hb_check_one);
+
+static void watchdog_nohz_check_stalls(void)
+{
+	unsigned int thresh = READ_ONCE(sysctl_watchdog_nohz_thresh);
+	unsigned long now = jiffies;
+	unsigned long prev;
+	unsigned int cpu;
+
+	if (!thresh)
+		return;
+
+	prev = atomic_long_read(&watchdog_nohz_last_scan);
+	if (time_before(now, prev + HZ))
+		return;
+	if (!atomic_long_try_cmpxchg(&watchdog_nohz_last_scan, &prev, now))
+		return;
+
+	for_each_online_cpu(cpu) {
+		struct watchdog_nohz_hb_cnt *cnt =
+			per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu);
+		struct watchdog_nohz_hb_mon *mon =
+			per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
+		unsigned long flags;
+		bool stalled = false;
+		u64 beats = 0;
+
+		if (!READ_ONCE(mon->registered))
+			continue;
+
+		raw_spin_lock_irqsave(&mon->lock, flags);
+		if (mon->registered) {
+			beats = atomic64_read(&cnt->beats);
+			stalled = watchdog_nohz_hb_check_one(beats,
+							     &mon->saved_beats,
+							     &mon->last_advance_jiffies,
+							     &mon->warned, now,
+							     secs_to_jiffies(thresh));
+		}
+		raw_spin_unlock_irqrestore(&mon->lock, flags);
+
+		if (stalled) {
+			pr_emerg("nohz_full CPU%u heartbeat stalled for >=%us (beats=%llu, idle_cpu=%d, tick_stopped=%d)\n",
+				 cpu, thresh, beats, idle_cpu(cpu),
+				 tick_nohz_tick_stopped_cpu(cpu));
+			trigger_single_cpu_backtrace(cpu);
+		}
+	}
+}
+
 #else /* CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
 static inline void watchdog_hardlockup_kick(void) { }
 static inline void watchdog_hardlockup_reset_touch_state(unsigned int cpu) { }
+static inline void watchdog_nohz_check_stalls(void) { }
+static inline void watchdog_nohz_heartbeat_rearm_cpu(unsigned int cpu) { }
 
 #endif /* !CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
@@ -914,6 +1109,7 @@ static enum hrtimer_restart watchdog_timer_fn(struct hrtimer *hrtimer)
 					1 : sysctl_softlockup_all_cpu_backtrace;
 
 	watchdog_hardlockup_kick();
+	watchdog_nohz_check_stalls();
 
 	/* kick the softlockup detector */
 	if (completion_done(this_cpu_ptr(&softlockup_completion))) {
@@ -1092,6 +1288,7 @@ static void softlockup_start_all(void)
 
 int lockup_detector_online_cpu(unsigned int cpu)
 {
+	watchdog_nohz_heartbeat_rearm_cpu(cpu);
 	if (cpumask_test_cpu(cpu, &watchdog_allowed_mask))
 		watchdog_enable(cpu);
 	return 0;
@@ -1315,6 +1512,7 @@ static int proc_watchdog_cpumask(const struct ctl_table *table, int write,
 static const int sixty = 60;
 #if defined(CONFIG_HARDLOCKUP_DETECTOR) && defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
 static const int one_hundred = 100;
+static const int six_hundred = 600;
 #endif
 
 static const struct ctl_table watchdog_sysctls[] = {
@@ -1392,6 +1590,15 @@ static const struct ctl_table watchdog_sysctls[] = {
 		.extra1		= SYSCTL_ZERO,
 		.extra2		= (void *)&one_hundred,
 	},
+	{
+		.procname	= "watchdog_nohz_thresh",
+		.data		= &sysctl_watchdog_nohz_thresh,
+		.maxlen		= sizeof(unsigned int),
+		.mode		= 0644,
+		.proc_handler	= proc_douintvec_minmax,
+		.extra1		= SYSCTL_ZERO,
+		.extra2		= (void *)&six_hundred,
+	},
 #endif
 	{
 		.procname	= "hardlockup_panic",
-- 
2.32.0


