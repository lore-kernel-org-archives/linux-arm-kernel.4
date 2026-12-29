Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAFC8606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 10:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AzDeQaM6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MR2LL2Hk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lJ7+0Rt3ury6gHJ1ScKCMKIuj7dP++Bu+JsNZyUPxAk=; b=AzDeQaM6FloW5n+fCHQxRZkSXe
	Pg/3YXOB4K2oZ79MICPT2azfQnRqZXzqvHlrqXA+aJfNHg5f3Fh3GmYt7AI7iwhL6Gcfu58Sj11QC
	0RIiPkme4aOzzIeNC0etdnCUmDjU8enAl/fdnjumV8hCYVhe/aasnx/2PTuMSsSeXHh7YYJ5VqS6P
	IBqCROWrlQzH5ave+E9CNLQzvEgJ+fWMp5vtXdQAIY23hbxoGXaPSnBQI1BcBxowXtiwdeWWvI4DR
	FQvn4EDb7edoSWC9ks72eVWIWNuOCtGsKA7TLHS2YjXFpa6OHmqAY5l6mofgQVkQKf0FaGqY3d5qB
	QwsH1f6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiUfX-00000003ngV-0k5E;
	Tue, 29 Dec 2026 10:43:03 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiUfW-00000003ngO-08Q6
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 10:43:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3B3F2600DC;
	Tue, 29 Dec 2026 10:43:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 562A71F000D9;
	Tue, 29 Dec 2026 10:42:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798540980;
	bh=lJ7+0Rt3ury6gHJ1ScKCMKIuj7dP++Bu+JsNZyUPxAk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MR2LL2Hkv7CwGhQoUqczLJ/2Ef7Exrn8PRb4EzA1IF+HAm6xjoE0YIUcE6xYJgKqC
	 LU+Vg6DqoSg55QqRuYlJwtVH2AvU8qmMVe/WIwDgpg0XKXY5Oy+TZTX6IvDbi+8/+U
	 rUIk++lnehDzylbQ/BocTYTV9Ojk4wPr6rBVuluip+fxitHVApOTXyh4YT5xF7fhw+
	 R46XNKLHSENnei+uPR1Q/qpYsOOHAVV2PWhs+Jzy/Cxz25Spo8XIgB70eehIqAlJE0
	 QDbQCyRwMocuZIwF6vyDbzZTU4bfngFEWKfCELtk5vIbYpwk12tct3+Q1N6y6cDA5U
	 cIuNDKpHXUjOQ==
Subject: Re: [PATCH net v9 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
From: netdev-bot+sashiko@kernel.org
To: hongmei.xu@oss.qualcomm.com
Cc: mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, brgl@kernel.org,
 bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux@armlinux.org.uk, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, fancer.lancer@gmail.com,
 yong.liang.choong@linux.intel.com, vee.khee.wong@linux.intel.com,
 andrew@lunn.ch, netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
 bpf@vger.kernel.org
Date: Tue, 29 Dec 2026 10:42:58 +0000
Message-ID: <179854097889.2435140.13947464375205690153@kernel.org>
In-Reply-To: <20261225-stmmac-safety-fixes-v9-1-5545d6eacf21@oss.qualcomm.com>
References: <20261225-stmmac-safety-fixes-v9-1-5545d6eacf21@oss.qualcomm.com>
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The new pre_reset hook can silently skip the loopback it exists
  to enable, so the DMA reset timeout this patch claims to fix stays…

Unanswered issues:
- [Low] The comment above `plat_dat->clks_config = ethqos_clks_config;`
  in ethqos_scmi_setup() (dwmac-qcom-ethqos.c:851-862) is out of date…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  stmmac_reset_subtask() consumes STMMAC_RESET_REQUESTED, blocks on…

--

net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error

This commit adds a pre_reset hook to plat_stmmacenet_data, which
stmmac_reset() calls right before the DMA soft reset. The Qualcomm ETHQOS
glue driver uses it to enable the SGMII loopback and
RGMII_CONFIG_FUNC_CLK_EN, so that an RX clock is present when dev_close() and
dev_open() run back to back after a safety error.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index d24509a4b4d7f..7968b6445292d 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -632,6 +632,23 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
>  	ethqos_pcs_set_inband(ethqos, interface == PHY_INTERFACE_MODE_SGMII);
>  }
>  
> +/* The DMA soft reset needs an RX clock. When the external PHY provides
> + * none (e.g. CDR not yet locked right after serdes_powerup()),
> + * needs_sgmii_loopback platforms rely on the SGMII TX-to-RX loopback.
> + * ethqos_mac_finish_serdes() disables the loopback and only a runtime
> + * resume enables it again, which a quick close/open does not go through.
> + * Enable it, together with the functional clock, before every DMA reset.
> + * On other platforms this only sets RGMII_CONFIG_FUNC_CLK_EN again.
> + */

[Severity: Low]
This isn't a runtime bug, but should the older comment in ethqos_scmi_setup()
in dwmac-qcom-ethqos.c be updated to mention pre_reset?

That comment sits above the clks_config assignment and describes runtime
resume plus one explicit call at probe as the full scheme, with only the very
first reset as a gap:

	 * Register clks_config to run on every subsequent runtime resume,
	 * which stmmac performs after the power domains are on but before
	 * serdes_powerup() and the DMA reset. This alone isn't enough for
	 * the very first reset done from stmmac_open(), though: probe()
	[ ... ]
	plat_dat->clks_config = ethqos_clks_config;

The new comment says a quick close/open does not go through a runtime resume,
so later resets were not covered by that scheme either.

The comment in ethqos_clks_config() about preventing the DMA reset timeout
also doesn't mention that pre_reset now sets the same bits.

The explicit probe-time call still looks necessary to balance the
ethqos_clks_disable() devm action, so only the comments would need to change.

> +static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
> +{
> +	struct plat_stmmacenet_data *plat = priv->plat;
> +	struct qcom_ethqos *ethqos = plat->bsp_priv;
> +
> +	qcom_ethqos_set_sgmii_loopback(ethqos, true);

[Severity: High]
Can this call silently do nothing on a needs_sgmii_loopback platform, leaving
the DMA reset timeout reachable?

qcom_ethqos_set_sgmii_loopback() in dwmac-qcom-ethqos.c returns early based on
ethqos->phy_mode:

	if (!ethqos->data->needs_sgmii_loopback ||
	    (ethqos->phy_mode != PHY_INTERFACE_MODE_2500BASEX &&
	     ethqos->phy_mode != PHY_INTERFACE_MODE_SGMII))
		return;

ethqos_mac_finish_serdes() overwrites that field with whatever interface
phylink passes in, without validating it:

	ethqos->phy_mode = interface;

That value can be PHY_INTERFACE_MODE_NA. In
drivers/net/phy/aquantia/aquantia_main.c, aqr_gen1_read_status() reports it
when the PHY system side still reads off after the poll timeout:

	case MDIO_PHYXS_VEND_IF_STATUS_TYPE_OFF:
	default:
		phydev->link = false;
		interface = PHY_INTERFACE_MODE_NA;
		break;

If phylink is restarted in that state, for example by a jumbo MTU change,
could this happen?

stmmac_change_mtu()
  __stmmac_open()
    phylink_start()
      phylink_mac_initial_config()
        link_state = pl->phy_state;       <- interface is NA
        phylink_major_config()
          ethqos_mac_finish_serdes()      <- phy_mode becomes NA

When the link later returns at 2500BASEX, phylink_resolve() in
drivers/net/phy/phylink.c compares against pl->link_config.interface, which
never changed from 2500BASEX:

	if ((mac_config && link_state.interface != pl->link_config.interface) ||
	    (!disabled && pl->force_major_config)) {

So no major config runs and phy_mode stays NA.

The next safety error dev_close()/dev_open() would then reach the soft reset
without the loopback. If the external PHY gives no RX clock at that point,
the reset times out and stmmac_open() fails before phylink_start(), so
mac_finish never gets a chance to repair phy_mode.

The runtime resume path uses the same helper, so it would skip the loopback
too.

How often the PHY system side reads off at a link transition could not be
determined from the source.

Would it make sense to gate the loopback on the fixed board interface
(plat->phy_interface), or to avoid storing a non-SerDes mode in
ethqos_mac_finish_serdes()?

> +	ethqos_set_func_clk_en(ethqos);
> +}

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
> index c0560109c90a7..0723589664604 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
> @@ -102,6 +102,9 @@ int stmmac_reset(struct stmmac_priv *priv)
>  	struct plat_stmmacenet_data *plat = priv->plat;
>  	void __iomem *ioaddr = priv->ioaddr;
>  
> +	if (plat && plat->pre_reset)
> +		plat->pre_reset(priv);
> +

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can the
safety error recovery path that leads here race with an interface down or a
driver unbind?

stmmac_reset_subtask() in stmmac_main.c consumes the request bit, waits for
RTNL, and then closes and reopens the device without rechecking its state:

	if (!test_and_clear_bit(STMMAC_RESET_REQUESTED, &priv->state))
		return;
	[ ... ]
	rtnl_lock();
	[ ... ]
	dev_close(priv->dev);
	dev_open(priv->dev, NULL);

If another task holding RTNL brings the interface down while the worker is
waiting, dev_close() does nothing and dev_open() brings an administratively
down interface back up.

For driver removal, stmmac_dvr_remove() in stmmac_main.c only drains the work
in destroy_workqueue(), after phylink and MDIO are gone:

	unregister_netdev(ndev);
	[ ... ]
	phylink_destroy(priv->phylink);
	stmmac_pcs_clean(ndev);
	stmmac_mdio_unregister(ndev);
	[ ... ]
	destroy_workqueue(priv->wq);

__dev_open() in net/core/dev.c checks netif_device_present() but not
reg_state, so it does not reject the unregistered netdev.

Could this sequence then use priv->phylink after it is freed?

CPU1 (service_task)                  CPU2 (driver unbind)
stmmac_reset_subtask()
  clears STMMAC_RESET_REQUESTED
                                     stmmac_dvr_remove()
                                       unregister_netdev()
                                         takes RTNL
  rtnl_lock() waits
                                         closes device, drops RTNL
  dev_close() does nothing
  dev_open()
    stmmac_open()
                                       phylink_destroy()
      uses priv->phylink

Would a netif_running() check after rtnl_lock(), plus cancelling service_task
before phylink_destroy(), close this race?

>  	if (plat && plat->fix_soc_reset)
>  		return plat->fix_soc_reset(priv);
>  

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225-stmmac-safety-fixes-v9-0-5545d6eacf21%40oss.qualcomm.com

