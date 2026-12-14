Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C44606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jxS0c6BP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUGCaBp5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6BhaX4vt33xAKAF7bBAohDFzpgcbRUKAfRrPnJgINUM=; b=jxS0c6BPjEVWlP
	hK3O6Xt6LPZiaRedUz7Pr+t/sJhFzFkRaumr2oMXphIQ3ip1Y5bLknEDhEL5jUdx7idQFdDuxtpXx
	3LkTWpvnGElt/QZgrcO/MDFlj87Z7bTsbqgp67eQC2h2dFf+4vd4TtKk9tkErLNdewYmYsFnCGRWg
	UpsNvmkC+WNC6XTDEVtrvMXdA+FeEjSZYHJlMS/RaR8grKDEI4H4+Z97U2RojqnBSXhZlykgUEacy
	lo4qiq7lHF7uydDO8rYfTxhFnDMT76rQD8u55zjdZq4QXN4eSawSqS2l3jG41BCYqPLWNm+IYzo0T
	D8sek/w1gEKSxv/P/cgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCXb-00000008pRn-2O3V;
	Mon, 14 Dec 2026 20:20:59 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCXW-00000008pQx-3CD5
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:20:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 824DF4018C;
	Mon, 14 Dec 2026 20:20:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42D911F01565;
	Mon, 14 Dec 2026 20:20:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279654;
	bh=6BhaX4vt33xAKAF7bBAohDFzpgcbRUKAfRrPnJgINUM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QUGCaBp5V7WegfPwZZtMKYEqrC7MAp9vtZTn3pF2xXmF5KW4X4ici9VWXXuexm2Kk
	 09slpgYvJzBlIrgzbeQ5CdnJxeQbxMIgbdpr8vkIUXvQYEKXrp8vEwDaGuZvU9/fa0
	 upmL4WI7jGH/vPKPPab1L8YfCCNNhjzek9YFb/JaR32hX82yJUtSo0JQi9EIYKFJG0
	 AtpzY55XZGrbr1AxzeCCmy4gIjv+oRMWfK920iILegOsqFLzUoVYkyvrOIqzP1MdY5
	 WNQXyYIcylVlvF6wWSgQUBML57uhF+ts2k+7nJp37ZM6jhE1tcMALBpkMTIDwNhJma
	 VFhaPfPi5+7AA==
From: Andrii Nakryiko <andrii@kernel.org>
To: bpf@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	linux-perf-users@vger.kernel.org,
	peterz@infradead.org,
	jolsa@kernel.org,
	rostedt@goodmis.org,
	Andrii Nakryiko <andrii@kernel.org>
Subject: [PATCH bpf-next v4 1/3] arm64: perf: Don't report the caller twice in caller-regs callchains
Date: Mon, 14 Dec 2026 12:20:47 -0800
Message-ID: <20261214202049.2647021-2-andrii@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261214202049.2647021-1-andrii@kernel.org>
References: <20261214202049.2647021-1-andrii@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

perf_arch_fetch_caller_regs() sets regs->pc to the return address of
the function it is used in (CALLER_ADDR0) and points regs->regs[29] at
that function's own frame record, whose saved LR is that same return
address. The arm64 unwinder reports regs->pc and then unwinds from the
frame record at x29, so the caller shows up twice at the top of every
kernel callchain built from perf_fetch_caller_regs(): tracepoint
events, software events emitted by __perf_sw_event_sched()
(context-switches, cgroup-switches, cpu-migrations), and
bpf_get_stack() and bpf_get_stackid() in tracepoint, raw tracepoint,
tp_btf and fentry/fexit programs. E.g., for a tracepoint program
attached to sched_process_fork:

  __traceiter_sched_process_fork+0x44
  __traceiter_sched_process_fork+0x44
  kernel_clone+0x250
  ...

Drop the second entry reported by the unwinder in
perf_callchain_kernel() if it is the same as regs->pc.
perf_arch_fetch_caller_regs() and the unwinder are not changed.

v3 [0] marked these regs with PSR_MODE_EL1t and skipped regs->pc in
kunwind_stack_walk(). PSR_MODE_EL1t has architectural significance and
can't be used as a marker, so the suggestion [1] was to filter out the
duplicate in perf-specific code instead.

  [0] https://lore.kernel.org/bpf/20261201230247.73877-2-andrii@kernel.org/
  [1] https://lore.kernel.org/bpf/ax7K9P47YsNEPQaO@willie-the-truck/

For regs saved on an exception, the first two entries are only the
same if the interrupted instruction is the return address saved in the
frame record at x29: a function that called itself from the same call
site, interrupted at that return address. Such a sample loses one of
the two identical entries.

x86 had the same duplicate entry, fixed by commit 6d08340d1e35
("Revert "perf/x86: Always store regs->ip in perf_callchain_kernel()"").

Fixes: 5b09a094f2fb ("arm64: perf: Fix callchain parse error with kernel tracepoint events")
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
---
 arch/arm64/kernel/perf_callchain.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kernel/perf_callchain.c b/arch/arm64/kernel/perf_callchain.c
index 9b7f26b128b5..ddcf6830b132 100644
--- a/arch/arm64/kernel/perf_callchain.c
+++ b/arch/arm64/kernel/perf_callchain.c
@@ -28,13 +28,30 @@ void perf_callchain_user(struct perf_callchain_entry_ctx *entry,
 	arch_stack_walk_user(callchain_trace, entry, regs);
 }
 
+struct kernel_callchain {
+	struct perf_callchain_entry_ctx *entry;
+	unsigned long leaf;
+	unsigned int nr;
+};
+
+static bool kernel_callchain_trace(void *data, unsigned long pc)
+{
+	struct kernel_callchain *kc = data;
+
+	if (kc->nr++ == 1 && pc == kc->leaf)
+		return true;
+	return callchain_trace(kc->entry, pc);
+}
+
 void perf_callchain_kernel(struct perf_callchain_entry_ctx *entry,
 			   struct pt_regs *regs)
 {
+	struct kernel_callchain kc = { .entry = entry, .leaf = regs->pc };
+
 	if (perf_guest_state()) {
 		/* We don't support guest os callchain now */
 		return;
 	}
 
-	arch_stack_walk(callchain_trace, entry, current, regs);
+	arch_stack_walk(kernel_callchain_trace, &kc, current, regs);
 }
-- 
2.53.1-Meta


