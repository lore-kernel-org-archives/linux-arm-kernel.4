Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B956606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 12:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PerA99eT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZErxeob4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cCCDCCjRArF2w5BfeXjwgHpnF0zrxIPpxdXI7SZhYGc=; b=PerA99eTMThJ4aqhzjHKDwHDn1
	rW3fB9Qyp8Rlv5xCURjmcPMLcCW2wF27okx0YdFr+yBiIh6qxBCpD9+nMLf4FEufLJvMWfkneA2mx
	jkenJdfVAWd8j32EaQWXgo5gCY2CJuebsxZ0YAnsJ7U7Bsy9+HzFHLq/3PkZyfc2BLwpkwHyngnw2
	HZZOv9y921rSvOusAKbqF362yQ3+gyjaTViglVYe7RNN8Vtj7bKT7hFNCUwsvjDCdFUdsFUrcfDQM
	bh9BZxd/DbuWWFjLcGKQVQfntAfo6YMZlN7qegD4rNGe/ttg2ORitAdWg2p3iQpmKklIEcU2WI8+U
	gVZkLBGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xciHU-00000004nB0-1QZn;
	Sun, 13 Dec 2026 12:02:20 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xciHS-00000004nAo-0okv;
	Sun, 13 Dec 2026 12:02:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 58EBA4422D;
	Sun, 13 Dec 2026 12:02:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B5B21F01562;
	Sun, 13 Dec 2026 12:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797163336;
	bh=cCCDCCjRArF2w5BfeXjwgHpnF0zrxIPpxdXI7SZhYGc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZErxeob4mdveqUfYr4zphRfO2dYt5lqiMxsdSsKby9IvsjvRSvaPRYedV5N6CjOsS
	 /WlFAVgIiy8yGIlB+2zzxsdahpzyIDgUnXF+A7VVDea6E/lzAtso6CWugtyg7foU+v
	 MBYrQuVlwCx5yQZE8G1wtCtd82hIjcbdPrjEcX5Ib5lp9nttkB7pLiCn9JHySznYhn
	 fJWYWxl8vOvUbUjBEILaGkzhy7krc6cP3g5/p+BvRvC9+i/t9k7fBsV30GhbBmWne+
	 3gmXhf1E3znPb3rSMbVlTAqIw3g1WRsRN1QBt0OGvkD3pmCwn30AeHjbRHZdoEd9YF
	 P5VEwlewDwE2Q==
Subject: Re: [PATCH net] net: stmmac: dwmac-rk: Stop the DMA on shutdown
From: netdev-bot+sashiko@kernel.org
To: alchark@flipper.net
Cc: heiko@sntech.de, maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 roger.chen@rock-chips.com, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com, stable@vger.kernel.org
Date: Sun, 13 Dec 2026 12:02:14 +0000
Message-ID: <179716333487.3136.9692203465452128309@kernel.org>
In-Reply-To: <20261209-rk-dwmac-shutdown-v1-1-e06b63196d3f@flipper.net>
References: <20261209-rk-dwmac-shutdown-v1-1-e06b63196d3f@flipper.net>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix covers only one stmmac platform glue driver, but the
  root cause it names is common to all of them.
- [Medium] rk_gmac_shutdown() closes the interface on every shutdown
  transition, including SYSTEM_POWER_OFF.

--

net: stmmac: dwmac-rk: Stop the DMA on shutdown

This adds a .shutdown callback to the Rockchip stmmac glue driver. The
callback detaches the netdev and closes it if it is running. The aim is
to stop the GMAC receive DMA before kexec hands memory to the next
kernel.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
> index 01fec12aa16af..8cdcad7887e31 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c

[ ... ]

> @@ -1789,6 +1791,18 @@ static int rk_gmac_probe(struct platform_device *pdev)
>  	return devm_stmmac_pltfr_probe(pdev, plat_dat, &stmmac_res);
>  }
>  
> +static void rk_gmac_shutdown(struct platform_device *pdev)
> +{
> +	struct net_device *ndev = platform_get_drvdata(pdev);
> +
> +	/* Stop the DMA before kexec hands its buffers to the next kernel */
> +	rtnl_lock();
> +	netif_device_detach(ndev);
> +	if (netif_running(ndev))
> +		dev_close(ndev);

[Severity: Medium]

This closes the interface on every shutdown, including SYSTEM_POWER_OFF.
Could that break PHY-based Wake-on-LAN from poweroff?

rk_gmac_suspend() keeps the PHY powered when device_may_wakeup() is true,
so WoL is a supported setup on this driver. Before this patch, poweroff
left a PHY armed with "ethtool -s ethX wol g" alone.

The shutdown path now does this:

rk_gmac_shutdown()
  dev_close()
    stmmac_release()            /* via ndo_stop */
      __stmmac_release()        /* phylink_stop(), MAC and DMA stopped */
      phylink_disconnect_phy()
        phy_detach()
          phy_detach_internal()
            phy_device_reset(phydev, 1);

If the board DT describes a PHY reset GPIO, the PHY is left held in reset
and loses its WoL configuration. This only affects PHY-based WoL. MAC PMT
was never armed at shutdown before this patch.

dwmac-motorcomm already handles this case in motorcomm_shutdown():

	wake = system_state == SYSTEM_POWER_OFF && netif_running(ndev) &&
	       (spriv->wolopts & WAKE_MAGIC) && device_may_wakeup(&pdev->dev);

Should this callback check system_state or the WoL configuration too? That
would stop the DMA for kexec and reboot but keep the wake path armed for
poweroff.

> +	rtnl_unlock();
> +}

[Severity: High]

The commit message gives the cause as "nothing else on the platform bus
stops the controller". Doesn't that apply to every stmmac platform glue
driver, and not only to dwmac-rk?

Neither stmmac_platform.c nor stmmac_main.c has a shutdown helper. The
shared probe path only registers a devm remove action, and devm actions
do not run at shutdown:

stmmac_platform.c:devm_stmmac_pltfr_probe() {
	ret = stmmac_pltfr_probe(pdev, plat, res);
	...
	return devm_add_action_or_reset(&pdev->dev, devm_stmmac_pltfr_remove,
					pdev);
}

Under drivers/net/ethernet/stmicro/stmmac/, dwmac-sun8i is the only other
platform glue driver with a shutdown hook. sun8i_dwmac_shutdown() only
calls sun8i_dwmac_exit(). It does not close the netdev or stop the DMA.
dwmac-motorcomm also has a shutdown hook, but it is a PCI driver.

So dwmac-generic, imx, meson8b, qcom-ethqos, stm32, socfpga, starfive,
tegra, mediatek, thead, sun8i and the other glue drivers can still have RX
DMA writing into the next kernel's memory after a kexec without ifdown.

rk_gmac_shutdown() has no Rockchip-specific code. Would a common
stmmac_pltfr_shutdown() in stmmac_platform.c, which glue drivers can set
as their .shutdown, be a better fit than a per-driver callback?

If limiting the fix to Rockchip is intentional, could the commit message
say why, given the Cc: stable tag?

>  static const struct of_device_id rk_gmac_dwmac_match[] = {
>  	{ .compatible = "rockchip,px30-gmac",	.data = &px30_ops   },
>  	{ .compatible = "rockchip,rk3128-gmac", .data = &rk3128_ops },

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-rk-dwmac-shutdown-v1-1-e06b63196d3f%40flipper.net

