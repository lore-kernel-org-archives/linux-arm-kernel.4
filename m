Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F3A606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 06:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FNkDlr2+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8Sae882Wp5y1k56CHbroCaAk7zntlXT3M5OPGMk4WeI=; b=FNkDlr2+JW4/vG
	xHelUVjQiuCKWCkD4vA8OiHTHyXyG71+kH34FUSGi2pVPhazC7nQN417joVKLsooMtk9Tvqw4kRCQ
	dWBarcm4wL+ydT7uoFttCyMspmUnsLnjU0A/YXVKLUpQMSg0zMtRCL2GbZRXtPJXcGEDVx6iPyH1l
	Zyce5A4oyAWDWpbTzm+t/iSu0q43WghXi8stR40bfVGZfIQ58faqDyUV2QUR6Ym44eWHf6pqSToaF
	eA4eNAVxOszETi0a04BStpHqdMxFhFjJMcJVXqiDyZY2jnnxQGAQyCsJTkeMxsOQ/HUfiOSZVowUN
	iAXR83KHY8KY+QYL8Awg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQpl-00000003UEU-1s9n;
	Tue, 29 Dec 2026 06:37:21 +0000
Received: from mail-pf1-f170.google.com ([209.85.210.170])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQpe-00000003U9s-48YM
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 06:37:17 +0000
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f22973cad1so2929822b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 22:37:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526234; x=1799131034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Sae882Wp5y1k56CHbroCaAk7zntlXT3M5OPGMk4WeI=;
        b=uFXfixOxyEujT1JRBAF3vxceNfP019Mux14uvlSRhiB/pfUHajntpsAAUt44RQLNmI
         bIf+1voI9VYeKQWNZwlwBqn9xE+w2O+vHq0KhQt+VDhxHF5DnCf18YYnf6x6F82m1HWt
         2n0v4Cs2OFDHuqaCRZkBo9oaXRS/Re5uXfWnB/itWPyYMD7pesRD0LtzrAlWN9Tmpigm
         iaHpy3OLHJe1PAx8iuCCxFBStgZZQzVExjpaYbPIu9qIV8rVT2qthTYjxk06j0Hfm/3Y
         g4XRcUL2sZEz7B8RMTZnQhKUyygSqnxNy7IcN8vjRGZBXJoDpJqrE2bRKaC4Z/Bouob9
         hwWw==
X-Forwarded-Encrypted: i=1; AL+hErGaonsSLBk/AFt7MphcRAIAbaz6I2hKRmOS5w2moNcU5B0a9ZKcuegTwMz8oLB3K/fKBrXPyXH5lNwHIUueJ5Y4@lists.infradead.org
X-Gm-Message-State: AB4q+uH6L3qMn5D6xpRmJlXHx1zpm/mZrr736sxT1VRlZPb5SLladHmS
	h9rQgMAB228i0XFzrOcpGeoSmF80N+t2fKaePxMILZsVdmeC6ZMWNT9D4nsA6EGjtyx3TA==
X-Gm-Gg: AZFdTZfX12eLye2wJJadtnA6FUCueCd7QVqhSA7FQqRA+WN7SjxsqFiYgkkaEuNOLs8
	f7AISrdFvJ8ZzqnTwzy2aPIqPfxNVtYLuVVYQEFTMM4R3zPPVZKDx/8SEtM9v9SYWpQZUQuqUoS
	WwrsO0uf7yNhMoUTzEqElrHQyBuaytRohQV2YsY/4vCi+p3Y3Qqmjg90QyRksIPGs3pBysdnKr6
	0o0ImXA3OzPokzpBsNGJrhWkvU+MEx/GzJpKHuVaLxjlHVebOJLn6ohCV6DvbFOehllYSZG548V
	4oWVnHUvdk+qgqVXRW2bX7RLPJA5+1PjqeUBl0o5tKv2XSj0tt8meCCghDanvY+GQzWprS4uj7k
	1wwy5XzHlVU53dHWVhCcCJzBYSm+Y2mRE+sst348yUGmZeosIN43nUOtJu5kjyonB/aac86nyhm
	PF1ETA1wvC75T4jZPRCpu5OfadHZl/t8096JzHG5G0idoccNf6RlzoLLH4jf0ndwCyi7ndtj7/9
	f5MRFl+UMBIXdjGGQDCY7v7hHpy2eToVXlcQ6RGlFqLhXcO9uvBr2l0op/wlbeSe8IOJFyNPTUp
	RBRCMOncatd5pFDtM9GqnypzlktPmcTz9jsNcqVMMvjxMGGvZopfGRjh1tnpdLQt/+u7kAOQo4Y
	H
X-Received: by 2002:a05:6a00:180f:b0:8e1:a586:27ed with SMTP id d2e1a72fcca58-8f274bc8b9emr17939872b3a.3.1798526233718;
        Mon, 28 Dec 2026 22:37:13 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm22178098b3a.21.2026.12.28.22.37.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:37:13 -0800 (PST)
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
Subject: [PATCH v4 6/7] watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat monitor
Date: Tue, 29 Dec 2026 14:36:06 +0800
Message-Id: <20261229063607.31193-7-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261229063607.31193-1-xiehongyu1@kylinos.cn>
References: <20261229063607.31193-1-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_223715_056527_0472CBFE 
X-CRM114-Status: GOOD (  21.62  )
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extend hardlockup diagnostics to address two blind spots:

1. Remote idle/tick context: when a buddy CPU detects a remote
   hardlockup, log the target CPU's read-only idle_cpu() and
   tick_nohz_tick_stopped_cpu() state to distinguish legitimate deep
   cpuidle from an active kernel thread wedged in an IRQ-disabled
   state.
2. Isolated nohz_full cores: provide cacheline-aligned per-CPU lockless
   heartbeat APIs (watchdog_nohz_heartbeat_register, unregister, kick)
   and /proc/sys/kernel/watchdog_nohz_thresh (default 0, disabled) so
   housekeeping CPUs can externally monitor isolated polling loops with
   zero atomic RMW or tick/NMI jitter, polling only a hotplug-gated
   registered cpumask from an on-demand 1 Hz unpinned timer and unbound
   system_dfl_long_wq work item that respects HK_TYPE_DOMAIN isolation.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 Documentation/admin-guide/sysctl/kernel.rst |  16 +
 include/linux/nmi.h                         |  29 ++
 kernel/watchdog.c                           | 435 +++++++++++++++++++-
 3 files changed, 479 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/sysctl/kernel.rst b/Documentation/admin-guide/sysctl/kernel.rst
index 50b3ca72c473..3c418e8f4ccc 100644
--- a/Documentation/admin-guide/sysctl/kernel.rst
+++ b/Documentation/admin-guide/sysctl/kernel.rst
@@ -1758,3 +1758,19 @@ The counter resets automatically whenever hrtimer interrupts advance.
 Valid values are 0 through 100 (default: 0). The default value 0
 preserves legacy unlimited exemptions; KGDB debugger sessions are
 exempted automatically.
+
+
+watchdog_nohz_thresh
+====================
+
+Timeout in seconds for external zero-jitter heartbeat monitoring of
+isolated (``nohz_full``) CPUs running kernel-space polling threads or
+drivers (as well as LKDTM fault-injection tests) registered via
+``watchdog_nohz_heartbeat_register()``. An unpinned global timer and
+unbound housekeeping workqueue (``system_dfl_long_wq``) poll registered
+per-CPU cacheline-aligned counters at 1 Hz independently of
+``watchdog_thresh`` without injecting timer ticks or NMI interrupts onto
+isolated CPUs until a stall is detected, at which point a cross-CPU
+backtrace is triggered.
+
+Valid values are 0 through 600 (default: 0, disabled).
diff --git a/include/linux/nmi.h b/include/linux/nmi.h
index 27c40e7f8bff..4dab88486f43 100644
--- a/include/linux/nmi.h
+++ b/include/linux/nmi.h
@@ -105,6 +105,35 @@ bool watchdog_touch_budget_allow(bool hrint_advanced, unsigned int *consec,
 #endif
 #endif
 
+#if defined(CONFIG_LOCKUP_DETECTOR)
+int watchdog_nohz_heartbeat_register(unsigned int cpu);
+void watchdog_nohz_heartbeat_unregister(unsigned int cpu);
+void watchdog_nohz_heartbeat_kick(void);
+unsigned int watchdog_nohz_heartbeat_thresh(void);
+#if IS_ENABLED(CONFIG_KUNIT)
+bool watchdog_nohz_hb_check_one(unsigned long cur_beats,
+				unsigned long *saved_beats,
+				unsigned long *last_jiffies, bool *warned,
+				unsigned long now_jiffies,
+				unsigned long thresh_jiffies);
+bool watchdog_nohz_heartbeat_is_registered(unsigned int cpu);
+unsigned long watchdog_nohz_heartbeat_read_beats(unsigned int cpu);
+#endif
+#else
+static inline int watchdog_nohz_heartbeat_register(unsigned int cpu)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline void watchdog_nohz_heartbeat_unregister(unsigned int cpu) { }
+static inline void watchdog_nohz_heartbeat_kick(void) { }
+
+static inline unsigned int watchdog_nohz_heartbeat_thresh(void)
+{
+	return 0;
+}
+#endif
+
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_PERF)
 struct cpumask;
 struct perf_event;
diff --git a/kernel/watchdog.c b/kernel/watchdog.c
index 8c668024235b..802e6a0377b9 100644
--- a/kernel/watchdog.c
+++ b/kernel/watchdog.c
@@ -24,9 +24,12 @@
 #include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/nmi.h>
+#include <linux/spinlock.h>
 #include <linux/stop_machine.h>
 #include <linux/sysctl.h>
 #include <linux/tick.h>
+#include <linux/timer.h>
+#include <linux/workqueue.h>
 #include <linux/sys_info.h>
 
 #include <linux/sched/clock.h>
@@ -458,7 +461,16 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	if (budget_exhausted)
 		pr_emerg("CPU%u: Watchdog touch budget (%u) exhausted on cpu %u\n",
 			 this_cpu, exhausted_budget, cpu);
-	pr_emerg("CPU%u: Watchdog detected hard LOCKUP on cpu %u\n", this_cpu, cpu);
+	if (cpu != this_cpu) {
+		int idle = idle_cpu(cpu);
+		bool tick_stopped = tick_nohz_tick_stopped_cpu(cpu);
+
+		pr_emerg("CPU%u: Watchdog detected hard LOCKUP on cpu %u (idle_cpu=%d, tick_stopped=%d)\n",
+			 this_cpu, cpu, idle, tick_stopped);
+	} else {
+		pr_emerg("CPU%u: Watchdog detected hard LOCKUP on cpu %u\n",
+			 this_cpu, cpu);
+	}
 	printk_cpu_sync_get_irqsave(flags);
 
 	print_modules();
@@ -494,6 +506,346 @@ static inline void watchdog_hardlockup_reset_touch_state(unsigned int cpu) { }
 
 #endif /* !CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
+/*
+ * Split the isolated nohz_full writer counter (beats) from the housekeeping
+ * monitor state (lock, saved_beats, last_advance_jiffies, registered, warned)
+ * onto separate SMP cache lines so 1 Hz housekeeping updates never dirty or
+ * invalidate the isolated CPU's L1D cache line. Use unsigned long so lockless
+ * cross-CPU READ_ONCE()/WRITE_ONCE() never tears on 32-bit SMP.
+ */
+struct watchdog_nohz_hb_cnt {
+	unsigned long beats;
+} ____cacheline_aligned_in_smp;
+
+struct watchdog_nohz_hb_mon {
+	raw_spinlock_t lock;
+	unsigned long saved_beats;
+	unsigned long last_advance_jiffies;
+	bool registered;
+	bool warned;
+} ____cacheline_aligned_in_smp;
+
+static unsigned int __read_mostly sysctl_watchdog_nohz_thresh;
+static DEFINE_PER_CPU(struct watchdog_nohz_hb_cnt, watchdog_nohz_hb_cnts);
+static DEFINE_PER_CPU(struct watchdog_nohz_hb_mon, watchdog_nohz_hb_mons) = {
+	.lock = __RAW_SPIN_LOCK_UNLOCKED(watchdog_nohz_hb_mons.lock),
+};
+
+static DEFINE_RAW_SPINLOCK(watchdog_nohz_mask_lock);
+static cpumask_t watchdog_nohz_hb_mask;
+/* Non-reentrant single work-item scratch masks (kept off kworker stack). */
+static cpumask_t watchdog_nohz_scan_mask;
+static cpumask_t watchdog_nohz_stalled_mask;
+
+static bool watchdog_nohz_mon_armed;
+static void watchdog_nohz_mon_workfn(struct work_struct *work);
+static void watchdog_nohz_mon_timer_fn(struct timer_list *t);
+static DECLARE_WORK(watchdog_nohz_mon_work, watchdog_nohz_mon_workfn);
+static DEFINE_TIMER(watchdog_nohz_mon_timer, watchdog_nohz_mon_timer_fn);
+
+static void watchdog_nohz_mon_timer_fn(struct timer_list *t)
+{
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&watchdog_nohz_mask_lock, flags);
+	if (!READ_ONCE(sysctl_watchdog_nohz_thresh) ||
+	    cpumask_empty(&watchdog_nohz_hb_mask)) {
+		watchdog_nohz_mon_armed = false;
+	} else {
+		queue_work(system_dfl_long_wq, &watchdog_nohz_mon_work);
+	}
+	raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock, flags);
+}
+
+static void watchdog_nohz_arm_mon_locked(void)
+{
+	lockdep_assert_held(&watchdog_nohz_mask_lock);
+
+	if (watchdog_nohz_mon_armed)
+		return;
+
+	/*
+	 * Queue onto the unbound system_dfl_long_wq so monitoring respects
+	 * HK_TYPE_DOMAIN (isolcpus=domain and dynamic cpuset isolation) and
+	 * cannot be starved if a monitored CPU stops preempting kworkers.
+	 * The work item re-arms the unpinned global timer via mod_timer()
+	 * from a housekeeping CPU.
+	 */
+	watchdog_nohz_mon_armed = true;
+	queue_work(system_dfl_long_wq, &watchdog_nohz_mon_work);
+}
+
+VISIBLE_IF_KUNIT bool watchdog_nohz_hb_check_one(unsigned long cur_beats,
+						 unsigned long *saved_beats,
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
+static void watchdog_nohz_mon_workfn(struct work_struct *work)
+{
+	unsigned long mflags;
+	unsigned int thresh;
+	unsigned int cpu;
+
+	cpus_read_lock();
+	raw_spin_lock_irqsave(&watchdog_nohz_mask_lock, mflags);
+	thresh = READ_ONCE(sysctl_watchdog_nohz_thresh);
+	if (!thresh || cpumask_empty(&watchdog_nohz_hb_mask)) {
+		watchdog_nohz_mon_armed = false;
+		raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock, mflags);
+		cpus_read_unlock();
+		return;
+	}
+	cpumask_copy(&watchdog_nohz_scan_mask, &watchdog_nohz_hb_mask);
+	raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock, mflags);
+
+	cpumask_clear(&watchdog_nohz_stalled_mask);
+
+	for_each_cpu(cpu, &watchdog_nohz_scan_mask) {
+		struct watchdog_nohz_hb_cnt *cnt =
+			per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu);
+		struct watchdog_nohz_hb_mon *mon =
+			per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
+		unsigned long flags;
+		unsigned long beats = 0;
+		bool stalled = false;
+
+		if (!cpu_online(cpu) || !READ_ONCE(mon->registered))
+			continue;
+
+		raw_spin_lock_irqsave(&mon->lock, flags);
+		if (mon->registered) {
+			beats = READ_ONCE(cnt->beats);
+			stalled = watchdog_nohz_hb_check_one(beats,
+							     &mon->saved_beats,
+							     &mon->last_advance_jiffies,
+							     &mon->warned,
+							     jiffies,
+							     secs_to_jiffies(thresh));
+		}
+		raw_spin_unlock_irqrestore(&mon->lock, flags);
+
+		if (stalled && READ_ONCE(mon->registered)) {
+			pr_emerg("nohz_full CPU%u heartbeat stalled for >=%us (beats=%lu, idle_cpu=%d, tick_stopped=%d)\n",
+				 cpu, thresh, beats, idle_cpu(cpu),
+				 tick_nohz_tick_stopped_cpu(cpu));
+			cpumask_set_cpu(cpu, &watchdog_nohz_stalled_mask);
+		}
+	}
+
+	if (!cpumask_empty(&watchdog_nohz_stalled_mask))
+		trigger_cpumask_backtrace(&watchdog_nohz_stalled_mask);
+
+	raw_spin_lock_irqsave(&watchdog_nohz_mask_lock, mflags);
+	if (READ_ONCE(sysctl_watchdog_nohz_thresh) &&
+	    !cpumask_empty(&watchdog_nohz_hb_mask)) {
+		watchdog_nohz_mon_armed = true;
+		mod_timer(&watchdog_nohz_mon_timer, jiffies + HZ);
+	} else {
+		watchdog_nohz_mon_armed = false;
+	}
+	raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock, mflags);
+	cpus_read_unlock();
+}
+
+/**
+ * watchdog_nohz_heartbeat_register - Register a CPU for nohz_full heartbeat monitoring
+ * @cpu: Target CPU number to monitor.
+ *
+ * Registers @cpu for external 1 Hz stall monitoring driven by an unbound
+ * housekeeping workqueue whenever /proc/sys/kernel/watchdog_nohz_thresh is
+ * non-zero. Only a single registrant may be active per CPU at a time.
+ *
+ * Context: Process context. May sleep (acquires cpus_read_lock()). Must not be
+ * called from CPU hotplug callbacks or atomic context.
+ *
+ * Return: 0 on success, -EINVAL if @cpu is out of range, or -EBUSY if @cpu is
+ * already registered.
+ */
+int watchdog_nohz_heartbeat_register(unsigned int cpu)
+{
+	struct watchdog_nohz_hb_cnt *cnt;
+	struct watchdog_nohz_hb_mon *mon;
+	unsigned long flags;
+	bool online;
+
+	might_sleep();
+
+	if (cpu >= nr_cpu_ids || !cpu_possible(cpu))
+		return -EINVAL;
+	cnt = per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu);
+	mon = per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
+
+	cpus_read_lock();
+	raw_spin_lock_irqsave(&mon->lock, flags);
+	if (mon->registered) {
+		raw_spin_unlock_irqrestore(&mon->lock, flags);
+		cpus_read_unlock();
+		return -EBUSY;
+	}
+	mon->saved_beats = READ_ONCE(cnt->beats);
+	mon->last_advance_jiffies = jiffies;
+	mon->warned = false;
+	WRITE_ONCE(mon->registered, true);
+	raw_spin_lock(&watchdog_nohz_mask_lock);
+	online = cpu_online(cpu);
+	if (online) {
+		cpumask_set_cpu(cpu, &watchdog_nohz_hb_mask);
+		if (READ_ONCE(sysctl_watchdog_nohz_thresh))
+			watchdog_nohz_arm_mon_locked();
+	}
+	raw_spin_unlock(&watchdog_nohz_mask_lock);
+	raw_spin_unlock_irqrestore(&mon->lock, flags);
+	cpus_read_unlock();
+	return 0;
+}
+EXPORT_SYMBOL_GPL(watchdog_nohz_heartbeat_register);
+
+/**
+ * watchdog_nohz_heartbeat_unregister - Unregister a CPU from nohz_full heartbeat monitoring
+ * @cpu: Target CPU number to stop monitoring.
+ *
+ * Disarms heartbeat monitoring for @cpu and flushes any in-flight monitor
+ * work item before returning. Safe to call on an unregistered CPU (no-op).
+ *
+ * Context: Process context. May sleep (calls flush_work()). Must not be called
+ * from CPU hotplug callbacks or while holding cpus_read_lock(), as the monitor
+ * work item acquires cpus_read_lock() (ABBA deadlock).
+ */
+void watchdog_nohz_heartbeat_unregister(unsigned int cpu)
+{
+	struct watchdog_nohz_hb_mon *mon;
+	unsigned long flags;
+	bool was_registered;
+
+	might_sleep();
+
+	if (cpu >= nr_cpu_ids || !cpu_possible(cpu))
+		return;
+	mon = per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
+	raw_spin_lock_irqsave(&mon->lock, flags);
+	was_registered = mon->registered;
+	WRITE_ONCE(mon->registered, false);
+	mon->warned = false;
+	raw_spin_lock(&watchdog_nohz_mask_lock);
+	cpumask_clear_cpu(cpu, &watchdog_nohz_hb_mask);
+	raw_spin_unlock(&watchdog_nohz_mask_lock);
+	raw_spin_unlock_irqrestore(&mon->lock, flags);
+
+	/* Ensure no in-flight monitor work still targets this CPU. */
+	if (was_registered)
+		flush_work(&watchdog_nohz_mon_work);
+}
+EXPORT_SYMBOL_GPL(watchdog_nohz_heartbeat_unregister);
+
+static void watchdog_nohz_heartbeat_rearm_cpu(unsigned int cpu, bool online)
+{
+	struct watchdog_nohz_hb_cnt *cnt = per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu);
+	struct watchdog_nohz_hb_mon *mon = per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&mon->lock, flags);
+	if (mon->registered) {
+		mon->saved_beats = READ_ONCE(cnt->beats);
+		mon->last_advance_jiffies = jiffies;
+		mon->warned = false;
+	}
+	raw_spin_lock(&watchdog_nohz_mask_lock);
+	if (online && mon->registered) {
+		cpumask_set_cpu(cpu, &watchdog_nohz_hb_mask);
+		if (READ_ONCE(sysctl_watchdog_nohz_thresh))
+			watchdog_nohz_arm_mon_locked();
+	} else {
+		cpumask_clear_cpu(cpu, &watchdog_nohz_hb_mask);
+	}
+	raw_spin_unlock(&watchdog_nohz_mask_lock);
+	raw_spin_unlock_irqrestore(&mon->lock, flags);
+}
+
+static int watchdog_nohz_hb_online_cpu(unsigned int cpu)
+{
+	watchdog_nohz_heartbeat_rearm_cpu(cpu, true);
+	return 0;
+}
+
+static int watchdog_nohz_hb_offline_cpu(unsigned int cpu)
+{
+	watchdog_nohz_heartbeat_rearm_cpu(cpu, false);
+	return 0;
+}
+
+/**
+ * watchdog_nohz_heartbeat_kick - Advance the current CPU's nohz_full heartbeat counter
+ *
+ * Lockless single-writer update intended for pinned polling loops running on
+ * a registered CPU. Callers must ensure the task cannot migrate away from the
+ * registered CPU (e.g., via migrate_disable(), preemption disabled, or a
+ * single-CPU affinity mask) while kicking.
+ *
+ * Context: Any context on the registered CPU. Does not sleep.
+ */
+void watchdog_nohz_heartbeat_kick(void)
+{
+	unsigned long *beats = raw_cpu_ptr(&watchdog_nohz_hb_cnts.beats);
+
+	/*
+	 * Callers are pinned polling loops on an isolated nohz_full CPU;
+	 * use raw_cpu_ptr() + WRITE_ONCE() so single-writer updates incur no
+	 * atomic RMW overhead or CONFIG_DEBUG_PREEMPT warnings.
+	 */
+	WRITE_ONCE(*beats, *beats + 1);
+}
+EXPORT_SYMBOL_GPL(watchdog_nohz_heartbeat_kick);
+
+/**
+ * watchdog_nohz_heartbeat_thresh - Return the configured nohz_full heartbeat timeout
+ *
+ * Context: Any context. Does not sleep.
+ *
+ * Return: Current /proc/sys/kernel/watchdog_nohz_thresh timeout in seconds, or
+ * 0 if nohz_full heartbeat monitoring is disabled.
+ */
+unsigned int watchdog_nohz_heartbeat_thresh(void)
+{
+	return READ_ONCE(sysctl_watchdog_nohz_thresh);
+}
+EXPORT_SYMBOL_GPL(watchdog_nohz_heartbeat_thresh);
+
+#if IS_ENABLED(CONFIG_KUNIT)
+VISIBLE_IF_KUNIT bool watchdog_nohz_heartbeat_is_registered(unsigned int cpu)
+{
+	if (cpu >= nr_cpu_ids || !cpu_possible(cpu))
+		return false;
+	return READ_ONCE(per_cpu_ptr(&watchdog_nohz_hb_mons, cpu)->registered);
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_nohz_heartbeat_is_registered);
+
+VISIBLE_IF_KUNIT unsigned long watchdog_nohz_heartbeat_read_beats(unsigned int cpu)
+{
+	if (cpu >= nr_cpu_ids || !cpu_possible(cpu))
+		return 0;
+	return READ_ONCE(per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu)->beats);
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_nohz_heartbeat_read_beats);
+#endif
+
 /*
  * These functions can be overridden based on the configured hardlockdup detector.
  *
@@ -1422,6 +1774,73 @@ static int proc_watchdog_cpumask(const struct ctl_table *table, int write,
 }
 
 static const int sixty = 60;
+static const int six_hundred = 600;
+
+static int proc_watchdog_nohz_thresh(const struct ctl_table *table, int write,
+				     void *buffer, size_t *lenp, loff_t *ppos)
+{
+	unsigned int val;
+	const struct ctl_table tmp = {
+		.procname	= table->procname,
+		.data		= &val,
+		.maxlen		= sizeof(val),
+		.mode		= table->mode,
+		.extra1		= table->extra1,
+		.extra2		= table->extra2,
+	};
+	unsigned long mflags;
+	unsigned int old_val;
+	int err;
+
+	mutex_lock(&watchdog_mutex);
+	old_val = READ_ONCE(sysctl_watchdog_nohz_thresh);
+	val = old_val;
+	err = proc_douintvec_minmax(&tmp, write, buffer, lenp, ppos);
+	if (!err && write) {
+		if (!val) {
+			raw_spin_lock_irqsave(&watchdog_nohz_mask_lock, mflags);
+			WRITE_ONCE(sysctl_watchdog_nohz_thresh, 0);
+			raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock,
+						   mflags);
+			timer_delete_sync(&watchdog_nohz_mon_timer);
+			cancel_work_sync(&watchdog_nohz_mon_work);
+			raw_spin_lock_irqsave(&watchdog_nohz_mask_lock, mflags);
+			watchdog_nohz_mon_armed = false;
+			raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock,
+						   mflags);
+		} else if (!old_val || val < old_val) {
+			unsigned int cpu;
+
+			/*
+			 * Rearm online CPUs under cpus_read_lock() before
+			 * publishing a lowered threshold under
+			 * watchdog_nohz_mask_lock so an in-flight scan cannot
+			 * fire spuriously against stale timestamps.
+			 */
+			cpus_read_lock();
+			for_each_online_cpu(cpu)
+				watchdog_nohz_heartbeat_rearm_cpu(cpu, true);
+			raw_spin_lock_irqsave(&watchdog_nohz_mask_lock, mflags);
+			WRITE_ONCE(sysctl_watchdog_nohz_thresh, val);
+			if (!cpumask_empty(&watchdog_nohz_hb_mask))
+				watchdog_nohz_arm_mon_locked();
+			raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock,
+						   mflags);
+			cpus_read_unlock();
+		} else {
+			cpus_read_lock();
+			raw_spin_lock_irqsave(&watchdog_nohz_mask_lock, mflags);
+			WRITE_ONCE(sysctl_watchdog_nohz_thresh, val);
+			if (!cpumask_empty(&watchdog_nohz_hb_mask))
+				watchdog_nohz_arm_mon_locked();
+			raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock,
+						   mflags);
+			cpus_read_unlock();
+		}
+	}
+	mutex_unlock(&watchdog_mutex);
+	return err;
+}
 
 static const struct ctl_table watchdog_sysctls[] = {
 	{
@@ -1449,6 +1868,15 @@ static const struct ctl_table watchdog_sysctls[] = {
 		.mode		= 0644,
 		.proc_handler	= proc_watchdog_cpumask,
 	},
+	{
+		.procname	= "watchdog_nohz_thresh",
+		.data		= &sysctl_watchdog_nohz_thresh,
+		.maxlen		= sizeof(unsigned int),
+		.mode		= 0644,
+		.proc_handler	= proc_watchdog_nohz_thresh,
+		.extra1		= SYSCTL_ZERO,
+		.extra2		= (void *)&six_hundred,
+	},
 #ifdef CONFIG_SOFTLOCKUP_DETECTOR
 	{
 		.procname       = "soft_watchdog",
@@ -1616,6 +2044,11 @@ void __init lockup_detector_init(void)
 	cpumask_copy(&watchdog_cpumask,
 		     housekeeping_cpumask(HK_TYPE_TIMER));
 
+	cpuhp_setup_state_nocalls(CPUHP_AP_ONLINE_DYN,
+				  "watchdog/nohz_hb:online",
+				  watchdog_nohz_hb_online_cpu,
+				  watchdog_nohz_hb_offline_cpu);
+
 	if (!watchdog_hardlockup_probe())
 		watchdog_hardlockup_available = true;
 	else
-- 
2.32.0


