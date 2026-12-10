Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4B4606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 10:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d4KIGrK4;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TgmgTXm3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UcxDF9UJUvh+njGsB1VHLHKoV0QVAzBHjEx3J6UlHgE=; b=d4KIGrK4YvDF/B
	8w/tJYvCO+TIwmONSix4xh78Al10j+mGKWGy3jIgCc1Tn448/bS35Qzc+X5zwI81rNGPWdwqwbHi/
	xf5NHm686spNYgOZJ5ku0Oi7A4we+i9o8MxDNMYW4GN7Gh0eUjCbmZl7O69vi/S+DR1thQdWze5CJ
	Ewz7h40Po4a54taWVGRKtpsArqGNrbi6VMIulaZu5r1uQF8Q1S0jC6J7X39TfqbIkZrlafS7ixVFa
	EthfEIRk7VSHeRGfDad3AZzzOa5UYtrtP5ZPU/oQaA1TlevFS4CzIhIqs6N50+2/YON9NbmqxGc9c
	5CEMGyn5o3CSLuYtnZNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbPa-0000000EYxo-1RTl;
	Thu, 10 Dec 2026 10:30:06 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbPW-0000000EYvw-3cBm
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 10:30:04 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id DD8844E418FB;
	Thu, 10 Dec 2026 10:30:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 986BA604ED;
	Thu, 10 Dec 2026 10:30:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C10E211ED2729;
	Thu, 10 Dec 2026 11:29:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796898599; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=UcxDF9UJUvh+njGsB1VHLHKoV0QVAzBHjEx3J6UlHgE=;
	b=TgmgTXm33iRnQOw5Tk+JmfdKdgY75GiA69HoMW/afHKW//JQhplN9IIqTDNqHLv/lOzKf3
	9DlCLpf97Dfv0CX6o1L/a14TaImOv+wfdwcjzWvx32KZnAKl6aN4P1KBuRLu3Gzy4HOzop
	+hR+GUSMH1kWtzU6tzGLF4zL0nTaNQOmPxIFrUR9mTXek4I4Qw0tGPiwR+CS19vproCXPv
	Zs2/9kX1et+UKXnNg9BIZYhV9pozf+vRlruK50sB1fU13jwdj6FI+kpM7gafFEU6uODzKk
	f1U0fk4ZDsu0qJJO8KuAtSKTFlIZ4H/H6xEunV2Td6iRY24wxCQ06n2rJU/YeA==
Message-ID: <77b80414-c264-4966-ba4d-ffdbec767a07@bootlin.com>
Date: Thu, 10 Dec 2026 11:29:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 1/2] net: stmmac: align BUF_SIZE_2KiB to 16 bytes
 within 11-bit descriptor field
To: Chen-Yu Tsai <wens@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Arun Iyengar <aiyengar1990@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
References: <20261208145335.2357050-1-wens@kernel.org>
 <20261208145335.2357050-2-wens@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261208145335.2357050-2-wens@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_023003_203916_EE2D1DE1 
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chen-Yu,

On 12/8/26 15:53, Chen-Yu Tsai wrote:
> Normal descriptors use an 11-bit buffer size field (RDES1/TDES1 bits
> 10:0, maximum 2047), and the DWMAC documentation [1] requires RX buffer
> sizes to be a multiple of the DMA bus width (4, 8, or 16 bytes for 32-,
> 64-, or 128-bit buses); otherwise hardware behavior is undefined.
> 
> Because stmmac_set_bfsize() is shared across all cores (including 64-
> and 128-bit AXI GMAC4 and XGMAC cores where the low bits of
> DMA_CH_RX_CONTROL.RBSZ are hardwired to 0), BUF_SIZE_2KiB must be
> 16-byte aligned just like DEFAULT_BUFSIZE (1536), BUF_SIZE_4KiB (4096),
> and BUF_SIZE_16KiB (16368).
> 
> Previously, BUF_SIZE_8KiB was reduced from 8192 to 8188 (13-bit field,
> 4-byte aligned) in commit 8137b6ef0ce4 ("net: stmmac: Fix RX packet size
>> 8191") along with dropping the - 1 workarounds for enhanced
> descriptors, and BUF_SIZE_16KiB was reduced from 16384 to 16368 (14-bit
> field, 16-byte aligned) in commit 8605131747e7 ("net: stmmac: 16KB
> buffer must be 16 byte aligned"). However, BUF_SIZE_2KiB is still
> defined as 2048. As a result:
> 
> - chain_mode.c and ring_mode.c set bmax = BUF_SIZE_2KiB (2048) for
>   normal descriptors, which overflows the 11-bit TDES1_BUFFER1_SIZE_MASK
>   to 0 in norm_set_tx_desc_len_on_chain().
> - ndesc_init_rx_desc() and ndesc_rx_set_on_ring() work around the
>   overflow with BUF_SIZE_2KiB - 1 (2047), producing an unaligned RX
>   buffer size (and a 1-byte buffer2 when bfsize == BUF_SIZE_2KiB).
> - norm_set_tx_desc_len_on_ring() likewise caps buffer1 at
>   BUF_SIZE_2KiB - 1 (2047).
> 
> As Arun Iyengar measured on an Allwinner H616 (Orange Pi Zero2) [2],
> even with 2047 programmed into a normal RX descriptor, the RX DMA only
> fills 2044 bytes per buffer: a 2044-byte frame (including FCS) is
> received in a single descriptor, while a 2045-byte frame spills into a
> second descriptor.
> 
> Change BUF_SIZE_2KiB from 2048 to 2032 (2048 - 16) so it fits in the
> 11-bit normal descriptor size field and satisfies 4-, 8-, and 16-byte
> bus width alignment across all cores, matching BUF_SIZE_16KiB, and drop
> the now-unnecessary - 1 workarounds in ndesc_init_rx_desc(),
> ndesc_rx_set_on_ring(), and norm_set_tx_desc_len_on_ring().
> 
> This patch was inspired by Arun Iyengar's recent patches. The author
> found the referenced manuals and reviewed the bus width alignment
> requirement; the patch and commit message were drafted with Antigravity
> (AI coding assistant) under the author's direction and review,
> compile-tested with W=1 C=1 on arm and arm64, and hardware-tested on
> Allwinner H616 (Orange Pi Zero 2, chain mode) and Rockchip RK3328
> (ROC-RK3328-CC, ring mode).
> 
> [1] STMicroelectronics STM32F4 Reference Manual (RM0090 Rev 22),
>     section 33.6.8 "Rx DMA configuration" (RDES1 RBS1/RBS2);
>     Intel Arria 10 Hard Processor System Technical Reference Manual
>     (683711, 2023.07.23), section 18.5.3.2.2, Table 192 (RDES1):
>     https://docs.altera.com/r/docs/683711/22.3/intel-arria-10-hard-processor-system-technical-reference-manual/mac
> [2] Arun Iyengar, "[PATCH net-next v2 2/2] net: stmmac: dwmac-sun8i":
>     https://lore.kernel.org/r/20261112-sun8i-emac-jumbo-v2-2-aca0cf23cf17@gmail.com
> 
> Fixes: 286a83721720 ("stmmac: add CHAINED descriptor mode support (V4)")
> Fixes: 583e63614149 ("net: stmmac: use correct DMA buffer size in the RX descriptor")
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

I tested that too on a bunch of boards, looks good to me.
Got a few errors from frames that used to pass and now spill into
the next buffer, but the problem isn't with your patch but rather
the broken way we compute the MTU, Arun has patches for that :)

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com

Thanks,

Maxime

