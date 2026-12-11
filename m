Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3654606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 09:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3fZTQjnV;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KO5Dyv+K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JZBXHo+dauGFgreeX1KalFhh8YW01YtWoeOd59UMXlY=; b=3fZTQjnV/EbmiW
	OquZTNMkNCKr7smNnTGLwIAmmjWW2iRU4LQax6RyDs/Xjdjoe2nkmrzwKLXG+43iPJkFRq0BHa+4Z
	Me+vyRL+sgeBRMxd0sxl2Gs2e0vRiQMsIw78RBHwGlQ+O0VlF4OGMjL7rUXPHhh8ha1xPcFReXNdF
	zUpaMvbVo/NufkVJQSy+nIPeaFWanPf4Wbo/3G0xWCC2vcdcmFfqayZVOt8xW8FsCAF6Ws6rSnN57
	liqdsorIUx0cri0+++4rZ6x/QVBKzXOsv5HYsvWMYFcuyaFxlfv/Se2LzNhwx8zCj5YlvNnhwgyUZ
	wRa2a14ErTkHqQBygsKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbx7n-00000000GC4-2xAC;
	Fri, 11 Dec 2026 09:41:11 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbx7l-00000000GBH-2YK7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 09:41:11 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 157971A1A4F;
	Fri, 11 Dec 2026 09:41:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DC08460223;
	Fri, 11 Dec 2026 09:41:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D8B4811ED003E;
	Fri, 11 Dec 2026 10:40:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796982065; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=JZBXHo+dauGFgreeX1KalFhh8YW01YtWoeOd59UMXlY=;
	b=KO5Dyv+KFDfOVfXCv2LZIujNhY8gbEvyXlzdcFqa2KI9lDHHndD412a2c56bv9zQDx0bIk
	TwUjP+Kl+qon6/KHwNwAuDFNH37A1gAJKEtp/d+1pptzzDb/nYxqJSXkWWGIyfKkUdpqYq
	W39cMYPaxzpR6ZGugOXZwgqx1LkzhTNKWthT/cQVtYNhK6X2RZMGgu2OIhZcVUFHZvjQD5
	DWpbdIldhW2zB8Xg9Y2A0gK4gE/do8GAJ+1HTk+HFl54cO01/EWOxQ4MlMzqjEbYvuiZdB
	CCk7jDXgpHbHKz0+whKcAJeNFm0JfbocKpFQsYQYUhXY3RU2yuhneaJq6CsCOw==
Message-ID: <84048069-8688-419a-9383-78b14d35db0a@bootlin.com>
Date: Fri, 11 Dec 2026 10:40:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] net: stmmac: bound XDP and XSK TX buffers to the
 descriptor length limits
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Ong Boon Leong <boon.leong.ong@intel.com>, Chen-Yu Tsai <wens@kernel.org>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 bpf@vger.kernel.org
References: <20261210-stmmac_xdp_tx_unmap_fix-v2-1-d0f3cd5d5ebe@oss.qualcomm.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261210-stmmac_xdp_tx_unmap_fix-v2-1-d0f3cd5d5ebe@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_014109_856258_13B67BAC 
X-CRM114-Status: GOOD (  30.55  )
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

Hi Lorenzo,

On 12/10/26 17:48, Lorenzo Bianconi wrote:
> The XDP TX paths program each buffer into a single TX descriptor and
> store its length in the buffer1 length field. The width of that field,
> and whether a second buffer is usable, depends on the descriptor type and
> DMA mode:
> 
>  - GMAC4/XGMAC use a 14-bit B1L; the driver caps it at BUF_SIZE_16KiB.
>  - Legacy enhanced descriptors use 13 bits in chain mode, capped at
>    BUF_SIZE_8KiB. In ring mode a buffer larger than BUF_SIZE_4KiB is split
>    into buffer1/buffer2, but the XDP paths never program des3 (the buffer2
>    DMA address), so the DMA would read buffer2 from a stale or zero
>    address.
>  - Legacy normal descriptors only have 11 bits (BUF_SIZE_2KiB - 1), and
>    ring mode has the same buffer2 problem.
> 
> Neither TX path enforces these limits. Lengths that are too large are
> silently truncated (chain mode, GMAC4/XGMAC) or misprogrammed (ring mode):
> 
>  - stmmac_xdp_xmit_xdpf(): an XDP_TX program can grow a frame with
>    bpf_xdp_adjust_tail() up to the RX page size, which exceeds the
>    normal-descriptor limit with 4K pages and every limit with 64K pages.
>    A devmap egress program can grow the head of a redirected frame the
>    same way, up to the source device's frame size, after the MTU check
>    in xdp_ok_fwd_dev() has already run.
>  - stmmac_xdp_xmit_zc(): the length comes from the userspace XSK
>    descriptor, which the XSK core only bounds by the UMEM chunk size
>    (up to PAGE_SIZE).
> 
> In stmmac_xdp_xmit_xdpf(), check the head and every fragment against the
> maximum buffer length for the current descriptor setup. If one does not
> fit, drop the frame and roll back the descriptors already programmed. On
> GMAC4/XGMAC, also reject frames whose total length does not fit in the
> 15-bit TDES3 packet-size field, as a defensive check.
> 
> For AF_XDP zero-copy, dropping single descriptors in the TX loop would
> desynchronize the in-order XSK completion accounting. Instead, refuse in
> stmmac_xdp_enable_pool() any pool whose chunk size is larger than the
> maximum buffer length. Binding then fails with -EOPNOTSUPP, for example
> with 4K chunks on normal descriptors.
> 
> Fixes: be8b38a722e6 ("net: stmmac: Add support for XDP_TX action")
> Fixes: 132c32ee5bc0 ("net: stmmac: Add TX via XDP zero-copy socket")
> Fixes: 74c553648fb8 ("net: stmmac: add XDP multi-buff support for TX side")
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> ---
> Changes in v2:
> - Add missing TX max buffer length check in AF_XDP path.
> - Link to v1: https://lore.kernel.org/r/20261207-stmmac_xdp_tx_unmap_fix-v1-1-061724dd4624@oss.qualcomm.com
> ---
>  drivers/net/ethernet/stmicro/stmmac/common.h      |  3 +++
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 33 ++++++++++++++++++++---
>  drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.c  | 10 +++++++
>  drivers/net/ethernet/stmicro/stmmac/stmmac_xdp.h  |  1 +
>  4 files changed, 44 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
> index a972bee66504..d7eea0629806 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -525,6 +525,9 @@ struct dma_features {
>  #define BUF_SIZE_4KiB 4096
>  #define BUF_SIZE_2KiB 2048
>  
> +/* Maximum frame length encoded in the TDES3 packet size field (GMAC4/XGMAC) */
> +#define STMMAC_TX_MAX_FRAME_LEN	GENMASK(14, 0)
> +
>  /* Power Down and WOL */
>  #define PMT_NOT_SUPPORTED 0
>  #define PMT_SUPPORTED 1
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 39a65e9753ab..e446a289480c 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -5294,19 +5294,31 @@ static unsigned int stmmac_rx_buf2_len(struct stmmac_priv *priv,
>  	return plen > len ? plen - len : 0;
>  }
>  
> +int stmmac_xdp_max_buf_len(struct stmmac_priv *priv)
> +{
> +	if (dwmac_is_xmac(priv->plat->core_type))
> +		return BUF_SIZE_16KiB;
> +
> +	if (!priv->plat->enh_desc)
> +		return BUF_SIZE_2KiB - 1;
> +
> +	return priv->descriptor_mode == STMMAC_RING_MODE ? BUF_SIZE_4KiB
> +							 : BUF_SIZE_8KiB;
> +}

This conflicts with Chen-Yu's work, we shouldn't need to do the "- 1" thing
anymore :

https://lore.kernel.org/netdev/20261208145335.2357050-1-wens@kernel.org/

Can you look at his work see if this works well with this current patch, and
maybe rebase onto that ?

Maxime

