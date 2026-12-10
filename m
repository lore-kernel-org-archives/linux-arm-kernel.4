Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0497C606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 10:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DNxmL8sj;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0Y9q+bgo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bwPikqUmDugrseW0C2yMUTQtAl8DnVrFpspome+Eku0=; b=DNxmL8sjMFinyh
	3sz9TAkRWYaIHWIZE5nklxWgCA0fnUf9LGa3kpXLth7HncAK5Cvpd+1AEBXyD5yuYJ7DmRlcLAb5i
	bAlFVL5/MYjENKeFdN1R/fXEOeHuhGifonXsqjqGwgWAStDHyflQBE0MKjXiBzKXzgU1FTa1FPrIe
	fh56hBeBP49pAGwVSkV4CrBoXy8udykfbTUrzL/qc3freBTC8SiSKV5sp9B0TEPRKmKbBoOMZODHD
	DCWHyxiKjsV4KBu+ywV0I8X7LMGG1xLLEiUpjnOmIuv2p9lXi8fc4e0NWCQHg8lhmk34LMthyAgjX
	RCI0W7M1KEckWI/Osw0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbQI-0000000EZCz-34e1;
	Thu, 10 Dec 2026 10:30:50 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbQG-0000000EZBs-1OBl
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 10:30:49 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B33E24E418FB;
	Thu, 10 Dec 2026 10:30:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 88205604ED;
	Thu, 10 Dec 2026 10:30:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4110411ED274A;
	Thu, 10 Dec 2026 11:30:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796898645; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=bwPikqUmDugrseW0C2yMUTQtAl8DnVrFpspome+Eku0=;
	b=0Y9q+bgoX8jVVIUNFxlS5nyOvCM3OYPwjEbK0OVHZz8krrGkTUjUw2lJfT8Y1BI0nGE3Y/
	odopuqIwYliZVgQBsfiZ/CbGIRrCnre/c0OYFPRQG3a28Pfe+BQHQDxifYF8qZRb4LvuKQ
	rzMC7c3aT4nHo3TtbLg9nW/EJyJNGhXr8e+5o+uf+nliAEgErraanJJGOzNA8tWbAReIgi
	oR//yiBi8kJ4MZxVtyAdM6jqy7Z4DVnC6NjjsOanvg+mKQ45/GuTAUMxqhWN8Y2B+9mwnN
	QubLIcb7vszApCMMpvt+1eR+gPjf636Ihs+7Q408/BXCpaF55Am+lJy519we4g==
Message-ID: <e3dbed9c-5b9b-41ba-8816-793949d6ff4f@bootlin.com>
Date: Thu, 10 Dec 2026 11:30:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 2/2] net: stmmac: align BUF_SIZE_8KiB to 16 bytes
 within 13-bit descriptor field
To: Chen-Yu Tsai <wens@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Arun Iyengar <aiyengar1990@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
References: <20261208145335.2357050-1-wens@kernel.org>
 <20261208145335.2357050-3-wens@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261208145335.2357050-3-wens@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_023048_521187_235034CB 
X-CRM114-Status: GOOD (  16.76  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/8/26 15:53, Chen-Yu Tsai wrote:
> Commit 8137b6ef0ce4 ("net: stmmac: Fix RX packet size > 8191") changed
> BUF_SIZE_8KiB from 8192 to 8188 so it fits in the 13-bit enhanced RX
> descriptor RBS1/RBS2 field (ERDES1_BUFFER1_SIZE_MASK) and is a multiple
> of 4 bytes.
> 
> However, DesignWare MAC DMA engines require RX buffer sizes to be a
> multiple of the DMA bus width (4, 8, or 16 bytes for 32-, 64-, or
> 128-bit buses) [1]. Because BUF_SIZE_8KiB is used as the RX buffer size
> across DMA descriptors and registers, 8188 (0x1ffc) is only 4-byte
> aligned and violates the alignment requirement on 64- and 128-bit buses
> (where hardware ignores the lower bits).
> 
> Align BUF_SIZE_8KiB to 8176 (8192 - 16), matching the 16-byte alignment
> of BUF_SIZE_16KiB (16368) and BUF_SIZE_2KiB (2032).
> 
> This patch and commit message were drafted with Antigravity (AI coding
> assistant) under the author's direction and review, and compile-tested
> with W=1 C=1 on arm and arm64 (not hardware-tested). I don't have
> hardware that supports enhanced descriptors.
> 
> [1] STMicroelectronics STM32F4 Reference Manual (RM0090 Rev 22),
>     section 33.6.8 (RDES1 RBS1/RBS2);
>     Intel Arria 10 Hard Processor System Technical Reference Manual
>     (683711, 2023.07.23), section 18.5.3.2.2, Table 192
> 
> Fixes: 8137b6ef0ce4 ("net: stmmac: Fix RX packet size > 8191")
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com

Maxime

> ---
>  drivers/net/ethernet/stmicro/stmmac/common.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
> index 947eac0170aa..fe47760058d7 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -533,7 +533,7 @@ struct dma_features {
>  
>  /* RX Buffer size must be multiple of 4/8/16 bytes */
>  #define BUF_SIZE_16KiB 16368
> -#define BUF_SIZE_8KiB 8188
> +#define BUF_SIZE_8KiB 8176
>  #define BUF_SIZE_4KiB 4096
>  #define BUF_SIZE_2KiB 2032
>  


