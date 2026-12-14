Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40AD606A696
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g7aPdqcZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcTZ3Z5N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ujOozid0XqkuXcsJz9SNXoaWGF/n8GYSYSfHfinyyF0=; b=g7aPdqcZBt4lL36r4T1gJARD9s
	VsmNikPA2ndQGJNULsMVqSRCRcR5w+81c01N505+L7ROXwLmRJU1lApa5KvSTPW9CZwkj0+QPDbmX
	jBqyD3dxnkqQddiuqngMkjoGVZyTR94cjcbjrM9BcWJFX54vLO1ZpFbRvRtouJA70fhRgyAw3+hho
	pKMWIfYsOiEO2DYavlEXdfyH+VcCvR3vY0/ZipbsO47GGaQFrBSnDdycaaazW1kZtblNia1uqBhTo
	KHH9+1DwwwMFk3O6lGLDmxYUL05hkTUTpo8xg4KaCd7/FkA4UmJr3rORtWIg48osNxF5AyYAwp1RM
	Cg2KYHxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Fc-00000007MkN-2Mlj;
	Mon, 14 Dec 2026 11:29:52 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Fb-00000007Mk2-3G8b
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:29:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DAA2E61D7C;
	Mon, 14 Dec 2026 11:29:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD7B01F00936;
	Mon, 14 Dec 2026 11:29:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247790;
	bh=ujOozid0XqkuXcsJz9SNXoaWGF/n8GYSYSfHfinyyF0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fcTZ3Z5NcD4NFS+HMZGNx0tzmJkt9GJc/JmoXmS3/5ZrRo6C5GCVrU0KsOGLslaPK
	 2uCn8KAzQSIsFbhAKlnlD2/okmndmNXhsm3v5m6AoTVdX7CXDJ8IhdB/artmZ2Zqv6
	 xTyl6AE4eFsYZG6v1cdGr9uKh1W0vNq3xE1WNJ41ACrGSshOUD8EN34dd0reULsNMD
	 zBue5s/xduS3dCBjuYyT13xee1NZtr3otX1GnoenrUfFeCICd6Wh/mIV1g1VkxllFR
	 JV1vOaR8aXGjglZ+B9Wh6s4QfHUzLTOQnwRiuFaK8QwdMrq3HZuU2O0zOuvpge0Lmi
	 1SJrOyl3s3B/w==
Date: Mon, 14 Dec 2026 11:29:44 +0000
From: Will Deacon <will@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, x86@kernel.org,
	linux-kernel@vger.kernel.org, live-patching@vger.kernel.org,
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	Mark Rutland <mark.rutland@arm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>,
	ardb@kernel.org
Subject: Re: [PATCH v5 09/22] crypto: arm64: Move data to .rodata
Message-ID: <ax_TKJ6gcZs9wmgI@willie-the-truck>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
 <ax_M3Ienu9ewumSO@willie-the-truck>
 <20261214112120.GQ2668804@noisy.programming.kicks-ass.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214112120.GQ2668804@noisy.programming.kicks-ass.net>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 12:21:20PM +0100, Peter Zijlstra wrote:
> On Mon, Dec 14, 2026 at 11:02:52AM +0000, Will Deacon wrote:
> > On Sun, Dec 13, 2026 at 11:28:01PM -0800, Josh Poimboeuf wrote:
> > > Data embedded in .text pollutes i-cache and confuses objtool and other
> > > tools that try to disassemble it.  Move it to .rodata.
> > 
> > Sounds like an objtool problem to me... Can it handle compiler-generated
> > literal pools? What about kcfi hashes?
> > 
> > Which tools apart from objtool get "confused"? What actually goes wrong?
> 
> So objtool does a linear disassemble of the entire section; it expects
> everything to be a valid instruction.
> 
> How do things like objdump and friends know what is an instruction and
> what is data on arm64? Are they 'guided' by the symbol table, or is
> there extra magic?
> 
> Gemini seems to suggest AArgh64 ELF has "$x" and "$d"
> STB_LOCAL,STT_NOTYPE symbols denoting start of eXecutable and Data
> regions. So we'd need to honour those symbols while iterating the
> section I suppose and toggle between X/D state.

Yeah, I think they're called "mapping symbols" if it helps to find out
more info [1]!

Will

[1] https://sourceware.org/binutils/docs-2.32/as/AArch64-Mapping-Symbols.html

