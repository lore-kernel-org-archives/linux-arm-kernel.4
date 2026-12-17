Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A05606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 23:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tviXCFcB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWr1M6+h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=34WU0NLFuGF06WOT9p7UNX2iuqV9+wcnw/kS9GZrneA=; b=tviXCFcBQw/PNnx16IazNyDBPm
	9OBjchIHAyZ80chlp+QGsP5n396bNBhfI0oUjqz2kqydPMbiePcbPvqZawc6U5Wt2PB6VaSESYp51
	gWL5tLRGMot0sLEknoTOud8El35ZnP6/bTQzZtTg9xivHNPdVdSelTfJ7EvliPEVfujQWHQSFoWEl
	7ZcDLP5xQJQVSnmgGWAJiscCcPUZb8kYwnFn0mW0X0Uxdi2bwKxqVEc0vLlFPJEvCIgIwMK2WnoA/
	UbDt13GN1KDKYdoF+pyl5DHOOVEBmXfbQh3gWKVZC+G9vG84nasYPM4S67VTfySNY0O1CAZenEvoU
	TrgV3Nbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeL4u-00000000l0Y-0m0l;
	Thu, 17 Dec 2026 23:40:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeL4k-00000000ky7-3K2T
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 23:39:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8C85145D2D;
	Thu, 17 Dec 2026 23:39:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A55411F000DA;
	Thu, 17 Dec 2026 23:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550794;
	bh=34WU0NLFuGF06WOT9p7UNX2iuqV9+wcnw/kS9GZrneA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PWr1M6+hd14yEUBdDjh5L6QXQQ8C/vek2UOCqPRZfGXKcxIdAXp2XUoNkzT7RWGDj
	 Z3E/O7HzSEQifRIZ/agOFRUKDERJ89ujXvPDiPRdKldiBzdr8uLphatsWGGT/U/4tc
	 /ZEgTY8cucvRTG3sdSsWt3KlVO0Fg2+s1QbFye4qRnkcDhr8I3yAcRPRdovvAWKoKO
	 aVmwyUDSczakqq6y2c65kCo+Ugu3pPaXdU7CJJvbcf3l71xnmcQhFnq0QoW1aAq1zQ
	 5E9/DmkB1PFbTVZs+1TsZrmw9VbZlKCcJ64X45cu4WIVbfZjq5pUDjVztKu6BjQGNO
	 X3+2sjzf0ekKA==
Subject: Re: [PATCH net 3/6] net: stmmac: dwmac-sun8i: Fix DMA RX/TX threshold
 comparisons
From: netdev-bot+sashiko@kernel.org
To: wens@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, jernej@kernel.org, samuel@sholland.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 clabbe.montjoie@gmail.com, aiyengar1990@gmail.com, james.hilliard1@gmail.com,
 nb@tipi-net.de
Date: Thu, 17 Dec 2026 23:39:53 +0000
Message-ID: <179755079324.3147.6213822236688454658@kernel.org>
In-Reply-To: <20261214173815.1457826-4-wens@kernel.org>
References: <20261214173815.1457826-4-wens@kernel.org>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message for "net: stmmac: dwmac-sun8i: Fix DMA RX/TX
  threshold comparisons" does not say when the wrong threshold encoding…

--

net: stmmac: dwmac-sun8i: Fix DMA RX/TX threshold comparisons

This commit changes the strict less-than threshold comparisons in
sun8i_dwmac_dma_operation_mode_rx() and sun8i_dwmac_dma_operation_mode_tx()
to less-than-or-equal, with a final else branch for the maximum threshold.
This matches dwmac1000_dma.c. Exact boundary values are no longer shifted
up one step, and values at or above the maximum are no longer programmed
as 0.

> shift exact boundary values (32/64/96 RX, 64/128/192 TX) up by one step
> and leave values at or above the maximum threshold (128 RX / 256 TX)
> programmed as 0 (wrapping EMAC_TX_TH back down to 64 bytes if
> stmmac_bump_dma_threshold() bumps priv->tx_threshold to 256).

[ ... ]

> Fixes: 9f93ac8d4085 ("net-next: stmmac: Add dwmac-sun8i")

[Severity: Low]

This isn't a bug, but could the commit message say when these threshold
values are actually used? The code change itself looks right.

sun8i_dwmac_probe() sets plat_dat->tx_coe = true. Unless
snps,force_thresh_dma_mode is set, stmmac_dma_operation_mode() then picks
SF_DMA_MODE for both directions:

drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:stmmac_dma_operation_mode() {
    ...
	if (priv->plat->force_thresh_dma_mode) {
		rxmode = tc;
	} else if (priv->plat->force_sf_dma_mode || priv->plat->tx_coe) {
		...
		txmode = SF_DMA_MODE;
		rxmode = SF_DMA_MODE;
    ...
}

stmmac_bump_dma_threshold() also returns early in SF_DMA_MODE:

	if (unlikely(thresh == SF_DMA_MODE) || thresh > 256)
		return;

So the wrap back to 64 bytes after a bump to 256 can only happen in forced
threshold mode.

No in-tree Allwinner device tree sets snps,force_thresh_dma_mode. The
property only appears in the testing notes below the --- line, and those
notes will not end up in the git log.

The previous patch in this series, "net: stmmac: dwmac-sun8i: Fix the RX_TH
threshold encoding", says this directly:

    No Allwinner device tree sets it, so no in-tree board is affected.

Would a similar sentence help here, given the Fixes: tag?

Should the message also mention that the programmed values change for
forced threshold users? With the default tc of 64, TX is now programmed to
64 bytes instead of 128, and RX to 64 bytes instead of 96.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214173815.1457826-1-wens%40kernel.org

