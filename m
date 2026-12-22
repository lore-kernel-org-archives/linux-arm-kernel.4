Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50462606A6B8
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ewhkZf9n;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRBMhMPT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aDaQMRCKxP4WsAVprhp6W5MMwL6uXfNUciLrLv54hUw=; b=ewhkZf9nfnM8lR0C0Lx4fQCP/F
	I7ey44WBdKXaSagrG/ijr1n3rf/cMz7YFQxoS6ggJ2BA3XJJk5vZfr9k0BsFOsc6kqHHyyG1KDJRR
	f8qpU+BQ6sCopvRkOAxUJ/+lirDM050muOTouBUi/SQ9WlSplwWFwO0j7si4N9LJ+LNq3LqA69AHd
	y3kXrQgMm0ROyLcaDEYR4q8pmbaAbp0hViDXRXcOfK7yUbkHxqIEtn+O3OGZPYtGnKOweSWsJdjyM
	CcneTpucoanVIOF+9RDMwWHPUKIM0R7mcC1qhG7VMbMHr9LfJEhtLN0Ocs3MO6E3aSQ3KUVoFl2XW
	PpQL/x8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6gW-0000000BW8j-0PmA;
	Tue, 22 Dec 2026 20:42:12 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6gU-0000000BW8L-1WpB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 20:42:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CBAC5609D6;
	Tue, 22 Dec 2026 20:42:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61FF51F000D9;
	Tue, 22 Dec 2026 20:42:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972129;
	bh=aDaQMRCKxP4WsAVprhp6W5MMwL6uXfNUciLrLv54hUw=;
	h=From:To:Cc:Subject:Date;
	b=mRBMhMPTJC0V/x704NcvFn5hdQLJxRPE0rlGOe343WWYSxgm41c5pjUdHYvkwkwyx
	 7oi/8uSeM1xCqo/KrkBpb5oJ2e/6E/NtVFygwPMT1pY6gv+E3MSYFOglN4hfyGwp/o
	 V0Z9nCjgV9Ggv73SbFOIADi2LEsjm2v+UHaWL249u9yWXuKSAP+UjqfMSsyB+6qyuW
	 Yx4t92typBMG2upjxECOB1Nj8xCwQKIMltmNKPu7TkIivSV73Os3nl/Utf3ofz9VxB
	 27cbKO1NHodg/tCiA3gkQjLuT6HLIJGSmNgpsG7j5FFXWuHeG5wle6TbiN4a+W4XcU
	 BMZnsWWdEAGEw==
From: Andrii Nakryiko <andrii@kernel.org>
To: bpf@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	linux-perf-users@vger.kernel.org,
	peterz@infradead.org,
	jolsa@kernel.orrg,
	rostedt@goodmis.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	linux-kernel@vger.kernel.org,
	leo.yan@arm.com,
	Andrii Nakryiko <andrii@kernel.org>
Subject: [PATCH bpf-next v5 0/4] Fix duplicate caller frame in arm64 stack traces
Date: Tue, 22 Dec 2026 12:42:02 -0800
Message-ID: <20261222204206.847953-1-andrii@kernel.org>
X-Mailer: git-send-email 2.53.1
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On arm64 the caller is reported twice when the kernel builds a callchain for
the current task from regs filled by perf_fetch_caller_regs(), instead of regs
saved by a real exception. There was a similar problem on x86-64, but it was
since fixed. Now it's time for arm64.

Patch 1 makes perf_fetch_caller_regs() __always_inline, patch 2 has the fix,
patches 3-4 add BPF selftests for this.

I'm targeting bpf-next because of BPF selftests and to have BPF CI test
everything. Patches 1-2 don't have to go through bpf-next, but they are simple
enough, so if perf and arm64 folks are ok with that, please ack and then we'll
land everything in one go into bpf-next.

v4->v5:
  - as suggested [0], drop the perf_callchain_kernel() dedupe and go back to
    v1's __builtin_frame_address(1) in perf_arch_fetch_caller_regs();
  - new patch 1 makes perf_fetch_caller_regs() __always_inline, as
    suggested [1];

  [0] https://lore.kernel.org/bpf/ayOyoVZ84G3a5rp-@J2N7QTR9R3.cambridge.arm.com/
  [1] https://lore.kernel.org/bpf/ayO9Omtev599-DMo@J2N7QTR9R3.cambridge.arm.com/

v3->v4:
  - v3 marked these regs with PSR_MODE_EL1t and skipped regs->pc in
    kunwind_stack_walk(), but PSR_MODE_EL1t has architectural significance
    and can't be used as a marker; as suggested [0], filter out the
    duplicate in perf_callchain_kernel() instead, by dropping the second
    entry reported by the unwinder if it is the same as regs->pc;

  [0] https://lore.kernel.org/bpf/ax7K9P47YsNEPQaO@willie-the-truck/

v2->v3:
  - skip the duplicate leaf for PSR_MODE_EL1t regs in kunwind_stack_walk()
    by stepping to the frame record at x29, instead of dropping it in
    perf_callchain_kernel(); perf_callchain.c is not changed anymore (Alexei);

v1->v2:
  - keep __builtin_frame_address(0) in perf_arch_fetch_caller_regs(), mark
    these regs with PSR_MODE_EL1t instead, and have perf_callchain_kernel()
    skip the duplicate leaf regs->pc for them, like x86 does with
    perf_hw_regs() (Will);

v4: https://lore.kernel.org/bpf/20261214202049.2647021-1-andrii@kernel.org/
v3: https://lore.kernel.org/bpf/20261201230247.73877-1-andrii@kernel.org/
v2: https://lore.kernel.org/bpf/20261119000112.2377949-1-andrii@kernel.org/
v1: https://lore.kernel.org/bpf/20261114001846.873499-1-andrii@kernel.org/

Andrii Nakryiko (4):
  perf: Make perf_fetch_caller_regs() __always_inline
  arm64: perf: Don't report the caller twice in caller-regs callchains
  selftests/bpf: Add stacktrace_ips test for tracepoint
  selftests/bpf: Run stacktrace_ips raw_tp, tp and fentry tests on arm64

 arch/arm64/include/asm/perf_event.h           |  2 +-
 include/linux/perf_event.h                    |  2 +-
 .../selftests/bpf/prog_tests/stacktrace_ips.c | 67 ++++++++++++++++++-
 .../selftests/bpf/progs/stacktrace_ips.c      | 18 ++++-
 4 files changed, 82 insertions(+), 7 deletions(-)

-- 
2.53.1-Meta


