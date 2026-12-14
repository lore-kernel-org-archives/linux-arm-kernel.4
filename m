Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E41606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KnKBVZIU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOpYP/wI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:Reply-To:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:To:In-Reply-To:References:Message-Id:Content-Type:
	MIME-Version:Subject:Date:From:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=00QiLqGiGi72qZ5p1kvCufJBhi6f7957Ll1/haDcArg=; b=KnKBVZIUruOLZviOhVd9eRtHBB
	e/TrS+K/pjkCvKKbwQi/9bZDnNIdsSaQP31MHWPQ6tvPUIRcOHQCztycmp0HBJ9LGxNY1j+Ru8L+v
	FSMBBy5tNRip9f+OGiTKbNwlhHzol+tPmZRk16sDnx8I9bP2oDvUWMsjmTvcz6yJQEktIlpgh4cPv
	A2BaEUByh4rEimPo6UiDDvrxPKYW4H6jYA+O46MEQYZeQjCUrLuVWiNRUQxp0CFhd3EeNRpwOod3r
	DG3r3pRF6M7hEMVkzzU3ImnmyML/z6gDNw5IeI9jsGCS8o7bQNsTbgbsXsCpdqAfqiH4mlN//7l9m
	61EIhMFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5rg-00000007cwi-3RwQ;
	Mon, 14 Dec 2026 13:13:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5rf-00000007cvu-1iOG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:13:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C0CAE43CDC;
	Mon, 14 Dec 2026 13:13:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797253994;
	b=zefrNrF+cvU7KzOzdketd+fbVOK8MfrI3Ck9bgB2SiK/jB38TxlKKy0XtKs4C7hIa4/c
	 UXEYEwByQRS7yAele1xmycnjGumLuO0NMgUdCVqMaD3szQpIoL1uiAD/lll679q8QriB/
	 iWacYBXQpjeER3zGYiW7P7UhtXox+2fQV3XzeVL8umBRUeCQI7bqnfMc8ZFbXY36pAWQ1
	 cBwxDimaYWH1kQ6hSR085IilD0ioIFPeRHS6Xj1Bh+/zRw/Jc7c0MnGpQUSvObMMvK4An
	 sPaNJbEkolGoOloVd6FuFsWwO+v0dpD7NTLdp9JJYhejwa+N1O+s8m2lgPV/VZu2tiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797253994;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=00QiLqGiGi72qZ5p1kvCufJBhi6f7957Ll1/haDcArg=;
	b=LUOqXvWm+5aT/xTBmy9lb1Z7Da6Pz1UWQZKZwoxB2PveVRwC0daZjWbjCXoXtVNOZ96I
	 Xlnm4w4cB03FlUF/Hw+BU03WKtkaPbI/YCyC1zsr6pyx6th8q5J8yqcq+KZvuGKuAlsqG
	 prq6DEx2jk3QtWcGY9blye6Vrw/s/Pdj+frmmH98CzMTxwK2xRc69CaOSPAO/iV6RyYcF
	 iIaTSkXSVnj5D28VCpzQEd/ou3CrIH1zzIjj0IHXzVMEe4cG9n3+ILX7l8cAUdxIjCqfp
	 SSIy9lGh9D4bItvsNSnO6ZmleQAoHjM8eLzd75nWf9Q6AAAQyp97r5SY+qaphAn8y6A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1C6E61F01563;
	Mon, 14 Dec 2026 13:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253994;
	bh=00QiLqGiGi72qZ5p1kvCufJBhi6f7957Ll1/haDcArg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IOpYP/wIH9NLdvtKy04HcRPl1Em6DUMSnv2j0h/ZE65pihedoLHmAGLJlj/u8oySD
	 LRGIahX2pbl9mPSyHPPvXG2o/0lfz2rXQtoLhkaeoMok84Omk5eD9l5vKA45gwwhq6
	 bwZl4ZFunE8IAJ41+noEgQhflffmx/MLIlCq4F4PPtsFET2UosojXKWGFm6s0zADaa
	 ZcrWH2hzTCM3gOC3jx3aLAPDED6/juXcTQK79LPmx/70S7ZB3GkSw7qLnM6MHdPQq7
	 aeUmfs+ZmdEAplqNF7OVpwN590WyAs+0z7dMDX2DDi6m8U/ZrOXOBoBjq0D9HXsHZp
	 d259c0wbDYPkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9B02A53B8F;
	Mon, 14 Dec 2026 13:13:13 +0000 (UTC)
From: Keno Fischer via B4 Relay <devnull+keno.chroniton.ai@kernel.org>
Date: Mon, 14 Dec 2026 14:12:50 +0100
Subject: [PATCH 1/5] arm64: ptrace: Split the pseudo-step out of
 report_syscall_exit()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-arm64-hwbp-stepover-v1-1-2f2edb5d42d7@chroniton.ai>
References: <20261214-arm64-hwbp-stepover-v1-0-2f2edb5d42d7@chroniton.ai>
In-Reply-To: <20261214-arm64-hwbp-stepover-v1-0-2f2edb5d42d7@chroniton.ai>
To: Oleg Nesterov <oleg@redhat.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797253992; l=1961;
 i=keno@chroniton.ai; s=20261214; h=from:subject:message-id;
 bh=gIh3BPXG8BzT/MOyeKtcS0jaFc4fd/RcAuFSkwCEHSQ=;
 b=h4MgZsuznqLCJD3b9hhojCSr0g2h4hVZl0i/Qyx3qAytSYqjvun/h0/ap0HvZKDcrvRsqqQ9X
 TVcYRU/Nsf/DeQd8fkWXAZZtdeffmpLi63ezFPpc2vrotGLAXM+qFKc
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

Preparatory commit. The pseudo-step does not need the register save and
the `TIF_SINGLESTEP` check is repeated. Later commits will modify that
condition, so it's better for it to be in one place.
No functional change.

Cc: stable@vger.kernel.org
Signed-off-by: Keno Fischer <keno@chroniton.ai>
---
 arch/arm64/kernel/ptrace.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/arch/arm64/kernel/ptrace.c b/arch/arm64/kernel/ptrace.c
index 6a0b3a9b6125..673db7aa0141 100644
--- a/arch/arm64/kernel/ptrace.c
+++ b/arch/arm64/kernel/ptrace.c
@@ -2447,19 +2447,18 @@ static void report_syscall_exit(struct pt_regs *regs)
 	int regno;
 
 	saved_reg = ptrace_save_reg(regs, PTRACE_SYSCALL_EXIT, &regno);
-	if (!test_thread_flag(TIF_SINGLESTEP)) {
-		ptrace_report_syscall_exit(regs, 0);
-		regs->regs[regno] = saved_reg;
-	} else {
-		regs->regs[regno] = saved_reg;
+	ptrace_report_syscall_exit(regs, 0);
+	regs->regs[regno] = saved_reg;
+}
 
-		/*
-		 * Signal a pseudo-step exception since we are stepping but
-		 * tracer modifications to the registers may have rewound the
-		 * state machine.
-		 */
-		ptrace_report_syscall_exit(regs, 1);
-	}
+static void report_syscall_exit_step(struct pt_regs *regs)
+{
+	/*
+	 * Signal a pseudo-step exception since we are stepping but
+	 * tracer modifications to the registers may have rewound the
+	 * state machine.
+	 */
+	ptrace_report_syscall_exit(regs, 1);
 }
 
 int syscall_trace_enter(struct pt_regs *regs)
@@ -2495,7 +2494,9 @@ void syscall_trace_exit(struct pt_regs *regs)
 	if (flags & _TIF_SYSCALL_TRACEPOINT)
 		trace_sys_exit(regs, syscall_get_return_value(current, regs));
 
-	if (flags & (_TIF_SYSCALL_TRACE | _TIF_SINGLESTEP))
+	if (flags & _TIF_SINGLESTEP)
+		report_syscall_exit_step(regs);
+	else if (flags & _TIF_SYSCALL_TRACE)
 		report_syscall_exit(regs);
 
 	rseq_syscall(regs);

-- 
2.53.0



