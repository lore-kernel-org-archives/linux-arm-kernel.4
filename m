Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06622606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 17:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EYs9WTor;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7GSgq5d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HsgXeEnoUTerIQ2MM8SrRbU5yskUjRtb0422D3y4wzI=; b=EYs9WTorKW6xhjAiPanHC1+so2
	8einHExA0mZ/qi1rvGFm0q+JFA3vkSlZ03tbvRwnhQIOUmOGIGYuYt35PBw4Go3DGU+5o+84yt/IZ
	eA1kUfbZBWUzC/WHVSDB2gTplS7YZt9ZDUE4EY7WkmBa9AUKsf1UE+UTx78MQBhhgBNs4Cz04KyMu
	Vmq6WbN0BXa4GEIK1RCj3ahjKasCwgqgkj3/islYDuIfsWbzesWDm56LRx1o5o5i0+ldEbivy4EXX
	8ZbAaSl9rkGM07toJ1p96FzoZzzzjWXntdYi6t0GRig6KPTP8gc/kesfIaZWLULZLH0mMcSJAhCVQ
	uVi4VoYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhs4J-000000017Ma-3N1N;
	Sun, 27 Dec 2026 17:30:03 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhs4B-000000017JR-37Zy
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 17:29:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DED07609E9;
	Sun, 27 Dec 2026 17:29:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B18041F000D9;
	Sun, 27 Dec 2026 17:29:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798392594;
	bh=HsgXeEnoUTerIQ2MM8SrRbU5yskUjRtb0422D3y4wzI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=C7GSgq5dEHgb2Zp+UbwkfIzOxz9+r37eYdr7Pp0f1jh0NRW/xE2PWPpmRozbYfybq
	 1mn0haNXuoNyxAwnUHukBSRJWI+GfFqP0zThZSNqECBCIY+g08wgpJF1EqmiCjFyJU
	 dXkoBADJs97aEybSiSz+bbckbb0hGCbWwEfM+WgCCBrQ6GHBpXsioP/eY9zKc86qhc
	 tW+pyR7XcE1nmEsdbDuFH7nguK/lzq0skvjHA3mMA63DcpVC8b7orKU09n2+9CuBq/
	 xG65UXN14md1Q4mrZj2Q3gwtwhWDIOHaSkFINmt0pfpQzcuy3ibfyCw+eyh1sLLvvs
	 yAwoBaN7S8RDA==
Subject: Re: [PATCH net v2 3/4] net: stmmac: dwmac-sun8i: Fix DMA RX/TX
 threshold comparisons
From: netdev-bot+sashiko@kernel.org
To: wens@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, jernej@kernel.org, samuel@sholland.org,
 andre.przywara@arm.com, linux-sunxi@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, clabbe.montjoie@gmail.com,
 aiyengar1990@gmail.com, james.hilliard1@gmail.com, nb@tipi-net.de
Date: Sun, 27 Dec 2026 17:29:53 +0000
Message-ID: <179839259326.179043.10056790647081914772@kernel.org>
In-Reply-To: <20261223170835.89622-4-wens@kernel.org>
References: <20261223170835.89622-4-wens@kernel.org>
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message cites a TX failure path that cannot occur on
  dwmac-sun8i.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but a TX FIFO
  underflow on dwmac-sun8i never raises the programmed EMAC_TX_TH…

--

net: stmmac: dwmac-sun8i: Fix DMA RX/TX threshold comparisons

This commit changes the RX and TX DMA threshold comparisons in dwmac-sun8i
from strict less-than to less-than-or-equal, with a final else branch for the
maximum threshold. Exact boundary values are no longer shifted up by one step,
and values at or above the maximum no longer wrap to the 0 encoding. With
snps,force_thresh_dma_mode and the default tc = 64, TX now programs 64 bytes
instead of 128 and RX programs 64 bytes instead of 96.

> and leave values at or above the maximum threshold (128 RX / 256 TX)
> programmed as 0 (wrapping EMAC_TX_TH back down to 64 bytes if
> stmmac_bump_dma_threshold() bumps priv->tx_threshold to 256).

[Severity: Low]
This isn't a problem in the code, but can stmmac_bump_dma_threshold() ever be
reached on dwmac-sun8i?

Its callers in stmmac_main.c only call it when the status contains
tx_hard_error_bump_tc or tx_err_bump_tc:

stmmac_dma_interrupt() and stmmac_msi_intr_tx()
    require tx_hard_error_bump_tc

stmmac_tx_clean()
    requires tx_err_bump_tc

The sun8i interrupt handler reports an underflow as plain tx_hard_error:

drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c:sun8i_dwmac_dma_interrupt()
	if (v & EMAC_TX_UNDERFLOW_INT) {
		ret |= tx_hard_error;
		x->tx_undeflow_irq++;
	}

The normal descriptor ops used by sun8i return plain tx_err from
ndesc_get_tx_status() in norm_desc.c, so stmmac_tx_clean() doesn't request a
bump either.

The TX wraparound itself looks real, but it seems to need the driver to probe
with module parameter tc >= 256 and snps,force_thresh_dma_mode set.

Could the commit message name that trigger instead? As written, it also
implies that sun8i raises the threshold automatically after a TX underflow.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index 90d0b3822cbd0..5936b6af44828 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c

[ ... ]

> @@ -589,13 +589,13 @@ static void sun8i_dwmac_dma_operation_mode_tx(struct stmmac_priv *priv,
>  	} else {
>  		v &= ~EMAC_TX_MD;
>  		v &= ~EMAC_TX_TH_MASK;
> -		if (mode < 64)
> +		if (mode <= 64)
>  			v |= EMAC_TX_TH_64;

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
sun8i recover from a TX FIFO underflow by raising EMAC_TX_TH?

As noted above, sun8i_dwmac_dma_interrupt() in dwmac-sun8i.c and
ndesc_get_tx_status() in norm_desc.c never return the bump_tc flags. The
threshold programmed from tc at probe then stays in place however often the
FIFO underflows.

The existing tx_hard_error recovery also looks mostly ineffective here.
sun8i_dwmac_dma_init() doesn't enable the underflow interrupt:

	writel(EMAC_RX_INT | EMAC_TX_INT, ioaddr + EMAC_INT_EN);

An underflow is then normally noticed only alongside an RX or TX completion,
when handle_rx or handle_tx is also set in the status. In that case the
equality test in stmmac_dma_interrupt() fails and stmmac_tx_err() is skipped:

drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:stmmac_dma_interrupt()
		} else if (unlikely(status[chan] == tx_hard_error)) {
			stmmac_tx_err(priv, chan);
		}

This patch increases the exposure. With snps,force_thresh_dma_mode and the
default tc = 64, the comparison above now selects 64 bytes where the old code
selected 128. There is no automatic step-up if 64 bytes is too low for the
memory latency of a given board.

The later commit "net: stmmac: Resume TX DMA after underflow in
stmmac_bump_dma_threshold()" in this series only changes stmmac.h and
stmmac_main.c, so its resume logic doesn't appear to be reached on sun8i.

Should sun8i_dwmac_dma_interrupt() return tx_hard_error_bump_tc for
EMAC_TX_UNDERFLOW_INT, as dwmac_dma_interrupt() does for DMA_STATUS_UNF, and
should the underflow interrupt be enabled as well?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223170835.89622-1-wens%40kernel.org

