Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B14A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QV1M9q98;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mftIZ0wU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OjWlBGAV1AlL68+9UiSru3ZngTEyo+N0hiz/ol1wO9Q=; b=QV1M9q98BO0JHJ
	baKlo9ZBtIvtDZc8ZDhwlM6AM5GptA2f4SrAc9RAz0BRVnUS190GOwffvH7MYCfwR6yVzrV1tzmKk
	Co5X0UByJY3hvjWI2krQ8jzdbbUxXhVh/OPpJHxxzc+T+8jwKxOJlQYJnDuH6j+a8TBykvJuUpv7e
	HHhxGXH1CUc0FzlkvpyuHkjjANsX9sF32kzvoFSqEuGPE51Bq7nusc5zaddx06jbrYaQk0EA1pqAC
	jUzL+lrNHKDSPhQtIYdz/UBVHbcyoWDR6t01EUKg0MerZy4FkGEWLTOUistjK4zpTuh1keO6XnQLb
	vdmvor7znWTG2RJVTF8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCTr-0000000H4Je-07y1;
	Thu, 17 Dec 2026 14:29:15 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCTo-0000000H4IK-1QLF
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:29:13 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 79CE01A1AF1;
	Thu, 17 Dec 2026 14:29:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 47B68604ED;
	Thu, 17 Dec 2026 14:29:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8C648103C1195;
	Thu, 17 Dec 2026 15:28:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517745; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=OjWlBGAV1AlL68+9UiSru3ZngTEyo+N0hiz/ol1wO9Q=;
	b=mftIZ0wUd9LPOKGgxzF/dlV0FAe7n0NmF66iBq7sNn/qYr503H0EjZQ6psIwCQ325KDOM6
	QSjJgrRHPYc8S5Oxa7AbZddhQKyEskMN8tLg3w1FMc1eQ+a2tTnD01L7nVd3g0t8LivgWf
	dpwTmoWAeyqIJqYZL7YxDB2aUYqko6BJapq8wPS7vxaYXwIyDVzZjVVxSaS6VHjvy/X8/f
	7jNcJ7HgnblBGi9EzjwbAusDT8+McESiU88SqU1iDmwkFsNQSyHZqwJDMB2Gme7O0ErFz1
	zTNR13tIjydNWqOfs4yRZjtXB7kELrjo1BtXsKYJvwyBNRvmhSk5O8IJnGzzXg==
Message-ID: <14182718-261a-47e7-8aa1-23460f833267@bootlin.com>
Date: Thu, 17 Dec 2026 15:28:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 2/2] net: stmmac: xgmac: fix disabling flexible PPS
 outputs 1-3 before core 3.20
To: James Clark <jjc@jclark.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Furong Xu
 <0x1207@gmail.com>, Serge Semin <fancer.lancer@gmail.com>,
 Jacob Keller <jacob.e.keller@intel.com>, Jose Abreu
 <Jose.Abreu@synopsys.com>,
 Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
References: <20261217120421.1533890-1-jjc@jclark.com>
 <20261217120421.1533890-3-jjc@jclark.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261217120421.1533890-3-jjc@jclark.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_062912_525920_A1799A33 
X-CRM114-Status: GOOD (  23.64  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/17/26 13:04, James Clark wrote:
> On XGMAC cores before 3.20, disabling PPS outputs 1-3 with
> PTP_PEROUT_REQUEST after a MAC reset returns success, but the output
> keeps generating 1 PPS. This was found in the netdev Sashiko review of
> the enable-path fix and reproduced on a Terasic DE25-Nano (Agilex 5,
> XGMAC core 3.10), where PPS output 1 is the periodic output on JP1
> pin 6.
> 
> In MAC_PPS_CONTROL on XGMAC cores before 3.20, PPSEN0 switches all PPS
> outputs between fixed and flexible mode, and PPSEN1-3 are read-only 0.
> While PPSEN0 is clear, every output carries the fixed mode signal set
> by PPSCTRL0 (1 PPS after reset). PPSEN0 remains clear after a MAC reset
> until an output is started. Since commit 95eaf3cd0a90 ("net: stmmac:
> dwxgmac: Add Flexible PPS support"), the disable path has written the
> stop command without setting PPSEN0 for outputs 1-3, so those outputs
> stay in fixed mode.
> 
> Run the PPSEN0 check before the disable branch. On XGMAC cores before
> 3.20, disabling outputs 1-3 while PPSEN0 is clear then clears output
> 0's field and sets PPSEN0, stopping the fixed 1 PPS on all outputs.
> 
> Tested on the DE25-Nano: disabling output 1 after a MAC reset now stops
> the 1 PPS instead of leaving it running.

Thanks for taking the care of actually reproducing sashiko issues,

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> 
> Fixes: 95eaf3cd0a90 ("net: stmmac: dwxgmac: Add Flexible PPS support")
> Signed-off-by: James Clark <jjc@jclark.com>
> ---
> Changes in v2:
> - New patch, fixing the disable path for outputs 1-3 (Sashiko)
> 
>  .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 21 +++++++++----------
>  1 file changed, 10 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index 49c9cd44aaab..828abe001680 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> @@ -1170,16 +1170,6 @@ static int __dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
>  
>  	val &= ~XGMAC_PPSx_MASK(index);
>  
> -	if (!enable) {
> -		val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
> -		val |= XGMAC_PPSENx(index);
> -		writel(val, ioaddr + XGMAC_PPS_CONTROL);
> -		return 0;
> -	}
> -
> -	val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_START);
> -	val |= XGMAC_TRGTMODSELx(index, XGMAC_PPSCMD_START);
> -
>  	/* XGMAC Core has 4 PPS outputs at most.
>  	 *
>  	 * Prior XGMAC Core 3.20, only PPSEN0 is writable: PPSEN{1,2,3} are
> @@ -1199,6 +1189,15 @@ static int __dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
>  		val |= XGMAC_PPSENx(0);
>  	}
>  
> +	if (!enable) {
> +		val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
> +		writel(val, ioaddr + XGMAC_PPS_CONTROL);
> +		return 0;
> +	}
> +
> +	val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_START);
> +	val |= XGMAC_TRGTMODSELx(index, XGMAC_PPSCMD_START);
> +
>  	writel(cfg->start.tv_sec, ioaddr + XGMAC_PPSx_TARGET_TIME_SEC(index));
>  
>  	if (!(systime_flags & PTP_TCR_TSCTRLSSR))
> @@ -1237,7 +1236,7 @@ static int dwxgmac2_flex_pps_config(struct stmmac_priv *priv,
>  }
>  
>  /* Whether PPSEN0 switches every PPS output on XLGMAC is not known, so leave
> - * it unchanged when starting outputs 1-3.
> + * it unchanged when starting or stopping outputs 1-3.
>   */
>  static int dwxlgmac2_flex_pps_config(struct stmmac_priv *priv,
>  				     void __iomem *ioaddr, int index,


