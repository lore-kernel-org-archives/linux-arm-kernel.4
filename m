Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D4E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 11:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JWG0GvD4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LtQWHmC64VMA5uuIWVV6ZB4p2ZqsiHqGJNWGv2nuh9U=; b=JWG0GvD4gAK/JZ
	Y9Kt9HzbFgW2MTD27piS/4j2HfbF/hDn11UVZvr3tJlL9TBZ5XY3m2H1+WUVGCCtqZEsCz5cNBy3g
	J55juZTHJAn1pT1H4Bb5mofm/A5Z30DkFMZ1EcYibMZjr/6jd/AKJ3ORJeZSI6ALiksF6NQ0ZCxT7
	rXNqH4kM6HnGdNNzJyYRqynrWevGeqB2pZONdYDHg0TXoKH3smj5lUeTZLY5P5WstKrgv+SfI6FMl
	xVFY438FEAxfeUyONuoF3SQ5QoIWZLBNghC2PO8W9BacM3ClefA/V2+IsiU76dOGjvLtkaUYHpZTD
	P0tvd2R5fMTCMH4seUNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8qJ-000000026V1-2vBV;
	Mon, 28 Dec 2026 11:24:43 +0000
Received: from mail-pg1-f170.google.com ([209.85.215.170])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8qG-000000026TX-3uxD
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 11:24:42 +0000
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so4423846a12.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 03:24:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457080; x=1799061880;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LtQWHmC64VMA5uuIWVV6ZB4p2ZqsiHqGJNWGv2nuh9U=;
        b=yIVOKNsd6+wRSuqqVmbrQyZuRId58UhrkJKg5v4vtdw7LwpmRtomvPu+Iyjg/tpy7p
         CZghLwBzvrdCbPyIJ4T5r19rtsh8SoTUnSH6qXTRPk1E6754ecm0bi4xuvaBB3F3C/j5
         WrkweTN8NMKlxXEX3/uAOOBRZCwswOxAe+OsTIdJauA8ZoTN86RxJgK5tbGJWw2v+g5A
         OSiSWLFH0P7UkeeVOviYKXF8PkQKG/T7GJe5UknIFFYHh7mm5qaI7A/tvdmLewrXlxpu
         ZY92trdhHCUUab1Cdyd0bPPh6z1dE/BNRR3khqbAmllLC2tr3sYO5MOZBnriza9nJ2wz
         YhsA==
X-Forwarded-Encrypted: i=1; AL+hErHghe/iuGENSIKhv0SFIOc1xxa6KeRqvMq2dIWGLWOLbKR1LaS9xurJ1jk8ALt0QIVpTas3Z1Sz7p6Y3hFHNc/D@lists.infradead.org
X-Gm-Message-State: AB4q+uHqbc/f4/7IPqoMaJgg2jPqt68HeJJ3BktdDocB7vVBeBzAFemd
	gJQ/9g+ZBy78mX9vO8Ukez67xNU7D3nQmSklZGoxIYXPwqm4j51jxe6qJYwVAfZCT/AuWg==
X-Gm-Gg: AZFdTZd9tVlgjqGjbLE8JenIpbmIDdK7IvBgfxAFxO+4Q6tXoYSPLUzFk4S1oKpgT63
	y+yHmA7dJlDflbsST1fl9qSmBZKjWdCxzSOqPJLr5H5sAQnvWbkCgWAm6sNGl1YxBZGmDfDikXq
	51Vw8KqHhbmnyqd2ZE0d+fx/mIdQhI3/ivaFH/euatqUDjt6A7Xd4Mhwzh667/5563h+2hCFa/3
	8PK6Gc6b9ZEBbr4GdDhLaZZ0qyhAlzHVX4KMvGjw2/LW6RRPw2dPloyH9jZUekqy+hlbQb2xHCn
	UVkdKy32iTM9szR7enrsyf7B9NmAFdQeAEVxlmlxOh0zr1wt3s2C4BBb5jA/MPEpYXgPKZqrvEa
	cbrbVwdx5WTUEF2IZz/gcAjEtueI052Ojokc3LXoxZcDEg8GpOqeQtkMuVsSLEacXx44+Mo3d2v
	VCFNYYS6Q43ZXagyGXfNyS6bzoaClFwzQKRxe5vHDJJmwEVS1F6av8bLCgFzIepwLjOxB2KYqnK
	rUqs8u1kR5j2r7QIrkV4OrJijuzbd02j0hTrpR3q4vzAjrk/k3wH2LiWyGhzXpvNH9U/h1xTcK8
	muQs6SrnwaIR/2p8qSogksS8s972zo19tnaIsddnlgBtEKHUG2Vjx5q7R5T6Q1Oa9ETos5ZcZNh
	XXxHAIJLUNkbZAEcg8lhRxg==
X-Received: by 2002:a17:90b:1a8b:b0:3b8:ba8a:f10b with SMTP id 98e67ed59e1d1-3bbbaf8de92mr15781095a91.1.1798457079241;
        Mon, 28 Dec 2026 03:24:39 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm15611552a91.7.2026.12.28.03.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:24:38 -0800 (PST)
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
Subject: [PATCH v2 2/7] arm64: paravirt: implement kvm_check_and_clear_guest_paused() via PV_TIME_ST
Date: Mon, 28 Dec 2026 19:23:04 +0800
Message-Id: <20261228112309.71726-3-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228112309.71726-1-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
 <20261228112309.71726-1-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_032440_983769_BC07B50E 
X-CRM114-Status: GOOD (  27.67  )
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
returns false. When a vCPU experiences severe host CPU starvation or
preemption steal bursts, guest stall detectors that consult
kvm_check_and_clear_guest_paused() can emit false-positive softlockup,
RCU CPU stall, or workqueue stall warnings upon resume.

Provide an arm64-specific asm/kvm_para.h (and uapi/asm/kvm_para.h to
avoid asm-generic wrapper include-order collisions) and implement
kvm_check_and_clear_guest_paused() in arch/arm64/kernel/paravirt.c
under CONFIG_PARAVIRT using paravirt_steal_clock(). Track per-CPU
stolen-time deltas initialized at CPU online under local_irq_save(),
requiring near-total starvation (>80% steal) against a threshold of
max(2 * watchdog_thresh / 5, 1s) so sustained moderate overcommit does
not mask genuine stalls. When a pause burst is detected, reset the
local softlockup, workqueue, clocksource, RCU CPU stall, hung-task, and
NMI touch state. On bare metal or without PV steal clock,
static_branch_unlikely(&paravirt_steal_enabled) short-circuits with zero
hot-path overhead. (Note that host-stopped pauses such as QMP stop or
SIGSTOP where PV_TIME_ST does not advance require separate hypervisor
pause-time signaling.)

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 arch/arm64/include/asm/kvm_para.h      |  33 ++++++
 arch/arm64/include/asm/paravirt.h      |   9 ++
 arch/arm64/include/uapi/asm/Kbuild     |   2 -
 arch/arm64/include/uapi/asm/kvm_para.h |   2 +
 arch/arm64/kernel/paravirt.c           | 151 +++++++++++++++++++++++++
 5 files changed, 195 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_para.h
 create mode 100644 arch/arm64/include/uapi/asm/kvm_para.h

diff --git a/arch/arm64/include/asm/kvm_para.h b/arch/arm64/include/asm/kvm_para.h
new file mode 100644
index 000000000000..967928b1e300
--- /dev/null
+++ b/arch/arm64/include/asm/kvm_para.h
@@ -0,0 +1,33 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_ARM64_KVM_PARA_H
+#define _ASM_ARM64_KVM_PARA_H
+#define _ASM_GENERIC_KVM_PARA_H
+
+#include <linux/types.h>
+#include <uapi/asm-generic/kvm_para.h>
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
index 000000000000..baacc4996d18
--- /dev/null
+++ b/arch/arm64/include/uapi/asm/kvm_para.h
@@ -0,0 +1,2 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
+#include <asm-generic/kvm_para.h>
diff --git a/arch/arm64/kernel/paravirt.c b/arch/arm64/kernel/paravirt.c
index ef77fcab7f61..3a55191f1273 100644
--- a/arch/arm64/kernel/paravirt.c
+++ b/arch/arm64/kernel/paravirt.c
@@ -9,10 +9,18 @@
 #define pr_fmt(fmt) "arm-pv: " fmt
 
 #include <linux/arm-smccc.h>
+#include <linux/clocksource.h>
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
@@ -20,6 +28,8 @@
 #include <linux/types.h>
 #include <linux/static_call.h>
 #include <linux/sched/cputime.h>
+#include <linux/workqueue.h>
+#include <kunit/visibility.h>
 
 #include <asm/paravirt.h>
 #include <asm/pvclock-abi.h>
@@ -30,6 +40,12 @@ struct pv_time_stolen_time_region {
 };
 
 static DEFINE_PER_CPU(struct pv_time_stolen_time_region, stolen_time_region);
+static DEFINE_PER_CPU(u64, pv_last_steal_ns);
+static DEFINE_PER_CPU(u64, pv_last_mono_ns);
+static DEFINE_PER_CPU(u64, pv_pause_accum_ns);
+static DEFINE_PER_CPU(unsigned long, pv_pause_jiffies);
+static DEFINE_PER_CPU(bool, pv_pause_jiffies_pending);
+static DEFINE_PER_CPU(bool, pv_steal_inited);
 
 static bool steal_acc __initdata = true;
 static int __init parse_no_stealacc(char *arg)
@@ -70,6 +86,13 @@ static int stolen_time_cpu_down_prepare(unsigned int cpu)
 {
 	struct pvclock_vcpu_stolen_time *kaddr = NULL;
 	struct pv_time_stolen_time_region *reg;
+	unsigned long flags;
+
+	local_irq_save(flags);
+	this_cpu_write(pv_pause_accum_ns, 0);
+	this_cpu_write(pv_pause_jiffies_pending, false);
+	this_cpu_write(pv_steal_inited, false);
+	local_irq_restore(flags);
 
 	reg = this_cpu_ptr(&stolen_time_region);
 	if (!reg->kaddr)
@@ -112,6 +135,19 @@ static int stolen_time_cpu_online(unsigned int cpu)
 		return -ENXIO;
 	}
 
+	{
+		unsigned long flags;
+
+		local_irq_save(flags);
+		this_cpu_write(pv_last_steal_ns,
+			       le64_to_cpu(READ_ONCE(kaddr->stolen_time)));
+		this_cpu_write(pv_last_mono_ns, ktime_get_mono_fast_ns());
+		this_cpu_write(pv_pause_accum_ns, 0);
+		this_cpu_write(pv_pause_jiffies_pending, false);
+		this_cpu_write(pv_steal_inited, true);
+		local_irq_restore(flags);
+	}
+
 	return 0;
 }
 
@@ -165,3 +201,118 @@ int __init pv_time_init(void)
 
 	return 0;
 }
+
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
+	/*
+	 * Only treat near-total starvation (>80% steal in the interval) as a
+	 * host pause burst so sustained ~50% host overcommit does not
+	 * accumulate indefinitely and mask genuine stalls. Use subtraction
+	 * rather than multiplication to avoid u64 overflow on large deltas.
+	 */
+	if (dt_steal > dt_mono - dt_mono / 5) {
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
+	{
+		int wthresh = READ_ONCE(watchdog_thresh);
+
+		if (wthresh > 0)
+			thresh_sec = wthresh;
+	}
+#endif
+	thresh_ns = arm64_pv_steal_thresh_ns(thresh_sec);
+
+	local_irq_save(flags);
+	cpu = smp_processor_id();
+	now_mono = ktime_get_mono_fast_ns();
+	now_steal = paravirt_steal_clock(cpu);
+	paused = arm64_pv_steal_check_pause(now_steal, now_mono,
+					    this_cpu_ptr(&pv_last_steal_ns),
+					    this_cpu_ptr(&pv_last_mono_ns),
+					    this_cpu_ptr(&pv_pause_accum_ns),
+					    this_cpu_ptr(&pv_steal_inited),
+					    thresh_ns);
+	if (paused) {
+		this_cpu_write(pv_pause_jiffies, READ_ONCE(jiffies));
+		this_cpu_write(pv_pause_jiffies_pending, true);
+	} else if (this_cpu_read(pv_pause_jiffies_pending) &&
+		   READ_ONCE(jiffies) != this_cpu_read(pv_pause_jiffies)) {
+		/*
+		 * On resume from a long pause, jiffies may still hold its
+		 * pre-pause value during the first check. Re-touch once after
+		 * tick_do_update_jiffies64() advances jiffies so jiffies-based
+		 * detectors such as wq_watchdog_touch() see the updated value.
+		 */
+		this_cpu_write(pv_pause_jiffies_pending, false);
+		paused = true;
+	}
+
+	if (paused) {
+		touch_softlockup_watchdog_sync();
+		wq_watchdog_touch(cpu);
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
-- 
2.32.0


