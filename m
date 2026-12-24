Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C266D606A333
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 03:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pOgE/UaH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fd3a6jB6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9T9rbeKaRRTrF2/FjPxysVe+zQjyjp47QKI9/7wnctg=; b=pOgE/UaHP82Hli4KfPqWkfRegk
	fjUhU/HK4bALfopIK3wLURen+uuooipdStZhYW2cWXqlONw5epnprBfYAwmR7mYqbBDUGmqMrmDXq
	WRTZJJnkOQETWZJJYcrb5wBlAbOmFAVPgJvOD1l7uy/VZ8JgszYenko96mZT4abnAdYNqToC5FwMO
	t75L44qykFJCO2CTBG9Cz0Ji8ukpETkqMHp2DAvtauX9oRejxQWPTTEDiHXk8SkV7Eb746kShkSO3
	MU+KgmjXDNwEZGLDy8qAC1lZ28jnvmLNyX67mx1PAncI9lqcmVwrbQYdsYNnh20LWGjktK59Ky+kt
	XKmZyheg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZia-0000000ENuI-2vnd;
	Thu, 24 Dec 2026 03:42:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZiP-0000000ENsA-3JI4
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 03:42:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D882143410;
	Thu, 24 Dec 2026 03:42:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7B991F000DA;
	Thu, 24 Dec 2026 03:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083724;
	bh=9T9rbeKaRRTrF2/FjPxysVe+zQjyjp47QKI9/7wnctg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Fd3a6jB6ulvJouR7B48dVsuBM2oFXxPzBbm9wzSXMV6AmKWSs7sEdWQ3bcSxfvq2L
	 m2kwFeo7Vu8bx5ZFhGufo2WqFjdE0EEzjZSJhXNSG/IveBfF1IrE8OTIsWs2/cqKVA
	 uxLua2gAH3wlhthqB6FvLylRScV63HTSBvguHErCg3fSQI7vrXFQNoHyRJqAqEQtGa
	 9sfyAVa6nUUOin+qgAgG/P7P5WQoNlDnWI4r4V8ec8LXNESTk2pWvGzRncz28dElad
	 cdvQoF6zPHwvhtnlALTNoY/CxncewK/KbzkTaUc6oDdKlvS2XhnUNLdJyk9YqdMdS/
	 G63WF6Xs9dkHg==
Subject: Re: [PATCH net-next v7 5/7] net: stmmac: dwmac-sun8i: serialize
 receive control updates
From: netdev-bot+sashiko@kernel.org
To: james.hilliard1@gmail.com
Cc: netdev@vger.kernel.org, maxime.chevallier@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
 clabbe.montjoie@gmail.com, willemb@google.com, boon.leong.ong@intel.com,
 kuba@kernel.org, cfsworks@gmail.com, o.rempel@pengutronix.de,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Date: Thu, 24 Dec 2026 03:42:03 +0000
Message-ID: <179808372323.179043.2228533745422115217@kernel.org>
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-5-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-5-7caa457267d8@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The new comment on struct mac_device_info::reg_lock
  (drivers/net/ethernet/stmicro/stmmac/common.h:656) says the lock…

--

net: stmmac: dwmac-sun8i: serialize receive control updates

This patch takes the per-MAC spinlock around the EMAC_RX_CTL0/EMAC_TX_CTL0
read-modify-writes in sun8i_dwmac_set_mac() and sun8i_dwmac_flow_ctrl().
This keeps an XDP-triggered MAC stop/start from undoing the negotiated RX
pause setting. It also renames irq_ctrl_lock to reg_lock and removes the
file-level "no locking is necessary" note from dwmac-sun8i.c.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
> index cc59293fae40c..443f45b1a9258 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -653,10 +653,8 @@ struct mac_device_info {
>  	bool additional_32_addr;
>  	bool additional_64_addr;
>
> -	/* This spinlock protects read-modify-write of the interrupt
> -	 * mask/enable registers.
> -	 */
> -	spinlock_t irq_ctrl_lock;
> +	/* Protects interrupt enables and sun8i RX/TX control RMWs. */
> +	spinlock_t reg_lock;

[Severity: Low]
Is this comment broader than what the lock actually covers?

In dwmac-sun8i.c, reg_lock is only taken around the EMAC_TX_CTL0 and
EMAC_RX_CTL0 read-modify-writes in sun8i_dwmac_set_mac() and
sun8i_dwmac_flow_ctrl().

The other sun8i TX/RX control registers, EMAC_TX_CTL1 and EMAC_RX_CTL1,
are still read-modify-written without reg_lock. For example, in
sun8i_dwmac_dma_start_tx():

    v = readl(ioaddr + EMAC_TX_CTL1);
    v |= EMAC_TX_DMA_START;
    v |= EMAC_TX_DMA_EN;
    writel(v, ioaddr + EMAC_TX_CTL1);

The same unlocked pattern shows up in
sun8i_dwmac_enable_dma_transmission(), sun8i_dwmac_dma_stop_tx(),
sun8i_dwmac_dma_start_rx(), sun8i_dwmac_dma_stop_rx(),
sun8i_dwmac_dma_operation_mode_rx() and
sun8i_dwmac_dma_operation_mode_tx().

A later patch in the series adds sun8i_dwmac_set_rx_all(), which does an
EMAC_RX_CTL1 read-modify-write. It relies on RTNL rather than reg_lock, and
this comment is still the same at the end of the series.

This patch also removes the file-level note in dwmac-sun8i.c:

    /* General notes on dwmac-sun8i:
     * Locking: no locking is necessary in this file because all necessary locking
     *		is done in the "stmmac files"
     */

Together, the new comment and the removed note suggest that reg_lock now
covers every sun8i RX/TX control read-modify-write.

Could the comment name only the RX_CTL0/TX_CTL0 enable and flow-control
updates, so a later change doesn't assume the CTL1 registers are protected?

>  };
>
>  struct stmmac_rx_routing {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8%40gmail.com

