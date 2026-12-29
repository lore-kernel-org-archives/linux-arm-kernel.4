Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E8CF606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 06:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qRHFcugw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zxMcJSYErSahq7WkGKu7v/YarRLm2hSyqJYm77+N4FM=; b=qRHFcugwvJv3c9
	d4acY/BnpnGvDcP+rj7Aw9OV99gawiPqP4UtXuLBi/8bOjcQTAuEZwofnuw1jBG67/tYSpTbUncQV
	+DGzpwg40cwPUZ2xE2ReRj77sC7TzVjI/wUzO3HYrVCmFiHPhCCgFvJ1ucRf7Uz3rereU0/5R4d2h
	FlOP4irkeWRIFl2aq7NMyJkz+xM5eeuG3n7DT0bu6mwJ8xbHyDh8EGYzX6ZwpuYzT7Rc5o90FhlmJ
	n78rNK7uIn4YCAEZYpSaPdDM9TP5RHjBgDbZZC3no19jZswlmkIRKmfDUltX8fOviBsF62ODbOOio
	9ZIzoYtHaP43YoOlJSSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQpB-00000003Ttm-27D4;
	Tue, 29 Dec 2026 06:36:45 +0000
Received: from mail-pl1-f182.google.com ([209.85.214.182])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQp6-00000003Ts0-0ORw
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 06:36:41 +0000
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f7607efdb3so52641165ad.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 22:36:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526198; x=1799130998;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zxMcJSYErSahq7WkGKu7v/YarRLm2hSyqJYm77+N4FM=;
        b=NaBU7OjWw6oSxgiC19qa2WzzYy5mdUYvF7wrkzi3Fka3Z1mDsDQ4yYOlSGYAxIKOj4
         Jz9iQ1dD9yYl2Pk5JONhYKPqmu2wjmYNOmyTf+w2qdROypr0soZ49Oh0FU1X5i/aq3hA
         xSFUrDb0fBsLpVDs+G2qzVq3o+YlcXy3WUo6UgHDompBmtXP2cEKaiKFCcP+FNM06RaL
         g6JaG1gByue1szQ/q6UOuYxzRnZcCGYFPY5UAz6kwlU0qsfJaGfi/WuhLcumfScytnYe
         UckuNoHeo5VpU/V8fN7g7BN19BkqAAW4wYKZUOCQmhhAtUu5vN0JblYcclRYxMz0WQPx
         3+OQ==
X-Forwarded-Encrypted: i=1; AL+hErEe5Ctaoa/1ebXsBH3Sg4LsbsYOLJQG/Wt/96DN4OJ0Ual83gj+SVWFH9zXMkAkTc2UCKjxOfk/bjF4oUMMt0Sz@lists.infradead.org
X-Gm-Message-State: AB4q+uGUHc5W8JqI2DR2ImcseensvtUZfC6ZDGUKf5+Fc1ux0LZZDdhk
	HPGNvHTqhQjqoUEdGSoh6ALyALNrHaQCcFP+A8gz3unOAGyTr+jq8mnK
X-Gm-Gg: AZFdTZehYWsVDDhAHjonZjvD9eHMWGDe2YD7IJq3rApJYE+8m6E6jGtT8ryIb1XZ5/J
	D6AGVEbnxWprI0cAzb4192s0chrlsEB7oZeXKXcLpQsO+jookGnVSk0SCNrs+OcPkmJJnFmIFjR
	LVye78EfjIOhZI0lOAzUBJabK1UYBynTsL/MXI63YKVftHwhM/NoNMfduGS3J7wXt8jUAn0L1er
	dVDZmVY42EC85w7doT/z3qz+9huSS4V0v9niwgUArlEZtmNsDi4MPDuFIycdaRm0A5RPxrJfusI
	c/wbDIBZBs4Z3RL5bavkNzXlzEVv9g27Gh8NL8f2X4bpAIEa1FmBUBu/m+gJkqOWSgHZa4GPfGA
	DIvpXBwYdyc+brqRM/I2LokHjdUbMJPJDtlkBXxRZOmvn/WjJ2uAyHIpE0P5gQqJPddNwmFDRv1
	wCAmqpABHtcAvFEYrpBJIurM+3nbjQ5X49FHYjBH2L6QJeB1VruMSw/bMP6e6t+JMH4IYXD2ITU
	/YAS9V9ioYX27VowgC1b8y+gBkhOoOSRqo4JuQHvEBCLa2aPk9mKyxbvuCzEwiXgj2IfZo9GLHt
	wo3U9SOaTOOO0aK1+yPck1XTP6PdV6EAWlv6hUw6OFIQzzRHzmqI2AdwLLriABbO3vl9c6w6+82
	D
X-Received: by 2002:a17:90b:3844:b0:3bc:ce5b:1f0c with SMTP id 98e67ed59e1d1-3bcce5b20b9mr5008a91.17.1798526197936;
        Mon, 28 Dec 2026 22:36:37 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm22178098b3a.21.2026.12.28.22.36.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:36:37 -0800 (PST)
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
Subject: [PATCH v4 2/7] arm64: paravirt: implement kvm_check_and_clear_guest_paused() via PV_TIME_ST
Date: Tue, 29 Dec 2026 14:36:02 +0800
Message-Id: <20261229063607.31193-3-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261229063607.31193-1-xiehongyu1@kylinos.cn>
References: <20261229063607.31193-1-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_223640_156999_B5F4845C 
X-CRM114-Status: GOOD (  29.67  )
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

On arm64 virtualized guests, arch/arm64 falls back to
asm-generic/kvm_para.h where kvm_check_and_clear_guest_paused() always
returns false. When a vCPU experiences severe host CPU starvation or
preemption steal bursts, guest stall detectors that consult
kvm_check_and_clear_guest_paused() can emit false-positive softlockup,
RCU CPU stall, or workqueue stall warnings upon resume.

Provide a standalone arch/arm64/include/uapi/asm/kvm_para.h and
arch/arm64/include/asm/kvm_para.h, and implement
kvm_check_and_clear_guest_paused() in arch/arm64/kernel/paravirt.c
under CONFIG_PARAVIRT when SMCCC PV_TIME_ST is active (pv_time_active).
Initialize per-CPU stolen-time baselines before publishing reg->kaddr
under local_irq_save() during CPU online (and clear reg->kaddr before
resetting state on teardown) so hotplug IRQs cannot poison the
baseline, and periodically refresh baselines at most once per second
during normal execution from para_steal_clock() so unpolled/nohz_full
CPUs do not accumulate stale steal time. Cap the pause threshold
against both watchdog and RCU CPU stall timeouts, detect pause bursts
when a single interval loses at least thresh_ns of steal time with less
than 1.5x thresh_ns of run time (or consecutive intervals sustain >75%
steal up to thresh_ns) while rejecting sustained moderate overcommit.
Because ARM64 KVM updates PV_TIME_ST stolen_time on vCPU guest entry
(KVM_REQ_RECORD_STEAL), matching x86 PVCLOCK_GUEST_STOPPED per-vCPU
semantics, touch local watchdog state (softlockup, workqueue, and NMI
watchdogs), call rcu_cpu_stall_reset(), and return true when the local
vCPU observes a host pause burst. On bare metal or hypervisors without
PV_TIME_ST, static_branch_unlikely(&paravirt_steal_enabled) and
pv_time_active short-circuit with zero hot-path overhead.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 arch/arm64/include/asm/kvm_para.h      |  32 +++
 arch/arm64/include/asm/paravirt.h      |   9 +
 arch/arm64/include/uapi/asm/Kbuild     |   2 -
 arch/arm64/include/uapi/asm/kvm_para.h |  11 +
 arch/arm64/kernel/paravirt.c           | 287 ++++++++++++++++++++++++-
 5 files changed, 329 insertions(+), 12 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_para.h
 create mode 100644 arch/arm64/include/uapi/asm/kvm_para.h

diff --git a/arch/arm64/include/asm/kvm_para.h b/arch/arm64/include/asm/kvm_para.h
new file mode 100644
index 000000000000..deeba755d013
--- /dev/null
+++ b/arch/arm64/include/asm/kvm_para.h
@@ -0,0 +1,32 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_ARM64_KVM_PARA_H
+#define _ASM_ARM64_KVM_PARA_H
+
+#include <linux/types.h>
+#include <uapi/asm/kvm_para.h>
+
+#ifdef CONFIG_PARAVIRT
+bool kvm_check_and_clear_guest_paused(void);
+#else
+static inline bool kvm_check_and_clear_guest_paused(void)
+{
+	return false;
+}
+#endif
+
+static inline unsigned int kvm_arch_para_features(void)
+{
+	return 0;
+}
+
+static inline unsigned int kvm_arch_para_hints(void)
+{
+	return 0;
+}
+
+static inline bool kvm_para_available(void)
+{
+	return false;
+}
+
+#endif /* _ASM_ARM64_KVM_PARA_H */
diff --git a/arch/arm64/include/asm/paravirt.h b/arch/arm64/include/asm/paravirt.h
index cb037e742372..ea2b44ce5a0b 100644
--- a/arch/arm64/include/asm/paravirt.h
+++ b/arch/arm64/include/asm/paravirt.h
@@ -4,8 +4,17 @@
 
 #ifdef CONFIG_PARAVIRT
 
+#include <linux/types.h>
+
 int __init pv_time_init(void);
 
+#if IS_ENABLED(CONFIG_KUNIT)
+u64 arm64_pv_steal_thresh_ns(unsigned int thresh_sec);
+bool arm64_pv_steal_check_pause(u64 now_steal, u64 now_mono,
+				u64 *last_steal, u64 *last_mono,
+				u64 *accum_ns, bool *inited, u64 thresh_ns);
+#endif
+
 #else
 
 #define pv_time_init() do {} while (0)
diff --git a/arch/arm64/include/uapi/asm/Kbuild b/arch/arm64/include/uapi/asm/Kbuild
index c6d141d7b7d7..517761419999 100644
--- a/arch/arm64/include/uapi/asm/Kbuild
+++ b/arch/arm64/include/uapi/asm/Kbuild
@@ -1,4 +1,2 @@
 # SPDX-License-Identifier: GPL-2.0
 syscall-y += unistd_64.h
-
-generic-y += kvm_para.h
diff --git a/arch/arm64/include/uapi/asm/kvm_para.h b/arch/arm64/include/uapi/asm/kvm_para.h
new file mode 100644
index 000000000000..e6007867d3dc
--- /dev/null
+++ b/arch/arm64/include/uapi/asm/kvm_para.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
+#ifndef _UAPI__ARM64_KVM_PARA_H
+#define _UAPI__ARM64_KVM_PARA_H
+
+/*
+ * arm64 currently defines no paravirtualization UAPI constants; keep this
+ * standalone header so <uapi/asm/kvm_para.h> never collides with the kernel
+ * private <asm-generic/kvm_para.h> under LINUXINCLUDE.
+ */
+
+#endif /* _UAPI__ARM64_KVM_PARA_H */
diff --git a/arch/arm64/kernel/paravirt.c b/arch/arm64/kernel/paravirt.c
index ef77fcab7f61..e65aa67afe9b 100644
--- a/arch/arm64/kernel/paravirt.c
+++ b/arch/arm64/kernel/paravirt.c
@@ -10,16 +10,27 @@
 
 #include <linux/arm-smccc.h>
 #include <linux/cpuhotplug.h>
+#include <linux/cpumask.h>
+#include <linux/irqflags.h>
+#include <linux/jiffies.h>
+#include <linux/ktime.h>
+#include <linux/rcupdate.h>
 #include <linux/export.h>
 #include <linux/io.h>
 #include <linux/jump_label.h>
+#include <linux/kvm_para.h>
+#include <linux/nmi.h>
 #include <linux/printk.h>
 #include <linux/psci.h>
 #include <linux/reboot.h>
+#include <linux/sched.h>
 #include <linux/slab.h>
+#include <linux/spinlock.h>
 #include <linux/types.h>
 #include <linux/static_call.h>
 #include <linux/sched/cputime.h>
+#include <linux/workqueue.h>
+#include <kunit/visibility.h>
 
 #include <asm/paravirt.h>
 #include <asm/pvclock-abi.h>
@@ -29,7 +40,22 @@ struct pv_time_stolen_time_region {
 	struct pvclock_vcpu_stolen_time __rcu *kaddr;
 };
 
+struct pv_steal_state {
+	raw_spinlock_t lock;
+	u64 last_steal_ns;
+	u64 last_mono_ns;
+	u64 pause_accum_ns;
+	unsigned long last_refresh_jiffies;
+	bool inited;
+};
+
 static DEFINE_PER_CPU(struct pv_time_stolen_time_region, stolen_time_region);
+static DEFINE_PER_CPU(struct pv_steal_state, pv_steal_state);
+static bool pv_time_active __ro_after_init;
+
+#ifdef CONFIG_RCU_STALL_COMMON
+extern int rcu_cpu_stall_timeout;
+#endif
 
 static bool steal_acc __initdata = true;
 static int __init parse_no_stealacc(char *arg)
@@ -41,7 +67,7 @@ static int __init parse_no_stealacc(char *arg)
 early_param("no-steal-acc", parse_no_stealacc);
 
 /* return stolen time in ns by asking the hypervisor */
-static u64 para_steal_clock(int cpu)
+static u64 __para_steal_clock(int cpu)
 {
 	struct pvclock_vcpu_stolen_time *kaddr = NULL;
 	struct pv_time_stolen_time_region *reg;
@@ -66,18 +92,137 @@ static u64 para_steal_clock(int cpu)
 	return ret;
 }
 
+VISIBLE_IF_KUNIT u64 arm64_pv_steal_thresh_ns(unsigned int thresh_sec)
+{
+	/*
+	 * Match one watchdog sample_period (2 * watchdog_thresh / 5, 4s at
+	 * default 10s) with a 1s floor so any host pause lasting at least
+	 * one watchdog hrtimer period is caught within a single interval.
+	 */
+	return max_t(u64, (u64)thresh_sec * NSEC_PER_SEC * 2 / 5, NSEC_PER_SEC);
+}
+EXPORT_SYMBOL_IF_KUNIT(arm64_pv_steal_thresh_ns);
+
+static u64 pv_steal_current_thresh_ns(void)
+{
+	unsigned int thresh_sec = 10;
+	u64 thresh_ns;
+
+#ifdef CONFIG_LOCKUP_DETECTOR
+	{
+		int wthresh = READ_ONCE(watchdog_thresh);
+
+		if (wthresh > 0)
+			thresh_sec = wthresh;
+	}
+#endif
+	thresh_ns = arm64_pv_steal_thresh_ns(thresh_sec);
+#ifdef CONFIG_RCU_STALL_COMMON
+	{
+		int rcu_thresh = clamp(READ_ONCE(rcu_cpu_stall_timeout), 3, 300);
+
+		/*
+		 * Cap thresh_ns below rcu_cpu_stall_timeout so a large
+		 * watchdog_thresh or lowered rcu_cpu_stall_timeout cannot
+		 * cause check_cpu_stall() to miss a full host freeze.
+		 */
+		thresh_ns = min_t(u64, thresh_ns,
+				  max_t(u64, (u64)rcu_thresh * NSEC_PER_SEC / 2,
+					NSEC_PER_SEC));
+	}
+#endif
+	return thresh_ns;
+}
+
+static void pv_steal_maybe_refresh_baseline(int cpu, u64 now_steal)
+{
+	struct pv_steal_state *st;
+	unsigned long flags, now_jiffies = jiffies;
+	u64 now_mono, dt_mono, dt_steal, thresh_ns;
+
+	if (cpu != raw_smp_processor_id())
+		return;
+
+	st = this_cpu_ptr(&pv_steal_state);
+	if (time_before(now_jiffies, READ_ONCE(st->last_refresh_jiffies) + HZ))
+		return;
+
+	if (!raw_spin_trylock_irqsave(&st->lock, flags))
+		return;
+
+	if (!st->inited)
+		goto unlock;
+
+	WRITE_ONCE(st->last_refresh_jiffies, now_jiffies);
+
+	now_mono = ktime_get_mono_fast_ns();
+	if (now_mono < st->last_mono_ns) {
+		st->last_steal_ns = now_steal;
+		st->last_mono_ns = now_mono;
+		st->pause_accum_ns = 0;
+		goto unlock;
+	}
+
+	dt_mono = now_mono - st->last_mono_ns;
+	if (dt_mono < NSEC_PER_SEC)
+		goto unlock;
+
+	if (now_steal < st->last_steal_ns) {
+		/* Steal counter rolled back (e.g. live migration) */
+		st->last_steal_ns = now_steal;
+		st->last_mono_ns = now_mono;
+		st->pause_accum_ns = 0;
+		goto unlock;
+	}
+
+	dt_steal = now_steal - st->last_steal_ns;
+	thresh_ns = pv_steal_current_thresh_ns();
+	/*
+	 * Advance the baseline at most once per second during normal
+	 * execution (<=25% steal and either <500ms stolen or dt_run has
+	 * already exceeded the burst window) so unpolled/nohz_full CPUs
+	 * never latch a stale baseline after a benign preemption while
+	 * still leaving a live pause burst intact.
+	 */
+	if (dt_steal <= (dt_mono >> 2) &&
+	    (dt_steal < (NSEC_PER_SEC >> 1) ||
+	     (dt_mono - dt_steal) >= thresh_ns + (thresh_ns >> 1))) {
+		st->last_steal_ns = now_steal;
+		st->last_mono_ns = now_mono;
+		st->pause_accum_ns = 0;
+	}
+
+unlock:
+	raw_spin_unlock_irqrestore(&st->lock, flags);
+}
+
+static u64 para_steal_clock(int cpu)
+{
+	u64 ret = __para_steal_clock(cpu);
+
+	pv_steal_maybe_refresh_baseline(cpu, ret);
+	return ret;
+}
+
 static int stolen_time_cpu_down_prepare(unsigned int cpu)
 {
 	struct pvclock_vcpu_stolen_time *kaddr = NULL;
 	struct pv_time_stolen_time_region *reg;
+	struct pv_steal_state *st;
+	unsigned long flags;
 
 	reg = this_cpu_ptr(&stolen_time_region);
-	if (!reg->kaddr)
-		return 0;
+	if (reg->kaddr) {
+		kaddr = rcu_replace_pointer(reg->kaddr, NULL, true);
+		synchronize_rcu();
+		memunmap(kaddr);
+	}
 
-	kaddr = rcu_replace_pointer(reg->kaddr, NULL, true);
-	synchronize_rcu();
-	memunmap(kaddr);
+	st = this_cpu_ptr(&pv_steal_state);
+	raw_spin_lock_irqsave(&st->lock, flags);
+	st->pause_accum_ns = 0;
+	st->inited = false;
+	raw_spin_unlock_irqrestore(&st->lock, flags);
 
 	return 0;
 }
@@ -86,7 +231,9 @@ static int stolen_time_cpu_online(unsigned int cpu)
 {
 	struct pvclock_vcpu_stolen_time *kaddr = NULL;
 	struct pv_time_stolen_time_region *reg;
+	struct pv_steal_state *st;
 	struct arm_smccc_res res;
+	unsigned long flags;
 
 	reg = this_cpu_ptr(&stolen_time_region);
 
@@ -99,9 +246,7 @@ static int stolen_time_cpu_online(unsigned int cpu)
 			      sizeof(struct pvclock_vcpu_stolen_time),
 			      MEMREMAP_WB);
 
-	rcu_assign_pointer(reg->kaddr, kaddr);
-
-	if (!reg->kaddr) {
+	if (!kaddr) {
 		pr_warn("Failed to map stolen time data structure\n");
 		return -ENOMEM;
 	}
@@ -109,15 +254,34 @@ static int stolen_time_cpu_online(unsigned int cpu)
 	if (le32_to_cpu(kaddr->revision) != 0 ||
 	    le32_to_cpu(kaddr->attributes) != 0) {
 		pr_warn_once("Unexpected revision or attributes in stolen time data\n");
+		memunmap(kaddr);
 		return -ENXIO;
 	}
 
+	/*
+	 * Initialize per-CPU pause tracking before publishing reg->kaddr
+	 * with IRQs disabled so a hardirq cannot observe lifetime stolen_time
+	 * against a stale zero baseline.
+	 */
+	st = this_cpu_ptr(&pv_steal_state);
+	raw_spin_lock_irqsave(&st->lock, flags);
+	st->last_steal_ns = le64_to_cpu(READ_ONCE(kaddr->stolen_time));
+	st->last_mono_ns = ktime_get_mono_fast_ns();
+	st->pause_accum_ns = 0;
+	st->last_refresh_jiffies = jiffies;
+	st->inited = true;
+	rcu_assign_pointer(reg->kaddr, kaddr);
+	raw_spin_unlock_irqrestore(&st->lock, flags);
+
 	return 0;
 }
 
 static int __init pv_time_init_stolen_time(void)
 {
-	int ret;
+	int cpu, ret;
+
+	for_each_possible_cpu(cpu)
+		raw_spin_lock_init(&per_cpu(pv_steal_state, cpu).lock);
 
 	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
 				"hypervisor/arm/pvtime:online",
@@ -155,6 +319,7 @@ int __init pv_time_init(void)
 	if (ret)
 		return ret;
 
+	pv_time_active = true;
 	static_call_update(pv_steal_clock, para_steal_clock);
 
 	static_branch_inc(&paravirt_steal_enabled);
@@ -165,3 +330,105 @@ int __init pv_time_init(void)
 
 	return 0;
 }
+
+VISIBLE_IF_KUNIT bool arm64_pv_steal_check_pause(u64 now_steal, u64 now_mono,
+						 u64 *last_steal,
+						 u64 *last_mono,
+						 u64 *accum_ns,
+						 bool *inited, u64 thresh_ns)
+{
+	u64 dt_steal, dt_mono, dt_run, accum;
+
+	if (!*inited || now_steal < *last_steal || now_mono < *last_mono) {
+		*last_steal = now_steal;
+		*last_mono = now_mono;
+		*accum_ns = 0;
+		*inited = true;
+		return false;
+	}
+
+	dt_steal = now_steal - *last_steal;
+	dt_mono = now_mono - *last_mono;
+	dt_run = (dt_mono > dt_steal) ? (dt_mono - dt_steal) : 0;
+	*last_steal = now_steal;
+	*last_mono = now_mono;
+
+	/*
+	 * Detect a host pause burst either when a single interval loses at
+	 * least thresh_ns of steal time while getting less than 1.5 * thresh_ns
+	 * of actual run time (giving 50% hrtimer jitter headroom above one
+	 * watchdog sample_period), or when consecutive intervals sustain >75%
+	 * steal and accumulate to thresh_ns (decayed by dt_run). Sustained
+	 * moderate host overcommit (~50%) fails both checks and cannot mask
+	 * genuine stalls.
+	 */
+	if (dt_steal >= thresh_ns && dt_run < thresh_ns + (thresh_ns >> 1)) {
+		*accum_ns = 0;
+		return true;
+	}
+
+	if (dt_steal > dt_mono - dt_mono / 4) {
+		accum = (*accum_ns > dt_run) ? (*accum_ns - dt_run) : 0;
+		accum += dt_steal;
+	} else {
+		accum = (*accum_ns > dt_run) ? (*accum_ns - dt_run) : 0;
+	}
+	if (accum >= thresh_ns) {
+		*accum_ns = 0;
+		return true;
+	}
+
+	*accum_ns = accum;
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(arm64_pv_steal_check_pause);
+
+bool kvm_check_and_clear_guest_paused(void)
+{
+	struct pv_steal_state *st;
+	u64 now_steal, now_mono, thresh_ns;
+	unsigned long flags;
+	bool local_paused;
+	int cpu;
+
+	if (!static_branch_unlikely(&paravirt_steal_enabled) || !pv_time_active)
+		return false;
+
+	thresh_ns = pv_steal_current_thresh_ns();
+
+	local_irq_save(flags);
+	cpu = smp_processor_id();
+	if (!rcu_access_pointer(this_cpu_ptr(&stolen_time_region)->kaddr)) {
+		local_irq_restore(flags);
+		return false;
+	}
+
+	now_mono = ktime_get_mono_fast_ns();
+	now_steal = __para_steal_clock(cpu);
+	st = this_cpu_ptr(&pv_steal_state);
+
+	raw_spin_lock(&st->lock);
+	local_paused = arm64_pv_steal_check_pause(now_steal, now_mono,
+						  &st->last_steal_ns,
+						  &st->last_mono_ns,
+						  &st->pause_accum_ns,
+						  &st->inited, thresh_ns);
+	WRITE_ONCE(st->last_refresh_jiffies, jiffies);
+	raw_spin_unlock(&st->lock);
+
+	/*
+	 * ARM64 KVM updates PV_TIME_ST stolen_time only on vCPU guest entry
+	 * (KVM_REQ_RECORD_STEAL), matching x86 PVCLOCK_GUEST_STOPPED per-vCPU
+	 * semantics. When the local vCPU observes a host pause burst, touch
+	 * its local watchdogs and reset the RCU stall timer.
+	 */
+	if (local_paused) {
+		touch_softlockup_watchdog_sync();
+		wq_watchdog_touch(cpu);
+		touch_nmi_watchdog();
+		rcu_cpu_stall_reset();
+	}
+	local_irq_restore(flags);
+
+	return local_paused;
+}
-- 
2.32.0


