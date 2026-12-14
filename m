Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDDA3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 17:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mi2Dva24;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=REkZ75pV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bhszOkyao41iYzVlzoQHIW7r8UdxnbjHIdK4TugKBr0=; b=mi2Dva242f8uNKvermMHGeleP3
	dr5O9SzHVbTe5SuYlDfQTNDUx8H/3be0DQubbZmpxnb8ZZxD12yA91txvnf1MEQMHFAc15l0I3uT5
	r9+v2z5c41Jdh5Ba5oU8Pw+N/yDaU4OzhLz6CNz0X8EvELF6Z8NB+8lXFvg9A0GJpDwdv0G8ZFAqs
	FLyHpwuSa46xfCUOHBQAZTMlC1zVxT9bbzJASlMuCh7fgIhCrhtyNVG8lfLpqdr5z4AfeKAUrO1aX
	2cCzzr0onp0wuD9hfFB1kVAC564KZwZIqqPU9OjMNJWOgWXey8l6x6COJJy156SXxi1oYhi4albkS
	QQMeT+Iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9wF-00000008OAX-0xyv;
	Mon, 14 Dec 2026 17:34:15 +0000
Received: from m16.mail.163.com ([220.197.31.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9wC-00000008O9x-1qaG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 17:34:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=bh
	szOkyao41iYzVlzoQHIW7r8UdxnbjHIdK4TugKBr0=; b=REkZ75pVbbGczNchpj
	q5636vGYWFhl31HBMGM7iry8iNmQKpt60Wif9uF1Qs9KFWtJx5rv3elfyRRh8yDk
	ETGeprsch0sef8uZT5GcaRYOlZ1Qi4p+P5cZOOC9RPGHEKlM0huzw0lIKnCZUEqV
	Hz6Mxu8K8Ntk7vyezzIRajtXk=
Received: from iymb-virtual-machine.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDHl_xsKCBrt2u7OA--.13278S4;
	Tue, 15 Dec 2026 01:33:33 +0800 (CST)
From: iymbai@163.com
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bai Yuanming <iymbai@163.com>,
	stable@vger.kernel.org
Subject: [PATCH] arm64: hw_breakpoint: Fix single-stepping for per-cpu events
Date: Tue, 15 Dec 2026 01:33:32 +0800
Message-Id: <20261214173332.7-1-iymbai@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDHl_xsKCBrt2u7OA--.13278S4
X-Coremail-Antispam: 1Uf129KBjvJXoW3Gr45KF1ktr15CFy8JF47urg_yoW7Zrykpr
	ZIvrnYyr4DGry29wnIvw1jyF13Cws7ZrW5KF1kt3yFy34Y9ry3WF4kW345JrW5Cr97Xa4Y
	yrWjqFy8ZFWUZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEv38UUUUUU=
X-CM-SenderInfo: xl1putrl6rljoofrz/xtbC+g0I12sgKG3yVQAA3B
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_093412_952688_E16AF438 
X-CRM114-Status: GOOD (  19.17  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bai Yuanming <iymbai@163.com>

Per-cpu kernel watchpoints (hw.target == NULL), created via
perf_event_create_kernel_counter() with a custom overflow handler, receive
no single-step recovery: every hit re-executes the watched instruction,
pinning the task in an exception storm. perf_event_alloc() sets hw.target
only when a task is supplied, so a NULL target marks a per-cpu event.

do_breakpoint() and watchpoint_report() only take a step for
is_default_overflow_handler() -- the default overflow handler path, used
by perf_event_open() and kernel counters without a custom callback.
watchpoint_report() also steps when a kernel-mode uaccess hits an EL0
watchpoint, since userspace cannot step that access. A custom overflow
handler cannot perform the step itself: recovery needs private
hw_breakpoint.c helpers, and perf core does not single-step breakpoint
events.

The in-tree samples/hw_breakpoint/data_breakpoint.c registers a per-cpu
watchpoint via register_wide_hw_breakpoint() with a custom handler. On
v6.19 (qemu-system-aarch64 TCG, -M virt, 2 CPUs), loading it with
"insmod data_breakpoint.ko ksym=dirty_writeback_interval" (the default
ksym=jiffies fails because __symbol_get() only accepts GPL-only symbols)
and writing the watched kernel unsigned int via
"echo 600 > /proc/sys/vm/dirty_writeback_centisecs" freezes PID 1: at
least 14,640 handler reports were visible while printk dropped 6,799,364
messages; the host timeout reaped the VM at 239.6 s, 208 s after the
first hit. With the patch, the same write produces 3 hits, each followed
by a managed single step, and returns.

A per-cpu counter module quantifies this. Unpatched, 1,738,484 watchpoint
hits make no store progress, and the first "alive" marker appears only
37.8 s after start--after our harness left its test sequence and entered
teardown, so it is an artifact rather than recovery. Patched, 100,000
stores complete in 3.3 s with 100,449 watchpoint hits (about 1.004 per
store), each followed by a framework-managed single step. The unpatched
PASS line is likewise a teardown artifact; the userspace default-handler
control passes in both runs.

The fix extends the default handler's stepping policy to per-cpu events:
per-cpu events have no userspace/ptrace consumer to manage stepping, so the
framework steps them. Per-task events (notably ptrace/GDB custom-handler
breakpoints) keep their existing semantics, and default-handler events are
unaffected.

do_breakpoint() has the same gate and gets the same change, though it was
not separately reproduced: hw_breakpoint_arch_parse() rejects per-task EL1
breakpoints, so for custom-handler EL1 execute breakpoints the per-cpu case
is the only reachable one and needs the same stepping. In
do_watchpoint(), a later match overwrites step with '=' rather than OR-ing
it; that pre-existing limitation is out of scope for this patch.

A 2017 series by Pratyush Anand gated stepping on
is_default_overflow_handler(bp) ||
(!user_mode(regs) && bp->overflow_handler). It was not merged because
changing the handler policy breaks userspace such as GDB, and Mark
Rutland objected to keying on regs, suggesting an event flag. Keying on
!hw.target instead keeps GDB's per-task events out of scope. A 2023
BPF-only fix (d11a69873d9a, "hw_breakpoint: fix single-stepping when
using bpf_overflow_handler") added uses_default_overflow_handler(),
removed in 2024 by 76f6d5884582; current kernels are back to the gate
whose current form (1879445dfa7b, v4.7) is an equivalent rename of the
original !bp->overflow_handler test.

For custom overflow handlers the gate is unchanged since v3.7. This patch
is arm64-only; arch/arm has the same gate but is not addressed or
reproduced here. It applies directly to v6.1 and v6.12; v6.6 still uses
uses_default_overflow_handler() from the BPF fix, so its backport must
replace is_default_overflow_handler() with that helper to avoid
regressing BPF single-stepping.

Fixes: 478fcb2cdb23 ("arm64: Debugging support")
Cc: stable@vger.kernel.org
Signed-off-by: Bai Yuanming <iymbai@163.com>
---
 arch/arm64/kernel/hw_breakpoint.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kernel/hw_breakpoint.c b/arch/arm64/kernel/hw_breakpoint.c
index ab76b36..5f6f2e5 100644
--- a/arch/arm64/kernel/hw_breakpoint.c
+++ b/arch/arm64/kernel/hw_breakpoint.c
@@ -655,7 +655,12 @@ void do_breakpoint(unsigned long esr, struct pt_regs *regs)
 		perf_bp_event(bp, regs);
 
 		/* Do we need to handle the stepping? */
-		if (is_default_overflow_handler(bp))
+		/*
+		 * Per-cpu events (no task target) have no userspace/ptrace
+		 * consumer to manage stepping, so the framework must step
+		 * them as it does for the default handler.
+		 */
+		if (is_default_overflow_handler(bp) || !bp->hw.target)
 			step = 1;
 unlock:
 		rcu_read_unlock();
@@ -732,7 +737,12 @@ static u64 get_distance_from_watchpoint(unsigned long addr, u64 val,
 static int watchpoint_report(struct perf_event *wp, unsigned long addr,
 			     struct pt_regs *regs)
 {
-	int step = is_default_overflow_handler(wp);
+	/*
+	 * Per-cpu events (no task target) have no userspace/ptrace
+	 * consumer to manage stepping, so the framework must step
+	 * them as it does for the default handler.
+	 */
+	int step = is_default_overflow_handler(wp) || !wp->hw.target;
 	struct arch_hw_breakpoint *info = counter_arch_bp(wp);
 
 	info->trigger = addr;
-- 
1.8.3.1


