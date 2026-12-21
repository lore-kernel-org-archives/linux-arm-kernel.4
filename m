Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26011606CB4A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 18:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pCxFwThc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFoVCAwe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VL62tjtkbK0AtgbnGg5TrdLT3BYG/jAQYWLq6NnqUbM=; b=pCxFwThcNuZZjQDKMm6au0Aa7L
	Sk9aJxAcCgDysrUVOeIVz6+d7GGbVYgjOubQJTlSgffPGUFT+rfTLVmSCcWmVmq8gfhDCBrssAoru
	elMrPVI4G3Db3oJeapGeHuGT5c/3YDCI8FbXTA0t+Q/l/Qga/MlztBky8ZNTMUhBaC84eRYOybWRg
	2SF9jivEa8yH6X/6BBRJzOCFSshryoahNPo/4k6Z8xyzfEpaiJXD/Mj8IEntdY3Gk5WUAEewn0Fsz
	Aol+43dbU3+78byv9AiEbvzNA7MqBGnrKbWroeTWs/Z5V1laqmQNtJdU0tQM36xi2W3iHdrG8LCOw
	UUpUjqaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfi91-00000008ypG-3ixa;
	Mon, 21 Dec 2026 18:29:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfi8z-00000008yox-3kCN
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 18:29:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 438BB40E83;
	Mon, 21 Dec 2026 18:29:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93B431F000D9;
	Mon, 21 Dec 2026 18:29:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877797;
	bh=VL62tjtkbK0AtgbnGg5TrdLT3BYG/jAQYWLq6NnqUbM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XFoVCAwe8zXiK9vT26X1dprpoT7RMvjHwpSKkOfpMOFff4XRHVRu7GKd7dN83jE04
	 /Vi4qG0kmHKLjhK9OboZiJhlVgvTi074L5f14F+5epc1FOUTdLTINnj+uo73GFmWW2
	 yhvtBLteaaTJOZei2Mpmn4qkXaHxvCaSrW7BjYDyRjh97mqkYU2Sr0YyntC3Sjftb9
	 lovpCbmn5mUwioxB5X7to1OWVVOATA5etxQvB2SRIItzdT6cN0CWA6VOfOOfHKDPG/
	 veX3z9ShPg3+jiYGRiZBLfxyFxTnjQBGG8x3KcVt/7m7vLtpj7+U5aDV6Grs5QlGP4
	 gjuuLEYcKFf+g==
Date: Mon, 21 Dec 2026 11:29:49 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Kees Cook <kees@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nicolas Schier <nsc@kernel.org>, Marco Elver <elver@google.com>,
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev,
	linux-hardening@vger.kernel.org,
	Mark Rutland <mark.rutland@arm.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com, linux-kbuild@vger.kernel.org
Subject: Re: [PATCH v2] ubsan: Allow individual sanitizers to trap
Message-ID: <20261221182949.GA2836682@ax162>
References: <20261219013417.3965790-1-kees@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219013417.3965790-1-kees@kernel.org>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 08:56:34PM -0800, Kees Cook wrote:
> Enabling sanitizers for a given workload tends to be a progressive
> effort across each kind of misbehavior, and have different coverage
> properties. In particular, I'd like to have bounds checks trap without
> losing the warnings about shifts, but the only choices are to trap on
> shifts too, or not to enforce neither.

Thanks, this is a much more succinct summary of the problem.

> Add UBSAN_BOUNDS_TRAP, UBSAN_SHIFT_TRAP, UBSAN_DIV_ZERO_TRAP,
> UBSAN_BOOL_TRAP, and UBSAN_ENUM_TRAP, which each make one sanitizer trap
> while the others keep warning:
> 
> 	# CONFIG_UBSAN_TRAP is not set
> 	CONFIG_UBSAN_BOUNDS=y
> 	CONFIG_UBSAN_BOUNDS_TRAP=y
> 	CONFIG_UBSAN_SHIFT=y
> 
> UBSAN_TRAP=y still means that everything traps, and hides the new
> options, as WERROR hides DRM_WERROR. Like UBSAN_TRAP, they are
> unavailable with COMPILE_TEST, so allmodconfig is built as before. They
> need -fsanitize-trap=, which means Clang, or GCC 13 or later.
> 
> The other sanitizers get no such option: UBSAN_UNREACHABLE already
> panics, UBSAN_ALIGNMENT is deliberately kept from trapping, and
> UBSAN_INTEGER_WRAP is still marked BROKEN.
> 
> Have the new options and UBSAN_TRAP select a hidden UBSAN_ANY_TRAP,

This is definitely bike shedding but the ANY in the hidden symbol name
reads a little weird to me. Maybe UBSAN_CAN_TRAP or UBSAN_MAY_TRAP would
be a little clearer on first glance?

> which enables the decoding of Clang's traps on x86 and arm64. Enable the
> trap-only UBSAN_LOCAL_BOUNDS with UBSAN_BOUNDS_TRAP too, teach LKDTM
> about that option, and keep debug.config from trapping.
> 
> Tested in QEMU on x86_64 and arm64, with Clang 23 and GCC 16, using
> lib/test_ubsan.c, LKDTM's ARRAY_BOUNDS, FAM_BOUNDS, and PTR_BOUNDS, and
> a module that trips one sanitizer at a time. Each option makes only its
> own sanitizer trap. (Only Clang emitted an enum check, and
> UBSAN_DIV_ZERO needs GCC.) With UBSAN_TRAP=y, vmlinux is unchanged apart
> from LKDTM.
> 
> Written with an LLM's help.
> 
> Suggested-by: Nathan Chancellor <nathan@kernel.org>
> Link: https://lore.kernel.org/all/20261219000602.GB1622007@ax162/
> Signed-off-by: Kees Cook <kees@kernel.org>

Thanks, this feels much more idiomatic to me. From a high level
and Kbuild perspective:

Reviewed-by: Nathan Chancellor <nathan@kernel.org>

I assume with timing that this will be 7.6 material?

-- 
heers,
Nathan

