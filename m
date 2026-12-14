Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9974A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XHgsyPSe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3+GMlFe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6coLBAfc+EJux5NAFUPLRm6MFXZFVgrn7xyHdlblq58=; b=XHgsyPSevQM/4o
	rcqEUgxSoz9N67NdvKzEWyoiqVgIih5EhnjT5f3HnmTo5JXM295HcZQkBEfHZBtvzLbv+T7HfyoIb
	UTV2F1r1PIHRT3zO0FXieEp1wGjKQagiMsVWi+yj7lBR1uGU+x6uwNsYh8Tx+c/QUzfPs0KBebHe+
	qvBr4beLGlQ5ZdwH1bDwJ1nVEIC3UmiWFNKgQIzT0C4IYq63tuZ/UlHv4CJuw2/pfQfGk/PqZ/laj
	4yJiwZFkR47Q23XVndZ++/DYS0dgzH3cF078VrZKK6InzgPBj0bh71/DABc4bsH7EjZMWMb+uIK9X
	Wkw3FOjC+lq6Kn+/Mn/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCoO-00000008s3k-25cj;
	Mon, 14 Dec 2026 20:38:20 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCo5-00000008ro1-04za
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:38:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 759DA61920;
	Mon, 14 Dec 2026 20:38:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 937A71F00936;
	Mon, 14 Dec 2026 20:37:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280680;
	bh=6coLBAfc+EJux5NAFUPLRm6MFXZFVgrn7xyHdlblq58=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O3+GMlFefBoQmxfsbyfdCsQCmaQPOqMh8pEZr+4JS+p7bFAn8dEqbQ/ErtiXYs0Y3
	 EqcbEoLPP+X7k++bQ+iuDm70ksTZTWz7qmIlMQR/P1NzmdR4Us53oPt+AO65Mo60M0
	 p/mJXTWZ0+HYZ9+ltPlpVcxnv8Imk6LyXeSkCciY42fxwijS0+nSu9d2LRQ9fz5ag5
	 XsgAbrGTrNDltLMjDCvHjHyH76ux0Q7WaOuctWOT/RIw9TeSaeYalBi/O9HgYL6VQ4
	 pTSW/GIDAjuArg2fErhjsai26HCLJDsCSHTTxyPQVkuHeWkfHQAl6RGoTto0QVuo6A
	 JRExgIjYfYoXQ==
From: Will Deacon <will@kernel.org>
To: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	oleg@redhat.com,
	shuah@kernel.org,
	kees@kernel.org,
	luto@amacapital.net,
	wad@chromium.org,
	peterz@infradead.org,
	ada.coupriediaz@arm.com,
	linusw@kernel.org,
	kevin.brodsky@arm.com,
	anshuman.khandual@arm.com,
	thuth@redhat.com,
	james.morse@arm.com,
	yeoreum.yun@arm.com,
	vladimir.murzin@arm.com,
	broonie@kernel.org,
	ryan.roberts@arm.com,
	liqiang01@kylinos.cn,
	mathieu.desnoyers@efficios.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Jinjie Ruan <ruanjinjie@huawei.com>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>
Subject: Re: [PATCH v21 00/15] arm64: entry: Convert to Generic Entry
Date: Mon, 14 Dec 2026 20:37:28 +0000
Message-ID: <179727306863.51775.9042831426559903758.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261111114225.3977243-1-ruanjinjie@huawei.com>
References: <20261111114225.3977243-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 11 Nov 2026 19:42:10 +0800, Jinjie Ruan wrote:
> This series converts arm64 to the generic entry infrastructure.
> 
> Currently, architectures such as x86, RISC-V, LoongArch, PowerPC and
> S390 use generic entry, which significantly reduces maintenance burden
> and improves code elegance.  arm64 already adopted generic IRQ entry
> in commit b3cf07851b6c ("arm64: entry: Switch to generic IRQ entry"),
> making it the right time to complete the conversion.
> 
> [...]

Applied entry rework to arm64 (for-next/entry), thanks!

[01/15] arm64: ptrace: Fix spurious pseudo-single-step for PTRACE_SYSEMU_SINGLESTEP
        https://git.kernel.org/arm64/c/681541382f94
[02/15] arm64: ptrace: Check rseq critical section before reporting syscall exit
        https://git.kernel.org/arm64/c/aa4c66fbe7de
[03/15] arm64: ptrace: Add syscall_enter_audit() helper
        https://git.kernel.org/arm64/c/c4b657232dfc
[04/15] arm64: ptrace: Open-code seccomp check in syscall_trace_enter()
        https://git.kernel.org/arm64/c/49ff9c76fea4
[05/15] arm64: ptrace: Rename and clean up syscall_trace_enter()
        https://git.kernel.org/arm64/c/4ca64a6f89b3
[06/15] arm64: syscall: Invert the exit-path flags check in el0_svc_common()
        https://git.kernel.org/arm64/c/46e56e3c8ebd
[07/15] arm64: ptrace: Pass thread flags to trace enter/exit
        https://git.kernel.org/arm64/c/c89076df648f
[08/15] arm64: ptrace: Extract arm64_syscall_exit_to_user_mode_work() helper
        https://git.kernel.org/arm64/c/e824d30b9191
[09/15] arm64: ptrace: Only run syscall exit work when exit work flags are set
        https://git.kernel.org/arm64/c/19ecf1787a93
[10/15] arm64: syscall: Use exit-specific flags check in el0_svc_common()
        https://git.kernel.org/arm64/c/5c43057b4503
[11/15] arm64: syscall: Simplify el0_svc_common() syscall exit path
        https://git.kernel.org/arm64/c/444e1dab64cd
[12/15] arm64: ptrace: Return bool from arm64_syscall_trace_enter()
        https://git.kernel.org/arm64/c/a4c1912170f6
[13/15] arm64: entry: Convert to generic entry
        https://git.kernel.org/arm64/c/e968c1aabd14
[14/15] arm64: Inline el0_svc_common()
        https://git.kernel.org/arm64/c/87b3ca0d7762

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

