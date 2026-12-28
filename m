Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08727606A684
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 05:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mLg8bLp5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ekZYlU7MxufNPQRA0MWxLPmjxcHZOq0jDtWVs5xcORs=; b=mLg8bLp5zXZ4ht
	nneiADTgj+sWt4+MUcNg6sCA13dQEdh6dEGhEr6D6pr52GF4H6cE0TF3f1TW5elFtAsaZnLeVWxYu
	kXksGntpgRDpbr0kEqc4DqjlJ8hIO4bWS3oWtED+J+6tKMxh5IUYeARdSlErnFQq8PH2l3/IZSi9P
	vMX2fu62fKrl/gFm4xodVJeHqhGC4XQPo3c5Zre9l90R+bbez6ojAaw/+8erJcW4LGJeQxZrzlx0r
	l8ZwXQvOgS7jbo7Ogdz9Lin73R9BCEZtM3+Ny2qYoz5s+BJ2e0L9UN/n/8ONqzjf32cx/6WuiLYVO
	xzAbt2W/k/7JP5WmtyLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3jR-00000001ehl-3cZS;
	Mon, 28 Dec 2026 05:57:17 +0000
Received: from mail-pf1-f176.google.com ([209.85.210.176])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3jO-00000001eg8-1Imy
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 05:57:15 +0000
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f2468a852dso2087103b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 21:57:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437433; x=1799042233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ekZYlU7MxufNPQRA0MWxLPmjxcHZOq0jDtWVs5xcORs=;
        b=fQuaqlLPaWTENYMX5YUom7sDkiSMXUPioS0+rceFvi7Zaioko9DPv7eDgycizRuJH6
         QCywYikGv8OyPx4oXYXw3dgZn20KAJcGE/zLiyrQb0xoW6QuhBEaV4e0lbZ3reMhUc5n
         hO6IzZ91xgLNcDjsywBO+JkEIFu9tDaG5n4Y9CJWqOI/bw3IEALs2l5V5DQkCjUptWmR
         bY1MOGaPJmt7oOvjsBQyJd2o/zYzvvfx741t/1D7nKTjRJVZuR+zdVaCthRxD/Xmpas2
         kzJ/x8N9//m1HuXULaydjgzIzrPDquNnKfOcn+wMBpN+go5KRxkXHye0PeaQg5b+2UN5
         srag==
X-Forwarded-Encrypted: i=1; AL+hErEEPdxo+4NFeCP8EQAIAniSsBvHKci6/E+a0ekwfgctu+fukJ0iIArkaDNAXi3gByCgm+q+sic5sLiQm+QcKBTr@lists.infradead.org
X-Gm-Message-State: AB4q+uE9l+nzM1SV/2Rut1c5xnA3UMGcyVINkM4FPizZVo3VJ+clef19
	gBs76dwn3rXS7sP/6D6f0asLg4NhnkzfxIxVGnZbjcm24M+586iakhFd
X-Gm-Gg: AZFdTZd1saX8m7JpMp0EjLEvOGCDW8wAvxgiUUaO8JV1MvbFj2xsUw4Qx4rnJL7DRzj
	maksvzLllZrYCl4u057fPUZgF9ORopdxqzOfZMkPRAwFlw8vShrna7KaDLWgehjXKUh+VnfUoJ9
	6viDzfq1HarBfqLea3XdYYcJBxRPXV0ijIw4gz6SzDTlunbrUbn958o8KyNLOndJVcEfPu388Gm
	mH8OK3uPKDHefSLsRaw+tL28h17qqdzulfg6F0n+GkDvFeOuI4sIY693QXCccX1sgtOpK14usLR
	4CJrCYemWi2zU9yUAiD76I6zSUaLVNRv0k4sT4LZOe9+FRxWvArIYAdnW02JsRCMfAmBNy1ZhV3
	XMRiNX0077M4Gh686mkbzlp2iHFEE/Dbr3UY9Z17OYFxWwbffw6DJnRzyQML+OvQlyjhavp5hUq
	7lIzRRDRN8FEOUHwQsJ42efXCRBAn5QTQjnmLUNZzer6Ey6LM73EMqJpTZlvef30G1KYHlqfogc
	uVsxj36YKR7ARADHrrNNB2u6QmI14f1Mb57Ac1glvfW9BmiVVnSkJAMlQ+e1ZpIzVEDd2Ad6FAj
	F+AMeO7Hc+dVsnsfQDwTPoKNjdi6vL9P5y7GELx6fYMQcUPbueUy4wZpCX2yWXuoFVnAt5snCiS
	2mMgB5GR0v2aikSml6hPXgQ==
X-Received: by 2002:a17:90b:3f87:b0:3b9:58e1:d521 with SMTP id 98e67ed59e1d1-3bbbb45558bmr15350352a91.32.1798437433073;
        Sun, 27 Dec 2026 21:57:13 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm22276555a91.2.2026.12.27.21.57.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:57:12 -0800 (PST)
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
Subject: [PATCH 2/7] arm64: paravirt: implement kvm_check_and_clear_guest_paused() via PV_TIME_ST
Date: Mon, 28 Dec 2026 13:56:41 +0800
Message-Id: <20261228055646.13626-3-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_215714_361724_630C5ABA 
X-CRM114-Status: GOOD (  20.66  )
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

On arm64 virtualized guests, arch/arm64 falls back to
asm-generic/kvm_para.h where kvm_check_and_clear_guest_paused() always
returns false. When a VM or vCPU is paused by the host (e.g., hypervisor
overcommit, live migration, or QMP stop/SIGSTOP), guest stall detectors
that consult kvm_check_and_clear_guest_paused() can emit false-positive
softlockup, RCU CPU stall, or workqueue stall warnings upon resume
(Scenario S2).

Provide an arm64-specific asm/kvm_para.h and implement
kvm_check_and_clear_guest_paused() in arch/arm64/kernel/paravirt.c
using the standard SMCCC PV_TIME_ST stolen-time clock. Track per-CPU
stolen-time deltas under local_irq_save() with guest-execution decay
against a threshold of max(2 * watchdog_thresh / 5, 1s) (matching one
watchdog sample_period so split checks across softlockup, workqueue, and
RCU stall callers neither lose heavy steal bursts nor accumulate low
trickle steal indefinitely). When a pause is detected, reset the
softlockup, workqueue, clocksource, RCU CPU stall, hung-task, and local
NMI touch state. (Asymmetric single-vCPU pauses still checked remotely
by an unpaused buddy CPU or PMU cycle counter remain governed by their
respective detector paths.) On bare metal or without PV_TIME_ST,
static_branch_unlikely() short-circuits with zero hot-path overhead.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 arch/arm64/include/asm/kvm_para.h |  32 +++++++++
 arch/arm64/include/asm/paravirt.h |   7 ++
 arch/arm64/kernel/paravirt.c      | 110 ++++++++++++++++++++++++++++++
 3 files changed, 149 insertions(+)
 create mode 100644 arch/arm64/include/asm/kvm_para.h

diff --git a/arch/arm64/include/asm/kvm_para.h b/arch/arm64/include/asm/kvm_para.h
new file mode 100644
index 000000000000..68c6c2ec341a
--- /dev/null
+++ b/arch/arm64/include/asm/kvm_para.h
@@ -0,0 +1,32 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_ARM64_KVM_PARA_H
+#define _ASM_ARM64_KVM_PARA_H
+#define _ASM_GENERIC_KVM_PARA_H
+
+#include <uapi/asm-generic/kvm_para.h>
+
+#ifdef CONFIG_PARAVIRT_TIME_ACCOUNTING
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
index cb037e742372..331dc61f8214 100644
--- a/arch/arm64/include/asm/paravirt.h
+++ b/arch/arm64/include/asm/paravirt.h
@@ -6,6 +6,13 @@
 
 int __init pv_time_init(void);
 
+#if IS_ENABLED(CONFIG_KUNIT) && defined(CONFIG_PARAVIRT_TIME_ACCOUNTING)
+u64 arm64_pv_steal_thresh_ns(unsigned int thresh_sec);
+bool arm64_pv_steal_check_pause(u64 now_steal, u64 now_mono,
+				u64 *last_steal, u64 *last_mono,
+				u64 *accum_ns, bool *inited, u64 thresh_ns);
+#endif
+
 #else
 
 #define pv_time_init() do {} while (0)
diff --git a/arch/arm64/kernel/paravirt.c b/arch/arm64/kernel/paravirt.c
index ef77fcab7f61..7fec876b9c37 100644
--- a/arch/arm64/kernel/paravirt.c
+++ b/arch/arm64/kernel/paravirt.c
@@ -9,10 +9,17 @@
 #define pr_fmt(fmt) "arm-pv: " fmt
 
 #include <linux/arm-smccc.h>
+#include <linux/clocksource.h>
 #include <linux/cpuhotplug.h>
+#include <linux/cpumask.h>
+#include <linux/irqflags.h>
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
@@ -20,6 +27,8 @@
 #include <linux/types.h>
 #include <linux/static_call.h>
 #include <linux/sched/cputime.h>
+#include <linux/workqueue.h>
+#include <kunit/visibility.h>
 
 #include <asm/paravirt.h>
 #include <asm/pvclock-abi.h>
@@ -30,6 +39,12 @@ struct pv_time_stolen_time_region {
 };
 
 static DEFINE_PER_CPU(struct pv_time_stolen_time_region, stolen_time_region);
+#ifdef CONFIG_PARAVIRT_TIME_ACCOUNTING
+static DEFINE_PER_CPU(u64, pv_last_steal_ns);
+static DEFINE_PER_CPU(u64, pv_last_mono_ns);
+static DEFINE_PER_CPU(u64, pv_pause_accum_ns);
+static DEFINE_PER_CPU(bool, pv_steal_inited);
+#endif
 
 static bool steal_acc __initdata = true;
 static int __init parse_no_stealacc(char *arg)
@@ -78,6 +93,10 @@ static int stolen_time_cpu_down_prepare(unsigned int cpu)
 	kaddr = rcu_replace_pointer(reg->kaddr, NULL, true);
 	synchronize_rcu();
 	memunmap(kaddr);
+#ifdef CONFIG_PARAVIRT_TIME_ACCOUNTING
+	this_cpu_write(pv_pause_accum_ns, 0);
+	this_cpu_write(pv_steal_inited, false);
+#endif
 
 	return 0;
 }
@@ -165,3 +184,94 @@ int __init pv_time_init(void)
 
 	return 0;
 }
+
+#ifdef CONFIG_PARAVIRT_TIME_ACCOUNTING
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
+	accum = (*accum_ns > dt_run) ? (*accum_ns - dt_run) : 0;
+	accum += dt_steal;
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
+	u64 now_steal, now_mono, thresh_ns;
+	unsigned int thresh_sec = 10;
+	unsigned long flags;
+	bool paused;
+	int cpu;
+
+	if (!static_branch_unlikely(&paravirt_steal_enabled))
+		return false;
+
+#ifdef CONFIG_LOCKUP_DETECTOR
+	thresh_sec = READ_ONCE(watchdog_thresh);
+#endif
+	thresh_ns = arm64_pv_steal_thresh_ns(thresh_sec);
+
+	local_irq_save(flags);
+	cpu = smp_processor_id();
+	now_mono = ktime_get_mono_fast_ns();
+	now_steal = para_steal_clock(cpu);
+	paused = arm64_pv_steal_check_pause(now_steal, now_mono,
+					    this_cpu_ptr(&pv_last_steal_ns),
+					    this_cpu_ptr(&pv_last_mono_ns),
+					    this_cpu_ptr(&pv_pause_accum_ns),
+					    this_cpu_ptr(&pv_steal_inited),
+					    thresh_ns);
+	if (paused) {
+		int c;
+
+		touch_softlockup_watchdog_sync();
+		touch_all_softlockup_watchdogs();
+		for_each_online_cpu(c)
+			wq_watchdog_touch(c);
+		clocksource_touch_watchdog();
+		rcu_cpu_stall_reset();
+		reset_hung_task_detector();
+		touch_nmi_watchdog();
+	}
+	local_irq_restore(flags);
+
+	return paused;
+}
+EXPORT_SYMBOL_GPL(kvm_check_and_clear_guest_paused);
+#endif /* CONFIG_PARAVIRT_TIME_ACCOUNTING */
-- 
2.32.0


