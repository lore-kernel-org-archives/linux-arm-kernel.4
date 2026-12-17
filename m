Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF6B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GhX4hCNv;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=kaw31Ra9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1c1w4iumo6trGJhTTn7wLYoc3tkiMzQFL1MaOiCwApc=; b=GhX4hCNviVgPxf/GAafxpfQXwV
	kxJMN5XGHPr72bKlpT/831hWHjIL82gcY+dVMkw8Z8U033FEaX2cspBt0vuJ+rQAmyh2bdK8QMTgz
	wlGu5ll0fFDm0oD9VoB/uv/pwLWV2tH9QbRKUwVrg1LyViRKcyj5Gy8Hfaqimy/zIx/383tTNZdeG
	nRoiBM1j9240B2uEBhioT/mkXWGsIkN2BECu7ctudRw/RNXiPozymO1gD+1Yx2mg/KNLo5etSyxzw
	A87/mfq2pZRL1FPBAf2Cl66NWdb6tIEQe3bOWfq8qzpC4db3Ts7qBi3HJT/NsnEavz0aJIAaoAsoz
	D077phug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAPD-0000000GhD2-31Tn;
	Thu, 17 Dec 2026 12:16:19 +0000
Received: from abb.hmeau.com ([180.181.231.80])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAPA-0000000GhCf-40Av
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:16:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=1c1w4iumo6trGJhTTn7wLYoc3tkiMzQFL1MaOiCwApc=; 
	b=kaw31Ra9nMGsdqLI8hyF5hHG5x/kAG4THi7dGIYUdUoBIQnbej0D38jlkPxbymRx8MIRO1cKDR3
	eql9lXbTbt8RhVgEDIBtlgSPRJef/9GsF3QnjVnPLB1Riag+1pfA0ApcdMbHzx35OiH970W/Am859
	CKkyInt2Oj4scNPX79DHLlgCDdm2TaaBUQ30Efn36UkMcy5IWCh/3i+aDNDcD636zn06YQqIZcamk
	UXDLv/637VCO0GjZ8Md6iC7Cn69R64P81n+sWTh9nd61wKVXj4A+NsnDsfhqLBFDRGYXCumLICRrX
	UngMEvWujBlHkQBTWUv+7yP1P9I+UAd0n2/g==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeAP0-0000000AK6k-0JMU;
	Thu, 17 Dec 2026 20:16:07 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:16:06 +0800
Date: Thu, 17 Dec 2026 20:16:06 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: mxs-dcp - initialize queues before requesting
 IRQs
Message-ID: <ayPShgRqw7kc72RW@gondor.apana.org.au>
References: <20261211085759.495219-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211085759.495219-1-yuanfuxie@stu.pku.edu.cn>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_041617_000590_5572440A 
X-CRM114-Status: GOOD (  17.95  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 04:57:58PM +0800, Yuanfu Xie wrote:
> mxs_dcp_probe() calls devm_request_irq() for both interrupt lines before
> the per-channel spinlocks and completions are initialized. The lines are
> started by request_irq() and mxs_dcp_irq() completes
> sdcp->completion[chan] whenever the matching MXS_DCP_STAT bit is set, so
> an interrupt pending at probe time runs complete() on a zero-initialized
> completion and dereferences a bogus wait list in hardirq context.
> 
> The pending status can be left by the bootloader, by kexec, or by a
> previous user of the block: the driver resets the block and clears
> MXS_DCP_STAT only after it has requested the interrupts.
> 
> Initialize the per-channel state before the interrupts are published.
> 
> Fixes: 15b59e7c3733f90ff1f7dd66ad77ae1c90bcdff5 ("crypto: mxs - Add Freescale MXS DCP driver")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/crypto/mxs-dcp.c | 11 +++++------
>  1 file changed, 5 insertions(+), 6 deletions(-)
> 
> Tested on v7.3 (KASAN + LOCKDEP) in QEMU. The unmodified driver was built
> out-of-tree (its Kconfig symbol depends on ARCH_MXS/ARCH_MXC), bound to a
> virtual platform device with two IRQs, and one interrupt was injected in
> the window after the first devm_request_irq(). Before the patch the guest
> reports "BUG: KASAN: out-of-bounds in complete+0x5f/0xe0" with
> mxs_dcp_irq() on the stack (3/3 runs); after the patch the same run
> produces no splat and the probe completes. Builds with W=1 and default
> options are warning-free.

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt

