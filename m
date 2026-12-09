Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631E6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 22:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y4JKVCIi;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d9Y/HD6X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=paB51gnhozgkXx2w2fzRgWXYe+3sM4+T9nsBN0Icjl8=; b=Y4JKVCIi+KYJIYcG9YmeG3Hamf
	8NCIHjs0UUzp95LnWt6Mhp5GTCyE7hhtoLjTmQ9QwJ/YXMKP2A7BTcVz/f2knmMeOEYMuUlG9/mzT
	psumxbEzhxlTMz8aL8oqe6UmBW+FPZAAcXl/E8UFV6MDaNamFTWYlk0/N3sgli0FnML2dKdq9EMkk
	XNsCM6Eb8+qWuzRMkWEVr/+4Y6Fcl13MLAVn4F+isoZ2G81u4b6+CDMfAqzccAx+7fOhVnMnHqBb9
	tfNTuShn6C/8iYNnYml+vbMCnnd1mP3DwBnRTFQvxzpJ52hSBETKoC3sSUIh1C8UvIEXxTcXnGMRX
	XPoLW0RQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQFh-0000000DOgq-1X16;
	Wed, 09 Dec 2026 22:35:09 +0000
Received: from mail-pl1-x647.google.com ([2607:f8b0:4864:20::647])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQFe-0000000DOgP-1kOG
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 22:35:07 +0000
Received: by mail-pl1-x647.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso20452305ad.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 14:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796855704; x=1797460504; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=paB51gnhozgkXx2w2fzRgWXYe+3sM4+T9nsBN0Icjl8=;
        b=d9Y/HD6XKg7NKVyk9v7LY/uxKzQwayhJeyhM6uB+nmcLn9B1aJAp/HaCBSpqPO8sjn
         O498j2ViNYBnvEWY+g1ZB23Li5xxtbYz2wGSSBmvzu2Hr3j7LA0uYLyk6B7fy4WJCXXk
         QmFx6vdjGbj7Nu4Mt1Ocl08j4u3pIOfzObKi6oyXC9pcUrj5rn6jm5kD4cDa9ISwj2O5
         vZeuGSnUN1JoMZ3M+RDlnq57IgXS8U+BmPk0xy7+Qp19U43OS53XS2UKwrz3ID/T1RVQ
         yq7qidrxszK1iAQZGABmz6LlqN98WVG8jxHjWfF/PLFHL91xTmaGldjzqFjSM6Ir/ik2
         2L6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855704; x=1797460504;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=paB51gnhozgkXx2w2fzRgWXYe+3sM4+T9nsBN0Icjl8=;
        b=ycdMbHb4cedYu0ErfTkRUAn/dQ4l1pnr7ofL0+OhTBA1F3vSqTP6p6btEBeFeA/dqk
         MCA1vf92bRONTb/RVXt39bEhGEz+8dyecJUvSO42BEKvSjaBBJeNEVmg+s+FXgDUzpXi
         lvUWjsSimN5jxnwnWrEhkutb4pblyQuMD2M/RSZWDrIBtdX359n49Pahpp/uHZXwYmTO
         rlOHVbpFMmU79cPOHabzs71WQtjiwyKgSz7AhA4SfqG1sksZOlbKakBe+2eyrFMLsAtl
         cbzJxXX1Xwb0LQa12tJTJ41LsYFqtu2nRA0rx7mymK3KUjkoo4W8sL2dKX5kyrQmg9OE
         SX0g==
X-Gm-Message-State: AB4q+uFDdLUEmH8vIael9+AXkRbUsEZrJAo/GOj2nNZzPW18JlPNxL9r
	a4kagvU8NOwy912H6K5XY7ClFzbBSCCjgX+rSeh91Otm6r4TQ66RKR9uP8qX+Txlk5PA9wvHXdV
	GKxkxFQ==
X-Received: from plfp7.prod.google.com ([2002:a17:902:e747:b0:2ef:d803:380a])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:1a67:b0:2f1:4cb0:78db
 with SMTP id d9443c01a7336-2f42c5559e9mr42560365ad.35.1796855704450; Wed, 09
 Dec 2026 14:35:04 -0800 (PST)
Date: Wed,  9 Dec 2026 22:34:59 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209223459.3959288-1-weihsu@google.com>
Subject: [PATCH] ARM: ptrace: return -ENOSYS for user-issued syscall(-1) when traced
From: Wei-chung Hsu <weihsu@google.com>
To: Russell King <linux@armlinux.org.uk>, Oleg Nesterov <oleg@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	weihsu@google.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_143506_493727_9CAF0D7A 
X-CRM114-Status: GOOD (  12.45  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In arch/arm/kernel/entry-common.S, __sys_trace treats scno == -1 as a
sentinel indicating that ptrace or seccomp skipped the syscall and jumps
directly to __sys_trace_return_nosave with regs->ARM_r0 preserved.

When syscall tracing work is active (for example, CONFIG_AUDITSYSCALL=y
or seccomp) and userspace itself invokes syscall(-1), syscall_trace_enter()
returns -1 without updating regs->ARM_r0. As a result, __sys_trace returns
the untouched first argument register to userspace instead of -ENOSYS,
causing LTP's syscall02 test to report that syscall(-1) succeeded.

Pre-seed regs->ARM_r0 with -ENOSYS at entry to syscall_trace_enter() when
syscall_get_nr(current, regs) == -1, matching arm64's el0_svc_common() and
ARM's own syscall_set_nr() convention. Tracers and seccomp filters running
afterwards can still override ARM_r0 if they choose to skip or emulate the
syscall.

Note: without _TIF_SYSCALL_WORK set, ARM's fast path routes 0xffffffff
(>= __ARM_NR_BASE) to arm_syscall()/bad_syscall(), which raises SIGILL;
this patch specifically fixes the traced path where syscall(-1) silently
returned success.

Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
 arch/arm/kernel/ptrace.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm/kernel/ptrace.c b/arch/arm/kernel/ptrace.c
index ed7a2a87a..1164394c9 100644
--- a/arch/arm/kernel/ptrace.c
+++ b/arch/arm/kernel/ptrace.c
@@ -850,6 +850,16 @@ asmlinkage int syscall_trace_enter(struct pt_regs *regs)
 {
 	int scno;
 
+	/*
+	 * __sys_trace treats scno == -1 as a request to skip the syscall
+	 * and return regs->ARM_r0 directly. If userspace itself issued
+	 * syscall(-1), pre-seed ARM_r0 with -ENOSYS (matching arm64 and
+	 * syscall_set_nr()) so we do not return an untouched argument
+	 * register as success when tracing does not override the return value.
+	 */
+	if (syscall_get_nr(current, regs) == -1)
+		syscall_set_return_value(current, regs, -ENOSYS, 0);
+
 	if (test_thread_flag(TIF_SYSCALL_TRACE))
 		report_syscall(regs, PTRACE_SYSCALL_ENTER);
 
-- 
2.47.0

