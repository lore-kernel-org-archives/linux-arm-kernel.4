Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC96606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z1OxPMkL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CjcPqdRu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A5zbfz2GbEBTfIxwgTF1uZxRLsQJlAwMFvDqb2Tzt4o=; b=Z1OxPMkLNCOeLWAmUOJHWmNmmJ
	K2kHxRZLGDtqvjvD9p4uBJ1ENI+7zb+/ZbJW4OB/11sOFCvOaqspYZwl5OOG0BxnPJbUsTf6RL7fx
	seHMvn+AIskjJRD+nlVGCHzmeTAm3yJAmhINOq0SLXtxBvCsOXZBgSrvPc5aopSjH6i9atbxyK7B2
	81b4/JZTp72pRboEpjleaoRO3X/ogBHkY2uTRYZgi6zZo/AwpSfL/MtPxiu3yzan0XqaUGuWEi4IX
	AwRzgUsvSEAHnbq9c8+t4N0H05x5daXwltbDe5w/5Kc+ecYzDVrrbqYup6U16wiVSBz+SiyCSdWLk
	YUTuAf9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbQp-00000007one-2qxe;
	Mon, 21 Dec 2026 11:19:55 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbQo-00000007onW-2plE
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:19:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C3BBA61405;
	Mon, 21 Dec 2026 11:19:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EB691F000D9;
	Mon, 21 Dec 2026 11:19:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851993;
	bh=A5zbfz2GbEBTfIxwgTF1uZxRLsQJlAwMFvDqb2Tzt4o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CjcPqdRu+aCzBf5GBY2S0St9c52K6TDO5qTVLHg5y/1bcpggM8Z5Z2iMFlJ+kOFpJ
	 4Z89OQGyRl9v6BPrdyRlIxOEMpIfgcxuCZQHEeJmNae5imhfhf5H1MvTl+jxv6/X8J
	 cEio9dq3aEGuIx/icM2Zdm4FkoUAoBxuJQgtL4q9Z2iKXT//yELhyb4E6JQmqUcKNF
	 P2A/N+kUsjdqQgqZfTRtEY6fIpvsBldiLSwcAoTTlqBMfu2WZojXC4AMuEbRDHVTch
	 2Nuz3JXqtORW9J2qM2yzkd6jW1mdt8PwLEQChA3FA16Q3IKTN9JBn5s4mDdfC6M/wr
	 IALyGakvzOIog==
Date: Mon, 21 Dec 2026 11:19:46 +0000
From: Will Deacon <will@kernel.org>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: catalin.marinas@arm.com, mark.rutland@arm.com, kees@kernel.org,
	shuah@kernel.org, maz@kernel.org, thomas.weissschuh@linutronix.de,
	ebiggers@kernel.org, tglx@kernel.org, kmal@cock.li,
	yeoreum.yun@arm.com, linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/2] arm64: Add support for Syscall User Dispatch
Message-ID: <aykLUq5PNfLitGn2@willie-the-truck>
References: <20261221070607.1793569-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221070607.1793569-1-ruanjinjie@huawei.com>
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 03:06:05PM +0800, Jinjie Ruan wrote:
> Syscall User Dispatch (SUD) redirects syscalls issued outside a
> userspace-specified address range to a signal handler.  Returning from a
> signal while SUD is active executes the sigreturn syscall from the signal
> trampoline, which must not be dispatched; with a locked selector this
> recurses infinitely into the handler.

... but why? This thing is basically a rootkit in a trenchcoat. Why do
we want it on arm64? The original motivation for x86 was, I believe,
related to running Windows games but we've already got enough craziness
kicking around for that (e.g. broken emulation of split lock atomics)
and so I don't think we should be adding more crap like this for a
use-case that I frankly couldn't care less about.

Will

