Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E8E2606A338
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zMdrZz+A;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYLJG9YH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:Reply-To:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:To:In-Reply-To:References:Message-Id:Content-Type:
	MIME-Version:Subject:Date:From:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pWjX5DVG7XSCsh/EKmKt03WUAu4BSaDvh5OPc3C+QdU=; b=zMdrZz+AFqE9G18N1stPvsZ9Gh
	d7eBcT2SrHzyQ8XaOtZkJQZLYHSl0tN+FqNeeIwxlIB1WqOU5JMuem9FHd3WOvDnS8Bh09ZHdfcT0
	45BFHQHldoON4NYYLCmgwDq/LDB9UQ/hM49wU9xVkrK+CHnue3b8Nop1ggoLlz2PCfYPWN8zXQg7Y
	mnSZYEfMczqwEpifff/pMMNEnFhATolJ+GogmVqTyj+ZJU9bzFlsJ/oo6oBZpFL66Iely871bmhok
	V/6yfuAoRsEOsnUeKQgBFgNcxuOOUAymeP16ueTywHbEpLFtdMdqD2eessPXd6UZgQqYASlu4ICUY
	tn3HWuFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5rh-00000007cx3-08rV;
	Mon, 14 Dec 2026 13:13:17 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5rf-00000007cvz-3sTk
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:13:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6E75B449BF;
	Mon, 14 Dec 2026 13:13:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797253995;
	b=SioH4IqVSzdBoqQRuhwEMaz9HhViogO6/X/adyzlgbulAWRA2X1Bd8+Q0HVWZqbaNcSn
	 fYuWJ8uv7KyI9mtGG0Mo/LkkC/jHZZJmvv8hv7qp9NovCojEA+3EUT3JIsEGpyjx9NBmE
	 oTqcfe8PoC4OwBsL2Joh6jfZVboyMgz9fkI4rp+jspJxerDv2VegoVv8jMRFCkaaIUBUp
	 uhj6spJcfZPBbiLEvxugXVgf2vCQOHeYqPxz53MfaHfdrITtaMZ2gePHF8uZ1Vjl8PYWI
	 ME+wV2Xplc0NjjexzaaB32Eb280/SN0nQfIqcwmxX4KAc9EOdEQnoc6Thc5ibesS10g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797253995;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pWjX5DVG7XSCsh/EKmKt03WUAu4BSaDvh5OPc3C+QdU=;
	b=XQue8Qo0Glp6i01ockRqDN8EaaBV+kGPLmIuMaJxx6P0hj7DRXopSMDh72HwIZ+CJtAU
	 lwsPWKnrZ+iOCS+TYa6nRmY6NY0oe3VU7ZAd6+IizhIv3qkuM/KDITMxEnf+JyA+Hj5jZ
	 fVYiHfu0UT7xAZh+txuRJCmkks6bztuL5lC1G3D8xetpsUtOdl9O217E4gPnCnvG2aCVv
	 jSl/655RlKLQwLFn0TBYUA+Q0Gdul9VKwOuQ1NXfxxF8N+KxubPv62lLHyZpFOMobq18J
	 onL1CJ3sIbh0KhsW9vplPBch76ha1Zg9+PXxFZPDr8ULlhg8PuXLqwd5Ng9F8DtCELw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 828B91F01566;
	Mon, 14 Dec 2026 13:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253995;
	bh=pWjX5DVG7XSCsh/EKmKt03WUAu4BSaDvh5OPc3C+QdU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HYLJG9YHJeuKpf/m7n6kIJ96DVPslQTLzOWtOb3/sdV1XNEviMyrxAfJJH0hGa5IJ
	 LHrrPTA88PLe5WNKJRvBB0/c8Ptozj8bII06nlpAmL1pVhhEC8eh95z7LQVaIi1owk
	 xmcVQ86JUIAIFPpuu5OPWav/Dx+iIKt5zPjOqduAW6PAJsKAPgVgvWBlD++mh9uKH3
	 6Hecdm36Gf681HmBkgKksrGYPPy/ajmZxGDGB6qY9ZhbJfjZoOMcb9KYzbuqNeiBtK
	 8U67Bz93ZtrlBP5UHk69hHLGvxF/x5G2AwzroDg4+icuyfWg7TxUuutp8e5PZUCon5
	 YKlZCmpoG7NHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0C93053BA6;
	Mon, 14 Dec 2026 13:13:14 +0000 (UTC)
From: Keno Fischer via B4 Relay <devnull+keno.chroniton.ai@kernel.org>
Date: Mon, 14 Dec 2026 14:12:52 +0100
Subject: [PATCH 3/5] arm64: hw_breakpoint: Factor out
 finish_user_step_over()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-arm64-hwbp-stepover-v1-3-2f2edb5d42d7@chroniton.ai>
References: <20261214-arm64-hwbp-stepover-v1-0-2f2edb5d42d7@chroniton.ai>
In-Reply-To: <20261214-arm64-hwbp-stepover-v1-0-2f2edb5d42d7@chroniton.ai>
To: Oleg Nesterov <oleg@redhat.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797253992; l=2968;
 i=keno@chroniton.ai; s=20261214; h=from:subject:message-id;
 bh=ZEr6yWfuEX3t57gH8Sb1SNXsDoCHe1nGNmHVgt9EVKQ=;
 b=Ey1fvjUCBHDCnq1/0d2K2xTMiMaRqc6/9+gwxj5ucoLtFq7+qkcs0WDp9YaegemZ2WTWCwNwD
 9vmWtnGPzGwB5bHURvHZLotlsjC5ycA1Nau7/Trj42KPeMf+5h8GLOE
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

Preparatory commit. Move the end of a step over a breakpoint or
watchpoint out of try_step_suspended_breakpoints(), so that the next
commit can also end it outside the single-step exception handler. It
takes a task so that user_fastforward_single_step() can pass its own.
No functional change.

Cc: stable@vger.kernel.org
Signed-off-by: Keno Fischer <keno@chroniton.ai>
---
 arch/arm64/kernel/hw_breakpoint.c | 61 +++++++++++++++++++++++++--------------
 1 file changed, 40 insertions(+), 21 deletions(-)

diff --git a/arch/arm64/kernel/hw_breakpoint.c b/arch/arm64/kernel/hw_breakpoint.c
index 6b4891efd8f3..91b2967c71e0 100644
--- a/arch/arm64/kernel/hw_breakpoint.c
+++ b/arch/arm64/kernel/hw_breakpoint.c
@@ -869,6 +869,45 @@ void do_watchpoint(unsigned long addr, unsigned long esr, struct pt_regs *regs)
 }
 NOKPROBE_SYMBOL(do_watchpoint);
 
+/*
+ * Called whenever @task has finished stepping over an instruction for which
+ * we disabled break- and/or watchpoints.
+ * Returns true if the step was only to step over a breakpoint or watchpoint.
+ */
+static bool finish_user_step_over(struct task_struct *task)
+{
+	struct debug_info *debug_info = &task->thread.debug;
+	bool stepping_over = false;
+
+	if (debug_info->bps_disabled) {
+		debug_info->bps_disabled = 0;
+		if (task == current)
+			toggle_bp_registers(AARCH64_DBG_REG_BCR,
+					    DBG_ACTIVE_EL0, 1);
+		stepping_over = true;
+	}
+
+	if (debug_info->wps_disabled) {
+		debug_info->wps_disabled = 0;
+		if (task == current)
+			toggle_bp_registers(AARCH64_DBG_REG_WCR,
+					    DBG_ACTIVE_EL0, 1);
+		stepping_over = true;
+	}
+
+	if (!stepping_over)
+		return false;
+
+	if (debug_info->suspended_step) {
+		debug_info->suspended_step = 0;
+		return false;
+	}
+
+	user_disable_single_step(task);
+	return true;
+}
+NOKPROBE_SYMBOL(finish_user_step_over);
+
 /*
  * Handle single-step exception.
  */
@@ -884,27 +923,7 @@ bool try_step_suspended_breakpoints(struct pt_regs *regs)
 	 * false if we need to handle a single-step.
 	 */
 	if (user_mode(regs)) {
-		if (debug_info->bps_disabled) {
-			debug_info->bps_disabled = 0;
-			toggle_bp_registers(AARCH64_DBG_REG_BCR, DBG_ACTIVE_EL0, 1);
-			handled_exception = true;
-		}
-
-		if (debug_info->wps_disabled) {
-			debug_info->wps_disabled = 0;
-			toggle_bp_registers(AARCH64_DBG_REG_WCR, DBG_ACTIVE_EL0, 1);
-			handled_exception = true;
-		}
-
-		if (handled_exception) {
-			if (debug_info->suspended_step) {
-				debug_info->suspended_step = 0;
-				/* Allow exception handling to fall-through. */
-				handled_exception = false;
-			} else {
-				user_disable_single_step(current);
-			}
-		}
+		handled_exception = finish_user_step_over(current);
 	} else if (*kernel_step != ARM_KERNEL_STEP_NONE) {
 		toggle_bp_registers(AARCH64_DBG_REG_BCR, DBG_ACTIVE_EL1, 1);
 		toggle_bp_registers(AARCH64_DBG_REG_WCR, DBG_ACTIVE_EL1, 1);

-- 
2.53.0



