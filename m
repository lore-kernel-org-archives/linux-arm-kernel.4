Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51549606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 14:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0cZUmoEK;
	dkim=pass (2048-bit key) header.d=psihoexpert.ro header.i=@psihoexpert.ro header.a=rsa-sha256 header.s=dynu header.b=G5G3DYD1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hJRnFpgL1GoTd62v094UMXc6FiJTCzZUJOBFOm/OJyM=; b=0cZUmoEK7SnHHFv/TPtbW3jw7d
	vNgMPCZbX5/+7zbzBNUuYAXqZG/eYgamquZrLN6ubwd++xZTmHH5I7eW0yXNdZ4me3xFTHw7MK2R5
	7rzw8cWiKtZ7vZzjEOEonRDPz6sgVUsqY7wyrN7CxaU3wVjAzuvGRWsS3Gp081qfWG42Jnh4pRjgM
	QCxhaTqorVCEQAdmwQwH6eg67fmB/5KTATQ7g7kEjT/EdXyhmnlASOiR/R1/adHpOCb9KONI5ZIG6
	BBEsKN7dkpm7vgGPZJFRV0G8WiaP7E6ctoTvD1SPTqEdQAKKpXSqr6BWG5dRgPyPp91YygLnWUBR2
	B2vpAfGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjPS-0000000FFWY-37Zm;
	Thu, 24 Dec 2026 14:03:10 +0000
Received: from mx1.wiredblade.com ([162.216.242.36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjPP-0000000FFVy-3toe;
	Thu, 24 Dec 2026 14:03:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; d=psihoexpert.ro; s=dynu;
	c=relaxed/relaxed; q=dns/txt; h=From:Subject:Date:Message-ID:To:CC:MIME-Version:Content-Type:In-Reply-To:References;
	bh=hJRnFpgL1GoTd62v094UMXc6FiJTCzZUJOBFOm/OJyM=;
	b=G5G3DYD1lc0D0OSFN2rjNFJI/IFf3yuqw3RamOJpB7vbGBienIpAF3D4WdC4KN5ON1qh3FiGfkOXMQyBa1Wd99QMOgO1skoc+lBIQXjC0Qn2fl+wWcwZ3NOU17hKVAyiWFXXh6yMhLCBPfdH6VwvTTWWbAlZ4V9QYyAR48Nz4PFRAony+YDDxSuBKuKAV6L81vPmsV0rrzjiLPjnq3fKmLHZ8zAJW3/rx/PZuGUsuKiNZ29b8AOaS+W8xp
	Qx9YCLup5tISMWAJHH1CXBDJAtl+0pay18/lYvhoEYsrdrYK6GZ82FZfPvmajfO3x/2shRbA3pSzWuWXxUMZMZUDdXSg==
ARC-Seal: i=1; a=rsa-sha256; cv=none;
	d=dynu.com; s=mail;
	b=GgwUuwg2oNaX+36mDetTSiDsDldQk9pFORmKJd4D3mJ9ZrM9Dl+gk1BN3iifC8Gr5SxBuA69edrWksvzuWvCdAryHzEKsIb6z0YfLhwU/z3y3SY4rELeG7lwrJXCsNsCoSo08/aVDoZBop8t5JZKbfn2vFnoZNRtyR3G8/5T+77cn0ocFuRW53YrvNn2QsK6rOHpzdELwDwBoRm27DJK0Bk+HO3ZqoH6LVst77qCskDCvviqhF7zm3jcnK
	XK4bmA5doWwwXrL6MqSNqH5eoQEyyJzWfTJCmi383yL5URvCyVQEA4BwwGezEvyrNYtRcSDttne0zH244fmybNiHI/MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
	d=dynu.com; s=mail;
	h=From:Subject:Date:Message-ID:To:CC:MIME-Version:Content-Type:In-Reply-To:References;
	bh=hJRnFpgL1GoTd62v094UMXc6FiJTCzZUJOBFOm/OJyM=;
	b=PtpaRGf0hlswzqlQmx1RskR2ds/cDtLX5K5Eoo0UkxzWa9AdY9yVkYo8GP4NseIvdJzYQhq02eKfNnWjFeHQj/UDwOGt0OSD9CHdSUu2wLQR8PmJ+P5XnxRdE/ltoJ7iOndA4txSvB1ylons4faFzryR7vZJdiUer7P4jJAW7Afb7O2zOB35lYNLw9fCZaLf/BYut77uLPj9EVjK0u5Axydq0dFpAqUQlSt4O+NJfRnwcYs2/GNvEe8j8G
	RkJZ5jku4JqMMmSPHCJxxk2xfke7xBr6sPQi9kX+KYbViXzfwkdZWnJeMx/1GULA6d+6rryDrnOc0uSpQKpGCH3p1QGw==
ARC-Authentication-Results: i=1; mx.dynu.com;
	dkim=none;
	dmarc=fail
Received: from GRAPHRT (188-24-193-1.rdsnet.ro [188.24.193.1])
	by mx1.wiredblade.com with ESMTPSA
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256)
	; Thu, 24 Dec 2026 14:02:37 +0000
Date: Thu, 24 Dec 2026 16:02:33 +0200
From: Marius Dinu <marius@psihoexpert.ro>
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>, Coia Prant <coiaprant@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] net: pcs: xpcs: rockchip: fix RK3288 regression from
 PM_GENERIC_DOMAINS
Message-ID: <ay0l+bar8oBmrjYD@GRAPHRT>
References: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
Authentication-Results: mx.dynu.com;
	dkim=none;
	dmarc=fail
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_060308_052156_1010582C 
X-CRM114-Status: GOOD (  21.05  )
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-12-24 19.27.37 ++0800, Shawn Lin wrote:
> PCS_XPCS_ROCKCHIP selects PM_GENERIC_DOMAINS if PM. Since
> DWMAC_ROCKCHIP now selects PCS_XPCS_ROCKCHIP on all Rockchip platforms,
> enabling DWMAC on 32-bit RK3288 turns on PM_GENERIC_DOMAINS and
> PM_GENERIC_DOMAINS_OF.
> 
> RK3288 has no usable genpd provider because ROCKCHIP_PM_DOMAINS depends on
> HAVE_ARM_SMCCC_DISCOVERY, while RK3288 uses rockchip,rk3066-smp instead of
> PSCI. All devices with power-domains then fail to attach to a domain and
> fail probe when CONFIG_MODULES=n:
> 
>   rockchip-rga ff920000.rga: ignoring dependency for device,
>   assuming no driver
>   ...
>   panfrost ffa30000.gpu: ignoring dependency for device,
>   assuming no driver
> 
> Drop the select from PCS_XPCS_ROCKCHIP instead of pulling genpd in. The
> driver only uses dev_pm_genpd_rpm_always_on(), which has a stub returning
> -EOPNOTSUPP when CONFIG_PM_GENERIC_DOMAINS is disabled, so no Kconfig
> dependency is needed. RK356x still gets PM_GENERIC_DOMAINS from
> ROCKCHIP_PM_DOMAINS, which provides the PD_PIPE domain the XPCS requires.
> 
> On RK3288, DWMAC_ROCKCHIP still selects PCS_XPCS_ROCKCHIP and builds the
> glue driver, but it no longer forces genpd on. If the XPCS device is never
> instantiated the driver simply never probes; if it is probed without genpd,
> dev_pm_genpd_rpm_always_on() fails and probe exits cleanly.
> 
> Fixes: b9e7cb89aac8 ("net: pcs: xpcs: add Rockchip RK3568 platform glue driver")
> Reported-by: Marius Dinu <marius@psihoexpert.ro>
> Closes: https://lore.kernel.org/linux-rockchip/ayqmOrAOREbtzgdZ@GRAPHRT/
> Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
> 
> ---
> 
> Changes in v2:
> - Only drop the PM_GENERIC_DOMAINS select from PCS_XPCS_ROCKCHIP instead of
>   adding a Kconfig dependency, a conditional select and an xpcs_rk_create()
>   stub.
> 
>  drivers/net/pcs/Kconfig | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/drivers/net/pcs/Kconfig b/drivers/net/pcs/Kconfig
> index 108d47257bee..19ae5af2335a 100644
> --- a/drivers/net/pcs/Kconfig
> +++ b/drivers/net/pcs/Kconfig
> @@ -27,7 +27,6 @@ config PCS_XPCS_ROCKCHIP
>  	tristate "Rockchip XPCS controller support"
>  	depends on OF && (ARCH_ROCKCHIP || COMPILE_TEST)
>  	select GENERIC_PHY
> -	select PM_GENERIC_DOMAINS if PM
>  	help
>  	  Support for XPCS controller on Rockchip RK356x SoC.
>  
> -- 
> 2.25.1

Tested on RK3288 (Asus Tinkerboard S). This works too, but I don't agree with
the dependecy. It forces RK3288 kernels to include a driver that will never
be used.

Marius


