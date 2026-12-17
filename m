Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1189606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 23:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hk6hS1qC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D/SsMRr7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fC8X8EBOLvNUaLhmsUNSDUaC5+cXV6h4pDhBW0ml+cE=; b=hk6hS1qCLvAyump1TftNOkZOUj
	4GX2BIeOHVHRWh1U/u5nLPLGqs4K5rCFgIN2qD79htZJc5Ub+u++Wb2kzXgQ+Xpc63c9MRsAYMdKy
	CVK5+ISuow2geOljlBAzdfGX3XJTqZr3rodDw8KG2HC0Tj1GNKpfEKLagG+Lqfs5KN5JH+XM6hrFU
	GFt7uhSUIy362d4uPl8Lvvi06hmpse0Ky/OLM1pBikhHwY+6UHKdsJY4UfPkL1mvtMDBczkNXsTBM
	Pt4hM/cea7qioZjvKAJx/imRj8Zid1rq1hGw6wrvYIs8jFbrsD4CVDO2nD3uj7uApF/d9W8qGVqsn
	kU5dknJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeL4u-00000000l0i-16uK;
	Thu, 17 Dec 2026 23:40:04 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeL4n-00000000kyQ-0xQr
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 23:39:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3746A60626;
	Thu, 17 Dec 2026 23:39:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 134DE1F000DA;
	Thu, 17 Dec 2026 23:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550795;
	bh=fC8X8EBOLvNUaLhmsUNSDUaC5+cXV6h4pDhBW0ml+cE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=D/SsMRr7GJza5CK5oHXQhDedxOs2bzqiLJtWM5O5kbXLbzH0OKqQe90gf0uHIIfQO
	 Cb6SculCxa2refVeXR8iTfXe0ztZgMtj7iQaVQ58QNvc3HgOVuV45bNWtgwe5BF4no
	 RhZwxqheyF7pTBGeJOkcLDUdFzF6Hd42n92e9A1aRyQiF8Nievz+rR108bZBSNJl+D
	 sRaLjiDCVjp7IRNWlREWa3UZiuwirGPyRAOiMoDcZDvjgeo0yqxYdnZZbRuEOfEvTx
	 picE4VFJJ9WmNWecIqRe2wJSUl2p1KwOj/9DJxcPupeQsq2ENeW5SC5WuFW4gj+4TF
	 fXfCq9m1nLNQA==
Subject: Re: [PATCH net 4/6] net: stmmac: Resume TX DMA after underflow in
 stmmac_bump_dma_threshold()
From: netdev-bot+sashiko@kernel.org
To: wens@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, jernej@kernel.org, samuel@sholland.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 clabbe.montjoie@gmail.com, aiyengar1990@gmail.com, james.hilliard1@gmail.com,
 nb@tipi-net.de
Date: Thu, 17 Dec 2026 23:39:54 +0000
Message-ID: <179755079462.3147.7831494781670334921@kernel.org>
In-Reply-To: <20261214173815.1457826-5-wens@kernel.org>
References: <20261214173815.1457826-5-wens@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: stmmac: TX DMA resumed before enh_desc_get_tx_status()
  flushes TX FIFO

--

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -2840,6 +2840,13 @@ static void stmmac_bump_dma_threshold(struct stmmac_priv *priv, u32 chan)
>  		stmmac_set_dma_operation_mode(priv, thresh, SF_DMA_MODE, chan);
>  
>  	priv->tx_threshold[chan] = thresh;
> +
> +resume:
> +	/* TX FIFO underflow suspends the TX DMA engine on legacy DWMAC and
> +	 * sun8i EMAC until a transmit poll demand is issued after clearing
> +	 * the underflow status bit.
> +	 */
> +	stmmac_enable_dma_transmission(priv, priv->ioaddr, chan);
>  }
>  
>  /**

[Severity: Medium]
On cores using enh_desc_ops, doesn't this resume TX DMA before the
driver has finished handling the underflow?

stmmac_dma_interrupt() and stmmac_msi_intr_tx() call
stmmac_bump_dma_threshold() from hard IRQ context, right after
stmmac_napi_check() schedules TX NAPI. With this change the poll
demand goes out from the IRQ handler, before stmmac_tx_clean() has
looked at the descriptor that underflowed. TX DMA then leaves SUSPEND
and starts fetching the next queued descriptors into the TX FIFO.

When stmmac_tx_clean() later reaches the underflowed descriptor,
enh_desc_get_tx_status() sees ETDES0_UNDERFLOW_ERROR and calls
dwmac_dma_flush_tx_fifo(), which sets DMA_CONTROL_FTF. By then the
FIFO may already hold data for the frames that were just resumed, so
the flush can throw them away. Any frame that comes back with
ETDES0_FRAME_FLUSHED then triggers another dwmac_dma_flush_tx_fifo().

This hits legacy DWMAC with enhanced descriptors in threshold mode,
which looks like the RK3328 setup used for testing, whenever more
descriptors are queued behind the one that underflowed. The result is
dropped or truncated frames rather than a crash.

Was the FIFO flush in enh_desc_get_tx_status() taken into account
here? Should the poll demand be issued only after the flush, for
example from the TX clean path once the underflowed descriptor has
been processed? Or is the flush in the status path no longer needed
now that DMA is resumed from the IRQ handler?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214173815.1457826-1-wens%40kernel.org

