Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FB4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 11:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RIPKDt0n;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=at0WMpgy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:content-type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r+tx5cNWe3yuG5DoVT8ZPhi5ty+SNZ/kjHZ2RX0Vgm0=; b=RIPKDt0n7v6MQ6NByZK7wSh1m3
	TJCDA9wrjEowk9ddRqLMMmhjrpG4SAnZuKqxGwwfw7jMxbvXO2cEW21EMqEWgP18NRGvkADS7R2x0
	sHD2b9CaWj5ZsifKGVDLTGg7tGQ9qs+0irR9QVaVY5d+fGYvDr9ICKgxxmZkb4roOPSfnDlNlu9K1
	TCyMG+6IstCPu6wJrfqCPbfY6/Zc/HoYWCfegkFwBlZqDvgiBuRH8QhdH9PLIn+fZT+lml4217dA4
	X38o+afI8Hai4o1pTZGEdSUcsi7v1YX/XFUkcUAOkgSycuELuKUeI+zDcVyjCL5X9Qsl7mI6w75TL
	xvAH3pXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaWpd-00000005N51-2O4E;
	Mon, 07 Dec 2026 11:24:33 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaWpa-00000005N4c-2CR3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 11:24:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796642670;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r+tx5cNWe3yuG5DoVT8ZPhi5ty+SNZ/kjHZ2RX0Vgm0=;
	b=at0WMpgyfqUSaqhcIGP2i0rWReBb+rwIgaDzk2RjXFLTAY4Z08Y2Vrz8m6YBtyKHYOXWRN
	d9C9ioRdm5f/OoGImpwEma81nJfbCsyV4QS57tuDURyjisTuyv2qrMHWm+AOxq1JaGtc0H
	gSbouMQO94cuoKmW8iJr8qfZAzwJJzo=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-145-BDZeVBSUODqgAEbXp6EwNA-1; Mon,
 7 Dec 2026 11:24:26 +0000
X-MC-Unique: BDZeVBSUODqgAEbXp6EwNA-1
X-Mimecast-MFC-AGG-ID: BDZeVBSUODqgAEbXp6EwNA_1796642663
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5C35E180289B;
	Mon,  7 Dec 2026 11:24:22 +0000 (UTC)
Received: from pabeni-thinkpadp1gen8.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id E22881955D9B;
	Mon,  7 Dec 2026 11:24:14 +0000 (UTC)
From: Paolo Abeni <pabeni@redhat.com>
To: aiyengar1990@gmail.com
Cc: maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	clabbe.montjoie@gmail.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	nb@tipi-net.de,
	rmk+kernel@armlinux.org.uk
Subject: Re: [PATCH net-next v3] net: stmmac: Limit the MTU of normal descriptors to one RX buffer
Date: Mon,  7 Dec 2026 12:22:25 +0100
Message-ID: <20261207112226.39835-1-pabeni@redhat.com>
In-Reply-To: <20261128-sun8i-emac-mtu-limit-v3-1-1ddcb25eba45@gmail.com>
References: <20261128-sun8i-emac-mtu-limit-v3-1-1ddcb25eba45@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: 3rx2UxTT8ixFbAW6R2o8SCoiroamqE8pqYlw3VyQxZY_1796642663
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_032430_674211_F0D9293A 
X-CRM114-Status: GOOD (  29.23  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an AI-generated review of your patch. The human sending this
email has considered the AI review valid, or at least plausible.
Full review at: https://netdev-ai.bots.linux.dev/sashiko/
---
--- Patch [1]: [PATCH net-next v3] net: stmmac: Limit the MTU of normal descriptors to one RX buffer ---
commit fe8b23aaf3c50b0b33015864b6ae5e1e11e7680e
Author: Arun Iyengar <aiyengar1990@gmail.com>

net: stmmac: Limit the MTU of normal descriptors to one RX buffer

This patch adds stmmac_ndesc_max_mtu(), and __stmmac_dvr_probe() now uses
it to cap max_mtu for normal descriptors so that a received frame fits in
one RX buffer. The limit allows for a 16-byte bus word, NET_IP_ALIGN, the
two bytes a Type-1 checksum engine appends, two VLAN tags and the FCS.

Link: https://lore.kernel.org/r/E1vLJcL-0000000ExBL-0GFe@rmk-PC.armlinux.org.uk

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index ca4c7fb11b73f..bf688ee46c841 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -1568,6 +1568,20 @@ static unsigned int stmmac_rx_offset(struct stmmac_priv *priv)
>  	return NET_SKB_PAD + NET_IP_ALIGN;
>  }
>  
> +/* A normal descriptor frame must fit one RX buffer. The DMA writes whole bus
> + * words of up to 16 bytes, from the word that holds the NET_IP_ALIGN offset.
> + * Type-1 checksum engines append two bytes.
> + */

[Severity: Medium]
[Finding: main-1-0]
[Sources: opus-5-5]

This comment states that a normal descriptor frame must fit one RX buffer.
Is that rule only enforced for the 2047-byte buffer used at max_mtu?

For MTUs above 1500, stmmac_change_mtu() rebuilds the rings through
stmmac_setup_dma_desc(). That function sizes the buffer without any of the
slack added here:

drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:stmmac_setup_dma_desc() {
    ...
	len = mtu + ETH_HLEN + 2 * VLAN_HLEN + ETH_FCS_LEN;
    ...
	if (bfsize < BUF_SIZE_16KiB)
		bfsize = stmmac_set_bfsize(len);
    ...
}

stmmac_set_bfsize() returns DEFAULT_BUFSIZE (1536) whenever len <= 1536.
Any MTU up to 1510 therefore gets a 1536-byte buffer, and
ndesc_init_rx_desc() programs RBS1 = min(1536, 2047) = 1536.

Under the same model as stmmac_ndesc_max_mtu(), the usable space in that
buffer is ALIGN_DOWN(1536, 16) - NET_IP_ALIGN, minus 2 with Type-1 COE:

  arm32:              1534 bytes
  arm32 with Type-1:  1532 bytes
  arm64 with Type-1:  1534 bytes

A full-size double-tagged (QinQ) frame is mtu + 26 bytes. It would overflow
RBS1 at MTU 1509-1510 on arm32 and on arm64 with Type-1. On arm32 with
Type-1 it would overflow at MTU 1507-1510.

Single-tagged frames still fit. Arm64 with Type-2 COE is not affected.

When a frame overflows, it spills into the next descriptor, and
ndesc_get_rx_status() discards it:

	if (unlikely(!(rdes0 & RDES0_LAST_DESCRIPTOR))) {
		x->rx_length++;
		return discard_frame | rx_not_ls;
	}

These MTUs are all well below the new max_mtu. Should
stmmac_setup_dma_desc() add the same NET_IP_ALIGN, bus-word and Type-1
slack before calling stmmac_set_bfsize() for normal descriptors?

> +static int stmmac_ndesc_max_mtu(struct stmmac_priv *priv)
> +{
> +	int len = ALIGN_DOWN(BUF_SIZE_2KiB - 1, 16) - NET_IP_ALIGN;

[Severity: Medium]
[Finding: main-7-5]
[Sources: opus-5-5]

This assumes the DMA rounds the receive buffer size down to a 16-byte
boundary. However, the value actually programmed is still 2047:

drivers/net/ethernet/stmicro/stmmac/norm_desc.c:ndesc_init_rx_desc() {
    ...
	bfsize1 = min(bfsize, BUF_SIZE_2KiB - 1);
	p->des1 |= cpu_to_le32(bfsize1 & RDES1_BUFFER1_SIZE_MASK);
    ...
}

The STM32F4 manual, one of those cited in the commit message, gives the DWC
GMAC descriptor rules. RBS1 must be a multiple of 4, 8 or 16 for a 32, 64
or 128-bit bus, even when the buffer address is unaligned. Any other value
gives undefined behaviour.

The commit message also says:

  "the DMA does not always fill the 2047-byte buffer"

So max_mtu is based on how an out-of-spec RBS1 behaved on the tested
parts. The notes list arm32, Type-1, ring mode and dwmac1000 JE as
untested. A variant that handles a misaligned RBS1 differently could
again see frames at max_mtu span two descriptors.

Would programming RBS1 = ALIGN_DOWN(BUF_SIZE_2KiB - 1, 16) = 2032 for
normal descriptors give the same max_mtu with defined hardware behaviour?

> +
> +	if (priv->plat->rx_coe == STMMAC_RX_COE_TYPE1)
> +		len -= 2;
> +
> +	return len - ETH_HLEN - 2 * VLAN_HLEN - ETH_FCS_LEN;
> +}
> +

[ ... ]

> @@ -8315,6 +8329,8 @@ static int __stmmac_dvr_probe(struct device *device,
>  		ndev->max_mtu = XGMAC_JUMBO_LEN;
>  	else if (priv->plat->enh_desc || priv->synopsys_id >= DWMAC_CORE_4_00)
>  		ndev->max_mtu = JUMBO_LEN;
> +	else if (priv->hw->desc == &ndesc_ops)
> +		ndev->max_mtu = stmmac_ndesc_max_mtu(priv);

[Severity: High]
[Finding: main-3-3]
[Sources: opus-5-5]

This is a pre-existing issue, but the new limit (2002 to 2006) is still
above 2000. Can ring mode with normal descriptors still let the DMA write
through a buffer 2 pointer that was never programmed?

For every MTU from 1511 up to the new max_mtu, dma_buf_sz is BUF_SIZE_2KiB,
and ndesc_rx_set_on_ring() arms buffer 2:

drivers/net/ethernet/stmicro/stmmac/descs_com.h:ndesc_rx_set_on_ring() {
    ...
	if (bfsize >= BUF_SIZE_2KiB) {
		int bfsize2;

		bfsize2 = min(bfsize - BUF_SIZE_2KiB + 1, BUF_SIZE_2KiB - 1);
    ...
}

This gives RBS2 = 1. RDES3 holds the buffer 2 pointer, and it is only
written for 16 KiB buffers:

drivers/net/ethernet/stmicro/stmmac/ring_mode.c:refill_desc3() {
    ...
	if (priv->dma_conf.dma_buf_sz == BUF_SIZE_16KiB)
		p->des3 = cpu_to_le32(le32_to_cpu(p->des2) + BUF_SIZE_8KiB);
}

stmmac_init_rx_buffers() has the same check before stmmac_init_desc3(),
and ndesc_ops has no set_sec_addr. RDES3 therefore holds 0 from the zeroed
ring. If hwts_rx_en is set without extended descriptors, it instead holds
the PTP seconds value the hardware wrote there (ndesc_get_timestamp()
reads seconds from des3).

The measurements in the commit message suggest buffer 2 does get used.
Ring mode accepts exactly one bus word more than chain mode: on A20,
2028 + 18 + 2 = 2048 = 2044 + 4, and on g12a, 2030 + 18 = 2048.

On dwmac1000, MTUs from 2001 to max_mtu also set the jumbo enable bit:

drivers/net/ethernet/stmicro/stmmac/dwmac1000_core.c:dwmac1000_core_init() {
    ...
	if (mtu > 2000)
		value |= GMAC_CONTROL_JE;
    ...
}

With JE set, frames up to the 10240-byte watchdog limit reach the DMA.

Could any peer on the link then send a frame longer than buffer 1 and make
the DMA write a bus word to physical address 0, or to an address taken
from a timestamp?

Before this patch, MTUs up to 3712 used a 4 KiB buffer with RBS2 = 2047 and
the same unprogrammed RDES3. The exposure is narrower now but not closed.
The patch notes already list ring-mode RX buffer 2 as an older bug to be
fixed in a separate patch.

Could normal descriptors leave RBS2 = 0 whenever dma_buf_sz is below
16 KiB, or point RDES3 at real memory? Capping max_mtu at 2000 so that JE
stays off would also remove the remote trigger.

>  	else
>  		ndev->max_mtu = SKB_MAX_HEAD(NET_SKB_PAD + NET_IP_ALIGN);
>
-- 
This is an AI-generated review.


