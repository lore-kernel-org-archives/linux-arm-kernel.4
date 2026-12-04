Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20650606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 07:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qctlSAek;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNddoJL9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YYXXNeQ6E8JL0umgTRGa/Jqxij1nTWEA7JJg8YIch7Y=; b=qctlSAekySFCaA7RJQTuzQyPK6
	VPRa+i7l7BZwdK7jPDFcJxWHTEbLFXm8ixrBXk4ov4TNxoX1XpGmCOp58slWxhkwKWo+XuYzo+xQK
	nbF3FYBxnitK5oEx+zS3tHsEnLWMMx+FTfJ4qhjz74oHgfRqUlYysnbuwRO7h2KCQIgQEmJcajUDK
	CrhhJUKLhbArIeGg8Plag47CUHRvCXZhdn/gelU/Vsgk7iImVhK5B6pz9RL0i/QlPC8dwjcxQYHh1
	dxZx36QW+MsRIuI9mvJqWKD7K7+rJQ38//gs5j/9dHL80tR3L/mmPWKXwjwiM7dQyV/NEbaRDFoFM
	LFtdZirg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOAd-0000000H2O4-0ODP;
	Fri, 04 Dec 2026 07:57:31 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOAS-0000000H2Nh-2Rjt
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 07:57:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AC8DA605EA;
	Fri,  4 Dec 2026 07:57:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3949C1F000C2;
	Fri,  4 Dec 2026 07:57:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796371039;
	bh=YYXXNeQ6E8JL0umgTRGa/Jqxij1nTWEA7JJg8YIch7Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cNddoJL9ttAnSReNF40vc8NKb0+pbA9NYj8HaWvHS/EFR3pAVUIJcJD2RCge1Wetu
	 EpgLn1YaXV6OaHpfUl/WrMrtQdWcGjBIW7kwzNvbBeb0VBJk08mWQvwdrKyMOVHBAW
	 ATyvy4TJTCyt090ceCs9vu1Ssm8CSjKEU+l8fUkH1WpHs1N8l82R/vDwZsgFPl5z/x
	 ExTVzez4SeNG9QKddympqR7s6+HAcrUm46sASsnX0bzEtR5xn1gYvjY7QZ94je1epp
	 E4EewDl1LNAu1pfO47SIx2zQo2Mi02pQ15ebuF5RnPas6SZFfWTlw7qKn+5yiJtnR8
	 3mRJCYFD4O0MA==
Subject: Re: [PATCH net-next] net: stmmac: dwmac-sun8i: set the RX FIFO flow
 control in the RX mode setup
From: netdev-bot+sashiko@kernel.org
To: maxime.chevallier@bootlin.com
Cc: andrew+netdev@lunn.ch, kuba@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 linux@armlinux.org.uk, lorenzo.bianconi@oss.qualcomm.com, nb@tipi-net.de,
 thomas.petazzoni@bootlin.com, alexis.lothore@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Date: Fri, 04 Dec 2026 07:57:17 +0000
Message-ID: <179637103775.3146.6270261810238093842@kernel.org>
In-Reply-To: <20261203073137.958539-1-maxime.chevallier@bootlin.com>
References: <20261203073137.958539-1-maxime.chevallier@bootlin.com>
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

- [Medium] The patch changes behaviour without saying so, and the commit
  message is inaccurate.
- [Low] The commit fixes a race that commit 22fc89783468 ("net: stmmac:
  dwmac-sun8i: emit pause frames when the RX FIFO fills") introduced,…

--

net: stmmac: dwmac-sun8i: set the RX FIFO flow control in the RX mode setup

This patch moves the EMAC_RX_CTL1 RX FIFO flow control threshold setup
out of sun8i_dwmac_flow_ctrl() and into
sun8i_dwmac_dma_operation_mode_rx(). The flow control path then no longer
does a read-modify-write of the register that also holds the RX DMA
start/enable bits. The thresholds and EMAC_RX_FIFO_FLOW_CTL are now set
unconditionally.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index 613199da57c1b..5a660d22b219f 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> @@ -562,6 +562,12 @@ static void sun8i_dwmac_dma_operation_mode_rx(struct stmmac_priv *priv,
>  		else if (mode < 128)
>  			v |= EMAC_RX_TH_128;
>  	}
> +
> +	v &= ~(EMAC_RX_FLOW_CTL_TH_ACT | EMAC_RX_FLOW_CTL_TH_DEACT);
> +	v |= EMAC_RX_FIFO_FLOW_CTL |
> +	     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_ACT, EMAC_RX_FLOW_CTL_TH_2K) |
> +	     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_DEACT, EMAC_RX_FLOW_CTL_TH_4K);

[Severity: Medium]
Is this change in behaviour intended? Before this patch,
sun8i_dwmac_flow_ctrl() cleared EMAC_RX_FIFO_FLOW_CTL unless fc & FLOW_TX
was set:

    v &= ~(EMAC_RX_FIFO_FLOW_CTL | EMAC_RX_FLOW_CTL_TH_ACT |
           EMAC_RX_FLOW_CTL_TH_DEACT);
    if (fc & FLOW_TX)
        v |= EMAC_RX_FIFO_FLOW_CTL | ...

Now this code always sets the bit, and the clear mask here does not
include it. sun8i_dwmac_flow_ctrl() also no longer touches EMAC_RX_CTL1.
The only thing that clears the bit is the writel(0, ioaddr + EMAC_RX_CTL1)
in sun8i_dwmac_dma_reset(), and stmmac_hw_setup() sets it again right
after.

When TX pause is disabled (ethtool -A tx off, or a link partner without
pause support), only EMAC_TX_FLOW_CTL_EN in EMAC_TX_FLOW_CTL now gates TX
pause.

If the sun8i EMAC does not gate RX FIFO threshold flow control on
EMAC_TX_FLOW_CTL_EN, could the MAC now send pause frames in full duplex,
or apply back-pressure in half duplex, while TX pause is off?

The other Synopsys cores do set the equivalent bit unconditionally in the
rx mode path (DMA_CONTROL_EFC in dwmac1000, MTL_OP_MODE_EHFC in dwmac4,
XGMAC_EHFC in dwxgmac2). I couldn't find anything showing that the
Allwinner EMAC behaves the same way.

The commit message also says:

    Let's move the threshold setup in the DMA configuration path, making it
    the only piece of code that touches this register. This is OK, as we
    just set the thresholds, we don't change the FC status.

EMAC_RX_FIFO_FLOW_CTL looks like an enable bit rather than a threshold.

sun8i_dwmac_dma_reset(), sun8i_dwmac_dma_start_rx() and
sun8i_dwmac_dma_stop_rx() also still write EMAC_RX_CTL1, for example:

sun8i_dwmac_dma_start_rx() {
    v = readl(ioaddr + EMAC_RX_CTL1);
    v |= EMAC_RX_DMA_START;
    v |= EMAC_RX_DMA_EN;
    writel(v, ioaddr + EMAC_RX_CTL1);
}

Could the commit message say that the flow control path no longer writes
EMAC_RX_CTL1, and mention the EMAC_RX_FIFO_FLOW_CTL change?

[ ... ]

> @@ -774,17 +780,6 @@ static void sun8i_dwmac_flow_ctrl(struct mac_device_info *hw,
>  		v &= ~EMAC_RX_FLOW_CTL_EN;
>  	writel(v, ioaddr + EMAC_RX_CTL0);
>  
> -	v = readl(ioaddr + EMAC_RX_CTL1);
> -	v &= ~(EMAC_RX_FIFO_FLOW_CTL | EMAC_RX_FLOW_CTL_TH_ACT |
> -	       EMAC_RX_FLOW_CTL_TH_DEACT);
> -	if (fc & FLOW_TX)
> -		v |= EMAC_RX_FIFO_FLOW_CTL |
> -		     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_ACT,
> -				EMAC_RX_FLOW_CTL_TH_2K) |
> -		     FIELD_PREP(EMAC_RX_FLOW_CTL_TH_DEACT,
> -				EMAC_RX_FLOW_CTL_TH_4K);
> -	writel(v, ioaddr + EMAC_RX_CTL1);
> -

[Severity: Low]
This isn't a bug, but this removes the EMAC_RX_CTL1 read-modify-write that
commit 22fc89783468 added. The commit message already names that commit
as the source of the race. Should this carry a Fixes: tag?

Fixes: 22fc89783468 ("net: stmmac: dwmac-sun8i: emit pause frames when the RX FIFO fills")

The race comes from the phylink resolve worker calling
stmmac_mac_link_up()->stmmac_mac_flow_ctrl()->sun8i_dwmac_flow_ctrl()
without rtnl. That path can run at the same time as
sun8i_dwmac_dma_start_rx() or sun8i_dwmac_dma_stop_rx(), which modify the
same register.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261203073137.958539-1-maxime.chevallier%40bootlin.com

