Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88FE6606A331
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 07:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2qIYjhpJ;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0ED2R/1G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KCB7SFnrCKxYpqrxUxerpB78+T50a2WXXukOVytG0pw=; b=2qIYjhpJBDNxWH
	HS502PlKV2rJUaZ/k8jCcduupDA3VOARds+BbBrXzY8nwSjDVbZ8/M2K0PheopYpGY/QY+t3WJahf
	+jd1itHIIaiqZ+yLhIbN+fXxqkRhoheFdanIilOVSyfzuqSSMAg4BYnJEZhvhGKdex53KpPPPZNA0
	P5g2QX1xgTstmPJ2FxSYgmcaxFruODISVvkdE1kaGv+4ZNvO+rYVyfq/hU2Y+ufgzWIZy84fGu9cd
	VFWucaBeWnsnSW8FpIbiJjdHkdFQ35LeKRU89KMVc7QsjzjGHnrLiKoqc0nYQoHGfTb0lHxezyWNP
	oapSAzZA79w9pkM7JQjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xepHO-00000004LBl-0yRg;
	Sat, 19 Dec 2026 07:54:58 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xepHF-00000004L9v-168z
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 07:54:50 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id AB6054E41A3F;
	Sat, 19 Dec 2026 07:54:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 796416088C;
	Sat, 19 Dec 2026 07:54:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B42CF103C1105;
	Sat, 19 Dec 2026 08:54:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797666886; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=KCB7SFnrCKxYpqrxUxerpB78+T50a2WXXukOVytG0pw=;
	b=0ED2R/1G/jGsCNf6a2KYOwRHckrsAWveRkfPq9qLFI86FBIbBUW5ivER0VWu5Zgcm16DMr
	WHiiFl1T+7YyFO+g/3rpUm4Wwvfbj1uV+wrq6JnfHFV1Ri6QH02mjmlVRJGc3EPHSDGPtO
	otg36gmtdn2kBdIJlTlmUec1nn7z2Evv2VkuhhKKNS7IBzk6eVoJFLt9y0vf9k6P+L8vx+
	rqztLuQLyefp18+Mc9D+QSEssKPpkuAzWgNVYQWPtzowB8PwGVjqam5KkD+2fEHQb0Mfsz
	AYbG+ITGHJK5nTIOdKB2XV4YIhRyB9bcvdTcsDD8iAVY/f9xZKSFww4npFJqHg==
Message-ID: <7e91d469-2dda-47d3-845b-f510854f15db@bootlin.com>
Date: Sat, 19 Dec 2026 08:54:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 3/6] net: stmmac: dwmac-sun8i: Fix DMA RX/TX threshold
 comparisons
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
 <20261214173815.1457826-4-wens@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261214173815.1457826-4-wens@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_235449_695480_1C4C5269 
X-CRM114-Status: GOOD (  16.40  )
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



On 12/14/26 18:38, Chen-Yu Tsai wrote:
> In sun8i_dwmac_dma_operation_mode_rx() and
> sun8i_dwmac_dma_operation_mode_tx(), the strict `<` threshold checks
> shift exact boundary values (32/64/96 RX, 64/128/192 TX) up by one step
> and leave values at or above the maximum threshold (128 RX / 256 TX)
> programmed as 0 (wrapping EMAC_TX_TH back down to 64 bytes if
> stmmac_bump_dma_threshold() bumps priv->tx_threshold to 256).
> 
> Use `<=` with a final `else` branch for the maximum threshold, matching
> dwmac1000_dma.c.
> 
> Discovered by a coding agent audit while working on jumbo frame TX
> threshold mode on Allwinner H616 and reproduced at runtime via
> ethtool -d register readback; drafted with Antigravity (AI coding
> assistant) under the author's direction and review, compile-tested with
> W=1 C=1 on arm and arm64, and hardware-tested on Allwinner H616/H618.
> 
> Fixes: 9f93ac8d4085 ("net-next: stmmac: Add dwmac-sun8i")
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
> Testing details:
> - Live reproduction on Allwinner H616 (Orange Pi Zero 2) with
>   snps,force_thresh_dma_mode before this fix (ethtool -d):
>   - Default tc = 64 shifted up to EMAC_TX_CTL1 = 0x40000100 (128 B) and
>     EMAC_RX_CTL1 = 0x41D00020 (96 B).
>   - tc = 96 shifted up to EMAC_RX_CTL1 = 0x41D00030 (128 B).
>   - tc = 128..512 fell off all `<` branches and wrapped EMAC_RX_CTL1 to
>     0x41D00000 (64 B).
> - After this fix on Allwinner H616 (Orange Pi Zero 2) and H618 (Orange
>   Pi Zero 3): swept module parameter tc across 32, 64, 96, 128, 192,
>   256, and 512 and verified EMAC_RX_CTL1[5:4] (0x10/0x00/0x20/0x30,
>   clamped at 0x30) and EMAC_TX_CTL1[10:8] (0x000/0x100/0x200/0x300,
>   clamping at 256 without wraparound) via ethtool -d.
> ---
>  .../net/ethernet/stmicro/stmmac/dwmac-sun8i.c    | 16 ++++++++--------
>  1 file changed, 8 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index acb7be45255d..8e2bd9738775 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> @@ -546,13 +546,13 @@ static void sun8i_dwmac_dma_operation_mode_rx(struct stmmac_priv *priv,
>  	} else {
>  		v &= ~EMAC_RX_MD;
>  		v &= ~EMAC_RX_TH_MASK;
> -		if (mode < 32)
> +		if (mode <= 32)
>  			v |= EMAC_RX_TH_32;
> -		else if (mode < 64)
> +		else if (mode <= 64)
>  			v |= EMAC_RX_TH_64;
> -		else if (mode < 96)
> +		else if (mode <= 96)
>  			v |= EMAC_RX_TH_96;
> -		else if (mode < 128)
> +		else
>  			v |= EMAC_RX_TH_128;
>  	}
>  	writel(v, ioaddr + EMAC_RX_CTL1);
> @@ -576,13 +576,13 @@ static void sun8i_dwmac_dma_operation_mode_tx(struct stmmac_priv *priv,
>  	} else {
>  		v &= ~EMAC_TX_MD;
>  		v &= ~EMAC_TX_TH_MASK;
> -		if (mode < 64)
> +		if (mode <= 64)
>  			v |= EMAC_TX_TH_64;
> -		else if (mode < 128)
> +		else if (mode <= 128)
>  			v |= EMAC_TX_TH_128;
> -		else if (mode < 192)
> +		else if (mode <= 192)
>  			v |= EMAC_TX_TH_192;
> -		else if (mode < 256)
> +		else
>  			v |= EMAC_TX_TH_256;
>  	}
>  	writel(v, ioaddr + EMAC_TX_CTL1);


