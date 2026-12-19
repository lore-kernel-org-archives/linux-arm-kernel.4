Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CAE7606A331
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 07:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vjP6lrRr;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=fwUY0/Za
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eEUpGBHRyddD8fsaCYDN7siyqU64Uz1qFQZl8PBEEkk=; b=vjP6lrRrlUKLNv
	u4hRHOZtXb9KRqFDs++yohaBqFTJh9DC6NhUKOzR2u1b3LTGplB5l/vhxLuOXBkIAEDh9m5+vr6mj
	8jGD6WtsnQFJmPxWTE6JnZPiLsZdLz5UHT9ZQutUzF5x8Cc5SjUGvALthJA3BdIJVZQrcJzanA6TH
	Rr8QvWle6+RU8B9KebpcbPR2j492A4MtojhhzqHiLXOa8QgcgR3LOsFlr1Yehs9ZLlMom55cDw7Ny
	erpgmyc43gjmav3ESaV0nCW2fOgSXA8oJc082Rgf8MFt0HT23ij5WdiSYUOP5R7K9oRAtIcImnVga
	/U7IHSi8arcdKBpiccxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xepFM-00000004KlB-027j;
	Sat, 19 Dec 2026 07:52:53 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xepFH-00000004Kjf-18JA
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 07:52:49 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 00B164E41A3E;
	Sat, 19 Dec 2026 07:52:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BE27E6088C;
	Sat, 19 Dec 2026 07:52:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 294C1103C1006;
	Sat, 19 Dec 2026 08:52:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797666760; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=eEUpGBHRyddD8fsaCYDN7siyqU64Uz1qFQZl8PBEEkk=;
	b=fwUY0/ZaE3AK7BDfSVNmaS6InXc7Uhb2kwURf5FgH773lHNnhchivmjAXj5/jNHsI043H8
	r4g3lU1GuT2GxAyqYMowOrEAsE2g4VV10ZZZ8aGybKthqTkEDzBliTeZLHMisFdRYQdB8W
	Uj8bG4WdfiNCtlOmaR3OBIygKHARpbJF1G6r1SgfwFe/KTyoLG8eztE02Z1RghLSXXaXZA
	qcUPWs/K5tjeNbmXFfS4QLHytWwZVx7R6QpUtO4xQZBZwR0tcHprT7ygVnZhIEc19UDCyQ
	5H2xzsVvVJ338KtUsOa7s+zicNVqZGjmx8F1HRysfkSiNsqm4v3tXRtbYemmAg==
Message-ID: <d4685214-e006-4250-8e95-98b49ba62aed@bootlin.com>
Date: Sat, 19 Dec 2026 08:52:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 1/6] net: stmmac: Disable TX checksum offload in
 forced threshold DMA mode
To: Chen-Yu Tsai <wens@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Jernej Skrabec <jernej@kernel.org>,
 Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 LABBE Corentin <clabbe.montjoie@gmail.com>,
 Arun Iyengar <aiyengar1990@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, Nicolai Buchwitz <nb@tipi-net.de>
References: <20261214173815.1457826-1-wens@kernel.org>
 <20261214173815.1457826-2-wens@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261214173815.1457826-2-wens@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_235247_551691_DC14E84F 
X-CRM114-Status: GOOD (  19.34  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/14/26 18:38, Chen-Yu Tsai wrote:
> In stmmac_hw_init(), clearing priv->plat->tx_coe when
> priv->plat->force_thresh_dma_mode is set currently lives inside the
> `if (priv->hw_cap_support)` branch. On MAC cores without a hardware DMA
> capability register (such as dwmac-sun8i), platform code sets
> priv->plat->tx_coe = true and stmmac_get_hw_feature() returns an error
> (-EINVAL when .get_hw_feature is not implemented, or -EOPNOTSUPP when
> the register reads zero), so stmmac_get_hw_features() returns 0 and TX
> checksum offload remains enabled even though hardware cannot compute TX
> checksums in threshold DMA mode. Booting an Allwinner H618 board with
> snps,force_thresh_dma_mode broke all outbound TCP/UDP traffic (including
> SSH) due to invalid TX checksums while ICMP still worked.
> 
> Move the force_thresh_dma_mode check outside the
> `if (priv->hw_cap_support)` block so TX checksum offload is always
> disabled in forced threshold DMA mode regardless of whether the core
> exposes a hardware DMA capability register.
> 
> Triggered at runtime while testing snps,force_thresh_dma_mode on
> Allwinner H618 (Orange Pi Zero 3, dwmac-sun8i); drafted with
> Antigravity (AI coding assistant) under the author's direction and
> review, compile-tested with W=1 C=1 on arm and arm64, and
> hardware-tested on Allwinner H616.
> 
> Fixes: a8df35d45800 ("stmmac: hardware TX COE doesn't work when force_thresh_dma_mode is set")
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 39a65e9753ab..c40a4484c6c2 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -7604,11 +7604,7 @@ static int stmmac_hw_init(struct stmmac_priv *priv)
>  					ilog2(priv->hw->multicast_filter_bins);
>  		}
>  
> -		/* TXCOE doesn't work in thresh DMA mode */
> -		if (priv->plat->force_thresh_dma_mode)
> -			priv->plat->tx_coe = false;
> -		else
> -			priv->plat->tx_coe = priv->dma_cap.tx_coe;
> +		priv->plat->tx_coe = priv->dma_cap.tx_coe;
>  
>  		/* In case of GMAC4 rx_coe is from HW cap register. */
>  		priv->plat->rx_coe = priv->dma_cap.rx_coe;
> @@ -7623,6 +7619,10 @@ static int stmmac_hw_init(struct stmmac_priv *priv)
>  		dev_info(priv->device, "No HW DMA feature register supported\n");
>  	}
>  
> +	/* TXCOE doesn't work in thresh DMA mode */
> +	if (priv->plat->force_thresh_dma_mode)
> +		priv->plat->tx_coe = false;
> +
>  	if (priv->plat->rx_coe) {
>  		priv->hw->rx_csum = priv->plat->rx_coe;
>  		dev_info(priv->device, "RX Checksum Offload Engine supported\n");


