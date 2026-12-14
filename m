Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65099606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HlBsRf6l;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3Wo0ueH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tGIDUK5Abowsh4MKNmYqISWBrC6UGCKWP7q+MzHH5Dc=; b=HlBsRf6l8XLhJzZzIDiU3rM9Qd
	+pcbaS3AHpa6P/Rgb1eVN1yyQE3zVlyi9GcXiBEWgU7ABMqE58VSCG4OHZFukTpv+bhB079kIw0rw
	Rusx5+NPLMoT1vtVTR5KhmOJxIrxzHdGE80Xm2UxzWaFoMSyneCHzT+xznOb3kHwrTBKbRwsNz3x7
	TayPFZLqG2MBMPruBF664++/XpByM3GMvTnVb4ekVBS+pKGt/RZhwXPtFlckI2rOgmDr1pDgoskEm
	+2y1NGIz4SqrL+CFHoDYq42bms1mGcfR2TRAZ53ZfoZbe3FuNGK9Q4ML9KZ0xbdUKsEsLrVyU8WNT
	QttH0t3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCXV-00000008pQi-1wyU;
	Mon, 14 Dec 2026 20:20:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCXT-00000008pQc-3r8c
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:20:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6949B43F2B;
	Mon, 14 Dec 2026 20:20:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E2E31F00936;
	Mon, 14 Dec 2026 20:20:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279651;
	bh=tGIDUK5Abowsh4MKNmYqISWBrC6UGCKWP7q+MzHH5Dc=;
	h=From:To:Cc:Subject:Date;
	b=E3Wo0ueHOpwGTFznn10wCVC0GypPZZcycw75X4rXs0mS8QSKhKgeZTd662afv95xW
	 rnrDzExZ0uMi2pW9kMz6EQup7W6iHwMkXQhnkTSmBJNfYdqaHn8ovCMhy7cBH9nVHW
	 OqIe2mZGxySneN4tTP54pXxiOKILKqACj8W6/ahltPQuEorJsyHdl9zGok4E2wJjbA
	 FxzFT//HceNhinWxGwApm4KSKRQ6RgwRj9yIlukakYjcNp6dCOgUoWjPwa+EMk5aSD
	 Od5zx7icAG/sNM9b7m+jzfv+hGgmBTr3v/++xPp2yaoHbfQWC1I7CNL0wI/8d4d84g
	 8hIzwxgMEscpQ==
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
Subject: [PATCH bpf-next v4 0/3] Fix duplicate caller frame in arm64 stack traces
Date: Mon, 14 Dec 2026 12:20:46 -0800
Message-ID: <20261214202049.2647021-1-andrii@kernel.org>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

v3: https://lore.kernel.org/bpf/20261201230247.73877-1-andrii@kernel.org/
v2: https://lore.kernel.org/bpf/20261119000112.2377949-1-andrii@kernel.org/
v1: https://lore.kernel.org/bpf/20261114001846.873499-1-andrii@kernel.org/

Andrii Nakryiko (3):
  arm64: perf: Don't report the caller twice in caller-regs callchains
  selftests/bpf: Add stacktrace_ips test for tracepoint
  selftests/bpf: Run stacktrace_ips raw_tp, tp and fentry tests on arm64

 arch/arm64/kernel/perf_callchain.c            | 19 +++++-
 .../selftests/bpf/prog_tests/stacktrace_ips.c | 67 ++++++++++++++++++-
 .../selftests/bpf/progs/stacktrace_ips.c      | 18 ++++-
 3 files changed, 98 insertions(+), 6 deletions(-)

-- 
2.53.1-Meta


