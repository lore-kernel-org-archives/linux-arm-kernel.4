Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB8460A5BE5
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 20:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=phVq+Ivh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kg7lfPio
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=erRHes+66jjt9/D6pJkRaQo6JcJ67yt9uS6AJv/2y/k=; b=phVq+Ivho45QWPMIYvJAwqHYoZ
	vbLsVeG99X9ETYIsgo8EZ8cj42LHIKznHAHgUjZRyeTbZ+Mg484CGXkIckgi1vzxyDkRS74MzC43k
	AAik/ohKs6O5FKELXPBAZnm2oYnTMnsQXQO07dyhvzvyNEbBS8QTiCxZJpfrHgdQzf1vX9JXYbbe2
	c9e87OIKh6YQggT6f3ypw4W3oeFL3+tRY52nw4C2PcAkHzIFU0xs/DERUgNZY7eMwLFYRb1FHOrJm
	Q/ukG4EzdN4eV73WyLe8iDJpIDtJT+LY18IW6Qmbe1Q+dYyYx9W4XYpQiE8BqoLZa6jlc/8hoYqIS
	DwcZeIAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvUo-0000000F4Zq-0VFC;
	Wed, 16 Dec 2026 20:21:06 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvUn-0000000F4ZY-0L0f
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 20:21:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 88DE743FD7;
	Wed, 16 Dec 2026 20:21:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78E131F01809;
	Wed, 16 Dec 2026 20:20:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452464;
	bh=erRHes+66jjt9/D6pJkRaQo6JcJ67yt9uS6AJv/2y/k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kg7lfPioN7J6tcUeDpk5akgPhSvOxRYfHEGIehQBkdX5RLMQmOFjQmAIyxDqT8mm1
	 nt581t4WhUoidpF276gX12GwytVRl6YFqSjKMl8tYJY+fFR2AQL1KsC+S/Vb3G0su5
	 mEQYbawFBSZOPqlbEDVChNZzBSP4NvWRDAlIluVGPfMdosAFUiHD5TZLZZYqqJJGCb
	 1Mu/Nvri/PzewNhnCEXNoT890LlOFny/eMu9HVGyLISnBc3Lzs3UunA22Rz+MeMT84
	 YvIzWPm5vwGAbwEZDNathGGoozPuD8mTOT1v635tUHgtT1NX7X/mOC5hNJZjPEd0Pk
	 J+hnL82P6PiIA==
Date: Wed, 16 Dec 2026 12:20:51 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, x86@kernel.org,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	linux-kernel@vger.kernel.org, live-patching@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org,
	Mark Rutland <mark.rutland@arm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>
Subject: Re: [PATCH v5 09/22] crypto: arm64: Move data to .rodata
Message-ID: <20261216202051.GG2008@quark>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
 <5e4da3da-62f8-40db-9995-a54c28217795@app.fastmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5e4da3da-62f8-40db-9995-a54c28217795@app.fastmail.com>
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 01:14:45PM +0100, Ard Biesheuvel wrote:
> I agree with the patch in principle but this justification is bogus.
> 
> The data object in question is 64-byte aligned, so it never shares an
> I-cache line with actual code.
> 
> As Peter also noted, the ELF psABI for AArch64 defines mapping symbols
> that mark code and data regions in executable sections. Teaching
> objtool to parse those seems like a more future proof approach here,
> rather than tweaking the code to placate the tool (which is something
> we should really stop doing imho).
> 
> However, I do agree that explicitly putting data in a code section
> like this driver does is something that should be avoided, for the
> mere reason that it does not *need* to be there (and who knows
> which instructions those SHA constants disassemble to).
> 
> As Will points out, touching the perlasm we incorporate from
> OpenSSL/Cryptogams is best avoided in general, but there is prior
> art for tweaks such as this one, so I don't think that is a
> showstopper here.
> 
> Given that this code is incorporated into the same module that
> carries the generic fallback (since the SHA-2 instructions are
> optional in the architecture), we might just as well replace
> those references with sha256_K[]/sha512_K[] (assuming Eric is on
> board with that) and move the #ifndef __KERNEL__ to the module's
> own tables are omitted from the build.

Yes, using the already-existing rodata copies of the same table in the C
code (sha256_K and sha512_K) would be ideal.  When I looked into it a
while ago there were some issues with assembly code requiring alignment
or padding that the C code didn't, but that could be added
unconditionally.  The tables would have to be made global symbols rather
than static.  I vaguely remember there being another problem too.
Regardless, it should be possible.

- Eric

