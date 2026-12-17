Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C671B606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 23:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZdJk7RiJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbUKX9Na
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r9epxk6gHdc3eiK5ws5hxvjJM71a27M1B3zresre4nk=; b=ZdJk7RiJYdupDHsQiDC5vGTiDE
	ysWX0henWMzxEUEwB4CURn5pVVJlG8FAFcyIHYdQ3YeMLwIbQKz31YRUER9rEa5bT2b4nIYAm4YPk
	KeEVy/9hMIWaovBeindnRSGJASJeeYWxoJC0UIN/8HfJfCjYMBtt5FQUesW6nEasHst4qwaKiV+k8
	73QHktD617lYk46a/j6aWHV7Mcd4/jblZYY7ykchrBMR6uC8/+Wgdn2NAtxTXOvXVe/Zxdfifr4aY
	luKAWHqskk3q01KzgGmfa09rP8tmBCo22Byy8NWwvcN/4V9EsAiF53qTjzSLUWcVij/Q+sePFdKtc
	RB7FE5xQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeL4u-00000000l0z-1Yjy;
	Thu, 17 Dec 2026 23:40:04 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeL4o-00000000kyq-0WKX
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 23:39:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 93605612EE;
	Thu, 17 Dec 2026 23:39:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81E4C1F000D9;
	Thu, 17 Dec 2026 23:39:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550797;
	bh=r9epxk6gHdc3eiK5ws5hxvjJM71a27M1B3zresre4nk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LbUKX9NaYiD+7J2cBILohRzCHkA2vhydoDqyw4rSubJf6D+oj2LwN69WKHHm+dE3Y
	 yCoAKl4AcYJHpsJ9f0yp6gL4bdgdmyLBQ1waG8BYVz4Uj7MiN05IXnb2x5DteKRjag
	 CsqgXVPY9nxxqgkd2ujHh6nxl1ARCQ0QTze/2EH40TLftSM9lYhwR5+yU5lp7OmFqw
	 8Lfudm7+JIpvs/sFlTsakhr8VXMBbJMJtlM0/cFJj4+Dk600FGzjeMkvH1hR+GOw/d
	 dMkcbdiJ11kR5WmomCApE7Adrf/2z1mVNAoU8JgE9S4MXeLk3XEQ1qks6pt6xoq5QX
	 VQ4Xw+rGHJfnA==
Subject: Re: [PATCH net 5/6] net: stmmac: dwmac-sun8i: Serialize RX/TX DMA
 control updates
From: netdev-bot+sashiko@kernel.org
To: wens@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, jernej@kernel.org, samuel@sholland.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 clabbe.montjoie@gmail.com, aiyengar1990@gmail.com, james.hilliard1@gmail.com,
 nb@tipi-net.de
Date: Thu, 17 Dec 2026 23:39:56 +0000
Message-ID: <179755079610.3147.13477860261696430414@kernel.org>
In-Reply-To: <20261214173815.1457826-6-wens@kernel.org>
References: <20261214173815.1457826-6-wens@kernel.org>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] This patch carries `Fixes: 9f93ac8d4085` (the original dwmac-
  sun8i driver, 2017), so stable trees are expected to pick it up.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but EMAC_RX_CTL0
  in dwmac-sun8i is still updated by unlocked read-modify-writes from…

--

net: stmmac: dwmac-sun8i: Serialize RX/TX DMA control updates

This commit renames mac_device_info::irq_ctrl_lock to reg_lock. It then
uses the lock to serialize the read-modify-write updates of EMAC_TX_CTL1
and EMAC_RX_CTL1 in dwmac-sun8i. It also passes struct stmmac_priv to the
enable_dma_transmission DMA op, and changes
sun8i_dwmac_enable_dma_transmission() to set EMAC_TX_DMA_START only when
EMAC_TX_DMA_EN is already set.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
> index a972bee66504b..4e5d0a0b5864b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -641,10 +641,8 @@ struct mac_device_info {
>  	bool additional_32_addr;
>  	bool additional_64_addr;
>  
> -	/* This spinlock protects read-modify-write of the interrupt
> -	 * mask/enable registers.
> -	 */
> -	spinlock_t irq_ctrl_lock;
> +	/* Serializes updates to shared MAC control registers. */
> +	spinlock_t reg_lock;
>  };

[Severity: Medium]
This is a pre-existing issue, not one introduced by this patch. The new
comment does describe more than reg_lock actually covers in dwmac-sun8i,
though. EMAC_RX_CTL0 is still updated by unlocked read-modify-writes from
paths that share no lock:

  sun8i_dwmac_set_mac() sets RECEIVER_EN, and TRANSMITTER_EN in
  EMAC_TX_CTL0. It is called from stmmac_mac_link_up() and
  stmmac_mac_link_down() in the phylink resolve worker.

  sun8i_dwmac_flow_ctrl() sets EMAC_RX_FLOW_CTL_EN. It is called through
  stmmac_mac_link_up()->stmmac_mac_flow_ctrl().

  sun8i_dwmac_rx_ipc_enable() sets EMAC_RX_DO_CRC. It is called through
  stmmac_set_features()->stmmac_rx_ipc() with only rtnl held.

dwmac-sun8i.c:sun8i_dwmac_set_mac() {
    ...
	t = readl(ioaddr + EMAC_TX_CTL0);
	r = readl(ioaddr + EMAC_RX_CTL0);
	...
	writel(t, ioaddr + EMAC_TX_CTL0);
	writel(r, ioaddr + EMAC_RX_CTL0);
}

dwmac-sun8i.c:sun8i_dwmac_rx_ipc_enable() {
    ...
	v = readl(ioaddr + EMAC_RX_CTL0);
	v |= EMAC_RX_DO_CRC;
	writel(v, ioaddr + EMAC_RX_CTL0);
    ...
}

Suppose ndo_set_features runs at the same time as a phylink link-up or
link-down. Can one writer overwrite the bit the other just changed? That
could leave the receiver in the wrong state, or silently turn off RX
checksum checking.

The cover note leaves EMAC_RX_CTL0 to James Hilliard's separate series,
so the fix may come from there. Until it does, should this comment
describe only the registers reg_lock protects today?

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
> index 8d26b43ab2a6a..df7ce8051ff59 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
> @@ -341,7 +341,7 @@ int stmmac_hwif_init(struct stmmac_priv *priv)
>  		needs_setup = false;
>  	}
>  
> -	spin_lock_init(&mac->irq_ctrl_lock);
> +	spin_lock_init(&mac->reg_lock);

[Severity: Low]
This patch carries Fixes: 9f93ac8d4085 ("net-next: stmmac: Add
dwmac-sun8i"), so stable trees back to 2017 may try to pick it up. The
lock it renames and relies on is newer than that. It was added by commit
442a8c68f083 ("net: stmmac: add stmmac_mac_irq_modify()"), and that
commit also added this spin_lock_init().

Stable trees older than 442a8c68f083 have no lock for the sun8i guard()
calls to take. The rename hunks in common.h, hwif.c, dwmac1000_core.c,
dwmac4_core.c, dwxgmac2_core.c and stmmac_fpe.c also won't apply there,
and neither will the enable_dma_transmission signature change.

Could the commit message state this dependency? Splitting the cosmetic
rename into its own patch would also make the backport smaller.

There is also an ordering dependency inside the series. The later commit
"net: stmmac: dwmac-sun8i: Bump TX threshold on TX underflow" carries the
same Fixes tag. It only touches sun8i_dwmac_dma_init() and
sun8i_dwmac_dma_interrupt(), so it will likely apply cleanly to old
trees.

That commit makes sun8i_dwmac_dma_interrupt() return
tx_hard_error_bump_tc. On sun8i, this makes the following hard IRQ path
reachable:

stmmac_dma_interrupt() / stmmac_msi_intr_tx()
  stmmac_bump_dma_threshold()
    stmmac_set_dma_operation_mode()
      sun8i_dwmac_dma_operation_mode_rx()
      sun8i_dwmac_dma_operation_mode_tx()
    stmmac_enable_dma_transmission()

The earlier "net: stmmac: Resume TX DMA after underflow in
stmmac_bump_dma_threshold()" commit does not reach sun8i on its own.
sun8i only returns tx_hard_error_bump_tc after the "Bump TX threshold"
commit.

What happens if a stable tree takes the "Bump TX threshold" commit but
this patch fails to apply? Wouldn't that tree end up with unlocked
EMAC_TX_CTL1 and EMAC_RX_CTL1 read-modify-writes in hard IRQ? It would
also keep the old sun8i_dwmac_enable_dma_transmission(), which sets
EMAC_TX_DMA_EN unconditionally. That is the race this commit says it
closes.

Mainline is not affected, because the series applies in order there.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214173815.1457826-1-wens%40kernel.org

