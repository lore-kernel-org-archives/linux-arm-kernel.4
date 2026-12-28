Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F68606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 11:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=txu5Nta0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9PC1Lm4OWA+InsH9ip0JCHLmO4yq5XP9IEPy1i5pSPI=; b=txu5Nta066K5lK
	h3hKtrbgMLZBNzLwEBlx2VpHo8Bpm2/UIQfeVKwV6Bng051WpBbQA9wzJUE3myOsB2dvGPvcDuzYs
	eA9IlOV7RdI4winqTWy3zkMGzW1unWO5QptT8szNDEXH1SBTgA7mEOWPEkCApghcNIxp5h/GsEVkN
	g2oFxvRA1MdqwqT2qnHMikRU3GhrhUr0IeVZkfT9L760PbY7OtaEuS20Jk5miXxM/qMl5V51rlIW/
	htYCsX8rlU05jZ4wkXbN70NYENuhUO4IZBm+3fBGmfSbHYFPXWdl9NhXlcLqIsD3EiDf0GsI+mc8t
	rcUo0FzCMt3Ii4IVh0yQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8sH-000000027Bk-3Evs;
	Mon, 28 Dec 2026 11:26:45 +0000
Received: from mail-pj1-f51.google.com ([209.85.216.51])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8sF-000000027Ac-3MHI
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 11:26:44 +0000
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so2399440a91.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 03:26:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457203; x=1799062003;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9PC1Lm4OWA+InsH9ip0JCHLmO4yq5XP9IEPy1i5pSPI=;
        b=RY4CTHCsD16rcCLICv1Ld247hljaUn/ZFejB+/bu5HmoQUqzMdTroTk3L8CpvDjdL/
         xrjXqcaEmb1uRjksiwaW9N8y15m6WKWi1f5O2uijzyIeypkYmaRPOr9kotdk41G+YIIs
         FDhqQxdiivK590I7Ddg5fjJYSx1cRLNFsq8ZekeE/xmyg3r2OgBx7+51qpITpprCfWDk
         ATxyuaCFxSev3xxy724qe8H8SFo0sRCfnQRSM2vGhvb/2/TTWLG8i4tvXoWFOuiCgx1g
         plhxqm3YUIEHfae4ywx6ZINTnFZEmUoqRMxnBOuwsm48zucMNMsYgPfSnU5RvieJimXM
         qQEw==
X-Forwarded-Encrypted: i=1; AL+hErGPAXJK/bunooPEvEWiDYt3uckMwoZROtWr2x5qDSVI21BoaSiQA1do/fXqcPlZEkurya1w/d+ELf0LNVdYSuuq@lists.infradead.org
X-Gm-Message-State: AB4q+uEH+B6XxcKIzSEuXIQsbusuS2j0DHPfrwq/OP85Wif0IlQvfy6L
	ZVitGdqgbeHhhimy4n7dGd+AWPX5RAdNfBsyNZyaSBE9ydk7jWp/qKWI
X-Gm-Gg: AZFdTZesyedOG3En2AUhIYXA/KeX4Ebw/5aqVkWlS091HdmH0+G8KDZQokDexkFBD2U
	zqAxilr+3qYASQCiXyLWHsQwQ+S9xN4wrWoDES4zZymT1vvvBXVmz4fElAzqALIl+uRF0qilI6w
	T488Fihb0w59TyhUgSSGk+8lLSkoif1qThy3n7bzyMrz/NswT/OpaNb71yyW9rN6wBOcJmPv6QY
	RFK5fT0JkDsgE7oNnxCMdBGae1CSk8T/Aaydm/jIiQzzJ5+kfDfRAWuSBebIyhrWMkJHbXbiG1N
	rHB+X7zDvHE2zJjZmaWepkXL1VPE0jYcwhk5S6bAUBocqpkOFJcU3zAlzCxNPiTwxxhUHn+e3v7
	wo/shFYNv1QCrcDWc/B723lgoAsqphFms/MVT03yxbqcD3Uuhnea2jTrEOKw5npTxtW7b8fpDqP
	bdcbqTq2ZPbOBlZsblsiGsTIRylbK3sdG+bLpJSFX2NzNXF/gGYvO3xyFNw3rYafdJIumkOCHUd
	eoT0ahdHz6ZFwMtgSFtBTkDOpAByuRhnMgh0wigUcBy1ovk0sbiEJXmKVftNiXWwTlKFyMhIJVl
	lWnyFSDhynniE3cmuvy4ocNx7lqTBpdgIHlekrtT8rE9+UOo/0Srj9tEBXgT7RHbpMiC+qlW0cB
	e
X-Received: by 2002:a17:90b:4a8a:b0:3b0:9cc6:62c1 with SMTP id 98e67ed59e1d1-3bbbbbcde54mr16318456a91.63.1798457202548;
        Mon, 28 Dec 2026 03:26:42 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm15611552a91.7.2026.12.28.03.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:26:42 -0800 (PST)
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
Subject: [PATCH v2 6/7] watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat monitor
Date: Mon, 28 Dec 2026 19:23:08 +0800
Message-Id: <20261228112309.71726-7-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228112309.71726-1-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-1-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_032643_859367_40E4D1D3 
X-CRM114-Status: GOOD (  19.42  )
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
   zero atomic RMW or tick/NMI jitter, scanning only a hotplug-gated
   registered cpumask and deferring cross-CPU backtraces to a workqueue
   so hardirq execution stays bounded.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 Documentation/admin-guide/sysctl/kernel.rst |  15 ++
 include/linux/nmi.h                         |  19 ++
 kernel/watchdog.c                           | 275 +++++++++++++++++++-
 3 files changed, 308 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/sysctl/kernel.rst b/Documentation/admin-guide/sysctl/kernel.rst
index 50b3ca72c473..4375902fa4ad 100644
--- a/Documentation/admin-guide/sysctl/kernel.rst
+++ b/Documentation/admin-guide/sysctl/kernel.rst
@@ -1758,3 +1758,18 @@ The counter resets automatically whenever hrtimer interrupts advance.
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
+``watchdog_nohz_heartbeat_register()``. A housekeeping delayed workqueue
+polls registered per-CPU cacheline-aligned counters at 1 Hz independently
+of ``watchdog_thresh`` without injecting timer ticks or NMI interrupts
+onto the isolated CPU until a stall is detected, at which point a
+cross-CPU backtrace is triggered.
+
+Valid values are 0 through 600 (default: 0, disabled).
diff --git a/include/linux/nmi.h b/include/linux/nmi.h
index 805449f1fa79..497d49ce03f7 100644
--- a/include/linux/nmi.h
+++ b/include/linux/nmi.h
@@ -102,9 +102,28 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs);
 #if IS_ENABLED(CONFIG_KUNIT)
 bool watchdog_touch_budget_allow(bool hrint_advanced, unsigned int *consec,
 				 unsigned int budget, bool in_debugger);
+bool watchdog_is_illegal_wfi_suspect(int idle, bool tick_stopped);
 #endif
 #endif
 
+#if defined(CONFIG_LOCKUP_DETECTOR)
+void watchdog_nohz_heartbeat_register(unsigned int cpu);
+void watchdog_nohz_heartbeat_unregister(unsigned int cpu);
+void watchdog_nohz_heartbeat_kick(void);
+#if IS_ENABLED(CONFIG_KUNIT)
+bool watchdog_nohz_hb_check_one(u64 cur_beats, u64 *saved_beats,
+				unsigned long *last_jiffies, bool *warned,
+				unsigned long now_jiffies,
+				unsigned long thresh_jiffies);
+bool watchdog_nohz_heartbeat_is_registered(unsigned int cpu);
+u64 watchdog_nohz_heartbeat_read_beats(unsigned int cpu);
+#endif
+#else
+static inline void watchdog_nohz_heartbeat_register(unsigned int cpu) { }
+static inline void watchdog_nohz_heartbeat_unregister(unsigned int cpu) { }
+static inline void watchdog_nohz_heartbeat_kick(void) { }
+#endif
+
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_PERF)
 extern void hardlockup_detector_perf_stop(void);
 extern void hardlockup_detector_perf_restart(void);
diff --git a/kernel/watchdog.c b/kernel/watchdog.c
index a323597bae13..3a48c3583ce7 100644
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
@@ -300,6 +301,15 @@ static bool watchdog_hardlockup_consume_touch(unsigned int cpu,
 	return false;
 }
 
+#if IS_ENABLED(CONFIG_KUNIT)
+VISIBLE_IF_KUNIT bool watchdog_is_illegal_wfi_suspect(int idle,
+						      bool tick_stopped)
+{
+	return !idle && !tick_stopped;
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_is_illegal_wfi_suspect);
+#endif
+
 static void watchdog_hardlockup_kick(void)
 {
 	int new_interrupts;
@@ -385,7 +395,16 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	 * get the message about the lockup out.
 	 */
 	this_cpu = smp_processor_id();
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
@@ -421,6 +440,224 @@ static inline void watchdog_hardlockup_reset_touch_state(unsigned int cpu) { }
 
 #endif /* !CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
+/*
+ * Split the isolated nohz_full writer counter (beats) from the housekeeping
+ * monitor state (lock, saved_beats, last_advance_jiffies, registered, warned)
+ * onto separate SMP cache lines so 1 Hz housekeeping updates never dirty or
+ * invalidate the isolated CPU's L1D cache line.
+ */
+struct watchdog_nohz_hb_cnt {
+	u64 beats;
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
+static unsigned int __read_mostly sysctl_watchdog_nohz_thresh;
+static DEFINE_PER_CPU(struct watchdog_nohz_hb_cnt, watchdog_nohz_hb_cnts);
+static DEFINE_PER_CPU(struct watchdog_nohz_hb_mon, watchdog_nohz_hb_mons) = {
+	.lock = __RAW_SPIN_LOCK_UNLOCKED(watchdog_nohz_hb_mons.lock),
+};
+
+static DEFINE_RAW_SPINLOCK(watchdog_nohz_mask_lock);
+static cpumask_t watchdog_nohz_hb_mask;
+
+static void watchdog_nohz_mon_workfn(struct work_struct *work);
+static DECLARE_DELAYED_WORK(watchdog_nohz_mon_work, watchdog_nohz_mon_workfn);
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
+static void watchdog_nohz_mon_workfn(struct work_struct *work)
+{
+	unsigned int thresh = READ_ONCE(sysctl_watchdog_nohz_thresh);
+	cpumask_t scan_mask;
+	unsigned long mflags;
+	unsigned int cpu;
+	bool keep_polling;
+
+	if (!thresh)
+		return;
+
+	raw_spin_lock_irqsave(&watchdog_nohz_mask_lock, mflags);
+	if (cpumask_empty(&watchdog_nohz_hb_mask)) {
+		raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock, mflags);
+		return;
+	}
+	cpumask_copy(&scan_mask, &watchdog_nohz_hb_mask);
+	raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock, mflags);
+
+	for_each_cpu(cpu, &scan_mask) {
+		struct watchdog_nohz_hb_cnt *cnt =
+			per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu);
+		struct watchdog_nohz_hb_mon *mon =
+			per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
+		unsigned long cpu_now = jiffies;
+		unsigned long flags;
+		bool stalled = false;
+		u64 beats = 0;
+
+		if (!READ_ONCE(mon->registered))
+			continue;
+
+		raw_spin_lock_irqsave(&mon->lock, flags);
+		if (mon->registered) {
+			beats = READ_ONCE(cnt->beats);
+			stalled = watchdog_nohz_hb_check_one(beats,
+							     &mon->saved_beats,
+							     &mon->last_advance_jiffies,
+							     &mon->warned,
+							     cpu_now,
+							     secs_to_jiffies(thresh));
+		}
+		raw_spin_unlock_irqrestore(&mon->lock, flags);
+
+		if (stalled) {
+			pr_emerg("nohz_full CPU%u heartbeat stalled for >=%us (beats=%llu, idle_cpu=%d, tick_stopped=%d)\n",
+				 cpu, thresh, beats, idle_cpu(cpu),
+				 tick_nohz_tick_stopped_cpu(cpu));
+			if (cpu_online(cpu) && READ_ONCE(mon->registered))
+				trigger_single_cpu_backtrace(cpu);
+		}
+	}
+
+	raw_spin_lock_irqsave(&watchdog_nohz_mask_lock, mflags);
+	keep_polling = READ_ONCE(sysctl_watchdog_nohz_thresh) &&
+		       !cpumask_empty(&watchdog_nohz_hb_mask);
+	raw_spin_unlock_irqrestore(&watchdog_nohz_mask_lock, mflags);
+
+	if (keep_polling)
+		schedule_delayed_work(&watchdog_nohz_mon_work, HZ);
+}
+
+void watchdog_nohz_heartbeat_register(unsigned int cpu)
+{
+	struct watchdog_nohz_hb_cnt *cnt;
+	struct watchdog_nohz_hb_mon *mon;
+	unsigned long flags;
+	bool online;
+
+	if (cpu >= nr_cpu_ids)
+		return;
+	cnt = per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu);
+	mon = per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
+	raw_spin_lock_irqsave(&mon->lock, flags);
+	mon->saved_beats = READ_ONCE(cnt->beats);
+	mon->last_advance_jiffies = jiffies;
+	mon->warned = false;
+	WRITE_ONCE(mon->registered, true);
+	raw_spin_lock(&watchdog_nohz_mask_lock);
+	online = cpu_online(cpu);
+	if (online)
+		cpumask_set_cpu(cpu, &watchdog_nohz_hb_mask);
+	raw_spin_unlock(&watchdog_nohz_mask_lock);
+	raw_spin_unlock_irqrestore(&mon->lock, flags);
+
+	if (online && READ_ONCE(sysctl_watchdog_nohz_thresh))
+		schedule_delayed_work(&watchdog_nohz_mon_work, HZ);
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
+	raw_spin_lock(&watchdog_nohz_mask_lock);
+	cpumask_clear_cpu(cpu, &watchdog_nohz_hb_mask);
+	raw_spin_unlock(&watchdog_nohz_mask_lock);
+	raw_spin_unlock_irqrestore(&mon->lock, flags);
+}
+EXPORT_SYMBOL_GPL(watchdog_nohz_heartbeat_unregister);
+
+static void watchdog_nohz_heartbeat_rearm_cpu(unsigned int cpu, bool online)
+{
+	struct watchdog_nohz_hb_cnt *cnt = per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu);
+	struct watchdog_nohz_hb_mon *mon = per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
+	unsigned long flags;
+	bool active = false;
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
+		active = true;
+	} else {
+		cpumask_clear_cpu(cpu, &watchdog_nohz_hb_mask);
+	}
+	raw_spin_unlock(&watchdog_nohz_mask_lock);
+	raw_spin_unlock_irqrestore(&mon->lock, flags);
+
+	if (active && READ_ONCE(sysctl_watchdog_nohz_thresh))
+		schedule_delayed_work(&watchdog_nohz_mon_work, HZ);
+}
+
+void watchdog_nohz_heartbeat_kick(void)
+{
+	u64 *beats = raw_cpu_ptr(&watchdog_nohz_hb_cnts.beats);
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
+#if IS_ENABLED(CONFIG_KUNIT)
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
+	return READ_ONCE(per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu)->beats);
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_nohz_heartbeat_read_beats);
+#endif
+
 /*
  * These functions can be overridden based on the configured hardlockdup detector.
  *
@@ -1115,6 +1352,7 @@ static void softlockup_start_all(void)
 
 int lockup_detector_online_cpu(unsigned int cpu)
 {
+	watchdog_nohz_heartbeat_rearm_cpu(cpu, true);
 	if (cpumask_test_cpu(cpu, &watchdog_allowed_mask))
 		watchdog_enable(cpu);
 	return 0;
@@ -1122,6 +1360,7 @@ int lockup_detector_online_cpu(unsigned int cpu)
 
 int lockup_detector_offline_cpu(unsigned int cpu)
 {
+	watchdog_nohz_heartbeat_rearm_cpu(cpu, false);
 	if (cpumask_test_cpu(cpu, &watchdog_allowed_mask))
 		watchdog_disable(cpu);
 	return 0;
@@ -1336,6 +1575,31 @@ static int proc_watchdog_cpumask(const struct ctl_table *table, int write,
 }
 
 static const int sixty = 60;
+static const int six_hundred = 600;
+
+static int proc_watchdog_nohz_thresh(const struct ctl_table *table, int write,
+				     void *buffer, size_t *lenp, loff_t *ppos)
+{
+	unsigned int old_val, new_val;
+	int err;
+
+	mutex_lock(&watchdog_mutex);
+	old_val = READ_ONCE(sysctl_watchdog_nohz_thresh);
+	err = proc_douintvec_minmax(table, write, buffer, lenp, ppos);
+	new_val = READ_ONCE(sysctl_watchdog_nohz_thresh);
+	if (!err && write) {
+		if (!new_val) {
+			cancel_delayed_work(&watchdog_nohz_mon_work);
+		} else if (!old_val || new_val < old_val) {
+			unsigned int cpu;
+
+			for_each_online_cpu(cpu)
+				watchdog_nohz_heartbeat_rearm_cpu(cpu, true);
+		}
+	}
+	mutex_unlock(&watchdog_mutex);
+	return err;
+}
 
 static const struct ctl_table watchdog_sysctls[] = {
 	{
@@ -1363,6 +1627,15 @@ static const struct ctl_table watchdog_sysctls[] = {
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
-- 
2.32.0


