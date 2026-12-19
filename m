Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 861BF606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 07:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NNPOuHCO;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=M59zeV0e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zEbLnWtHMA2t6w2TJNGiL2TupNnumo31iM0MiuH4GnA=; b=NNPOuHCOBfdGxH
	QLZWc4dsanQBkDanmeitpQvR3pEANMUrjT5pvEwP7iNNBdG178IZ9tQB66wVksLtPiur+dSZiVz3R
	IWg1C1jGPHR6Une/EXMtbLF+UUtS+OCizsjgHOf2vnkcPfw1/7taoHup0LKJKjAGh0ndhcYOdvGqk
	zqOuO7RxQrQoWk4C4hubhZzvJA/k5sNdVtLaFyydkYhQbpyYGCYvUYoXrBtBNnKyvejQmFNZsUJZ6
	eN0ts5ca1M3UyPKA32v/qddGm/oZFLVzOslfILh+SgnwhLC0Qfv+lcHfdhi5AZ+Xb2kXddVN4Cau1
	iA2zaz7L7pdnhPjfuolQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xepLu-00000004LnD-1xse;
	Sat, 19 Dec 2026 07:59:38 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xepLr-00000004LmZ-2L4q
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 07:59:36 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 8C3E4C10B46;
	Sat, 19 Dec 2026 07:59:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0C4816088C;
	Sat, 19 Dec 2026 07:59:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 07DE3103C1006;
	Sat, 19 Dec 2026 08:59:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797667171; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=zEbLnWtHMA2t6w2TJNGiL2TupNnumo31iM0MiuH4GnA=;
	b=M59zeV0eKLEHT9uinwdGWeK9uM8lxEWF/HRTD24SUkbLlIGQ1KuxWG3E3W2SH5ZI/2RsJY
	B8znzDnw7e/HiUnnP/WO2lr99PsxpRP+Dh9xRQ5ljzA0vlnxQzx1Vi+flTXLUjJrPrREgR
	W36kUeCVP67XPuqKLICmaliayaXDo65YTzrtNm3F1M1cy5uaaik9JZh7nU7KAVb66+ztv+
	YKex7+NuULXbpDlJ7UbVTLGJG12VnebJEh5kJUgsNloH1yrTWMCTg65+idpA4X5Arqeit0
	5sCzL+Zf5+kqTBB+8sKL7PMt3R2fshkrI8F2c+w60VkG+J0oR+q5TRez1ix6YA==
Message-ID: <9b70b9ea-b4aa-4a95-9078-f29dce0d93a2@bootlin.com>
Date: Sat, 19 Dec 2026 08:59:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 6/6] net: stmmac: dwmac-sun8i: Bump TX threshold on TX
 underflow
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
 <20261214173815.1457826-7-wens@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261214173815.1457826-7-wens@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_235935_748293_98AB58EB 
X-CRM114-Status: GOOD (  17.10  )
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
> In sun8i_dwmac_dma_interrupt(), EMAC_TX_UNDERFLOW_INT returned
> tx_hard_error instead of tx_hard_error_bump_tc (unlike dwmac_lib.c).
> When operating in TX threshold mode, a TX FIFO underflow therefore
> caused stmmac to tear down and flush the TX ring via stmmac_tx_err()
> without ever bumping priv->tx_threshold, leaving TX stuck at the initial
> 64-byte threshold and repeatedly underflowing on multi-descriptor
> frames. In addition, EMAC_TX_UNDERFLOW_INT was left masked in
> EMAC_INT_EN, so underflows without a coalesced TX completion interrupt
> were not serviced promptly.
> 
> Enable EMAC_TX_UNDERFLOW_INT in sun8i_dwmac_dma_init() and return
> tx_hard_error_bump_tc on EMAC_TX_UNDERFLOW_INT (without masking a
> concurrent EMAC_TX_TIMEOUT_INT hard error).
> 
> Triggered during jumbo frame TX threshold-mode testing on Allwinner
> H616 and identified by a coding agent audit; drafted with Antigravity
> (AI coding assistant) under the author's direction and review,
> compile-tested with W=1 C=1 on arm and arm64, and hardware-tested on
> Allwinner H616/H618.
> 
> Fixes: 9f93ac8d4085 ("net-next: stmmac: Add dwmac-sun8i")
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
> Testing details:
> - Allwinner H616 (Orange Pi Zero 2) and H618 (Orange Pi Zero 3) booted
>   with snps,force_thresh_dma_mode: verified EMAC_INT_EN = 0x00000111,
>   hardware TX underflows stepping q0_tx_threshold from 64 -> 128 ->
>   192 -> 256 -> 320 (clamping EMAC_TX_CTL1 = 0x40000300) during 32 MiB
>   SHA-256-verified TCP transfers, and zero stmmac_tx_err() calls or TX
>   stalls.
> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 13 ++++++++-----
>  1 file changed, 8 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index 7c9ef7bb759f..a6ef64f0be0a 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> @@ -324,7 +324,8 @@ static int sun8i_dwmac_dma_reset(void __iomem *ioaddr)
>  static void sun8i_dwmac_dma_init(void __iomem *ioaddr,
>  				 struct stmmac_dma_cfg *dma_cfg)
>  {
> -	writel(EMAC_RX_INT | EMAC_TX_INT, ioaddr + EMAC_INT_EN);
> +	writel(EMAC_RX_INT | EMAC_TX_INT | EMAC_TX_UNDERFLOW_INT,
> +	       ioaddr + EMAC_INT_EN);
>  	writel(0x1FFFFFF, ioaddr + EMAC_INT_STA);
>  }
>  
> @@ -493,14 +494,16 @@ static int sun8i_dwmac_dma_interrupt(struct stmmac_priv *priv,
>  	if (v & EMAC_TX_BUF_UA_INT)
>  		x->tx_process_stopped_irq++;
>  
> -	if (v & EMAC_TX_TIMEOUT_INT)
> -		ret |= tx_hard_error;
> -
>  	if (v & EMAC_TX_UNDERFLOW_INT) {
> -		ret |= tx_hard_error;
> +		ret |= tx_hard_error_bump_tc;
>  		x->tx_undeflow_irq++;
>  	}
>  
> +	if (v & EMAC_TX_TIMEOUT_INT) {
> +		ret &= ~tx_hard_error_bump_tc;
> +		ret |= tx_hard_error;
> +	}
> +
>  	if (v & EMAC_TX_EARLY_INT)
>  		x->tx_early_irq++;
>  


