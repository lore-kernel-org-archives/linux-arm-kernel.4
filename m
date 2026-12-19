Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A54A606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 07:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rqxl7Ek0;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MP/zQXCW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lZ9mtlFBpfcl9e0RDApstL/YIxleeZTyJIywy9tyqaE=; b=rqxl7Ek0/hCJDb
	UddbZ/fn2tyltBzsLQE1SgNlTFc3K3PptxpihqywzXia//8NHVFODJoQxFx1gMJoYv50LWGr3Ct0n
	XLCon0+KjRXpCofecT9sMQXykKhO/2SyE+k9WaWBoX8MJLMPbr8CtwuuQkMPYcFfqDtWqX3AE+BGm
	Gjy/oTNdP8ANw8YpazqETiXrm3sj5Kkc2iMpeM9QBsZPczFL3oeuhcZVAU+8at+h4gIumNH0JZnGq
	v/rSc+wy/+baWbCemGiaPHm9/SsQLe29La5TJx/eHm4tmQKdNON8xGemX2db7UYBjH0Yz+GoEGMCc
	1zxSdTB2WfJp/hDL1YsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xepGf-00000004L1L-0fVF;
	Sat, 19 Dec 2026 07:54:13 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xepGb-00000004L0X-2HYb
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 07:54:11 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D5AA64E41A3F;
	Sat, 19 Dec 2026 07:54:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AA3CC6088C;
	Sat, 19 Dec 2026 07:54:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0FCB2103C1006;
	Sat, 19 Dec 2026 08:54:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797666846; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=lZ9mtlFBpfcl9e0RDApstL/YIxleeZTyJIywy9tyqaE=;
	b=MP/zQXCWduf35ZBl3Heh333u1/UZ49WbjxGpLauR2yGGvbrbwo91N4GvGDTOC+Uf+RpuMf
	S64qpgbH9Mu4W0nH19du+yMRz+LYo3WV+HdLon3+a/XP+Ncpbp8XERarb4jtcLRzeDAJm6
	45x7PcZxJ4cbdvHM0gAsIxd0AU7/ux6v3XMMw9UU0YLVea975SpGaK4p6Sjglmz9CaK+Wt
	VyN6ELsedQRKD5U/Bi8gqfOEZVbwV3PH1RRnFvysebs9LR1yTMMSfdYBJIzsEB442tOXgh
	7yAvYyFp3mBYqSTb9sbtYoCGKuoVgkSHRcPBvRl/MyuUz71Zxjv51f9TZEIwsA==
Message-ID: <99f457e0-cdaf-4263-8b80-95f900440edd@bootlin.com>
Date: Sat, 19 Dec 2026 08:54:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 2/6] net: stmmac: dwmac-sun8i: Fix the RX_TH threshold
 encoding
To: Chen-Yu Tsai <wens@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Arun Iyengar <aiyengar1990@gmail.com>, netdev@vger.kernel.org,
 Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 LABBE Corentin <clabbe.montjoie@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, Nicolai Buchwitz <nb@tipi-net.de>
References: <20261214173815.1457826-1-wens@kernel.org>
 <20261214173815.1457826-3-wens@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261214173815.1457826-3-wens@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_235409_834654_A4091EDD 
X-CRM114-Status: GOOD (  17.61  )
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
> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> The EMAC RX_CTL1 RX_TH field (bits 5:4) encodes 00 = 64 bytes and
> 01 = 32 bytes (H616 user manual v1.0, 6.5.10; 10 = 96 and 11 = 128 bytes
> as in the driver). The driver has the first two swapped.
> 
> The values are only used in RX threshold mode, which stmmac selects only
> when the snps,force_thresh_dma_mode property is set. No Allwinner device
> tree sets it, so no in-tree board is affected.
> 
> Discovered during datasheet and code inspection while working on
> dwmac-sun8i jumbo frame support, and hardware-tested on Allwinner
> H616/H618.
> 
> Fixes: 9f93ac8d4085 ("net-next: stmmac: Add dwmac-sun8i")
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
> Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
> [wens@kernel.org: Added discovery background and hardware test results]
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> ---
> Testing details:
> - Live reproduction on Allwinner H616 (Orange Pi Zero 2) with
>   snps,force_thresh_dma_mode before this fix: tc = 31 (< 32) programmed
>   EMAC_RX_CTL1 = 0x41D00000 (00 = 64 B instead of 32 B), and tc = 63
>   (< 64) programmed EMAC_RX_CTL1 = 0x41D00010 (01 = 32 B instead of
>   64 B).
> - After this fix (verified together with the following threshold-
>   comparison fix) on Allwinner H616 (Orange Pi Zero 2) and H618 (Orange
>   Pi Zero 3): swept module parameter tc across 32, 64, 96, and 128 and
>   verified EMAC_RX_CTL1[5:4] (0x10/0x00/0x20/0x30) via ethtool -d.
> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index 2ece7ba9dd73..acb7be45255d 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> @@ -198,8 +198,9 @@ static const struct emac_variant emac_variant_h616_emac1 = {
>  /* Used in RX_CTL1*/
>  #define EMAC_RX_MD              BIT(1)
>  #define EMAC_RX_TH_MASK		GENMASK(5, 4)
> -#define EMAC_RX_TH_32		0
> -#define EMAC_RX_TH_64		(0x1 << 4)
> +/* RX_CTL1 RX_TH encoding (H616 UM 6.5.10): 00 = 64, 01 = 32 bytes */
> +#define EMAC_RX_TH_32		(0x1 << 4)
> +#define EMAC_RX_TH_64		0
>  #define EMAC_RX_TH_96		(0x2 << 4)
>  #define EMAC_RX_TH_128		(0x3 << 4)
>  #define EMAC_RX_DMA_EN  BIT(30)


