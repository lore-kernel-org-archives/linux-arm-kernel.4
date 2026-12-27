Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB582606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 19:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wq7+IqHb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HR9sQR7D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LMxDXN6TG8GaNuKHt5vzErdhIXEpFtzLE3uZxAz8pK0=; b=wq7+IqHbuxhWQ9wGTD0nPOCh+3
	A5rvPNE0XJPT3Ok+g1qvoA9yvAosVcxn5/vK3zzXpQbBVLoZJlg2+0XTkRWVZcZLz6POpAorfnXAi
	mMg26m6GG4y7ObguRV5pZ6pIiuVXjr7Ne2yFbd5TVRgAX6JFku+oQQicXfnR0asnv7r4z38jqSJdA
	uEL+e3XzeOktsQ/0uueWAExifXGCIYYzTC4zHNStMiZu4tv5gdrkUTlcB6+96aeZBgQuSwt04GJVt
	+NQS2TMN8Hn995/PYbz5VkFz1TiRcCNHnnTS7fXDacGeQmVxHBRE60AaMpg+Ta+Vovw28hpMZ2u6b
	c6f9ag4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtx9-00000001FLC-3PeM;
	Sun, 27 Dec 2026 19:30:47 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtx8-00000001FL6-1GSU
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 19:30:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BBB7840141;
	Sun, 27 Dec 2026 19:30:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E43E1F000D9;
	Sun, 27 Dec 2026 19:30:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798399844;
	bh=LMxDXN6TG8GaNuKHt5vzErdhIXEpFtzLE3uZxAz8pK0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HR9sQR7D4B4021L+xw4zIxF1waRJI3fegrWbxoXiGDfD2vT8m3irOa8BExlfLJebh
	 LMkf2M/x4ubapljFMkxid8Cr62mVA5VLuR/VqOEbzA9R2OmMB4bcqg7OVIqvJ8axOP
	 H1r7ExlAAdyr9QTs+MaV9XXGU/KYLEzVH/QfHmBB1wjE2qKS4kP+6NiLO9X42vuJSd
	 0Ja5KHzsWaUlb2P9nTUp6YF9RlKqiTelceHhbSqMszEodPkhhpmAcvfBTmV/KnMhkS
	 rBVwxc90dGLmqTgbbrqudwHBOjk20bnOXFXKauxVBdS5jzN4w1w46gj50L+kyQN6hD
	 Kui53Tj/E9Xlg==
Date: Sun, 27 Dec 2026 12:30:39 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Linus Walleij <linusw@kernel.org>,
	Imre Kaloz <kaloz@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ARM: allow big-endian kernels to be linked with LLD
Message-ID: <20261227193039.GA885922@ax162>
References: <20261226182336.25194-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261226182336.25194-1-pepe.schlehofer@gmail.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Josef,

On Sat, Dec 26, 2026 at 07:23:36PM +0100, Josef Schlehofer wrote:
> Commit 28187dc8ebd9 ("ARM: 9025/1: Kconfig: CPU_BIG_ENDIAN depends on
> !LD_IS_LLD") disabled big-endian kernels with LLD, because LLD could not
> link them at that time. ixp4xx_defconfig asks for a big-endian kernel,
> but a build with LLVM=1 silently turns it into a little-endian one.
> 
> LLD supports big-endian Arm since version 17 [1], and commit
> ce3267a39a92 ("kbuild: Bump minimum version of LLVM for building the
> kernel to 17.0.1") made that version the oldest supported one. Remove
> the dependency.
> 
> ixp4xx_defconfig was only built, with LLVM 17.0.1 and 23.1.8. The boot
> test was done in QEMU with a big-endian kernel for the Versatile PB,
> which needed local changes.
> 
> Link: https://releases.llvm.org/17.0.1/tools/lld/docs/ReleaseNotes.html [1]
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> ---
> I have no IXP4xx board and QEMU does not emulate one. Mainline does not
> allow a big-endian Versatile PB either, so I changed its Kconfig and the
> register accessors in asm/io.h for the test. That kernel boots the
> OpenWrt root filesystem for IXP4xx in QEMU 10.0, and KUnit gives the same
> results with LLVM 17.0.1, with LLVM 23.1.8 and with GCC and GNU ld.
> 
> BE8 stays behind BROKEN. When I allow it, an ARMv7 kernel linked with LLD
> 23.1.8 boots in QEMU too, with the same KUnit results as from GCC and
> GNU ld.
> 
> A test on a real board would be welcome.
> 
>  arch/arm/mm/Kconfig | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/arch/arm/mm/Kconfig b/arch/arm/mm/Kconfig
> index ae4ae680e..856c16d4c 100644
> --- a/arch/arm/mm/Kconfig
> +++ b/arch/arm/mm/Kconfig
> @@ -773,7 +773,6 @@ config CPU_LITTLE_ENDIAN
>  config CPU_BIG_ENDIAN
>  	bool "Build big-endian kernel (DEPRECATED)"
>  	depends on ARCH_MULTI_V5 || BROKEN

I don't think there is a point in taking this patch now that this symbol
is deprecated and made not selectable with the dependency on BROKEN
added by commit fe91e4e9da70 ("ARM: mark CPU_ENDIAN_BE8 as deprecated")
in 7.3.

> -	depends on !LD_IS_LLD
>  	help
>  	  Say Y if you plan on running a kernel in big-endian mode.
>  	  This works on many machines using ARMv6 or newer processors
> 
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
> -- 
> 2.54.0 (Apple Git-157)
> 
> 

-- 
Cheers,
Nathan

