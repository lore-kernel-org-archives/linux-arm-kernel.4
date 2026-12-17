Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDFE9606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 23:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xV8TkSWx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NR5yjELV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HZkdygymflBh7K5rqOZcqcFkK1i3+ahFxHi0MrYKn2g=; b=xV8TkSWxKIjc4FzMvZYpGqWcSe
	olt390s3K/hcvX6e7Om4togp9FPw3MqidLsAPhPhWnuSigjOy/rFRKwhZqkd8s2JCblrqDSDmpo6G
	t9XfN3r5W2+SP/2nC5aUJybCSv0HPzZD2JRTF82TGPN7szi+U5pwPR4SUFKZiRNMe6KoprUKz3VWx
	BkUTTRyWIYuWV128t9NsVFI5uxog0LFeoLL1gPyUMQ1I1kRBJQwByhX6ajTGigjY6piWz/G13yTUG
	mrLr9njFdeeXk1agX3O4hClPIhZWfZfHxfrx2yzP6jPiwxR1IHNgbvnRFZTgiOv9iOf7USfRMgaml
	8Tyi00Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeL4u-00000000l1L-20FE;
	Thu, 17 Dec 2026 23:40:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeL4p-00000000kz1-0UCJ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 23:40:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DB8DA42B87;
	Thu, 17 Dec 2026 23:39:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E493F1F000D9;
	Thu, 17 Dec 2026 23:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550798;
	bh=HZkdygymflBh7K5rqOZcqcFkK1i3+ahFxHi0MrYKn2g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NR5yjELVwfHld21pQC2nJ7KDwzL//tdspsuUGtSN067scT1zzLbqOppmLWTkhmR68
	 Dk4kCgYKOiTe5aJIePbRVcTcTYp5VElXZmQPB5I0wjU+auDTACncBA/i1Kz11uA9mr
	 ieE78dolP6b0dPvn6zViZ8Lgm0q2PfVPGiCLbrAcB/H+B7mWjBHVmEUKOJs6Xle6O0
	 FEqo+QTraj+Kl3a0cYVKvddb59LBeDJ2MRqNAdQvpMJh/DImMBwzegUHZEAuY4fGcJ
	 jbSKk3UMduGVMdSMAalGt2oCOR6MNIoNZIr4RWM3Fk+1YNeEdOWzylabDZXFcPTG5U
	 r81j3CQX1igoQ==
Subject: Re: [PATCH net 6/6] net: stmmac: dwmac-sun8i: Bump TX threshold on TX
 underflow
From: netdev-bot+sashiko@kernel.org
To: wens@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, jernej@kernel.org, samuel@sholland.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 clabbe.montjoie@gmail.com, aiyengar1990@gmail.com, james.hilliard1@gmail.com,
 nb@tipi-net.de
Date: Thu, 17 Dec 2026 23:39:57 +0000
Message-ID: <179755079747.3147.9867557229620389301@kernel.org>
In-Reply-To: <20261214173815.1457826-7-wens@kernel.org>
References: <20261214173815.1457826-7-wens@kernel.org>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In sun8i_dwmac_dma_interrupt()
  (drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c), an…
- [Low] The commit message says that before the patch, a TX FIFO
  underflow "caused stmmac to tear down and flush the TX ring via…

--

net: stmmac: dwmac-sun8i: Bump TX threshold on TX underflow

This commit enables EMAC_TX_UNDERFLOW_INT in EMAC_INT_EN. It also makes
sun8i_dwmac_dma_interrupt() return tx_hard_error_bump_tc on a TX FIFO
underflow, so the core bumps the TX threshold. If EMAC_TX_TIMEOUT_INT is
also set, the bump bit is cleared and tx_hard_error is reported instead.

> When operating in TX threshold mode, a TX FIFO underflow therefore
> caused stmmac to tear down and flush the TX ring via stmmac_tx_err()
> without ever bumping priv->tx_threshold, leaving TX stuck at the initial
> 64-byte threshold and repeatedly underflowing on multi-descriptor
> frames.

[Severity: Low]
Is this an accurate description of the behaviour before the patch?

Before this patch, sun8i_dwmac_dma_init() enabled only EMAC_RX_INT and
EMAC_TX_INT in EMAC_INT_EN, and dwmac-sun8i has no host_irq_status op. On
a normal IRQ entry, the EMAC_INT_STA read would also contain EMAC_RX_INT or
EMAC_TX_INT. sun8i_dwmac_dma_interrupt() would then return
handle_rx/handle_tx | tx_hard_error.

stmmac_dma_interrupt() calls stmmac_tx_err() only on an exact match:

	} else if (unlikely(status[chan] == tx_hard_error)) {
		stmmac_tx_err(priv, chan);

In the common case, then, the latched underflow was counted and cleared,
with no teardown and no threshold bump. TX DMA stayed suspended until the
next xmit poll demand. stmmac_tx_err() would only run in edge cases, such
as a spurious IRQ or netpoll, where the underflow bit was the only one
latched.

The "not serviced promptly" sentence seems closer to the real symptom.
Could the commit message be updated so stable backporters see the actual
pre-patch impact?

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index 7c9ef7bb759f0..a6ef64f0be0a8 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c

[ ... ]

> @@ -493,14 +494,16 @@ static int sun8i_dwmac_dma_interrupt(struct stmmac_priv *priv,
>  	if (v & EMAC_TX_BUF_UA_INT)
>  		x->tx_process_stopped_irq++;
>  
> -	if (v & EMAC_TX_TIMEOUT_INT)
> -		ret |= tx_hard_error;
> -
>  	if (v & EMAC_TX_UNDERFLOW_INT) {
> -		ret |= tx_hard_error;
> +		ret |= tx_hard_error_bump_tc;
>  		x->tx_undeflow_irq++;
>  	}
>  
> +	if (v & EMAC_TX_TIMEOUT_INT) {
> +		ret &= ~tx_hard_error_bump_tc;
> +		ret |= tx_hard_error;
> +	}

[Severity: Medium]
What happens here if EMAC_TX_UNDERFLOW_INT and EMAC_TX_TIMEOUT_INT are
latched in the same EMAC_INT_STA read as EMAC_TX_INT or EMAC_RX_INT?

EMAC_TX_TIMEOUT_INT is not enabled in EMAC_INT_EN. However, this handler
still reads and acts on latched status bits, so the timeout can appear
alongside the enabled sources.

On the path stmmac_interrupt()->stmmac_dma_interrupt()->
stmmac_napi_check(..., DMA_DIR_RXTX), v is not masked. This function would
therefore return handle_tx | tx_hard_error or handle_rx | tx_hard_error.

stmmac_dma_interrupt() then does:

	if (unlikely(status[chan] & tx_hard_error_bump_tc)) {
		/* Try to bump up the dma threshold on this failure */
		stmmac_bump_dma_threshold(priv, chan);
	} else if (unlikely(status[chan] == tx_hard_error)) {
		stmmac_tx_err(priv, chan);
	}

The first test fails because the bump bit was just cleared. The second
fails because of the extra handle_* bit. Neither branch runs, and
writel(v, ioaddr + EMAC_INT_STA) has already cleared the status bits.

The poll demand that resumes TX DMA after an underflow is issued only in
stmmac_bump_dma_threshold():

resume:
	/* TX FIFO underflow suspends the TX DMA engine on legacy DWMAC and
	 * sun8i EMAC until a transmit poll demand is issued after clearing
	 * the underflow status bit.
	 */
	stmmac_enable_dma_transmission(priv, priv->ioaddr, chan);

Would TX DMA stay suspended until the next stmmac_xmit() issues a poll
demand? If the ring is full and the queue is stopped, and tx_clean cannot
free enough descriptors to wake it, it looks like only the netdev watchdog
would recover, through a full reset.

The commit message says "without masking a concurrent EMAC_TX_TIMEOUT_INT
hard error". In this case the core's exact-equality check still drops the
hard error, and the bump and resume are skipped as well.

Could the bump and poll demand be kept when the timeout coincides? Or could
the hard error be reported in a way the core honours even when handle_*
bits are set?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214173815.1457826-1-wens%40kernel.org

