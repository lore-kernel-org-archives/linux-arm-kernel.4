Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7422A606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F1+YHJbr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OipoAx7q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Pp8UQ4xDWfJHH8EoIOpcldHmLFL7Q6NWvZKjcnikdh8=; b=F1+YHJbrd43KtDcA5MrOQeXdbi
	HhgoImbUpGscXp3b5sYwhp7ETQ0nCGtnYR+W9iCv1v/RLNZATgnYfWwL5leiQy531EcfH6HtU+AVk
	R1iFh8IhVezJ/Gt3V51SMqM8mmV6tl0480uIt4tjSjEbMSfONjyI66lm1yLJSNsNHYjDmOkenvk2I
	fe9zTLwQWC0E6Fifj3FNHE3WL25POWGyIEQfKYSHOIMT2SKUsCzT/PxT9FMLnsVYMjAkop9FVT/t1
	B7ZQkW1JbPtlwMDRjWkWftW33D9b/TDkjkjlsMMLk2cf2EByUlKgPKa2MchOmBWEwMocemldC0zGT
	lWN9XxhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCzl-00000008uRu-0yB1;
	Mon, 14 Dec 2026 20:50:05 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCzj-00000008uRg-41dc
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:50:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2CE3260F34;
	Mon, 14 Dec 2026 20:50:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05E5F1F00936;
	Mon, 14 Dec 2026 20:50:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281402;
	bh=Pp8UQ4xDWfJHH8EoIOpcldHmLFL7Q6NWvZKjcnikdh8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OipoAx7qcEfqjqYo+jLV/OScK+f++J8OELvYM2fVrOccmxiyCCDyDj3Fxy1OVw9es
	 o1U9cTRD3PxJsD3o0eVqI1pBMhrojdrCkz0cVu9gQ2R2EhqQFidk4ZNGHzMIXkt8VT
	 zHxONbWGBPcxFcsV02fwj/hlcYxKDn7abK/LZNbWfLc/GFTjfcSrBga05kvm6k5DsU
	 kKjKNeL0gE45I3OnS1lZtP575U0ArCtwUZe6CBybJTALzakaphCBSD7GeSA3G/3ohN
	 7rEa4OojhjIxM1sYfsntNTiNBGw+Mj2LYb80nvYgVEsk5wwx68OMK03xY+0zyf3Wz/
	 UDTHE1kXWmOLw==
Date: Mon, 14 Dec 2026 12:50:00 -0800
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
Message-ID: <ayBGqsQXvSn9X1B_@jpoimboe>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
 <5e4da3da-62f8-40db-9995-a54c28217795@app.fastmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 01:14:45PM +0100, Ard Biesheuvel wrote:
> (cc the other libcrypto co-maintainers)
> 
> Full thread for this patch starts at
> 3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org
> 
> On Mon, 14 Dec 2026, at 08:28, Josh Poimboeuf wrote:
> > Data embedded in .text pollutes i-cache and confuses objtool and other
> > tools that try to disassemble it.  Move it to .rodata.
> >
> 
> I agree with the patch in principle but this justification is bogus.
> 
> The data object in question is 64-byte aligned, so it never shares an
> I-cache line with actual code.
> 
> As Peter also noted, the ELF psABI for AArch64 defines mapping symbols
> that mark code and data regions in executable sections. Teaching
> objtool to parse those seems like a more future proof approach here,

In fact, patch 15 already does that (so technically this one isn't
needed I believe)

> rather than tweaking the code to placate the tool (which is something
> we should really stop doing imho).

This was not "placating the tool", this was intended to improve the code
(bogus as the justification may have been).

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

This code expects the data to be NULL-terminated, so unless we tweak the
perlasm algorithms, we'd need to change sha256_K[] and sha512_K[] to be
NULL-terminated (which should be fine AFAICT).

-- 
Josh

