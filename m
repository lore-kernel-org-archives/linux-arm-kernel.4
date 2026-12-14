Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79172606A331
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 12:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jKv8AsQJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvApoaF3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ne6hdWN/TpcC9lw1GpXiuJ10NHnjXrR1KrgoKOHAq3A=; b=jKv8AsQJOlEG3j
	j8fva4toqvVEllY0hmsKPJ7Qn69BRv6OIXnsoErHAn8SjhF+cOXVwcWcpa8/UoNTkhOYGnNCf9h+8
	usNjKqevSSalc5ozxFSBl5j8DP0vL7EXsgVh/VskKsBaR+2/kHmq7+rJy3LRwiTy6PcExeXs19/L8
	W9A7AFHxRMCtX718XM0TqHQZlGSNblSeOUb7V5J5UkNBKlDj/a++BVFX0OJPM0IBGtIjOJtYg3D0x
	cN4E/kXftwou0GmwmNn7kFV8KKBNKwkmDvxLD11T9EpD5h8GtbwI+Jf8qhUuGU4S9ZBWAybb4ePR0
	Pnqh7nhx2mflOwgpd/NQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4xX-00000007SLi-2qzJ;
	Mon, 14 Dec 2026 12:15:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4xV-00000007SLa-3VV2
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 12:15:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3D162405B8;
	Mon, 14 Dec 2026 12:15:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 457431F01565;
	Mon, 14 Dec 2026 12:15:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797250513;
	bh=ne6hdWN/TpcC9lw1GpXiuJ10NHnjXrR1KrgoKOHAq3A=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=TvApoaF38n58ZY5rQtMhi3Sxhg1Bx04L3wYGRpDKMot1NDHJFVXulbk4NMkxX5pL8
	 7xKpBA+y27x63HNRMkLt92IyK9cS3XGQF8KY89MSqrOuDM1KDXhAG8BgNAtR79MWdU
	 y8B2LzoCPGyAj5Lh3yMvi/KSspty+r1c7z7w6oRppqS4/d1Rf/rDmBWHX0NXV7TXeg
	 UF4B4+DJyJaDjPZxaGRJgMDSgq5ERLyEv6mhcnzHG7JdGer+DKAaJ+88aXCcP8NxCZ
	 s4p7lYaRvBw2VM3blkV1BDJkD+jE+GtW0gvqWUwQpR0SZucM1GKBMltMq+/GS7u48X
	 yaT1h43LdHKvg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 7B4DA198003A;
	Mon, 14 Dec 2026 07:15:09 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 14 Dec 2026 07:15:09 -0500
X-ME-Sender: <xms:yt0fa3N_IYhTrKP8LJruNj9EhFvgSB8TcAGrMGUrTG2I65o4iNJXwg>
    <xme:yt0fa8xpVyJAQKY83J-LWEsVTyLzsCBcoU3Hv4DfK_oe2gyWHly977nXq1mW7K9Yw
    5FhP7nk4XWqw81hctyCD8gyQOEYvlRVcDUj_j-GumYfs9Tzln3spmdn>
X-ME-Proxy-Cause: dmFkZTGAipk/qQ7VxfdJuP2vckKcVetqbq5J0ukG3uDS1CniwsJGG+TOlQqLopFpzPIdXk
    NAaMrJb8KCSZxSyJ4iseUPd25aXz0unXSWOkuPOYbUsxrR6lcvvZ1O2JmD6w+VEZj7H1Zw
    /rSmCBvseAF/tel6c72ZgkOHEPIYKlLUo7uPlD6Hd1/jv7GWGwbTTTr160LKpyLgvdruhg
    vPM1XNbFoZu5pLBtrMR546SH8/1sn5dgoNTG187SYDGJ2iRB5+MRcOCnMB9cMELP8ad2XO
    YAalfuoKrmtaJRu+oOBXN8EnLsHo+j8iQhXuiwRb+edKdZV4gYGNwylMABlf4XFhc5GoTE
    rk0G4IX/f+6JalKf8MXmomO6CFA7imSHZ2mOY/Anai097JUy5HHFAR+1s45L5ybPyH2swT
    QDULadjzGepRp4rPECFPR4eUMRKZ5duz2CD83sD6GB92lG/mav6hwyuh8/uI/7jfdYPp+C
    T0suGOLph2tp4MBwRcBQypdA6BhiNjoXn2QqZOccEwAB8aup0HVLevCA+jledB0fFSCU8W
    y/6x6iM7E5Uxr6JfgLukmUeLNXKjlo9L17D1GA+e6y1EJ72MAseWwbod7+wB117U8Mf/Nf
    btwX4jDVyaxYeUYvjdzdd5q8vzGhTmzSXj0NzplNsTPjpHzW3aRHWmZJONaQ
X-ME-Proxy: <xmx:zd0fa92ClX1Bw2wGAkqgNkBU3tMP9dJ-4_RrJ8ny4g4o5Z0Qg-ox1g>
    <xmx:zd0fa8D87RnDRZWKsOoTZnZFehoGOpuOY2zpDc7xTe_mBYzpm7vB7A>
    <xmx:zd0fa1EnD3IzQxrmQzfXauD-IJRjdukJntsDKvNEQIBneXbN3Ovw9g>
    <xmx:zd0faxThVb_RhJCU0DOO9iZwfaRtHLd-Au8CtB9NnG55kpNKiK8iBw>
    <xmx:zd0fa8MfKChtel-G41tFmhIEJDX7y_0pfFWIw9HX-lHcrJlpF0N6XG_->
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 22B61F80096; Mon, 14 Dec 2026 07:15:06 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 13:14:45 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Josh Poimboeuf" <jpoimboe@kernel.org>, x86@kernel.org,
 "Jason A . Donenfeld" <Jason@zx2c4.com>, "Eric Biggers" <ebiggers@kernel.org>
Cc: linux-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 "Peter Zijlstra" <peterz@infradead.org>,
 "Joe Lawrence" <joe.lawrence@redhat.com>, "Song Liu" <song@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>,
 linux-arm-kernel@lists.infradead.org, "Mark Rutland" <mark.rutland@arm.com>,
 "Nathan Chancellor" <nathan@kernel.org>, "Nicolas Schier" <nsc@kernel.org>,
 "Herbert Xu" <herbert@gondor.apana.org.au>,
 "Miroslav Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>
Message-Id: <5e4da3da-62f8-40db-9995-a54c28217795@app.fastmail.com>
In-Reply-To: <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
Subject: Re: [PATCH v5 09/22] crypto: arm64: Move data to .rodata
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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

(cc the other libcrypto co-maintainers)

Full thread for this patch starts at
3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org

On Mon, 14 Dec 2026, at 08:28, Josh Poimboeuf wrote:
> Data embedded in .text pollutes i-cache and confuses objtool and other
> tools that try to disassemble it.  Move it to .rodata.
>

I agree with the patch in principle but this justification is bogus.

The data object in question is 64-byte aligned, so it never shares an
I-cache line with actual code.

As Peter also noted, the ELF psABI for AArch64 defines mapping symbols
that mark code and data regions in executable sections. Teaching
objtool to parse those seems like a more future proof approach here,
rather than tweaking the code to placate the tool (which is something
we should really stop doing imho).

However, I do agree that explicitly putting data in a code section
like this driver does is something that should be avoided, for the
mere reason that it does not *need* to be there (and who knows
which instructions those SHA constants disassemble to).

As Will points out, touching the perlasm we incorporate from
OpenSSL/Cryptogams is best avoided in general, but there is prior
art for tweaks such as this one, so I don't think that is a
showstopper here.

Given that this code is incorporated into the same module that
carries the generic fallback (since the SHA-2 instructions are
optional in the architecture), we might just as well replace
those references with sha256_K[]/sha512_K[] (assuming Eric is on
board with that) and move the #ifndef __KERNEL__ to the module's
own tables are omitted from the build.




