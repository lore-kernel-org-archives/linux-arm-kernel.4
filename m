Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2721606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dnSg012H;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cviL/Qqg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:Reply-To:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:To:In-Reply-To:References:Message-Id:Content-Type:
	MIME-Version:Subject:Date:From:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=S1gwuo9tpWR3UN3YYDqF8OHfHKM1PvbkX866xQvy4+A=; b=dnSg012HM9GlD9ddd9c2yD0u3a
	JI8r8GGuHVTKZu0lG4SFpYhSZffD5P3NcjLC2UB4DBBpiuIbXd95WmvpdBW6DtLXUBVVGHtkeLnbo
	DXeKlvqh2+1UOHuPxjRh6mbd/a0mo4YVfd4HG82M3YNnRb3GX8UzTKvP2zqolvt4Q/KHEEQVuBU+8
	B2PYPMR0Rm762jSjrYd5qO9Byg42YViPR8oH8cT5svVkjY5zbB1PNkd0ifVxlgMRmLhLt/FzV34Im
	QGspdb2a8C6UZzN9M1xc+RW2yD0Dm9QZiiiTH/q/nGdRQdgUWhE0zZrjUJ23BIxnfgx0NPwhW0wr/
	5WLHRkZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5rh-00000007cxG-0jqx;
	Mon, 14 Dec 2026 13:13:17 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5rg-00000007cw0-0bxO
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:13:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6A7B461FEE;
	Mon, 14 Dec 2026 13:13:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797253995;
	b=BG+tvKjwiODHOiDtlXRux9p860baTSFhf81W/1pTqq8CRIqc0QAhnDETEX9oqhqZ3fcu
	 0xCE8Q+gVzHxlzDnmMFyTPD3Oh9DZoWm5tkPMSNy3FpMO8zyN8rECSGctEs+se6uayi/W
	 86vr2MkNgNgHxFgu27zhNWOmPSEK/oVONX272kiphnjRZm4eUCBhHCZpFAjfYfysW+tvN
	 WNy7pMTkFR9snU+E6oLajhfF6b1LJtSu26ldQsAa3DDL0sRl/0FBcCnWp0Ko397T+ks3z
	 XA4SgsNgNcmCKS6IBeaPE2ZNStBkr5WVsu1qg4V9rYCZXmvcybcKZB4PVXGupp8nSQA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797253995;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S1gwuo9tpWR3UN3YYDqF8OHfHKM1PvbkX866xQvy4+A=;
	b=PPEIEug8TiP4oAqprO/DGhqBesFjHP+yF/Re/ZWWWS7bN2pPsxaM1B4GfkOiR6yrcWJC
	 8g9nAXSKY8z0JkHoSfJCArXltGwzQAKsGaj+TlunSm32ENO4NyfNO8VmDaqoWMQ5DV4Br
	 p6MVqFUufCln4OfJaxAfXYhYKdyiBq3cwVOMmKPNhr7T0rIQGy6LZj/rfcPc5g3LaOrCK
	 bCNui73OiJTGzmRdhFVUhqcGiBm2lve77+evT4dAPw83hTvxD3QOiSs1Ex1kzHS4cJbZw
	 ocsxZc1g/QBXzIk3mqUm8E0Drzmn3KsNHAJlHjkG8rbyljNIr8QJp+zOfyrEZBXKQVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 50B9E1F01564;
	Mon, 14 Dec 2026 13:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253995;
	bh=S1gwuo9tpWR3UN3YYDqF8OHfHKM1PvbkX866xQvy4+A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cviL/QqgPqp9BZ416ZVih3swolzpz0P1K78xXyydoUk52BOfsCshDw1JKlp6sCGsF
	 tve4KP8ew7OduyHljRnXH/DbEke4BXajNJ5bmjA+lhuIqEap04kT0fQ/BlxKuk/yqs
	 4IA17wUUXyzGmXcR1uj22qLnwcV0xEGxaRUBJst14kbjIFbMqNxjcex5eAtPPpRUFm
	 KFcRspj7nG2KLu9O50ndL3J3v2LLlw1IXJdc4JBGZAtcoERuWlVwBc8YL0uOZ4x6kp
	 1XJXCUwK0P4BPXw+3j1cDOqbiyEP1VS3iVLfKzWBPGIGJxtVYuufDAZTnCE9xrJLtN
	 i2iG30ObhkMbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CCFAA53BA2;
	Mon, 14 Dec 2026 13:13:13 +0000 (UTC)
From: Keno Fischer via B4 Relay <devnull+keno.chroniton.ai@kernel.org>
Date: Mon, 14 Dec 2026 14:12:51 +0100
Subject: [PATCH 2/5] arm64: hw_breakpoint: Don't report the breakpoint
 step-over as a single-step
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-arm64-hwbp-stepover-v1-2-2f2edb5d42d7@chroniton.ai>
References: <20261214-arm64-hwbp-stepover-v1-0-2f2edb5d42d7@chroniton.ai>
In-Reply-To: <20261214-arm64-hwbp-stepover-v1-0-2f2edb5d42d7@chroniton.ai>
To: Oleg Nesterov <oleg@redhat.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797253992; l=3686;
 i=keno@chroniton.ai; s=20261214; h=from:subject:message-id;
 bh=kzfHQTkZlBCIrU8X9cF62U94zkbxAWmMxbnJxCtWWbw=;
 b=lnByUlcXdnIpcdqb/Yge+0C+idCTPhoTu2BZH2z5vz+Wz0nRoz8BQdxqp6yEWwDbgRV2sb/il
 XbVwKU9I38RDB8+cO9t7NiQ1CVBrjQ297kYEPfIRhe+Cw+E7klWw2Pk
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

Several places in the kernel assume that TIF_SINGLESTEP means a ptrace
singlestep. However, this is not true. The perf subsystem single-steps
over instructions that triggered break- and watchpoints. The result
is unexpected behavior.
For example, a perf breakpoint on an svc instruction would trigger
an unexpected ptrace stop (for traced children) or potentially
kill the process with an unhandled SIGTRAP (for untraced children).
Guard the appropriate conditions to only trigger when the single
stepping is done for ptrace reasons.

Fixes: ac2081cdc4d9 ("arm64: ptrace: Consistently use pseudo-singlestep exceptions")
Cc: stable@vger.kernel.org
Signed-off-by: Keno Fischer <keno@chroniton.ai>
---
 arch/arm64/include/asm/debug-monitors.h |  6 ++++++
 arch/arm64/kernel/hw_breakpoint.c       | 12 ++++++++++++
 arch/arm64/kernel/ptrace.c              |  2 +-
 arch/arm64/kernel/signal.c              |  4 +++-
 4 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/debug-monitors.h b/arch/arm64/include/asm/debug-monitors.h
index 8d5f92418838..64c6a1d4f20c 100644
--- a/arch/arm64/include/asm/debug-monitors.h
+++ b/arch/arm64/include/asm/debug-monitors.h
@@ -79,11 +79,17 @@ void kernel_fastforward_single_step(struct pt_regs *regs);
 
 #ifdef CONFIG_HAVE_HW_BREAKPOINT
 bool try_step_suspended_breakpoints(struct pt_regs *regs);
+bool hw_breakpoint_step_only(struct task_struct *tsk);
 #else
 static inline bool try_step_suspended_breakpoints(struct pt_regs *regs)
 {
 	return false;
 }
+
+static inline bool hw_breakpoint_step_only(struct task_struct *tsk)
+{
+	return false;
+}
 #endif
 
 bool try_handle_aarch32_break(struct pt_regs *regs);
diff --git a/arch/arm64/kernel/hw_breakpoint.c b/arch/arm64/kernel/hw_breakpoint.c
index 32b38967433e..6b4891efd8f3 100644
--- a/arch/arm64/kernel/hw_breakpoint.c
+++ b/arch/arm64/kernel/hw_breakpoint.c
@@ -926,6 +926,18 @@ bool try_step_suspended_breakpoints(struct pt_regs *regs)
 }
 NOKPROBE_SYMBOL(try_step_suspended_breakpoints);
 
+/*
+ * Is @tsk single-stepping only to step over a breakpoint or watchpoint that
+ * do_breakpoint() or do_watchpoint() suspended?
+ */
+bool hw_breakpoint_step_only(struct task_struct *tsk)
+{
+	struct debug_info *debug_info = &tsk->thread.debug;
+
+	return (debug_info->bps_disabled || debug_info->wps_disabled) &&
+	       !debug_info->suspended_step;
+}
+
 /*
  * Context-switcher for restoring suspended CPU-bound breakpoints.
  *
diff --git a/arch/arm64/kernel/ptrace.c b/arch/arm64/kernel/ptrace.c
index 673db7aa0141..5951b87ec19e 100644
--- a/arch/arm64/kernel/ptrace.c
+++ b/arch/arm64/kernel/ptrace.c
@@ -2494,7 +2494,7 @@ void syscall_trace_exit(struct pt_regs *regs)
 	if (flags & _TIF_SYSCALL_TRACEPOINT)
 		trace_sys_exit(regs, syscall_get_return_value(current, regs));
 
-	if (flags & _TIF_SINGLESTEP)
+	if ((flags & _TIF_SINGLESTEP) && !hw_breakpoint_step_only(current))
 		report_syscall_exit_step(regs);
 	else if (flags & _TIF_SYSCALL_TRACE)
 		report_syscall_exit(regs);
diff --git a/arch/arm64/kernel/signal.c b/arch/arm64/kernel/signal.c
index 80398ac83c3b..b8f736cb39d1 100644
--- a/arch/arm64/kernel/signal.c
+++ b/arch/arm64/kernel/signal.c
@@ -1597,7 +1597,9 @@ static void handle_signal(struct ksignal *ksig, struct pt_regs *regs)
 	ret |= !valid_user_regs(&regs->user_regs, current);
 
 	/* Step into the signal handler if we are stepping */
-	signal_setup_done(ret, ksig, test_thread_flag(TIF_SINGLESTEP));
+	signal_setup_done(ret, ksig,
+			  test_thread_flag(TIF_SINGLESTEP) &&
+			  !hw_breakpoint_step_only(current));
 }
 
 /*

-- 
2.53.0



