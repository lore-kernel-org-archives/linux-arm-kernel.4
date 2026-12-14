Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDD4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TnfOK9d0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfMB8g4u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:Reply-To:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:To:In-Reply-To:References:Message-Id:Content-Type:
	MIME-Version:Subject:Date:From:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zknqhPfFzOVyVPD8Z5csLwTdicFDgEE5T2ZDH6Nidu4=; b=TnfOK9d0VhXwr0UFgQP8BXchSe
	tjSlCDCrnlac4OO5D7fx5kU99xFDfGmmoYkHBX7tiIH1gyDoJlwslm6AxL37DdDuiXZkKGkhaxYrr
	rZQM5bWO16EyBQnXQv9wkXxPwoqzoX8GClUu+MUAApJt5ODEld7g5aNYIFauTG9IfhDQgeWvRCaN3
	jnWxx9N5KOZA7H6Zt4baI9zEOjait4hZSOL5L58fcB2SwRVzVz9953T6RTHOPlBCebAGVD6OzsKEU
	rpu6xmqc55cl2bwg9dMcdpSHY2SgonYqsAma4+8AMMddU2jWLfO+6bERIRC1vconYMI+vJV+8pSKR
	Fl1uAMKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5rh-00000007cxW-1W7I;
	Mon, 14 Dec 2026 13:13:17 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5rg-00000007cwM-1uI5
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:13:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2A27745095;
	Mon, 14 Dec 2026 13:13:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797253996;
	b=VRy11yJozXN5jjke9KS555wmLtWfAdpsnbu9Rsrh0ZwfJBKs1y8C3JTy5HuTz98kdnxW
	 CIaYaHJbiKy7MURdk3QGZL1tDZzAUqzMnqSYmxWxCHHQ7h88csTUziBP3wNG4VQGsN+OM
	 3dE+3OOBd14U0lCav6aJyHjjb6+sEJEO0898ZHqTwlbHcWa7oZq4kpDdrT/KRFb/7eyTY
	 p4YB4345b39jdpl9TJZVUm18fjctaNI3SaCeEMMcTL54NM8DHMtZpPVtB7A5o5CjTHZcw
	 wDdy1DEcck+QA7/p3SJ5cSBvsw5D5b5qOPvsQeWiF+QAGhWS3I9bF+QEMbdt4gXttMA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797253996;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zknqhPfFzOVyVPD8Z5csLwTdicFDgEE5T2ZDH6Nidu4=;
	b=ehzPOKd1dLoAP2DnT958VSsPIi991D5Qru9+BZs2na2IwsjfVc8ObTf8ljk7IY1m2I6A
	 fZNsehsXODSskK1vdn0bzt3nOlFsiomiBoLtP3gPF8s2XXwI9ssdg5Q2lKoSlA6GOlURh
	 6fGLgmdCAqRQ7DdbbBkLkAUBmR4XQmfdin5a7t9+aPgB1Gk3yIJc8xfdwtoRApUc09E0E
	 nfflzRnxKO3N7bHrb+D/MWVXYlwPg9+YQqTn6q6npODAoxRriK7F53XB5vQOcICFGH9nj
	 Rmq8krWbkWNZS1HGlSnN99XJAj5vYcG3K7rtPk/913lOb27Yh2ESI07/S7XNjGakXsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B5E761F01565;
	Mon, 14 Dec 2026 13:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253996;
	bh=zknqhPfFzOVyVPD8Z5csLwTdicFDgEE5T2ZDH6Nidu4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VfMB8g4u70AmI8CGRz9xFEoFaKzmEbzhIQmoHIvKHza/AHQ+XmjKmoHP0P+S8kf+9
	 0uOK81iVXJ0kJJH5mD/FxwmL5ZxDvNzRS5vXCXY8wIDMsNV1e9k4MGtopVgNVbp0Rr
	 eHIKPAZLe1/UJdqV/k+ayix9vrX82Zfa9aG2qQmggsFmEYWpn1TQFFWa0DJMcU5XrZ
	 KogH5AGcoOQMInAOA+PcVtybTTxC2awAPJiZZP4b5KQO37aEXBy84cvmiCNvvnQtkE
	 jHEw6o385MxU7IBdLa/BddVv4SJseTcJXzIFy3UrhyOpPaRJdBSl22hprP01iJMSjb
	 5g5vE7RaL/jYg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3E7D053BAA;
	Mon, 14 Dec 2026 13:13:14 +0000 (UTC)
From: Keno Fischer via B4 Relay <devnull+keno.chroniton.ai@kernel.org>
Date: Mon, 14 Dec 2026 14:12:53 +0100
Subject: [PATCH 4/5] arm64: hw_breakpoint: End the step-over when its
 instruction completes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-arm64-hwbp-stepover-v1-4-2f2edb5d42d7@chroniton.ai>
References: <20261214-arm64-hwbp-stepover-v1-0-2f2edb5d42d7@chroniton.ai>
In-Reply-To: <20261214-arm64-hwbp-stepover-v1-0-2f2edb5d42d7@chroniton.ai>
To: Oleg Nesterov <oleg@redhat.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797253992; l=4944;
 i=keno@chroniton.ai; s=20261214; h=from:subject:message-id;
 bh=uOs/v3C1GKY5kdPQx2BLkee3rcOKpzU2i3ZDTiKzYeA=;
 b=r9wcUFiFQqtHCPaPsD+s3NTu0luLwJSsKCJO0+5pX2NI1IQncs2Z0x/4ajeK8SInOGN9GbnGn
 ZVlAUWR1MozCcwqPaDMuQzNRPPXG++eXgKgOqneedyK8Ifk3qJgTo+q
X-Developer-Key: i=keno@chroniton.ai; a=ed25519;
 pk=KjEiwaNJgeWLS1gEXqQYLmnszRyj3qni2eUBY9tlSNo=
X-Endpoint-Received: by B4 Relay for keno@chroniton.ai/20261214 with
 auth_id=1871
X-Original-From: Keno Fischer <keno@chroniton.ai>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: keno@chroniton.ai
Cc: Keno Fischer <keno@chroniton.ai>, Yichao Yu <yyc1992@gmail.com>, linux-kernel@vger.kernel.org, stable@vger.kernel.org, linux-perf-users@vger.kernel.org, =?utf-8?q?=E6=AF=9B=E5=87=A1?= <tybb1992@gmail.com>, Robert O'Callahan <robert@ocallahan.org>, linux-arm-kernel@lists.infradead.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Keno Fischer <keno@chroniton.ai>

perf steps over break/watchpoints by single-stepping over them with
the corresponding break/watchpoints disabled, re-enabling them in the
next single-step trap. However, it is possible to take a ptrace trap
after the instruction completes, but before the single-step handler
runs to re-enable the break/watchpoints. If this writes registers
and PTRACE_CONT's (which for complicated reasons resets SS and thus skips
the trap for the current instruction), then we will never take a
single-step trap for the instruction we're stepping over.
If the next instruction were to trigger a break or watchpoint,
we would miss it.

Fix that by re-enabling break/watchpoints as soon as
we know the instruction is complete, so any later ptrace
stepping cannot interfere.

Signed-off-by: Keno Fischer <keno@chroniton.ai>
Fixes: 478fcb2cdb23 ("arm64: Debugging support")
Cc: stable@vger.kernel.org
---
 arch/arm64/include/asm/debug-monitors.h |  6 ++++++
 arch/arm64/kernel/debug-monitors.c      |  2 ++
 arch/arm64/kernel/hw_breakpoint.c       | 20 ++++++++++++++++++++
 arch/arm64/kernel/ptrace.c              |  2 +-
 arch/arm64/kernel/signal.c              |  7 +++++++
 5 files changed, 36 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/include/asm/debug-monitors.h b/arch/arm64/include/asm/debug-monitors.h
index 64c6a1d4f20c..d9ff9fe47167 100644
--- a/arch/arm64/include/asm/debug-monitors.h
+++ b/arch/arm64/include/asm/debug-monitors.h
@@ -79,6 +79,7 @@ void kernel_fastforward_single_step(struct pt_regs *regs);
 
 #ifdef CONFIG_HAVE_HW_BREAKPOINT
 bool try_step_suspended_breakpoints(struct pt_regs *regs);
+bool hw_breakpoint_step_completed(struct task_struct *task);
 bool hw_breakpoint_step_only(struct task_struct *tsk);
 #else
 static inline bool try_step_suspended_breakpoints(struct pt_regs *regs)
@@ -86,6 +87,11 @@ static inline bool try_step_suspended_breakpoints(struct pt_regs *regs)
 	return false;
 }
 
+static inline bool hw_breakpoint_step_completed(struct task_struct *task)
+{
+	return false;
+}
+
 static inline bool hw_breakpoint_step_only(struct task_struct *tsk)
 {
 	return false;
diff --git a/arch/arm64/kernel/debug-monitors.c b/arch/arm64/kernel/debug-monitors.c
index e271fbac5f82..222399138902 100644
--- a/arch/arm64/kernel/debug-monitors.c
+++ b/arch/arm64/kernel/debug-monitors.c
@@ -327,6 +327,8 @@ NOKPROBE_SYMBOL(user_rewind_single_step);
 
 void user_fastforward_single_step(struct task_struct *task)
 {
+	hw_breakpoint_step_completed(task);
+
 	if (test_tsk_thread_flag(task, TIF_SINGLESTEP))
 		clear_regs_spsr_ss(task_pt_regs(task));
 }
diff --git a/arch/arm64/kernel/hw_breakpoint.c b/arch/arm64/kernel/hw_breakpoint.c
index 91b2967c71e0..e2b5acb72ec5 100644
--- a/arch/arm64/kernel/hw_breakpoint.c
+++ b/arch/arm64/kernel/hw_breakpoint.c
@@ -908,6 +908,26 @@ static bool finish_user_step_over(struct task_struct *task)
 }
 NOKPROBE_SYMBOL(finish_user_step_over);
 
+/*
+ * @task's single-stepped instruction has completed without the step
+ * exception having been taken: an SVC, an instruction the kernel emulated,
+ * or one after which an interrupt was taken first.
+ * Re-arm the break-/watchpoints.
+ * Returns true if the step was only to step over a breakpoint or watchpoint.
+ */
+bool hw_breakpoint_step_completed(struct task_struct *task)
+{
+	unsigned long flags;
+	bool step_only;
+
+	local_irq_save(flags);
+	step_only = finish_user_step_over(task);
+	local_irq_restore(flags);
+
+	return step_only;
+}
+NOKPROBE_SYMBOL(hw_breakpoint_step_completed);
+
 /*
  * Handle single-step exception.
  */
diff --git a/arch/arm64/kernel/ptrace.c b/arch/arm64/kernel/ptrace.c
index 5951b87ec19e..0471d4cf45e8 100644
--- a/arch/arm64/kernel/ptrace.c
+++ b/arch/arm64/kernel/ptrace.c
@@ -2494,7 +2494,7 @@ void syscall_trace_exit(struct pt_regs *regs)
 	if (flags & _TIF_SYSCALL_TRACEPOINT)
 		trace_sys_exit(regs, syscall_get_return_value(current, regs));
 
-	if ((flags & _TIF_SINGLESTEP) && !hw_breakpoint_step_only(current))
+	if ((flags & _TIF_SINGLESTEP) && !hw_breakpoint_step_completed(current))
 		report_syscall_exit_step(regs);
 	else if (flags & _TIF_SYSCALL_TRACE)
 		report_syscall_exit(regs);
diff --git a/arch/arm64/kernel/signal.c b/arch/arm64/kernel/signal.c
index b8f736cb39d1..bcbeee9417ce 100644
--- a/arch/arm64/kernel/signal.c
+++ b/arch/arm64/kernel/signal.c
@@ -1618,6 +1618,13 @@ void arch_do_signal_or_restart(struct pt_regs *regs)
 	struct ksignal ksig;
 	bool syscall = in_syscall(regs);
 
+	/*
+	 * An interrupt can be taken after a single-stepped instruction has
+	 * completed and before the step exception (SPSR.SS clear).
+	 */
+	if (test_thread_flag(TIF_SINGLESTEP) && !(regs->pstate & DBG_SPSR_SS))
+		hw_breakpoint_step_completed(current);
+
 	/*
 	 * If we were from a system call, check for system call restarting...
 	 */

-- 
2.53.0



