Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A74606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 23:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E9B+2SDt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtMpqMLY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ajQzGSjwkflIIiRw2nzsVwJbAJTO/Fz3+j0NeNtDaGw=; b=E9B+2SDtWnWcBzD7pa+0IOcute
	GVhzSCors+XNsRv5ZzQQQQGTamraR9ANQElcJxfjykyLGtIl0EMrJGlvuMVEqCDD4TTOHTQPPxXeW
	hQFtH8xoy8ocZL9l7tvPLuz7sBrwDp4ATblVuX6DqA7HrJWupOXA5Ebz9W6do0ldl1oIj8wW85L6x
	sSfL7wSyUPjknCa1+zHSAsucg80T3tV9vFhEUVFcjnUbFtHxPy9Fw58tzC1f4sA3O5hIvHDGye/aF
	+RbyshgauOd/Yoe54ELvUtDAqS7lAdEaGb1qoa7/GaqbYlzZjpB15JVLFEukqFu8r2MAPex+3rGs8
	ged9KqVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWs7-00000009bQ9-2rFv;
	Tue, 01 Dec 2026 23:02:51 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWs6-00000009bPy-0FvP
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 23:02:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8380640EB1;
	Tue,  1 Dec 2026 23:02:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 472911F000C1;
	Tue,  1 Dec 2026 23:02:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796166169;
	bh=ajQzGSjwkflIIiRw2nzsVwJbAJTO/Fz3+j0NeNtDaGw=;
	h=From:To:Cc:Subject:Date;
	b=NtMpqMLYgjZjfPaNo4Bc1ZHVr3MN3IgRwQK4EonkXntc/U+w1lum3d4bgy/yOHU+l
	 M5lJtXuzmnSm6ymN/79Fi4gjiN7Xcuz2N9mmR4Op+7ipPpCSCgBL/4knlUM4rAzUny
	 HlwQsPV693OeFQMtJUMfjZuGXbj2BTH39HtE35Cf+BT8Z/ab7BpKPDtf3f85RXaetY
	 B1OozKwatGsO/R08fcLvQ5LRpvyTteYDod+jSfq2EyliRBc8hTyXGeOB1Lgssg6cP3
	 XYea1l/JcQkSnGo0ZqFDa8dy4hNoQnLE6QauFoaM6VRbLaXuRZDkJV4IflUJCBe5xH
	 dU1z56DDTagTg==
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
Subject: [PATCH bpf-next v3 0/3] Fix duplicate caller frame in arm64 stack traces
Date: Tue,  1 Dec 2026 15:02:44 -0800
Message-ID: <20261201230247.73877-1-andrii@kernel.org>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Patch 1 has the fix, patches 2-3 add BPF selftests for this.

I'm targeting bpf-next because of BPF selftests and to have BPF CI test
everything. Patch 1 doesn't have to go through bpf-next, but it's simple enough,
so if arm64 folks are ok with that, please ack and then we'll land everything
in one go into bpf-next.

v2->v3:
  - skip the duplicate leaf for PSR_MODE_EL1t regs in kunwind_stack_walk()
    by stepping to the frame record at x29, instead of dropping it in
    perf_callchain_kernel(); perf_callchain.c is not changed anymore (Alexei);
  - patch 3 commit message adjusted accordingly.

v1->v2:
  - keep __builtin_frame_address(0) in perf_arch_fetch_caller_regs(), mark
    these regs with PSR_MODE_EL1t instead, and have perf_callchain_kernel()
    skip the duplicate leaf regs->pc for them, like x86 does with
    perf_hw_regs() (Will);

v2: https://lore.kernel.org/bpf/20261119000112.2377949-1-andrii@kernel.org/
v1: https://lore.kernel.org/bpf/20261114001846.873499-1-andrii@kernel.org/

Andrii Nakryiko (3):
  arm64: perf: Don't report the caller twice in caller-regs callchains
  selftests/bpf: Add stacktrace_ips test for tracepoint
  selftests/bpf: Run stacktrace_ips raw_tp, tp and fentry tests on arm64

 arch/arm64/include/asm/perf_event.h           |  3 +-
 arch/arm64/kernel/stacktrace.c                |  6 ++
 .../selftests/bpf/prog_tests/stacktrace_ips.c | 67 ++++++++++++++++++-
 .../selftests/bpf/progs/stacktrace_ips.c      | 18 ++++-
 4 files changed, 88 insertions(+), 6 deletions(-)

-- 
2.53.1-Meta


