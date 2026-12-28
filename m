Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6974606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 22:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DXHa4mdK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cymf14knGa+tA5Je3LLPnhf9C+0BRU+1pnVfPh0/Zbk=; b=DXHa4mdK/RE2oe
	Z0JgxuJxOGbG+9u3fP8y0F5GCo/rmyot5VzliSHyEJkzI9yuNktVs7C0V0xTC4VrBpWQIqis10agl
	qyIvdvBCsbXyIko+GeHTfoQsw4Rv0YuYfTLWaLtp2eP2/n5wRu5wiu+pCbRgO1ogSkNv9Cy5vKgfS
	UVMXnPWkQEFsXyGXlt/5iHaVP9uZAwXYBPSkVmmKf79RYIGAf1pHWqk5NSRMA8yeXTmSFQw4O2vVv
	Qz76/yDRxrlnYeb2ILxhcDwlFw3knLIOLoPPsEZBxRBX4cJy+mbntZubkSn2pIJaZ/3CrUS9iNmMu
	NUQj71jcgNQzt++W9aZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJd7-000000036iI-1mYr;
	Mon, 28 Dec 2026 22:55:49 +0000
Received: from mail-pl1-f170.google.com ([209.85.214.170])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJd4-000000036ge-2qUw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 22:55:47 +0000
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7a7d28898so33181695ad.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 14:55:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498546; x=1799103346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cymf14knGa+tA5Je3LLPnhf9C+0BRU+1pnVfPh0/Zbk=;
        b=TGnyWk6SmGkRcDVD3IIQZZ1Q/OH2iZaGR8Q53QT6Llf4SeCbfFqR1DOsFB6T52R9kx
         +zGZsDYDy3clCdNqR+gx/ALzqu5e7S92bJkxGxuXwZU7R1suXRhyUiYkOJt+YIa1rcUP
         OYIhBS79PR9t4M43xXfB+/cdyxiSMuB9Y7UdgZ5MM37UU1/OCd2hEKStSsLEY7U5F2ml
         dvANjscZNxmOyEC+TQJMeuJ0jdCvqUjuGqJhfzXaMZknlmWbR+gvuuu5f8ZmpNff5lDz
         itNtPBQCkLgFMjg4tg6EyIvPjYnoaQ2/NA1o2hPdr6PUd4Kb06XYvgMDi7XZHERvSkGs
         jXww==
X-Forwarded-Encrypted: i=1; AL+hErEdtxL4qq4OIyBon/Hmi5v8xWTU2bLWDpxun4Vnz4Vv/odKU9VZqvoxpOng4qT+kqhNXjguQJSPLdjCmOqnrrq6@lists.infradead.org
X-Gm-Message-State: AB4q+uElRW5zR88xIIQ7knhwRR/HqawNKzFD06410FBZNJnRLB7207bv
	4s5OCsdBCaRjljFvAc33EeMZB1xkYRBxVgL1tH2J6RQMLjDj411Psqop
X-Gm-Gg: AZFdTZexvNt3UyqRcz4H5W3WBluPgHQpiToKSxYy/GKGFmRmX81RhaxCJB5a3kO6pv1
	xVjDgZGecKOcnVtCBDiGy0yrq4mTVmIhhkolnQP+MC04U+L3bW+A0f3HEIhqkgDoIXs7hRBBNGi
	kkQgEH4KeIOYlS1AzU7TEPJwe2dkwQ/fkp6e1m8qux4ghXmxYCVPeP6Pg/5O2zAtQBOlWoOC0B8
	zet6D+VBQcchY+8zGAiMtYUkPYV4hv+ERX57YId8nB6pTgbB8f/kkou6PJSlbacgGRbunz8+4+6
	p6slWPSZ4QP3EtIvDzHhV6CMtnroh+RXPL+w+BrpAyW+uRnPp8mwdxMoX2N/Kai4BpoHCNsYyrp
	tL1YA/7DXBrwBQ0Sc4cYLOY/LbVgcF0cYdxqfS9jgmo4i1CWM6Bl0yAGBzsKBF5LXev+3ue+Yr5
	ttOQrl4BUFU9Fanx3h4oGagY5Y0+D7IKkf46nExbc/2W53whE4v8D6OFqY6fH5jfnrV0M/FSIqY
	4wbI4tiBCpEU+lEQD+AeLuR/ZjK9EOr9cMOzgTE1qk1V/ibUbo7IirV9qB2zoMcSlaxJi7I1QDa
	LRbIBsWrRRiqxFUIS4M6itJvdiq3U2UWqspukkQlmf0GOJqiit+uuCHzqOB5DSmbT8W7n4ch0qE
	R
X-Received: by 2002:a17:903:228e:b0:2f1:950d:f7de with SMTP id d9443c01a7336-2f771d4aa39mr181822715ad.3.1798498545350;
        Mon, 28 Dec 2026 14:55:45 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm178314165ad.53.2026.12.28.14.55.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:55:45 -0800 (PST)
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
Subject: [PATCH v3 2/7] arm64: paravirt: implement kvm_check_and_clear_guest_paused() via PV_TIME_ST
Date: Tue, 29 Dec 2026 06:55:07 +0800
Message-Id: <20261228225512.92926-3-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228225512.92926-1-xiehongyu1@kylinos.cn>
References: <20261228225512.92926-1-xiehongyu1@kylinos.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_145546_729821_B8081AD9 
X-CRM114-Status: GOOD (  28.32  )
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

Provide a standalone arch/arm64/include/uapi/asm/kvm_para.h and
arch/arm64/include/asm/kvm_para.h, and implement
kvm_check_and_clear_guest_paused() in arch/arm64/kernel/paravirt.c
under CONFIG_PARAVIRT when SMCCC PV_TIME_ST is active (pv_time_active).
Initialize per-CPU stolen-time baselines before publishing reg->kaddr
under local_irq_save() during CPU online (and clear reg->kaddr before
resetting state on teardown) so hotplug IRQs cannot poison the
baseline. Detect pause bursts when a single interval loses at least
thresh_ns of steal time with less than thresh_ns of run time, or when
consecutive intervals sustain >75% steal up to thresh_ns, while
rejecting sustained moderate overcommit. Touch local per-CPU watchdog
state (softlockup, workqueue, and NMI touch) and call
rcu_cpu_stall_reset() to satisfy check_cpu_stall()'s pre-call
jiffies_stall cmpxchg contract and cross-caller steal-delta consumption
while avoiding unrelated global clocksource and hung-task resets. On
bare metal or hypervisors without PV_TIME_ST,
static_branch_unlikely(&paravirt_steal_enabled) and pv_time_active
short-circuit with zero hot-path overhead. (Host-stopped pauses such as
QMP stop or SIGSTOP where PV_TIME_ST does not advance require separate
hypervisor pause-time signaling.)

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 arch/arm64/include/asm/kvm_para.h      |  32 +++++
 arch/arm64/include/asm/paravirt.h      |   9 ++
 arch/arm64/include/uapi/asm/Kbuild     |   2 -
 arch/arm64/include/uapi/asm/kvm_para.h |  11 ++
 arch/arm64/kernel/paravirt.c           | 168 +++++++++++++++++++++++--
 5 files changed, 212 insertions(+), 10 deletions(-)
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
index ef77fcab7f61..0548ec961ff9 100644
--- a/arch/arm64/kernel/paravirt.c
+++ b/arch/arm64/kernel/paravirt.c
@@ -10,9 +10,15 @@
 
 #include <linux/arm-smccc.h>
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
@@ -20,6 +26,8 @@
 #include <linux/types.h>
 #include <linux/static_call.h>
 #include <linux/sched/cputime.h>
+#include <linux/workqueue.h>
+#include <kunit/visibility.h>
 
 #include <asm/paravirt.h>
 #include <asm/pvclock-abi.h>
@@ -30,6 +38,11 @@ struct pv_time_stolen_time_region {
 };
 
 static DEFINE_PER_CPU(struct pv_time_stolen_time_region, stolen_time_region);
+static DEFINE_PER_CPU(u64, pv_last_steal_ns);
+static DEFINE_PER_CPU(u64, pv_last_mono_ns);
+static DEFINE_PER_CPU(u64, pv_pause_accum_ns);
+static DEFINE_PER_CPU(bool, pv_steal_inited);
+static bool pv_time_active __ro_after_init;
 
 static bool steal_acc __initdata = true;
 static int __init parse_no_stealacc(char *arg)
@@ -70,14 +83,19 @@ static int stolen_time_cpu_down_prepare(unsigned int cpu)
 {
 	struct pvclock_vcpu_stolen_time *kaddr = NULL;
 	struct pv_time_stolen_time_region *reg;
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
+	local_irq_save(flags);
+	this_cpu_write(pv_pause_accum_ns, 0);
+	this_cpu_write(pv_steal_inited, false);
+	local_irq_restore(flags);
 
 	return 0;
 }
@@ -87,6 +105,7 @@ static int stolen_time_cpu_online(unsigned int cpu)
 	struct pvclock_vcpu_stolen_time *kaddr = NULL;
 	struct pv_time_stolen_time_region *reg;
 	struct arm_smccc_res res;
+	unsigned long flags;
 
 	reg = this_cpu_ptr(&stolen_time_region);
 
@@ -99,9 +118,7 @@ static int stolen_time_cpu_online(unsigned int cpu)
 			      sizeof(struct pvclock_vcpu_stolen_time),
 			      MEMREMAP_WB);
 
-	rcu_assign_pointer(reg->kaddr, kaddr);
-
-	if (!reg->kaddr) {
+	if (!kaddr) {
 		pr_warn("Failed to map stolen time data structure\n");
 		return -ENOMEM;
 	}
@@ -109,9 +126,24 @@ static int stolen_time_cpu_online(unsigned int cpu)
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
+	local_irq_save(flags);
+	this_cpu_write(pv_last_steal_ns,
+		       le64_to_cpu(READ_ONCE(kaddr->stolen_time)));
+	this_cpu_write(pv_last_mono_ns, ktime_get_mono_fast_ns());
+	this_cpu_write(pv_pause_accum_ns, 0);
+	this_cpu_write(pv_steal_inited, true);
+	rcu_assign_pointer(reg->kaddr, kaddr);
+	local_irq_restore(flags);
+
 	return 0;
 }
 
@@ -155,6 +187,7 @@ int __init pv_time_init(void)
 	if (ret)
 		return ret;
 
+	pv_time_active = true;
 	static_call_update(pv_steal_clock, para_steal_clock);
 
 	static_branch_inc(&paravirt_steal_enabled);
@@ -165,3 +198,122 @@ int __init pv_time_init(void)
 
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
+	 * Detect a host pause burst either when a single interval loses at
+	 * least thresh_ns of steal time while getting less than thresh_ns of
+	 * actual run time (catches e.g. 1s run + 4s freeze), or when consecutive
+	 * intervals sustain >75% steal and accumulate to thresh_ns (decayed by
+	 * dt_run). Sustained moderate host overcommit (~50%) fails both checks
+	 * and cannot mask genuine stalls.
+	 */
+	if (dt_steal >= thresh_ns && dt_run < thresh_ns) {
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
+	u64 now_steal, now_mono, thresh_ns;
+	unsigned int thresh_sec = 10;
+	unsigned long flags;
+	bool paused;
+	int cpu;
+
+	if (!static_branch_unlikely(&paravirt_steal_enabled) || !pv_time_active)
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
+	if (!rcu_access_pointer(this_cpu_ptr(&stolen_time_region)->kaddr)) {
+		local_irq_restore(flags);
+		return false;
+	}
+	cpu = smp_processor_id();
+	now_mono = ktime_get_mono_fast_ns();
+	now_steal = paravirt_steal_clock(cpu);
+	paused = arm64_pv_steal_check_pause(now_steal, now_mono,
+					    this_cpu_ptr(&pv_last_steal_ns),
+					    this_cpu_ptr(&pv_last_mono_ns),
+					    this_cpu_ptr(&pv_pause_accum_ns),
+					    this_cpu_ptr(&pv_steal_inited),
+					    thresh_ns);
+	/*
+	 * PV_TIME_ST tracks per-vCPU run_delay rather than a VM-wide stop,
+	 * so omit global clocksource and hung-task resets. However, we must
+	 * call rcu_cpu_stall_reset() alongside local per-CPU watchdog touches:
+	 * check_cpu_stall() parks rcu_state.jiffies_stall at jiffies +
+	 * ULONG_MAX / 2 before calling us and returns early on true, relying
+	 * on rcu_cpu_stall_reset() so rcu_gp_fqs() re-arms jiffies_stall
+	 * after 3 FQS loops (and protecting check_cpu_stall() when
+	 * watchdog_timer_fn() consumes the steal delta earlier in the tick).
+	 */
+	if (paused) {
+		touch_softlockup_watchdog_sync();
+		wq_watchdog_touch(cpu);
+		touch_nmi_watchdog();
+		rcu_cpu_stall_reset();
+	}
+	local_irq_restore(flags);
+
+	return paused;
+}
+EXPORT_SYMBOL_GPL(kvm_check_and_clear_guest_paused);
-- 
2.32.0


