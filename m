Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABBF606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 02:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RZaZcR4D;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vh7pgnVw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HdI/g/A+bpelbZE6BWXhFTKYbAAzaM82KZ181f7b1c0=; b=RZaZcR4DLHVvZF
	dOL/BLs+lej+Yp28Z3yO+WGxIMmWiAQRnm4ToDP9TGL2S9/PsnQceQpBHubKbQUk8Tdrw3vhG5aNx
	JiawDaRIVqP1dCiNAi+aO426zE2MZgf2zmrqq0VA9pIgFBi3OqJxPPUzRhmmZNRpmszS7wiAfN5aT
	qLMRYxbE9RCpB7X5zMt0hL6DTPMK+f2JkJLcsDGifBCeaOa+YLATnjMiMWpci9y1z1Ox8JfpJ1DYe
	C8MHSN0rj0qzz4GYkwP34+CwA0OhKCtvaIJ0FPLXOP2baRoPCM7TI1kK26RfFKr/VEBcMYby5ax8t
	75JOESuMrRIRd+wIG2Kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNra-000000012f4-0mT6;
	Fri, 18 Dec 2026 02:38:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNrZ-000000012ei-3EPZ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 02:38:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 337C043B26;
	Fri, 18 Dec 2026 02:38:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A1091F00AE7;
	Fri, 18 Dec 2026 02:38:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797561509;
	bh=HdI/g/A+bpelbZE6BWXhFTKYbAAzaM82KZ181f7b1c0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vh7pgnVw2/r9bAlqXsAl/bP9OVP0konDUcvcVMQL6xfQSSxpUjlFxI1hDm7HOMPch
	 tCN2F0YubHhJ7GJEdnppxcC3aS1pJ1F3/3sYogxnr5/l2Jvl153xoZ0G70/OxpQ4zd
	 1mdy/iUdvw1AtMUdBAkQN6MkBdyxzZAonRI770FSXyxjJR5Lh5gg5Hw/vz6DlOZ2eG
	 sFes5ZLDjwXfgqG+W9AIL7xixncWhLwKdpnFKuXFc4pjNdZpLoNUC7Yo+51UC3PmJD
	 Ob/IWeQkedFr+KRBph2X/BaABawroHeb9KzmGyDOTMk7pp9RRsFc/y5icUqkgkdJkb
	 BUUvN4lu2Nj5A==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Odin Bjerke <od.bjerke@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Mark Rutland <mark.rutland@arm.com>, linux-arm-kernel@lists.infradead.org, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] arm64: uprobes: simulated instructions leave PSTATE.BTYPE stale
Date: Fri, 18 Dec 2026 11:38:25 +0900
Message-ID: <undine-1797561505702689503-84fecad887e9b8d6@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261214184053.7427-1-od.bjerke@gmail.com>
References: <20261214184053.7427-1-od.bjerke@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Odin,

On Mon, 14 Dec 2026 19:40:47 +0100, Odin Bjerke <od.bjerke@gmail.com> wrote:
> Hi,
> 
> On arm64 with BTI, a uprobe on an instruction that the kernel
> simulates, rather than steps out of line, can make the probed task die
> with SIGILL. The simulation updates the PC, but leaves PSTATE.BTYPE as
> it was when the probed instruction was reached. If that was by an
> indirect branch, and the simulated instruction passes control into a
> guarded page at an instruction that isn't a valid landing pad for that
> BTYPE, the task takes a Branch Target exception.
> 
> A probed empty callback is enough: an atexit() handler in a program
> built without BTI, on a distribution whose libc is built with BTI, such
> as Debian 13, gets SIGILL in exit(). It was first noticed with BPF
> programs attached to uprobes, and reproduces with a trace event alone.
> This has been possible since BTI support for userspace, in v5.8, and
> reproduces on v7.4-rc7.
> 
> For uprobes, arch_uprobe_skip_sstep() simulates NOP, B, BL, B.cond,
> CBZ, CBNZ, TBZ, TBNZ, ADR, ADRP, BR, BLR and RET. Executing any of these
> but BR and BLR would have set BTYPE to 0, as stepping them out of line
> in an unguarded slot does. Commit 0537c4cd71e3 ("arm64: BTI: Reset
> BTYPE when skipping emulated instructions") fixed the same omission for
> instructions emulated on a trap, in arm64_skip_faulting_instruction(),
> which simulate_nop() uses. The other simulate_*() handlers weren't
> changed.

Thank you for reporting! I would like to leave this to arm64 maintainers.

Nit: maybe the flag should be cleaned in simulate-insn.c instead of uprobe
handler. (Then it can fix kprobes too)

Note that we recently discussed similer x86 ENDBR [1] and eventually it
requires to make user space smarter. However, the BTI is completely
different from ENDBR, it is not easy to reject the branch targets in the
kernel side.

[1] https://lore.kernel.org/all/20261214090340.10fe8f2a@gandalf.local.home/

Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

