Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B39606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hwHRZNlO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KbC54uZ6hHphbcTrmC+6ZVtTb2vP4+rUGdAt3ID38hY=; b=hwHRZNlOb1JF8dxiKimGciazqQ
	rkzQnbhrw/BWrVm4Fg67ocqrf7EgJ3fEzHep6gnZkm5NLXW4St2Vbh7s/baNPSUemAW88ZtMkXwrm
	ToldsLOckGmxieOB5uhGACuxFU12gCeSBTUui153v5ksKuSVK3f2hSaagaTdhQEWgNrBhfUQioWz2
	PqBDYH9Hc7E+96rB5PuAIBgSl0Xkvx04ylPrcGmVbhOFiBx4dIwud88EvrttqnSrMas+KZUb7a5e2
	s8+JO0epesabayoOfmAn6xSIGQhskLUO7ZbYT6bczazjJt9K68jueqdJgBCrPfkk6XWmulBDuo/Ds
	Hb0/A1DA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6P8-00000005gvv-2ghc;
	Mon, 30 Nov 2026 18:47:10 +0000
Received: from mail.alien8.de ([65.109.113.108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6Oj-00000005gsu-33UM
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 18:46:48 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 5BE0540E0218;
	Mon, 30 Nov 2026 18:46:40 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id hqR9oXMhtdmq; Mon, 30 Nov 2026 18:46:35 +0000 (UTC)
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 8C94540E0140;
	Mon, 30 Nov 2026 18:46:23 +0000 (UTC)
Date: Mon, 30 Nov 2026 10:46:20 -0800
From: Borislav Petkov <bp@alien8.de>
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Stefan Schaeckeler <sschaeck@cisco.com>,
	Tony Luck <tony.luck@intel.com>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>, linux-edac@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] EDAC/aspeed: do not fail probe when ECC is disabled
Message-ID: <20261130184620.GDaw3EfMZIOSEcOjq_@fat_crate.local>
References: <20261118151907.3949719-1-ericyunlinchiang@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261118151907.3949719-1-ericyunlinchiang@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_104645_923659_0C44F1BA 
X-CRM114-Status: GOOD (  28.01  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ryan?

On Wed, Nov 18, 2026 at 11:19:07PM +0800, Eric Yun Lin Chiang wrote:
> The AST2600 memory-controller EDAC node is enabled by default in
> aspeed-g6.dtsi (it has no status property), so aspeed_edac binds on
> every AST2600 board. aspeed_probe() reads the memory-controller
> configuration and, when DRAM ECC was not turned on by firmware,
> prints an error and returns -EPERM:
> 
>   aspeed-edac 1e6e0000.sdram: ECC mode is not configured in u-boot
>   aspeed-edac 1e6e0000.sdram: probe with driver aspeed-edac failed with error -1
> 
> Running without DRAM ECC is a normal platform choice, not a failure.
> -EPERM is both the wrong errno (this is not a permission problem) and
> one the driver core reports as a probe error, so every non-ECC AST2600
> board logs a spurious "failed with error -1" at boot.
> 
> Return -ENODEV instead, which the driver core treats as "no device to
> bind" and does not log as an error, and lower the message to dev_info so
> the reason EDAC did not register is still visible once without looking
> like a fault. The AST2500 node is disabled by default, so only boards
> that explicitly enable it are affected there. No other error path is
> changed.
> 
> This change was prepared with the help of an AI coding assistant, which
> analysed the probe path and drafted this changelog; the author has
> reviewed it and stands behind the change.
> 
> Fixes: 9b7e6242ee4e ("EDAC, aspeed: Add an Aspeed AST2500 EDAC driver")
> Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
> ---
> Tested: the pre-fix "failed with error -1" was reproduced on an AST2600
> (Facebook Bletchley) BMC by triggering the aspeed-edac probe over sysfs;
> the fixed driver builds (W=1, no new warnings) and passes checkpatch,
> and the resulting behaviour -- aspeed_probe() now returns -ENODEV, which
> the driver core does not log as an error -- was confirmed by disassembly
> of the built object. NOT boot-tested on hardware (the kernel was not
> booted).
> 
>  drivers/edac/aspeed_edac.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
> index 6e069b255..e6f8cf78a 100644
> --- a/drivers/edac/aspeed_edac.c
> +++ b/drivers/edac/aspeed_edac.c
> @@ -295,8 +295,8 @@ static int aspeed_probe(struct platform_device *pdev)
>  	/* bail out if ECC mode is not configured */
>  	regmap_read(aspeed_regmap, ASPEED_MCR_CONF, &reg04);
>  	if (!(reg04 & ASPEED_MCR_CONF_ECC)) {
> -		dev_err(&pdev->dev, "ECC mode is not configured in u-boot\n");
> -		return -EPERM;
> +		dev_info(&pdev->dev, "ECC mode is not configured in u-boot\n");
> +		return -ENODEV;
>  	}
>  
>  	edac_op_state = EDAC_OPSTATE_INT;
> -- 
> 2.53.0
> 
> 

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

