Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A23B7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 10:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e+NQOePt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhRncmpe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UkiIiiPI28Nvd7YtsE4a77FSZiI6qVnKAWZ8BGAuvVQ=; b=e+NQOePt5881sBq2bwYMtYlCOL
	x2sBRv9GsBAyaYc+JBIBL4lSEpLPVpz1/jB+6eF/4+WG/OAeBK0SvpBJXjcHo7HfO+AaSDlVugG2w
	2F7G1dU0BlYpmMBd0Rm3juzvRl0xSdppPjvW18V5GF4n9SWR343DgvRVjAl7ZUnbBfvxrXLSMOUfy
	IAkUBwLlCcBkcyK95VTKjaWXs+625UfcSHF0/VVwPUkU3u9r8dszMn3EhXXpVIfQtQ7qijq+GfIWH
	gdlT7DXu7pRam+89lcr/vpdCS8Ct0lGJvwA8GILK0UfBYcW8nR4XjPGhdGAJtl+kUIz2qg+joo02N
	g5RdM9vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxLv-0000000AQpI-2y6u;
	Tue, 22 Dec 2026 10:44:19 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxLu-0000000AQp8-0NKH
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 10:44:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8620742F26;
	Tue, 22 Dec 2026 10:44:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67C551F000D9;
	Tue, 22 Dec 2026 10:44:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936257;
	bh=UkiIiiPI28Nvd7YtsE4a77FSZiI6qVnKAWZ8BGAuvVQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dhRncmpeN4vFR/CIyuVsm97I6cx1bGmU2vdK+GQy3Jo8Ee8gOgfIeGo6gk5VYob7J
	 aQOEitnAMBhiTpvAU8mE66K39Jbv9izJodDpOTqPZffhopymL/wH12aYz0PnXhhonD
	 rJFELGeBxRy6t39L2vb9IOZeUGtPcTRUo1oU73bBzYb2aBlkutFd/jmHARpVp4Budx
	 JVVlL4mowXFNSu8XfYE+KuqV8IhyoRlSbEHvLmLhQvy5yQjqZq8s8+e+yZfJ+iGIOR
	 2JVm1C853VNnNFqSzGwR/EHAgTQvoeiRYhWvuBqefNnRrPIqsNow07vrrzuJPSg5WY
	 J6D/BhzK68V0g==
Date: Tue, 22 Dec 2026 10:44:10 +0000
From: Will Deacon <will@kernel.org>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, mark.rutland@arm.com, kees@kernel.org,
	shuah@kernel.org, maz@kernel.org, thomas.weissschuh@linutronix.de,
	ebiggers@kernel.org, tglx@kernel.org, kmal@cock.li,
	yeoreum.yun@arm.com, linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/2] arm64: Add support for Syscall User Dispatch
Message-ID: <aypUeq1iDFLIDPKA@willie-the-truck>
References: <20261221070607.1793569-1-ruanjinjie@huawei.com>
 <aykLUq5PNfLitGn2@willie-the-truck>
 <2402a4b5-26b1-4a67-b6bc-956aed3e59c0@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <2402a4b5-26b1-4a67-b6bc-956aed3e59c0@huawei.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 07:56:48PM +0800, Jinjie Ruan wrote:
> 在 2026/12/21 19:19, Will Deacon 写道:
> > On Mon, Dec 21, 2026 at 03:06:05PM +0800, Jinjie Ruan wrote:
> >> Syscall User Dispatch (SUD) redirects syscalls issued outside a
> >> userspace-specified address range to a signal handler.  Returning from a
> >> signal while SUD is active executes the sigreturn syscall from the signal
> >> trampoline, which must not be dispatched; with a locked selector this
> >> recurses infinitely into the handler.
> > 
> > ... but why? This thing is basically a rootkit in a trenchcoat. Why do
> > we want it on arm64? The original motivation for x86 was, I believe,
> > related to running Windows games but we've already got enough craziness
> > kicking around for that (e.g. broken emulation of split lock atomics)
> > and so I don't think we should be adding more crap like this for a
> > use-case that I frankly couldn't care less about.
> 
> SUD is not only a Windows-games feature: gVisor's systrap platform uses
> PR_SET_SYSCALL_USER_DISPATCH to trap syscalls:
> 
> https://github.com/google/gvisor/commit/a45d6227b521012109cde9a942d644d778eb773b
> 
> gVisor is a container sandboxing runtime and already supports arm64;
> without SUD, systrap has to fall back to a slower seccomp syscall
> interception path on arm64.

So this is an optimisation for gvisor? Another piece of quality software.
That's not exactly moving the needle for me, sorry.

> The patch does not add a new feature or a new ABI. SUD is already
> provided by the generic kernel code; the patch only implements the arm64
> hook (so sigreturn from the vDSO/sigpage is not dispatched) and selects
> ARCH_SUPPORTS_SYSCALL_USER_DISPATCH.

Of course it does. PR_SET_SYSCALL_USER_DISPATCH doesn't currently exist
for arm64 and you're adding it. That is the definition of new ABI. One of
the reasons I merged the move to the generic entry code for arm64 was
precisely because it no longer dragged in SUD.

> SUD is per-thread, opt-in and does not grant any privilege beyond what
> the thread already has.

When did I mention privilege? It's about being able to quietly intercept
system calls in a way that can't easily be detected or disabled. I don't
think that's a great feature to have and so I'm against enabling this
for arm64.

Will

