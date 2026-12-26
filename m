Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43D1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 09:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m7IHztX4;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=mOSKlVF5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:To:From:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mg80huHocl5PdVK5k8S8cRqYxXCrKK/F/lPk5c+axsQ=; b=m7IHztX4ylaV1qY9xX6xnpQKIo
	0XDEL9c4Bsr81It+Cj0C0G9aCeA5JiScNC5Th1nXm9kJUlLkzae3j1egXX5Pzm0g3XXmmj02k6Avf
	HQUYE9f8g0RZ+iRYX0ZxVFistHHThsoFL/IuctGbCuha/hmDrb+biTykgxd2thz/aIApBy3D2c/QS
	/jep1URzi+bG0TCQ3LSQ4SjwMZAQkLWyS/v4nZOphAoPzYXf8SEdVkG41+fYblaYts83dN3xcnQL2
	alMWHy7KnSLIolU9cg26R2YVTYePGp8g2ZcnjQpvT0LvJdSzzl4ofv0r1l4K86NYJoxL/0r+WZsPw
	nsfnRPyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhOJ2-0000000HHWB-0kaS;
	Sat, 26 Dec 2026 09:43:16 +0000
Received: from canpmsgout04.his.huawei.com ([113.46.200.219])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhOIx-0000000HHVq-3wzr
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 09:43:14 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=mg80huHocl5PdVK5k8S8cRqYxXCrKK/F/lPk5c+axsQ=;
	b=mOSKlVF5dqjOX2Lz0FAKiUIBcMb3s4qLol1onm5tNdVgqTZKlWmJsFzwWUFcrfijbq/BJhs/Y
	Dw8vX/KZEAX3WowX0SxyF5Kd4s722YEMEC3Iexm5Cg8m5T8vllOHS6fWi20T3q4mNVC+zHFMbJM
	Hazh3QXEU+W8j1g/VB0MHVs=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jxHfs74c0z1prL2;
	Sat, 26 Dec 2026 17:41:25 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 43C9940538;
	Sat, 26 Dec 2026 17:43:04 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sat, 26 Dec
 2026 17:43:03 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<kees@kernel.org>, <gustavoars@kernel.org>,
	<jonathan.cameron@oss.qualcomm.com>, <tan.shaopeng@jp.fujitsu.com>,
	<vladimir.murzin@arm.com>, <ardb@kernel.org>, <ruanjinjie@huawei.com>,
	<kmehltretter@gmail.com>, <aneesh.kumar@kernel.org>, <hppiscas@163.com>,
	<james.morse@arm.com>, <peterz@infradead.org>, <ada.coupriediaz@arm.com>,
	<kas@kernel.org>, <linusw@kernel.org>, <yeoreum.yun@arm.com>,
	<ryan.roberts@arm.com>, <linux-arm-kernel@lists.infradead.org>,
	<linux-hardening@vger.kernel.org>, <tglx@kernel.org>
Subject: [PATCH] arm64: entry: Randomize the kernel stack offset at syscall entry
Date: Sat, 26 Dec 2026 17:43:23 +0800
Message-ID: <20261226094323.2905807-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_014312_707591_5C5334E2 
X-CRM114-Status: GOOD (  12.65  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

arm64 takes the offset in invoke_syscall(), after the ptrace
syscall-enter stop, seccomp and audit, so those paths run at a fixed
stack offset above pt_regs. Take it at the start of syscall entry
instead, via enter_from_user_mode_randomize_stack(), as x86, s390,
RISC-V and LoongArch do, and drop it from invoke_syscall(). arm64
has work between enter_from_user_mode() and the syscall work
handling (MTE, SME, Cortex-A76 erratum 1463225), so use the split
variant rather than the combined macro.

The offset is still taken once per syscall, now with DAIF masked,
before local_daif_restore(DAIF_PROCCTX). A syscall skipped by the
tracer consumes an offset too, bounded by KSTACK_OFFSET_MAX() (1008
bytes).

Move the -fno-stack-protector exemption from syscall.o to
entry-common.o, where the alloca() now lives: stack-protector-strong
canaries every function that uses alloca(), regardless of the
static key state, and entry-common.o takes no canaries today.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/arm64/kernel/Makefile       |  4 ++--
 arch/arm64/kernel/entry-common.c | 15 ++++++---------
 arch/arm64/kernel/syscall.c      |  3 ---
 3 files changed, 8 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/kernel/Makefile b/arch/arm64/kernel/Makefile
index 442f628bf9ce..cad6d3b334bf 100644
--- a/arch/arm64/kernel/Makefile
+++ b/arch/arm64/kernel/Makefile
@@ -10,8 +10,8 @@ CFLAGS_REMOVE_return_address.o = $(CC_FLAGS_FTRACE)
 
 # Remove stack protector to avoid triggering unneeded stack canary
 # checks due to randomize_kstack_offset.
-CFLAGS_REMOVE_syscall.o	 = -fstack-protector -fstack-protector-strong
-CFLAGS_syscall.o	+= -fno-stack-protector
+CFLAGS_REMOVE_entry-common.o = -fstack-protector -fstack-protector-strong
+CFLAGS_entry-common.o += -fno-stack-protector
 
 # When KASAN is enabled, a stack trace is recorded for every alloc/free, which
 # can significantly impact performance. Avoid instrumenting the stack trace
diff --git a/arch/arm64/kernel/entry-common.c b/arch/arm64/kernel/entry-common.c
index 4c480e9379e0..3d79dcf7a8f7 100644
--- a/arch/arm64/kernel/entry-common.c
+++ b/arch/arm64/kernel/entry-common.c
@@ -121,13 +121,6 @@ static void noinstr arm64_exit_to_kernel_mode(struct pt_regs *regs,
 	__arm64_exit_to_kernel_mode(regs, state);
 }
 
-static __always_inline void arm64_syscall_enter_from_user_mode(struct pt_regs *regs)
-{
-	enter_from_user_mode(regs);
-	mte_disable_tco_entry(current);
-	sme_enter_from_user_mode();
-}
-
 /*
  * Handle IRQ/context state management when entering from user mode.
  * Before this function is called it is not safe to call regular kernel code,
@@ -790,7 +783,9 @@ static void noinstr el0_brk64(struct pt_regs *regs, unsigned long esr)
 
 static void noinstr el0_svc(struct pt_regs *regs)
 {
-	arm64_syscall_enter_from_user_mode(regs);
+	enter_from_user_mode_randomize_stack(regs);
+	mte_disable_tco_entry(current);
+	sme_enter_from_user_mode();
 	cortex_a76_erratum_1463225_svc_handler();
 	fpsimd_syscall_enter();
 	local_daif_restore(DAIF_PROCCTX);
@@ -942,7 +937,9 @@ static void noinstr el0_cp15(struct pt_regs *regs, unsigned long esr)
 
 static void noinstr el0_svc_compat(struct pt_regs *regs)
 {
-	arm64_syscall_enter_from_user_mode(regs);
+	enter_from_user_mode_randomize_stack(regs);
+	mte_disable_tco_entry(current);
+	sme_enter_from_user_mode();
 	cortex_a76_erratum_1463225_svc_handler();
 	local_daif_restore(DAIF_PROCCTX);
 	do_el0_svc_compat(regs);
diff --git a/arch/arm64/kernel/syscall.c b/arch/arm64/kernel/syscall.c
index 2535cae9413d..5132a259106d 100644
--- a/arch/arm64/kernel/syscall.c
+++ b/arch/arm64/kernel/syscall.c
@@ -6,7 +6,6 @@
 #include <linux/errno.h>
 #include <linux/nospec.h>
 #include <linux/ptrace.h>
-#include <linux/randomize_kstack.h>
 #include <linux/syscalls.h>
 
 #include <asm/debug-monitors.h>
@@ -42,8 +41,6 @@ static void invoke_syscall(struct pt_regs *regs, unsigned int scno,
 {
 	long ret;
 
-	add_random_kstack_offset();
-
 	if (likely(scno < sc_nr)) {
 		syscall_fn_t syscall_fn;
 		syscall_fn = syscall_table[array_index_nospec(scno, sc_nr)];
-- 
2.34.1


