Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917BD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 21:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nRRQLN4n;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Na820MG3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lVrG54RfKE+X+h+C0RicWBDAlwYL5hPW9FOPC3sIXYQ=; b=nRRQLN4n8hhdcQPqacmjfNby0C
	P3Z5A1zhFBdcH+rMVYA5A8ngWA4xQdHsXOXAAmC8iCs77fLljMazLl01Agk02f9Hc2f6Jqjzu3F9q
	05ajOTXNoTuZQsgZ4OS1O6OK0iyqwg1ClmQnyHsEmmSFR4lveXv+niuUJEKdehmOanpySeUd/FWEO
	tygBP5ws3REsMOxT6GawACJOulMUrfmq5F1ZMMeYf2NesCLf5Y3hJrSx4Wc/q1dWLm0bHvq8WCT7o
	KNx1yDk+sxo6OSQntWvkqM8YsHHS10cokMAWZlnYi/8R4Wp2v8GEaZWtCqI/GXuzIzAzWywAj86d4
	NlJNPEqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDtm-00000008zy8-07I3;
	Mon, 14 Dec 2026 21:47:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDtk-00000008zxq-0Q02
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 21:47:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 46843611AC;
	Mon, 14 Dec 2026 21:47:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19B6A1F00936;
	Mon, 14 Dec 2026 21:47:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284875;
	bh=lVrG54RfKE+X+h+C0RicWBDAlwYL5hPW9FOPC3sIXYQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Na820MG3xrjAnQ92DA43eEEbLuELJOqyLNWVeEoDVAkOn3UWKZxr2uiUbZQBntbeJ
	 2/P0Jqns9aAF7awO9fWZMJck1G2153a184hpkgsLVwS3HkYydN5kk8x0volvtsGuHN
	 yWczJmsyGTD8g0g4kt9Jp8HuaFcxoq4QAGqhdm++8UT53XeeR0vgi3YvPlWDlkXsBI
	 4e9ZX2IDkWzJMfvI0OzopChswi5wnIOsPNA/JxukrQDCLg6imzFiaJKlKNMn2nvDVJ
	 56XzxXkC7ZrzcYfUx0JNZ6KvAogDeM19R1Qesu6ewCXF1pjK65VceBFfWHou7GCswR
	 ewUisCDJDgzLg==
Date: Mon, 14 Dec 2026 13:47:52 -0800
From: Josh Poimboeuf <jpoimboe@kernel.org>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: x86@kernel.org, "Jason A . Donenfeld" <Jason@zx2c4.com>, 
	Eric Biggers <ebiggers@kernel.org>, linux-kernel@vger.kernel.org, live-patching@vger.kernel.org, 
	Peter Zijlstra <peterz@infradead.org>, Joe Lawrence <joe.lawrence@redhat.com>, 
	Song Liu <song@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	Mark Rutland <mark.rutland@arm.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>
Subject: Re: [PATCH v5 09/22] crypto: arm64: Move data to .rodata
Message-ID: <ayBjHKUNVUlqKaEn@jpoimboe>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
 <5e4da3da-62f8-40db-9995-a54c28217795@app.fastmail.com>
 <ayBGqsQXvSn9X1B_@jpoimboe>
 <d2b3a383-4a9e-4258-be9a-19e8fb3443f4@app.fastmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <d2b3a383-4a9e-4258-be9a-19e8fb3443f4@app.fastmail.com>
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

On Mon, Dec 14, 2026 at 10:05:43PM +0100, Ard Biesheuvel wrote:
> 
> 
> On Mon, 14 Dec 2026, at 21:50, Josh Poimboeuf wrote:
> > On Mon, Dec 14, 2026 at 01:14:45PM +0100, Ard Biesheuvel wrote:
> >> (cc the other libcrypto co-maintainers)
> >> 
> >> Full thread for this patch starts at
> >> 3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org
> >> 
> >> On Mon, 14 Dec 2026, at 08:28, Josh Poimboeuf wrote:
> >> > Data embedded in .text pollutes i-cache and confuses objtool and other
> >> > tools that try to disassemble it.  Move it to .rodata.
> >> >
> >> 
> >> I agree with the patch in principle but this justification is bogus.
> >> 
> >> The data object in question is 64-byte aligned, so it never shares an
> >> I-cache line with actual code.
> >> 
> >> As Peter also noted, the ELF psABI for AArch64 defines mapping symbols
> >> that mark code and data regions in executable sections. Teaching
> >> objtool to parse those seems like a more future proof approach here,
> >
> > In fact, patch 15 already does that (so technically this one isn't
> > needed I believe)
> >
> 
> We'd still need to update this code to actually emit the mapping
> symbols, no?

The assemblers seem to insert them automatically:

   Num:    Value          Size Type    Bind   Vis      Ndx Name
     1: 0000000000000000     0 NOTYPE  LOCAL  DEFAULT    2 $x
     2: 0000000000000e40     0 NOTYPE  LOCAL  DEFAULT    2 $d
     3: 0000000000000f90     0 NOTYPE  LOCAL  DEFAULT    2 $x
     4: 0000000000000000  3620 FUNC    GLOBAL DEFAULT    2 sha256_block_data_order
     5: 0000000000000f90  3328 FUNC    GLOBAL DEFAULT    2 sha256_block_neon
     ...

> >> rather than tweaking the code to placate the tool (which is something
> >> we should really stop doing imho).
> >
> > This was not "placating the tool", this was intended to improve the code
> > (bogus as the justification may have been).
> >
> 
> Fair enough.
> 
> >> However, I do agree that explicitly putting data in a code section
> >> like this driver does is something that should be avoided, for the
> >> mere reason that it does not *need* to be there (and who knows
> >> which instructions those SHA constants disassemble to).
> >> 
> >> As Will points out, touching the perlasm we incorporate from
> >> OpenSSL/Cryptogams is best avoided in general, but there is prior
> >> art for tweaks such as this one, so I don't think that is a
> >> showstopper here.
> >> 
> >> Given that this code is incorporated into the same module that
> >> carries the generic fallback (since the SHA-2 instructions are
> >> optional in the architecture), we might just as well replace
> >> those references with sha256_K[]/sha512_K[] (assuming Eric is on
> >> board with that) and move the #ifndef __KERNEL__ to the module's
> >> own tables are omitted from the build.
> >
> > This code expects the data to be NULL-terminated, so unless we tweak the
> > perlasm algorithms, we'd need to change sha256_K[] and sha512_K[] to be
> > NULL-terminated (which should be fine AFAICT).
> >
> 
> I'd completely missed that, tbh.

Assuming this patch turns out not to be needed, I'll just drop it from
the series altogether, though I can post it separately if you think it's
worthwhile.

-- 
Josh

