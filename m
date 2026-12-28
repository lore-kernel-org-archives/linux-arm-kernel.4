Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230DA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 13:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nYD1xbKB;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=2l+lwrM6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=e5j2MYflxWsj3OF8idoC5t17CyfGMuLZMquj+SwPrBo=; b=nYD1xbKBd74QVssWzZVQ6yRMFh
	G7k//uuOwJskWLLw0PhhvbQZQExAFotAtRF5q3jyap4MmOk+3FvkoWREtczbm40N7gCwKERf+TrP6
	nMP27PE/ETIY+M8AJL4N3JEeT/kVlQBWh+qeCWBKVgiz0Y6RlSnH7MN1EULcG0CnBIPK9iaS8HLrG
	svYC4uuxMJQNNQJXquRA1ZkLwnrrwCxtYhfvIaTX477mWCo3tpnrW/gL2hnkg0WcXTUSMLk9oPFok
	YcURLOPw8wOferF0uYoZlFVuPHHXRCsecD1ZkBol+cLRo/HXFPibmd9mevoDQEb9JdsIHRutbVre8
	GNBSOnHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiATo-00000002ICW-3dXa;
	Mon, 28 Dec 2026 13:09:36 +0000
Received: from canpmsgout06.his.huawei.com ([113.46.200.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiATW-00000002I4p-1Mqs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 13:09:21 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=e5j2MYflxWsj3OF8idoC5t17CyfGMuLZMquj+SwPrBo=;
	b=2l+lwrM6mGfzcbvdL56HME32A6M84GDkcuG7+TqPHl466qlSzea49wjJIjBwnoAXu/9NAhQzH
	908NiafadQ6/mtOWEwOqZMObZoQs3nkKcUTGrAziFFh4mu1zMcjQAFT5e5QEtsmphByoESri7S7
	REcVBLZVlYYwmAhV9Fzs9ig=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jyc7d1xWCzRhQq;
	Mon, 28 Dec 2026 21:07:25 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 82D3840561;
	Mon, 28 Dec 2026 21:09:05 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 28 Dec
 2026 21:09:04 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<linusw@kernel.org>, <ada.coupriediaz@arm.com>, <kevin.brodsky@arm.com>,
	<jonathan.cameron@oss.qualcomm.com>, <ardb@kernel.org>, <hppiscas@163.com>,
	<aneesh.kumar@kernel.org>, <kmehltretter@gmail.com>, <james.morse@arm.com>,
	<maz@kernel.org>, <yeoreum.yun@arm.com>, <ryan.roberts@arm.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [RFC PATCH 0/3] arm64: Harden syscall dispatch
Date: Mon, 28 Dec 2026 21:09:28 +0800
Message-ID: <20261228130931.3205272-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_050918_754931_C0F3C5C3 
X-CRM114-Status: GOOD (  16.73  )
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is the arm64 counterpart of Peter's x86 series "x86: Harden
syscall dispatch" [1], and follows it closely: remove every indirect
branch from the syscall path so that neither the dispatch nor the
syscall entry points themselves can be used as hijack targets.

On arm64 there are two such targets today.  First, the dispatch itself:
do_el0_svc() indexes sys_call_table[] with the syscall number and makes
a data-dependent indirect call; array_index_nospec() constrains the
index but not the branch.  Second, every __arm64_sys_*() entry point is
a legitimate indirect branch target: now that kernel BTI is enabled
again for compatible linkers [3], each entry starts with a 'bti c' (or
PACIASP) landing pad, so an attacker controlling any indirect branch in
the kernel can enter an arbitrary syscall with a fully controlled
pt_regs -- roughly 470 native plus 470 compat entry points to choose
from.

The three patches mirror [1]:

  1/3: build syscall.c with -fno-jump-tables and dispatch with a
      binary decision tree of direct tail calls, so the syscall number
      is never used as an index.  compat_sys_call_table[] has no users
      left and is removed; sys_call_table[] is kept only because
      init_ftrace_syscalls() resolves syscall addresses through it.

  2/3: drop array_index_nospec() from the dispatch, as there is no
      array access left to speculate on.

  3/3: mark the entry points __nobti() so the compiler emits no
      landing pad for them; an indirect call to a syscall entry now
      faults immediately on hardware with BTI, and sys_call_table[]
      entries can no longer be dispatched at all.

The generated dispatch code, before (invoke_syscall(), table lookup
and indirect call):

	paciasp
	cmp	w1, #0x1d8		// scno < NR_syscalls?
	b.hi	ni			// no: do_ni_syscall()
	mov	w0, w1
	cmp	x0, #0x1d9		// array_index_nospec()
	ngc	x0, xzr
	csdb
	and	w1, w1, w0
	ldr	x1, [x2, x1, lsl #3]	// sys_call_table[scno]
	blr	x1			// indirect call

and after (arm64_sys_call(), binary search and direct tail calls):

	bti	c
	mov	x2, x0
	cmp	w1, #0xa5
	b.eq	...
	b.hi	...
	cmp	w1, #0x53
	b.eq	...
	...				// ~9 levels of binary search
	b	__arm64_sys_io_destroy	// direct tail call

The branch targets are immediate operands of direct branches in
read-only kernel text.  arm64_sys_call() itself is still reached
through a function pointer and keeps its 'bti c'; the syscall entry
points it tail-calls do not.

Two arm64 specifics are worth calling out.

__noendbr is free on x86; the arm64 equivalent (the function attribute
branch-protection=none) also disables PAC-ret, because PACIASP is
itself a BTI-compatible call landing pad.  The exposure is limited to
the thin wrapper's own return into the dispatcher -- the wrappers only
reload arguments from pt_regs, and the syscall bodies behind them keep
full PAC-ret.

And the attribute covers everything the compiler inlines into the
wrapper.  GCC inlines the whole syscall body into __arm64_sys_*()
(single caller), and jump tables emitted inside a
branch-protection=none function have no 'bti j' pads at the case
labels.  Without the noinline on __se_sys*() added in 3/3, the first
prctl() from userspace kills init:

  Internal error: Oops - BTI: 0000000036000003
  pstate: 81402c05 (Nzcv daif +PAN -UAO -TCO -DIT -SSBS BTYPE=j-)
  pc : __arm64_sys_prctl+0x520/0xab4
  Call trace:
   __arm64_sys_prctl+0x520/0xab4 (P)
   invoke_syscall.constprop.0+0x28/0xe8
   do_el0_svc+0x58/0x324
   el0_svc+0x38/0x1d0
   el0t_64_sync_handler+0xd4/0x138
   el0t_64_sync+0x198/0x19c
  Kernel panic - not syncing: Attempted to kill init!

With the fix the wrappers are two-instruction trampolines and the jump
tables land in the normally compiled __se_sys*() functions.

Cost: the decision trees add 3.6K/4.8K of text (native/compat), about
two instructions per syscall, replacing a table load, a mask and a
data-dependent indirect branch in the entry path; removing
compat_sys_call_table[] gives 3.7K of rodata back.  With
!ARM64_BTI_KERNEL, __nobti() compiles away and only the dispatch
changes.

Test:
- Built with gcc 15.2 / GNU ld 2.46, defconfig with ARM64_BTI_KERNEL=y,
  ARM64_PTR_AUTH_KERNEL=y, COMPAT=y, PREEMPT(full), FTRACE_SYSCALLS=y;
- Booted on QEMU 'virt' with -cpu max (hardware BTI + PAC) and poweroff,
  with syscall-heavy init paths and the ftrace syscall event
  registration intact.
- A throwaway debug patch makes an indirect call to
  __arm64_sys_ni_syscall() faults on the first instruction:

  BTI-TEST: indirect call to __arm64_sys_ni_syscall
  Internal error: Oops - BTI: 0000000036000002
  pstate: 60402805 (nZCv daif +PAN -UAO -TCO -DIT -SSBS BTYPE=-c)
  pc : __arm64_sys_ni_syscall+0x0/0x20
  lr : bti_selftest_thread+0x38/0x54
  Call trace:
   __arm64_sys_ni_syscall+0x0/0x20 (P)
   kthread+0x110/0x124
   ret_from_fork+0x10/0x20

The faulting instruction is the plain 'stp x29, x30' prologue: there is
no landing pad at all.

[1] https://lore.kernel.org/all/20261102112549.714541309@infradead.org/
[2] https://lore.kernel.org/all/auid5MjnGmbN4Iif@gmail.com/
[3] https://lore.kernel.org/all/20261119165825.1793558-7-ardb+git@google.com/

Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Will Deacon <will.deacon@arm.com>
Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Breno Leitao <leitao@debian.org>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>
Cc: Ard Biesheuvel <ardb@kernel.org>

Jinjie Ruan (3):
  arm64: syscall: Dispatch system calls with direct calls
  arm64: syscall: Drop array_index_nospec() from syscall dispatch
  arm64: bti: Make syscall entry points invalid indirect branch targets

 arch/arm64/include/asm/bti.h             | 26 ++++++++++
 arch/arm64/include/asm/syscall.h         |  6 ++-
 arch/arm64/include/asm/syscall_wrapper.h | 45 ++++++++++-------
 arch/arm64/kernel/Makefile               |  8 +++
 arch/arm64/kernel/sys.c                  |  9 +++-
 arch/arm64/kernel/sys32.c                | 14 ------
 arch/arm64/kernel/syscall.c              | 64 ++++++++++++++++++------
 7 files changed, 124 insertions(+), 48 deletions(-)
 create mode 100644 arch/arm64/include/asm/bti.h

-- 
2.34.1


