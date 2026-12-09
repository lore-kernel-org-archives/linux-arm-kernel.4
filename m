Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB478606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pdgtTc3m;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQ+AVwAN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FEQz0hg2RKE65E/r8pZhKsKLrY42xvXTiOrwzvmHQ7o=; b=pdgtTc3md3P1RKzfg+DPLIszeA
	2C3VvoRYdqT7A2qiqZ3D3aDcKTgAXIBbb6B78ZPXUp+1+Uq64CSTgkUDGCPuoHJ6O4RAzrK/1LeDW
	6TcvavRQRkQRw3o6ZyD5z2viLIqZ1eOU7ThJX62ylijxaMvCxRSPJdwHSUflT3Q8bhT7Hn3KvqDkN
	yzQP1EH4J0OzrnSTrEwNCGLQ1iLxPtFHirGBW2hMZl6Yh05eKj/vOp3n6ECdCCyZzzwmGKnCCrjUB
	W4xwQLqGyvFVUS4QmFRqiShBIucRlKcFHUc56p+ACPuv7RlRhqThvmsK4d81zjiqbo2H1KrjzQBPk
	VCYNyoKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJfV-0000000CSkF-3zzJ;
	Wed, 09 Dec 2026 15:33:21 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJfT-0000000CSjo-4A13
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:33:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BB8B843682;
	Wed,  9 Dec 2026 15:33:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA0C41F0092B;
	Wed,  9 Dec 2026 15:33:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830399;
	bh=FEQz0hg2RKE65E/r8pZhKsKLrY42xvXTiOrwzvmHQ7o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oQ+AVwANQ81ukyFL6de2kwLda0N7PUrubsJR3gGirYCvtsDw+TnhfA4FLoNI1OBXF
	 SLRASyEZW5x3XIAiUL356khpuvHurA5Qy1VBxHax52I2Drf4AH4PN4o7AZG7JFloEV
	 hawhum3ys8HJUMgDpF1qzLglP14cMQk+eTy1no3uXgTK3lJyh+QNBc/4oyWrpKO/TL
	 DpVGhe3aVBbbhoASm6PhCLU7UAQVop/i9BKDBxfqjo7Y1lTRfTAwEZUi/+e0175CH5
	 bnMxCLfHlXbi4/clsGv20m595/gpvpRS2+xXce3y69tgHa8Po5UobHK7byvHMQyr4d
	 vlI791xz+Ow3Q==
Subject: Re: [PATCH net] net: stmmac: keep RXC running for atomic filter updates
From: netdev-bot+sashiko@kernel.org
To: lorenzo.bianconi@oss.qualcomm.com
Cc: mohd.anwar@oss.qualcomm.com, maxime.chevallier@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, linux@armlinux.org.uk,
 rmk+kernel@armlinux.org.uk, jacob.e.keller@intel.com, netdev@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Date: Wed, 09 Dec 2026 15:33:18 +0000
Message-ID: <179683039826.3148.1823259277098811385@kernel.org>
In-Reply-To: <20261205-stmmac-keep-rxc-running-v1-1-35f8cb71cb98@oss.qualcomm.com>
References: <20261205-stmmac-keep-rxc-running-v1-1-35f8cb71cb98@oss.qualcomm.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] After this patch, the only write that keeps the PHY's RX clock
  running in LPI is a single clear of MMD 3 PCS Control 1 bit 3.0.10…
- [Low] The Fixes: tag names 4218647d4556 ("net: stmmac: convert to
  phylink managed EEE support"), but that commit did not introduce the…
- [Low] The patch adds a comment in stmmac_phylink_setup() saying RXC is
  now always kept running in LPI because stmmac_set_rx_mode() and the…

--

net: stmmac: keep RXC running for atomic filter updates

With this patch, stmmac_phylink_setup() never sets eee_rx_clk_stop_enable,
so the PHY is never allowed to stop RXC during LPI. The VLAN feature check
that used to gate clock stop is dropped. STMMAC_FLAG_RX_CLK_RUNS_IN_LPI is
removed, and so is its qcs404 setting.

> Fixes: 4218647d4556 ("net: stmmac: convert to phylink managed EEE support")

[Severity: Low]
Is this the right commit for the Fixes: tag?

4218647d4556 removed this from stmmac_mac_link_up():

    phy_eee_rx_clock_stop(phy, !(priv->plat->flags &
                                 STMMAC_FLAG_RX_CLK_RUNS_IN_LPI));

and added the equivalent in setup:

    if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI))
        priv->phylink_config.eee_rx_clk_stop_enable = true;

Its own commit message says this makes the phy_eee_rx_clock_stop() call
redundant. So before that commit, PHY RX clock stop in LPI was already
enabled on every platform except qcs404. Older kernels did the same through
phy_init_eee(phy, clk_stop_enable).

The atomic filter and VLAN register write problem in the commit message
seems to predate 4218647d4556. Could backporters read this tag and decide
that trees without 4218647d4556 (6.12, 6.6 and 6.1, for example) are
unaffected?

Those older trees don't have eee_rx_clk_stop_enable, so they would need a
separate backport anyway.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index d32d3e7b1b8c6..4199e3c2d0385 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -1418,12 +1418,11 @@ static int stmmac_phylink_setup(struct stmmac_priv *priv)
>  	/* Stmmac always requires an RX clock for hardware initialization */
>  	config->mac_requires_rxc = true;
>  
> -	/* Disable EEE RX clock stop to ensure VLAN register access works
> -	 * correctly.
> +	/* stmmac_set_rx_mode() and the VLAN filter callbacks run in atomic
> +	 * context and cannot block the PHY RX clock stop, so keep RXC
> +	 * running even in LPI. A platform that has verified its filter
> +	 * programming does not need RXC can re-enable PHY clock stop later.
>  	 */
> -	if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI) &&
> -	    !(priv->dev->features & NETIF_F_VLAN_FEATURES))
> -		config->eee_rx_clk_stop_enable = true;

[Severity: Low]
The new comment says RXC is kept running because of these atomic callbacks.
Three FIXME comments in the same file still describe the problem as open.
This one sits above stmmac_set_rx_mode():

 *  FIXME: This may need RXC to be running, but it may be called with BH
 *  disabled, which means we can't call phylink_rx_clk_stop*().

The same text also appears above stmmac_vlan_rx_add_vid() and
stmmac_vlan_rx_kill_vid().

Should these be updated or removed so they agree with the new comment in
stmmac_phylink_setup()? Nothing sets eee_rx_clk_stop_enable any more, so
every phylink_rx_clk_stop_block() and phylink_rx_clk_stop_unblock() call in
stmmac is now a no-op as well. A later per-platform opt-in would need an
accurate list of the atomic paths that depend on RXC.

[Severity: Medium]
With eee_rx_clk_stop_enable always false, the only write that keeps RXC
running appears to be the one-time clear of CLKSTOP_EN (MMD 3 PCS Control 1
bit 10). That happens at PHY connect, in phylink_bringup_phy():

    ret = phy_eee_rx_clock_stop(phy,
                                pl->config->eee_rx_clk_stop_enable);

phylink_rx_clk_stop_block() and phylink_rx_clk_stop_unblock() check the same
flag, so they no longer reprogram the PHY:

    if (pl->mac_rx_clk_stop_blocked++ == 0 &&
        pl->mac_supports_eee_ops && pl->phydev &&
        pl->config->eee_rx_clk_stop_enable)
        phy_eee_rx_clock_stop(pl->phydev, false);

What happens if the PHY loses its register state across system suspend?

stmmac sets mac_managed_pm, so mdio_bus_phy_resume() and phy_init_hw() are
skipped. phylink_prepare_resume() only calls phy_resume(). The
stmmac_resume()->phylink_resume()->phylink_start()->phy_start() path does
not rewrite CLKSTOP_EN either.

dwmac-rk is one concrete case. rk_gmac_suspend() cuts PHY power when the
device is not a wakeup source:

    if (!device_may_wakeup(dev))
        rk_gmac_powerdown(bsp_priv);

That path ends in rk_phy_powerdown()->regulator_disable().

Suppose the PHY's power-on default for bit 3.0.10 allows clock stop. Could
RXC then stop in LPI again after resume? If so, stmmac_set_rx_mode() and the
VLAN filter callbacks would be back to programming registers with RXC
stopped. Filter updates could be lost, or VLAN add/del could hit the
"Timeout accessing MAC_VLAN_Tag_Filter" failure from c171e679ee66.

Whether this happens depends on the vendor default for that bit. That is
why phylink writes it explicitly at bringup. Before this patch, platforms
with clock stop enabled had RXC stop allowed anyway. So this is a gap in the
fix rather than a new regression.

>  
>  	/* Set the default transmit clock stop bit based on the platform glue */
>  	priv->tx_lpi_clk_stop = priv->plat->flags &

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-stmmac-keep-rxc-running-v1-1-35f8cb71cb98%40oss.qualcomm.com

