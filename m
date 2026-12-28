Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84222606A689
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 22:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ijCruxrn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ANcVbpmPFMKnoxJTUjTAbS9QJ1xzQ9pm6DTTy9/HLjA=; b=ijCruxrn8OVT8N
	/iJjM6eVCriN0iq4RxhZVXlcU3caj717a7Kpyr8YuOfrVkQk6JtrMDdkCJeT0Le7xeMWv5DWAwRjQ
	MhHaoP4AtUWhjXPgzeoO45t6QrqLPP3gfXKcMlB7oDlj+EzoAurGC0z/Xd9Fm7du8FjzxiU9NhN2M
	2ACjzMTHNVFI7kCnb9DmyaD2+V71vWhgDPS9ggq3TThTIVzKST0N9rKpyRRLi9tH9Hiwx/QXdbkUA
	6d7zzsFjAHrWH47tDZgxg0dvcVueQGu24HRiZtjt49I84PMyfZLJNMXx1YjhsWiG3ydqFriJX3mEP
	mApybqRKcCGAQ6Vzk4dQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJcy-000000036e9-1K65;
	Mon, 28 Dec 2026 22:55:40 +0000
Received: from mail-pl1-f176.google.com ([209.85.214.176])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJcu-000000036cM-0h7S
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 22:55:37 +0000
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f7a7d28898so33180755ad.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 14:55:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498535; x=1799103335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ANcVbpmPFMKnoxJTUjTAbS9QJ1xzQ9pm6DTTy9/HLjA=;
        b=mOrlz9oZO+lFdnWSpwKhod0c1gPeUc45v0b/VPAmtXkgWqrwEMotV733RGLmqYdxLa
         egpioRahKgCXcxUGVyzSQ3nbDmDJAOEcKljEUHHR2rbAxbD0lMczgEFYpU/+9yqYsml3
         m/86Ld5Tp6iooPf14NMF24hqBVRs/yEkiiL3uUU0L0RKy8/4YT3QSkG+zF7OLc7xyyZV
         KzNH+uZdCqYj21hBdQ4yFw6FcZ7G+ueThXsVwziXPzilrZ02DA0jE51jyJDtJweAFdbL
         h/WiXqkJYDlB3LCJZroVkI1vixqTDkg1+hCxC19sMtHi8fjYvezFQlZAKvQGt/xERTVQ
         vlgQ==
X-Forwarded-Encrypted: i=1; AL+hErFn7VAucJRjwLKq1puzFCoTD8+XgnV/Q+HmcylnWnmtPfeEhzzKB9BS8VoVJ+7UgB5Q0EzjjHlmua+fV1iWu1of@lists.infradead.org
X-Gm-Message-State: AB4q+uGxoBQhdXqkxhY56yTzMYdfyPV75AHtueJyIqQ0xIefJvDpoU/o
	WfEwLT/j0mJaaXt9nMf4bkJphf4xITUfzW7LsdMBesNZncMEErtwM4z6
X-Gm-Gg: AZFdTZe1xkOBUHOzqJZ8ezMRI1ykhqUNynwWoiZPjqlmKBB2sLdSr+P380ipEvmypeY
	QjAEt5FGeikkjjEQZRtNNg5UTfvxJuVQ6vhi7TuRXR+0aDk8VS1CvWpG7Jf647MTXmru+BBkTvy
	6juz3b13ezEdPwSeI5KujISAZPvkdAGBSPWUcDSKI57Eak0BWHjwF6wjijLcU6BHDxPoDAJ16Fe
	YifsnSYXJXK4a6m749cbc+2FRLj/QUh+biyjn579MSSFPmGYVytwxJflD6ZVVIBlUDLAcYMb/4w
	TIfZG8IIrQruIOpvu8okmi4T58asxYE2UAyg+gI9LrCHd507wr8PDQaaUaY+svWHMTXufPJiD2b
	Uhkio5skU9lQVBbIlh/3V8bmNKqtvEXXzx2FCkPDCpqg5/hMqEoYMMI/4ZR+jNnCEg/fgALXrju
	anqerXqNXMgERXUjKi5OUT8NTRcLiTHaj9IxdoQeAof0rHUmhKBNkF+Amv8B2a/vBRc2UwVQ7pS
	fmQZBJ82k6kCGGIZavx5fkY+hSYIjEAc+WClJC87Tibkv5dPH93lxePQdZ0oJDT6ImsgvJVtl76
	8VyszkRZltBsqBlnUnKmrpSHwWjhOyJ1RKuM4ZifTcBgH1zKqeTK7/bmBh+lczLgNb29yL5H6sk
	m
X-Received: by 2002:a17:902:d2c5:b0:2f7:58be:d913 with SMTP id d9443c01a7336-2f77215fda5mr192771565ad.50.1798498534635;
        Mon, 28 Dec 2026 14:55:34 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm178314165ad.53.2026.12.28.14.55.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:55:34 -0800 (PST)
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
Subject: [PATCH v3 1/7] watchdog: add touch budget limit to detect touch_nmi_watchdog() livelocks
Date: Tue, 29 Dec 2026 06:55:06 +0800
Message-Id: <20261228225512.92926-2-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228225512.92926-1-xiehongyu1@kylinos.cn>
References: <20261228225512.92926-1-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_145536_218736_4166DF8B 
X-CRM114-Status: GOOD (  25.12  )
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

Currently, if kernel code loops with interrupts disabled while
repeatedly calling touch_nmi_watchdog(), watchdog_hardlockup_check()
unconditionally resets hrtimer_interrupts_saved and returns without
ever reporting a hardlockup. This creates a livelock blind spot where
the detector appears active yet remains blind to stuck slow-path loops.

Introduce a per-CPU consecutive touch exemption counter
(watchdog_hardlockup_touch_consec) bounded by a new sysctl
/proc/sys/kernel/watchdog_touch_budget and boot parameter
watchdog_touch_budget= (range 0..100, default: 0 to preserve legacy
unlimited touch_nmi_watchdog() semantics opt-in). When set to a non-zero
value, exemptions are scaled by watchdog_hardlockup_miss_thresh so the
budget measures full watchdog_thresh intervals consistently across both
buddy and perf detectors, and active KGDB debugger sessions remain
automatically exempted. The counter resets whenever real
hrtimer_interrupts progress is observed. Once consecutive exemptions
without hrtimer progress exceed the budget, log exhaustion and proceed
directly to standard hardlockup reporting and stack dump.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         |   9 +
 Documentation/admin-guide/sysctl/kernel.rst   |  17 ++
 include/linux/nmi.h                           |   4 +
 kernel/watchdog.c                             | 204 ++++++++++++++++--
 4 files changed, 217 insertions(+), 17 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 674db46c694d..a8a29f046812 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -8615,6 +8615,15 @@ Kernel parameters
 			disables both lockup detectors. Default is 10
 			seconds.
 
+	watchdog_touch_budget=
+			[KNL]
+			Format: <uint>
+			Maximum number of consecutive watchdog_thresh intervals
+			exempted by touch_nmi_watchdog() without any hrtimer
+			interrupt progress (0..100, default 0). Setting 0
+			preserves legacy unlimited exemptions; applies when
+			CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER is enabled.
+
 	workqueue.unbound_cpus=
 			[KNL,SMP] Specify to constrain one or some CPUs
 			to use in unbound workqueues.
diff --git a/Documentation/admin-guide/sysctl/kernel.rst b/Documentation/admin-guide/sysctl/kernel.rst
index 608055d7ccc4..50b3ca72c473 100644
--- a/Documentation/admin-guide/sysctl/kernel.rst
+++ b/Documentation/admin-guide/sysctl/kernel.rst
@@ -1741,3 +1741,20 @@ is 10 seconds.
 
 The softlockup threshold is (``2 * watchdog_thresh``). Setting this
 tunable to zero will disable lockup detection altogether.
+
+
+watchdog_touch_budget
+=====================
+
+Maximum number of consecutive ``watchdog_thresh`` intervals that
+``touch_nmi_watchdog()`` may suppress without observing any hrtimer
+interrupt progress on the target CPU (available when
+``CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER`` is enabled). Setting a
+non-zero budget prevents buggy IRQ-disabled loops that repeatedly call
+``touch_nmi_watchdog()`` from blinding the hardlockup detector
+indefinitely.
+
+The counter resets automatically whenever hrtimer interrupts advance.
+Valid values are 0 through 100 (default: 0). The default value 0
+preserves legacy unlimited exemptions; KGDB debugger sessions are
+exempted automatically.
diff --git a/include/linux/nmi.h b/include/linux/nmi.h
index af69712df5f4..805449f1fa79 100644
--- a/include/linux/nmi.h
+++ b/include/linux/nmi.h
@@ -99,6 +99,10 @@ static inline void arch_touch_nmi_watchdog(void) { }
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
 void watchdog_hardlockup_touch_cpu(unsigned int cpu);
 void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs);
+#if IS_ENABLED(CONFIG_KUNIT)
+bool watchdog_touch_budget_allow(bool hrint_advanced, unsigned int *consec,
+				 unsigned int budget, bool in_debugger);
+#endif
 #endif
 
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_PERF)
diff --git a/kernel/watchdog.c b/kernel/watchdog.c
index b75564260562..f9fb8223b7e4 100644
--- a/kernel/watchdog.c
+++ b/kernel/watchdog.c
@@ -17,7 +17,9 @@
 #include <linux/irq.h>
 #include <linux/irqdesc.h>
 #include <linux/kernel_stat.h>
+#include <linux/kgdb.h>
 #include <linux/kvm_para.h>
+#include <kunit/visibility.h>
 #include <linux/math64.h>
 #include <linux/mm.h>
 #include <linux/module.h>
@@ -142,11 +144,40 @@ __setup("nmi_watchdog=", hardlockup_panic_setup);
 
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
 
+/*
+ * Maximum number of consecutive hardlockup watchdog_thresh intervals exempted
+ * by touch_nmi_watchdog() without any intervening hrtimer progress.
+ * Default 0 preserves legacy unlimited touch exemptions (opt-in).
+ */
+static unsigned int __read_mostly sysctl_watchdog_touch_budget;
+
+static int __init watchdog_touch_budget_setup(char *str)
+{
+	unsigned int val;
+
+	if (!kstrtouint(str, 0, &val) && val <= 100)
+		sysctl_watchdog_touch_budget = val;
+	return 1;
+}
+__setup("watchdog_touch_budget=", watchdog_touch_budget_setup);
+
+static inline bool watchdog_kgdb_active(void)
+{
+#ifdef CONFIG_KGDB
+	return atomic_read(&kgdb_active) != -1;
+#else
+	return false;
+#endif
+}
+
 static DEFINE_PER_CPU(atomic_t, hrtimer_interrupts);
 static DEFINE_PER_CPU(int, hrtimer_interrupts_saved);
 static DEFINE_PER_CPU(int, hrtimer_interrupts_missed);
 static DEFINE_PER_CPU(bool, watchdog_hardlockup_warned);
 static DEFINE_PER_CPU(bool, watchdog_hardlockup_touched);
+static DEFINE_PER_CPU(bool, watchdog_hardlockup_buddy_grace);
+static DEFINE_PER_CPU(unsigned int, watchdog_hardlockup_touch_consec);
+static DEFINE_PER_CPU(bool, watchdog_hardlockup_touch_exhausted);
 static unsigned long hard_lockup_nmi_warn;
 
 notrace void arch_touch_nmi_watchdog(void)
@@ -164,38 +195,142 @@ EXPORT_SYMBOL(arch_touch_nmi_watchdog);
 
 void watchdog_hardlockup_touch_cpu(unsigned int cpu)
 {
-	per_cpu(watchdog_hardlockup_touched, cpu) = true;
+	/*
+	 * Internal buddy-ring hotplug handoff grace touch: grant a baseline
+	 * reset on the next buddy check without consuming the target CPU's
+	 * touch_nmi_watchdog() livelock budget.
+	 */
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu), true);
 }
 
-static void watchdog_hardlockup_update_reset(unsigned int cpu)
+static void watchdog_hardlockup_reset_touch_state(unsigned int cpu)
 {
-	int hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu), false);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_exhausted, cpu), false);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_warned, cpu), false);
+}
 
+static void watchdog_hardlockup_update_reset_hrint(unsigned int cpu, int hrint)
+{
 	/*
-	 * NOTE: we don't need any fancy atomic_t or READ_ONCE/WRITE_ONCE
-	 * for hrtimer_interrupts_saved. hrtimer_interrupts_saved is
-	 * written/read by a single CPU.
+	 * Under CONFIG_HARDLOCKUP_DETECTOR_BUDDY, two buddy CPUs can overlap
+	 * briefly across CPU hotplug handoff; use READ_ONCE()/WRITE_ONCE()
+	 * for cross-CPU baseline state.
 	 */
-	per_cpu(hrtimer_interrupts_saved, cpu) = hrint;
-	per_cpu(hrtimer_interrupts_missed, cpu) = 0;
+	WRITE_ONCE(per_cpu(hrtimer_interrupts_saved, cpu), hrint);
+	WRITE_ONCE(per_cpu(hrtimer_interrupts_missed, cpu), 0);
+}
+
+static void watchdog_hardlockup_update_reset(unsigned int cpu)
+{
+	int hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
+
+	watchdog_hardlockup_update_reset_hrint(cpu, hrint);
 }
 
 static bool is_hardlockup(unsigned int cpu)
 {
 	int hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
+	int missed;
 
-	if (per_cpu(hrtimer_interrupts_saved, cpu) != hrint) {
-		watchdog_hardlockup_update_reset(cpu);
+	if (READ_ONCE(per_cpu(hrtimer_interrupts_saved, cpu)) != hrint) {
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_exhausted, cpu),
+			   false);
+		watchdog_hardlockup_update_reset_hrint(cpu, hrint);
 		return false;
 	}
 
-	per_cpu(hrtimer_interrupts_missed, cpu)++;
-	if (per_cpu(hrtimer_interrupts_missed, cpu) % watchdog_hardlockup_miss_thresh)
+	missed = READ_ONCE(per_cpu(hrtimer_interrupts_missed, cpu)) + 1;
+	WRITE_ONCE(per_cpu(hrtimer_interrupts_missed, cpu), missed);
+	if (missed % watchdog_hardlockup_miss_thresh)
 		return false;
 
 	return true;
 }
 
+VISIBLE_IF_KUNIT bool watchdog_touch_budget_allow(bool hrint_advanced,
+						  unsigned int *consec,
+						  unsigned int budget,
+						  bool in_debugger)
+{
+	if (hrint_advanced) {
+		*consec = 0;
+		return true;
+	}
+
+	if (!budget || in_debugger)
+		return true;
+
+	if (*consec < budget) {
+		(*consec)++;
+		return true;
+	}
+
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_touch_budget_allow);
+
+static bool watchdog_hardlockup_consume_touch(unsigned int cpu,
+					      bool *budget_exhausted,
+					      unsigned int *exhausted_budget)
+{
+	int hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
+	unsigned int budget = READ_ONCE(sysctl_watchdog_touch_budget);
+	unsigned int limit = budget * watchdog_hardlockup_miss_thresh;
+	unsigned int consec = READ_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu));
+	int raw_missed = READ_ONCE(per_cpu(hrtimer_interrupts_missed, cpu));
+	unsigned int missed = raw_missed > 0 ? (unsigned int)raw_missed : 0;
+	bool advanced = (READ_ONCE(per_cpu(hrtimer_interrupts_saved, cpu)) != hrint);
+	bool in_debugger = watchdog_kgdb_active();
+
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
+
+	/*
+	 * Charge any elapsed missed checks accumulated prior to this touch
+	 * so intermittent touches in buddy mode cannot reset
+	 * hrtimer_interrupts_missed for free and inflate the budget up to
+	 * miss_thresh times.
+	 */
+	if (!advanced && limit && !in_debugger && missed) {
+		if (consec >= limit || missed >= limit - consec)
+			consec = limit;
+		else
+			consec += missed;
+	}
+
+	if (watchdog_touch_budget_allow(advanced, &consec, limit,
+					in_debugger)) {
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu),
+			   consec);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_exhausted, cpu),
+			   false);
+		if (advanced)
+			WRITE_ONCE(per_cpu(watchdog_hardlockup_warned, cpu),
+				   false);
+		watchdog_hardlockup_update_reset_hrint(cpu, hrint);
+		return true;
+	}
+
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), consec);
+	*budget_exhausted = true;
+	*exhausted_budget = budget;
+	/*
+	 * Force immediate lockup reporting on the first check where the budget
+	 * is exhausted; subsequent checks advance at the normal miss_thresh
+	 * cadence so hardlockup_count is not inflated.
+	 */
+	if (!READ_ONCE(per_cpu(watchdog_hardlockup_touch_exhausted, cpu))) {
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_exhausted, cpu),
+			   true);
+		WRITE_ONCE(per_cpu(hrtimer_interrupts_missed, cpu),
+			   watchdog_hardlockup_miss_thresh - 1);
+	}
+	return false;
+}
+
 static void watchdog_hardlockup_kick(void)
 {
 	int new_interrupts;
@@ -207,15 +342,34 @@ static void watchdog_hardlockup_kick(void)
 void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 {
 	int hardlockup_all_cpu_backtrace;
+	bool budget_exhausted = false;
+	unsigned int exhausted_budget = 0;
 	unsigned int this_cpu;
 	unsigned long flags;
 
-	if (per_cpu(watchdog_hardlockup_touched, cpu)) {
+	/*
+	 * Pair with smp_store_release() below so a concurrent buddy check
+	 * observing false during hotplug handoff sees the reset baseline.
+	 */
+	if (smp_load_acquire(&per_cpu(watchdog_hardlockup_buddy_grace, cpu))) {
+		/*
+		 * Do not reset touch_consec or warned so neighbor hotplug
+		 * cannot grant a livelocked CPU a fresh touch budget.
+		 */
 		watchdog_hardlockup_update_reset(cpu);
-		per_cpu(watchdog_hardlockup_touched, cpu) = false;
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
+		/* Order baseline reset before clearing the grace flag. */
+		smp_store_release(&per_cpu(watchdog_hardlockup_buddy_grace, cpu),
+				  false);
 		return;
 	}
 
+	if (READ_ONCE(per_cpu(watchdog_hardlockup_touched, cpu))) {
+		if (watchdog_hardlockup_consume_touch(cpu, &budget_exhausted,
+						      &exhausted_budget))
+			return;
+	}
+
 	hardlockup_all_cpu_backtrace = (hardlockup_si_mask & SYS_INFO_ALL_BT) ?
 					1 : sysctl_hardlockup_all_cpu_backtrace;
 	/*
@@ -225,7 +379,7 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	 * then this is a good indication the cpu is stuck
 	 */
 	if (!is_hardlockup(cpu)) {
-		per_cpu(watchdog_hardlockup_warned, cpu) = false;
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_warned, cpu), false);
 		return;
 	}
 
@@ -243,7 +397,7 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 		return;
 
 	/* Only print hardlockups once. */
-	if (per_cpu(watchdog_hardlockup_warned, cpu))
+	if (READ_ONCE(per_cpu(watchdog_hardlockup_warned, cpu)))
 		return;
 
 	/*
@@ -267,6 +421,9 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	 * get the message about the lockup out.
 	 */
 	this_cpu = smp_processor_id();
+	if (budget_exhausted)
+		pr_emerg("CPU%u: Watchdog touch budget (%u) exhausted on cpu %u\n",
+			 this_cpu, exhausted_budget, cpu);
 	pr_emerg("CPU%u: Watchdog detected hard LOCKUP on cpu %u\n", this_cpu, cpu);
 	printk_cpu_sync_get_irqsave(flags);
 
@@ -293,12 +450,13 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	if (hardlockup_panic)
 		nmi_panic(regs, "Hard LOCKUP");
 
-	per_cpu(watchdog_hardlockup_warned, cpu) = true;
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_warned, cpu), true);
 }
 
 #else /* CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
 static inline void watchdog_hardlockup_kick(void) { }
+static inline void watchdog_hardlockup_reset_touch_state(unsigned int cpu) { }
 
 #endif /* !CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
@@ -938,6 +1096,7 @@ static void watchdog_enable(unsigned int cpu)
 
 	/* Initialize timestamp */
 	update_touch_ts();
+	watchdog_hardlockup_reset_touch_state(cpu);
 	/* Enable the hardlockup detector */
 	if (watchdog_enabled & WATCHDOG_HARDLOCKUP_ENABLED)
 		watchdog_hardlockup_enable(cpu);
@@ -1282,6 +1441,17 @@ static const struct ctl_table watchdog_sysctls[] = {
 #endif /* CONFIG_SMP */
 #endif
 #ifdef CONFIG_HARDLOCKUP_DETECTOR
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
+	{
+		.procname	= "watchdog_touch_budget",
+		.data		= &sysctl_watchdog_touch_budget,
+		.maxlen		= sizeof(unsigned int),
+		.mode		= 0644,
+		.proc_handler	= proc_douintvec_minmax,
+		.extra1		= SYSCTL_ZERO,
+		.extra2		= SYSCTL_ONE_HUNDRED,
+	},
+#endif
 	{
 		.procname	= "hardlockup_panic",
 		.data		= &hardlockup_panic,
-- 
2.32.0


