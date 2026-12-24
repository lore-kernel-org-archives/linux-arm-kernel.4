Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CB2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 03:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FTnSkUbz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZGqelFI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0W1S7JXljr4H8BBjMPwzS2NGD/uL+csVDOseKXcsz7Y=; b=FTnSkUbzlxpC3lxIQm0W8XUpKZ
	+M4J2v6jGSaFy/TUB/bjMOM6wR13PRdBfFFrj3rqHfcAFAEs4eYpGWHC/6USDXg8OBXPAFvpkpkLu
	KbR4zae6hJussU34nUZwwz4VrVXGJyZXw81aPHk3WnDHDBdVLXMlIeMPlWSNvGyizzncB8oiqiBQZ
	UWmgo4VRXNXbbegP6BZggy/bAiyRJfXxS1loBaVOQCz/bHfr+fWFV4e1c2QjUPpFp943FN1Q4WJ/b
	fmwzhK4LFT0D9Bz5ZKg6bT8XxGyj6Ko/Pmr+zWk5BetaKbP72INh/OrJvYVQyXA7wRY945zX9621f
	z+NA6Hiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZia-0000000ENuf-3nBa;
	Thu, 24 Dec 2026 03:42:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZiS-0000000ENt0-1RMs
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 03:42:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1DA9343CDB;
	Thu, 24 Dec 2026 03:42:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9C1F1F000DA;
	Thu, 24 Dec 2026 03:42:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083728;
	bh=0W1S7JXljr4H8BBjMPwzS2NGD/uL+csVDOseKXcsz7Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IZGqelFIotTLXUX0obQ0DqTC5V6xnY1mMnm/jBxinredFiadUCITMzYdTEMfW9BvO
	 8QQC2Wr50InCMlWurkr623I4YmswSGLPS/jqlxos30NhXhffTICIo0cENj4ysCAScq
	 ul5sETFmlQzXqZKy4LJ3aA4fA1YfTPY3PRuV0F4ity/ip+BDARszbgikd5GTbq6yPU
	 brCxz2Kze7+9aojNDQ/7iicORMtXpNbEysi4KKybxcSJdzvp/zJ2YKt1Nkl/70HzJG
	 h38jZdUv48Hxr5I9BRk0cUoej3Z170Qx5zNtjPVOpBrGV6IpIeG4kUx6gt0l1gnYeB
	 sE4/Hu7eYtkuA==
Subject: Re: [PATCH net-next v7 7/7] net: stmmac: dwmac-sun8i: support ethtool rx-all
From: netdev-bot+sashiko@kernel.org
To: james.hilliard1@gmail.com
Cc: netdev@vger.kernel.org, maxime.chevallier@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
 clabbe.montjoie@gmail.com, willemb@google.com, boon.leong.ong@intel.com,
 kuba@kernel.org, cfsworks@gmail.com, o.rempel@pengutronix.de,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Date: Thu, 24 Dec 2026 03:42:06 +0000
Message-ID: <179808372650.179043.8290679959419916330@kernel.org>
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-7-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-7-7caa457267d8@gmail.com>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

- [Medium] sun8i_dwmac_rx_status() in
  drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c now returns…

--

net: stmmac: dwmac-sun8i: support ethtool rx-all

This commit adds ethtool rx-all support to the sun8i dwmac glue. Runt
forwarding in RX_CTL1 now follows NETIF_F_RXALL, and a new set_rx_all
callback toggles it at runtime. sun8i_dwmac_rx_status() now returns
rx_error_frame instead of discard_frame for runts and for frames with
wire errors that are at least ETH_HLEN + ETH_FCS_LEN bytes long.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index f01cbf56a537b..ad6ffdc5b2931 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c

[ ... ]

> @@ -1152,8 +1170,12 @@ static int sun8i_dwmac_rx_status(struct stmmac_extra_stats *x, struct dma_desc *
>  		x->rx_desc++;
>  		return discard_frame;
>  	}
> -	if (unlikely(runt || (status & wire_errors)))
> -		return discard_frame;
> +	if (unlikely(runt || (status & wire_errors))) {
> +		/* Keep a complete Ethernet header after stripping the FCS. */
> +		if (len < ETH_HLEN + ETH_FCS_LEN)
> +			return discard_frame;
> +		return rx_error_frame;
> +	}

[Severity: Medium]
With rx-all enabled, can this deliver frames that the MAC cut short?

The wire_errors mask in sun8i_dwmac_rx_status() includes
RDES0_RECEIVE_WATCHDOG and RDES0_COLLISION:

	const u32 wire_errors = RDES0_CRC_ERROR | RDES0_MII_ERROR |
				RDES0_RECEIVE_WATCHDOG | RDES0_COLLISION |
				RDES0_LENGTH_ERROR;

In the Synopsys RDES0 layout in descs.h, RDES0_RECEIVE_WATCHDOG (BIT(4))
means the receive watchdog expired and the frame was cut short. I could
not find Allwinner documentation that confirms the bit means the same
thing on the sun8i EMAC. If it does, a cut-off frame that fits in the RX
buffer passes the fits check and reaches this point as rx_error_frame.
That can happen with a 2K/4K bfsize and an MTU above 1500.

With NETIF_F_RXALL set, stmmac_rx_discard() lets the frame through.
stmmac_rx() then always strips the FCS:

		/* ACS is disabled; strip manually. */
		if (likely(!(status & rx_not_ls)))
			len -= ETH_FCS_LEN;

stmmac_rx_zc() does the same. A truncated frame has no FCS at its end.
Would this remove 4 bytes of real payload?

This also seems to conflict with the commit message:

    Allow packet captures to see complete frames that the sun8i MAC
    forwards with wire errors. [ ... ] Incomplete frames and DMA errors
    still require a drop.

It also conflicts with the comment on rx_error_frame in common.h:

	/* Complete frame with a wire error, deliverable only with RXALL. */
	rx_error_frame = 0x20,

Should the watchdog bit, and possibly the collision bit, stay on the
discard_frame path?

Separately, the commit message says:

    Mark these frames, including runts, as errored with an unverified
    checksum so stmmac can deliver them when rx-all is enabled.

Runts shorter than ETH_HLEN + ETH_FCS_LEN are still dropped here even
with rx-all enabled. The code comment explains why, but the commit
message does not. Could the message mention this limit?

>  
>  	/* Only a checked IP frame is eligible for CHECKSUM_UNNECESSARY. */
>  	if (!(status & RDES0_FRAME_TYPE) || (status & (csum_mask | RDES0_DRIBBLING)))

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8%40gmail.com

