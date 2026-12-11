Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B2A2606A6A7
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 08:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ybVTxD/Y;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Adhk049n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LrZswDUeldpER0m2cITn9nKQhObCFjqKjFSFA6S0snU=; b=ybVTxD/YP70BAwNlOdjzudV+3j
	9XYAixazlYMLF6gNaI9i7po6owv3WM6LSzC7PrF8mU1DhrjTlQqwEDox+3zfkbYhZ7m1z6ihkiKef
	zOa/YYq0sKgBc4xcdc14s/y/n7o7oWVObm8KaSZlUNSv6LOZtIcngktHrxtbyGKrzHQi6PKS4C+VB
	PXnyeHwhN27QTHUXvKrFdH5zircCxL3HmYzcnad1uct3dcogHIwt5BZVrb5KfbnCGpT74083u2Cg0
	SieUK1xzUKm3kEIwLOhjPaCi5hjBCFdrytVzQu9zslqWZlHLL5VGc+1pzFW5YFaMDtlcU9s1bqWOa
	/4ZU46fA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbw3Y-000000004cz-1VsL;
	Fri, 11 Dec 2026 08:32:44 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbw3S-000000004bI-1fyV
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 08:32:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 96E1F60E0F;
	Fri, 11 Dec 2026 08:32:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D55F1F00A10;
	Fri, 11 Dec 2026 08:32:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796977957;
	bh=LrZswDUeldpER0m2cITn9nKQhObCFjqKjFSFA6S0snU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Adhk049nFqhsZBBHrE+PpboBl4VpAJ3MSjT3oJrAm7pJbKvofr6YcBCMqWHXRg67D
	 824E8OzXWJaogciiHztuRJ9Kl+8JHqb6e3yIuvDSn5oNHL/XQgrJBB7wVeLzb3O41F
	 LZf1WhXFeD350lf2gw6VIUXwLtf7ZipSFxB17oudUujhFCfGIpjet3mjapxfzkBcXT
	 vvoX5Iw+AIfwf8i9RM9H7TeRkwcBKKui3zie7xZG1fy4598qjFSbbfPnuh22e5ZNh/
	 PBiHR8IkwDy0slx3G8r1yEWvuVhIteR8V84gAmGTt7uIl8lGxMOP8IdyysOhBHhWn1
	 zkMNnvxAP3SDQ==
Subject: Re: [PATCH net-next v2 3/3] net: stmmac: motorcomm: mask the MSI
 vector during NAPI
From: netdev-bot+sashiko@kernel.org
To: contact@c127.dev
Cc: kuba@kernel.org, pabeni@redhat.com, edumazet@kernel.org,
 davem@davemloft.net, andrew+netdev@lunn.ch, maxime.chevallier@bootlin.com,
 me@ziyao.cc, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, zhangfeionline@gmail.com
Date: Fri, 11 Dec 2026 08:32:36 +0000
Message-ID: <179697795601.3148.18029619962628994357@kernel.org>
In-Reply-To: <20261208173011.28240-4-contact@c127.dev>
References: <20261208173011.28240-4-contact@c127.dev>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

- [Medium] net: stmmac: mixed TIE and vector masking can leave TX IRQ
  disabled

--

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-motorcomm.c
> @@ -277,6 +279,16 @@ static int motorcomm_setup_irq(struct pci_dev *pdev,
>  		res->irq	= pci_irq_vector(pdev, 5);
>  
>  		plat->flags |= STMMAC_FLAG_MULTI_MSI_EN;
> +
> +		/*
> +		 * The vector mask needs the irq core to resend an MSI raised
> +		 * while the vector is disabled. Without it, keep the glue
> +		 * moderation: turning it off alone lowers TX throughput.
> +		 */
> +		if (IS_ENABLED(CONFIG_HARDIRQS_SW_RESEND))
> +			plat->flags |= STMMAC_FLAG_NAPI_MASK_MSI_VEC;
> +		else
> +			priv->int_moderation = 200;
>  	} else {
>  		dev_info(&pdev->dev, "failed to allocate MSI-X vector: %d\n",
>  			 ret);

[Severity: Medium]
This is the first user of STMMAC_FLAG_NAPI_MASK_MSI_VEC, so it makes
the vector masking paths from earlier in the series reachable. I think
those paths can leave TIE cleared in hardware.

stmmac_tx_timer() still masks TX by clearing DMA_CHAN_INTR_ENA_TIE
whenever ch->tx_vec_masked is false. stmmac_msi_intr_tx() instead masks
the MSI-X vector and sets ch->tx_vec_masked. Consider:

1. A TX completion sets TI, and a TX MSI-X is in flight.
2. stmmac_tx_timer() wins napi_schedule_prep(), sees !tx_vec_masked,
   clears TIE and schedules tx_napi.
3. With napi_defer_hard_irqs and gro_flush_timeout set,
   napi_complete_done() clears NAPIF_STATE_SCHED, arms the NAPI timer
   and returns false. stmmac_napi_poll_tx() does not unmask, so TIE
   stays 0.
4. The in-flight MSI-X arrives. dwmac4_dma_interrupt() reports
   handle_tx because it tests TI without masking by intr_en. So
   napi_schedule_prep() succeeds, and stmmac_napi_mask_irq() sets
   tx_vec_masked and calls disable_irq_nosync(). Both masks are now
   active.
5. When the poll finally completes, stmmac_napi_unmask_vec() re-enables
   the vector and clears tx. stmmac_napi_unmask_irq() then skips
   stmmac_enable_dma_irq(), and TIE is never set again.

After that, TX completions are only reaped by stmmac_tx_timer(). That
is 5 ms by default and up to 100 ms with tx-usecs raised. Completions
stall and the queue can stop until a later timer cycle gets through
without racing another MSI.

The timer path also clears and later restores TIE. That is exactly the
missed-MSI-on-unmask behaviour this patch is trying to avoid on YT6801.

Should stmmac_tx_timer() also use the vector mask when the flag is set?
Or should the unmask path track the DMA mask separately so TIE is
always restored? Either way the fix probably belongs in the core patch
that adds the flag, but this is the patch that turns it on.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208173011.28240-1-contact%40c127.dev

