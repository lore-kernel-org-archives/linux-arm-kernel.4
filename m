Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B34C606A683
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 05:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sk2tyE01
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5lxaXJ5/h0UIj9PIXA0IpHs4sZqpoqIe4glpTWRjFc4=; b=sk2tyE01FbDm26
	jWdOGfHjHM7N21fYtThj5v8VnHAKft6bNP1hkfjAwJ8zJCHXeB1Ix3QiUDeAQARLUG7+v0zUer38U
	JPARfklmW9Ik9sd+z4eT1Sw+w4IEfemYEkIOKOiiUt0SUspFlm4RQJdQ7OWVPqQhPlLoSKCi5Ks7g
	b3KEUDWii8aFalhfqwlusdJRD5tAS6H3nAc0oHTsRqlRizE8t9QvI+5BvF0o9Lo9JrTuA+NdvrHAH
	destBoSU0F9l+lGwq5uBYTNRj2UaVmFSuK0l2xjdm1Ef24Oa9SR1jtBRDzjmXJK5W4yINjk4jjag0
	4jJtacg0sBck5O8ItCdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3jK-00000001ef0-2nEe;
	Mon, 28 Dec 2026 05:57:10 +0000
Received: from mail-pj1-f48.google.com ([209.85.216.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3jG-00000001eeA-1N8x
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 05:57:07 +0000
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so3314302a91.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 21:57:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437425; x=1799042225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5lxaXJ5/h0UIj9PIXA0IpHs4sZqpoqIe4glpTWRjFc4=;
        b=kGsjEY3TcZFQFE2OC341heUVA96smMiWYjVXs0qaesB107Em8DHP4XsJ47pBJcR1xa
         aKSyeK8V6Kyz16dcUNPoiA6GCtWWvRFjuzQVi8niymGRnJxLYNu3u039jKIhx/rzQB79
         9pKYiy6WS/y+lHWrSZdSNmBmPpNdZL82FO45cAHha8WxKhL56dvrxdkbLQjIRXzbCbmc
         scbsd4LSzpGRChM1xQDqc5TF0JKMRVIcl7PmCxP01OYIEZSjF3U342l3EJ3pvQmIW6Ib
         VgyeYrYXeuyAgivo6QxXrphNxdN3lxsY1Gng5UaxeQMTAGeeSN8VEjZVqgrECIxnfL+k
         RSUw==
X-Forwarded-Encrypted: i=1; AL+hErHQI2E5oS1QNfb39iGgB9JTkm5VEZnLEUDBnxro2gFCHuUpxUWLRx04Vynecz0izybTMQG+lZ8Ebt1ZTUo6Er/F@lists.infradead.org
X-Gm-Message-State: AB4q+uGSsthMvpfgURrzJ23vVKPgwoi4HZDqXChFiO1X9mVWe1J7Yum2
	BUTIuvUk2q8SyDDVVwFjk6Ue0Mt7xVB6SLDdQehUeLUUaoZHhDowo1iR
X-Gm-Gg: AZFdTZfKzSZ4i8zokDUY4V6Y6Hu0ct8mjgMn295ZH2cIpx3dn2DbVNExt4n7FsWFoLZ
	H+vfNySBfdkL9gw5YvnUbcNl3GHWn5SvvuvVC5DwRK1+i0dw4fQIj2dTfZLHqRR4fsrwwuC1nRo
	1d8RJKSanyf6Av0wz4H+kjQ0Oa07y/fcLyHx32TIvBJNNdc9vNazQZzNtwU+W3VktFC7MX5zBgu
	PXbvVRIRjHTBUVHll834lGRguARnyHLZLr66MWAPlGhKnQXsYJN6PCmUYQnj7DZsYc5TcQVVdAn
	XfDFY/eAuEh/1LYFRgn9mjrcACwBIwwQzeEYvapJg/pQBtmixHsYxWdainRhJVPFF1vWvYwrxbL
	vk+5HZZ2amqkvRDolnd9GECnzrJzen40HW/6yKabwn9dICKgT1vDBT7h4fovmC86ZVJnrrV0BXq
	CvlLbMD/8rFE1vtSZG+l33nUuVJww94NVe8TLqdfLLYV6roDv4CEy/dj+YNaNOvX8V/K2LmEMw0
	pmerZM2tsoMrMSl+W7znyX/aVaFDV/2AaRQSFI5FhcWwtCmLM0ZQzvsLzSjXsQj6qq2mKbfHbUb
	wCNvFRi8yX+Wk/SiO8LySNwl4m18Q5dCnLkHOAHFmVVPDCWQMKIAxHXK0SFqDDBcMHVtdzDMDUs
	E
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr17103285a91.49.1798437424940;
        Sun, 27 Dec 2026 21:57:04 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm22276555a91.2.2026.12.27.21.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:57:04 -0800 (PST)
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
Subject: [PATCH 1/7] watchdog: add touch budget limit to detect touch_nmi_watchdog() livelocks
Date: Mon, 28 Dec 2026 13:56:40 +0800
Message-Id: <20261228055646.13626-2-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_215706_399526_6E73C556 
X-CRM114-Status: GOOD (  23.96  )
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
ever reporting a hardlockup. This creates a livelock blind spot
(Scenario S8) where the detector appears active yet remains blind to
stuck slow-path loops.

Introduce a per-CPU consecutive touch exemption counter
(watchdog_hardlockup_touch_consec) bounded by a new sysctl
/proc/sys/kernel/watchdog_touch_budget and boot parameter
watchdog_touch_budget= (default: 3, range 0..100). The counter resets
whenever real hrtimer_interrupts progress is observed. Setting the
budget to 0 preserves legacy unlimited exemptions, and active KGDB
debugger sessions remain automatically exempted. Once consecutive
exemptions without hrtimer progress exceed the budget, log exhaustion
and proceed directly to standard hardlockup reporting and stack dump.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         |   7 ++
 Documentation/admin-guide/sysctl/kernel.rst   |  15 +++
 include/linux/nmi.h                           |   4 +
 kernel/watchdog.c                             | 117 +++++++++++++++++-
 4 files changed, 140 insertions(+), 3 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 674db46c694d..de5236193de1 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -8615,6 +8615,13 @@ Kernel parameters
 			disables both lockup detectors. Default is 10
 			seconds.
 
+	watchdog_touch_budget=
+			[KNL]
+			Maximum number of consecutive hard lockup check
+			intervals exempted by touch_nmi_watchdog() without
+			any hrtimer interrupt progress (0..100, default 3).
+			Setting 0 restores legacy unlimited exemptions.
+
 	workqueue.unbound_cpus=
 			[KNL,SMP] Specify to constrain one or some CPUs
 			to use in unbound workqueues.
diff --git a/Documentation/admin-guide/sysctl/kernel.rst b/Documentation/admin-guide/sysctl/kernel.rst
index 608055d7ccc4..dfa9b06c03de 100644
--- a/Documentation/admin-guide/sysctl/kernel.rst
+++ b/Documentation/admin-guide/sysctl/kernel.rst
@@ -1741,3 +1741,18 @@ is 10 seconds.
 
 The softlockup threshold is (``2 * watchdog_thresh``). Setting this
 tunable to zero will disable lockup detection altogether.
+
+
+watchdog_touch_budget
+=====================
+
+Maximum number of consecutive hardlockup watchdog check intervals that
+``touch_nmi_watchdog()`` may suppress without observing any hrtimer
+interrupt progress on the target CPU. This prevents buggy IRQ-disabled
+loops that repeatedly call ``touch_nmi_watchdog()`` from blinding the
+hardlockup detector indefinitely.
+
+The counter resets automatically whenever hrtimer interrupts advance.
+Valid values are 0 through 100 (default: 3). Setting this tunable to 0
+restores legacy unlimited exemptions. KGDB debugger sessions are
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
index b75564260562..e665d567f775 100644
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
@@ -142,11 +144,39 @@ __setup("nmi_watchdog=", hardlockup_panic_setup);
 
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
 
+/*
+ * Maximum number of consecutive hardlockup watchdog checks exempted by
+ * touch_nmi_watchdog() without any intervening hrtimer progress.
+ * Setting to 0 restores legacy unlimited touch exemptions.
+ */
+static unsigned int __read_mostly sysctl_watchdog_touch_budget = 3;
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
 static unsigned long hard_lockup_nmi_warn;
 
 notrace void arch_touch_nmi_watchdog(void)
@@ -164,7 +194,20 @@ EXPORT_SYMBOL(arch_touch_nmi_watchdog);
 
 void watchdog_hardlockup_touch_cpu(unsigned int cpu)
 {
-	per_cpu(watchdog_hardlockup_touched, cpu) = true;
+	/*
+	 * Internal buddy-ring hotplug handoff grace touch: grant a baseline
+	 * reset on the next buddy check without consuming the target CPU's
+	 * touch_nmi_watchdog() livelock budget.
+	 */
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu), true);
+}
+
+static void watchdog_hardlockup_reset_touch_state(unsigned int cpu)
+{
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu), false);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
 }
 
 static void watchdog_hardlockup_update_reset(unsigned int cpu)
@@ -185,6 +228,7 @@ static bool is_hardlockup(unsigned int cpu)
 	int hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
 
 	if (per_cpu(hrtimer_interrupts_saved, cpu) != hrint) {
+		per_cpu(watchdog_hardlockup_touch_consec, cpu) = 0;
 		watchdog_hardlockup_update_reset(cpu);
 		return false;
 	}
@@ -196,6 +240,50 @@ static bool is_hardlockup(unsigned int cpu)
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
+	if (++(*consec) <= budget)
+		return true;
+
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_touch_budget_allow);
+
+static bool watchdog_hardlockup_consume_touch(unsigned int cpu)
+{
+	int hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
+	unsigned int budget = READ_ONCE(sysctl_watchdog_touch_budget);
+	unsigned int *consec = per_cpu_ptr(&watchdog_hardlockup_touch_consec, cpu);
+	bool advanced = (per_cpu(hrtimer_interrupts_saved, cpu) != hrint);
+
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
+
+	if (watchdog_touch_budget_allow(advanced, consec, budget,
+					watchdog_kgdb_active())) {
+		watchdog_hardlockup_update_reset(cpu);
+		return true;
+	}
+
+	if (!per_cpu(watchdog_hardlockup_warned, cpu))
+		pr_emerg("CPU%u: Watchdog touch budget (%u) exhausted on cpu %u\n",
+			 smp_processor_id(), budget, cpu);
+
+	/* Force immediate lockup reporting on the following is_hardlockup() check. */
+	per_cpu(hrtimer_interrupts_missed, cpu) = watchdog_hardlockup_miss_thresh - 1;
+	return false;
+}
+
 static void watchdog_hardlockup_kick(void)
 {
 	int new_interrupts;
@@ -210,12 +298,19 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	unsigned int this_cpu;
 	unsigned long flags;
 
-	if (per_cpu(watchdog_hardlockup_touched, cpu)) {
+	if (READ_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu))) {
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_buddy_grace, cpu), false);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
 		watchdog_hardlockup_update_reset(cpu);
-		per_cpu(watchdog_hardlockup_touched, cpu) = false;
 		return;
 	}
 
+	if (READ_ONCE(per_cpu(watchdog_hardlockup_touched, cpu))) {
+		if (watchdog_hardlockup_consume_touch(cpu))
+			return;
+	}
+
 	hardlockup_all_cpu_backtrace = (hardlockup_si_mask & SYS_INFO_ALL_BT) ?
 					1 : sysctl_hardlockup_all_cpu_backtrace;
 	/*
@@ -299,6 +394,7 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 #else /* CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
 static inline void watchdog_hardlockup_kick(void) { }
+static inline void watchdog_hardlockup_reset_touch_state(unsigned int cpu) { }
 
 #endif /* !CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
@@ -938,6 +1034,7 @@ static void watchdog_enable(unsigned int cpu)
 
 	/* Initialize timestamp */
 	update_touch_ts();
+	watchdog_hardlockup_reset_touch_state(cpu);
 	/* Enable the hardlockup detector */
 	if (watchdog_enabled & WATCHDOG_HARDLOCKUP_ENABLED)
 		watchdog_hardlockup_enable(cpu);
@@ -1216,6 +1313,9 @@ static int proc_watchdog_cpumask(const struct ctl_table *table, int write,
 }
 
 static const int sixty = 60;
+#if defined(CONFIG_HARDLOCKUP_DETECTOR) && defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
+static const int one_hundred = 100;
+#endif
 
 static const struct ctl_table watchdog_sysctls[] = {
 	{
@@ -1282,6 +1382,17 @@ static const struct ctl_table watchdog_sysctls[] = {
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
+		.extra2		= (void *)&one_hundred,
+	},
+#endif
 	{
 		.procname	= "hardlockup_panic",
 		.data		= &hardlockup_panic,
-- 
2.32.0


