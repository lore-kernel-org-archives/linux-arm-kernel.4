Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF189606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 15:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PCDOibvQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4N+uCzE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+k632SDi2ZW2xYbXEF3m1TTQ3iXgNXz9xc0jGJA58f0=; b=PCDOibvQyP+7hiY6xwnLvKHvnz
	4C3EroTld84J0NAkt0ji2z0qxtj35+WBuC3H7E9yl/DaiTlYYkv2TOmKJLDR56znvSl1HVlhlgKpo
	jLPIpNswbrTEXdHL5v9RqjcUntgg8G93/GEr+rknatFn6qbU0OgpvoREfad4QqZhZvjGEKqZ31Ssg
	zVFYXafUw2VJx8eGj/AOT5qDavW+7nrAI/vuZR3azVQQwde8UP6RUAxczAyfyti36KEHvIVPX+M7S
	OfbCq1hkkrHW3vACVfPfue+IECNZ73dG+MjNZ93pz7/aNeibzHKRiUHPl3jXB5eU788bT2yYS1axz
	yF3SiYWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgO2K-0000000Dhbs-0wir;
	Wed, 23 Dec 2026 15:13:53 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgO2A-0000000DhbR-2R3p
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 15:13:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EE7814146F;
	Wed, 23 Dec 2026 15:13:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FEE71F000D9;
	Wed, 23 Dec 2026 15:13:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798038821;
	bh=+k632SDi2ZW2xYbXEF3m1TTQ3iXgNXz9xc0jGJA58f0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=L4N+uCzEp/PQuwrYk9M4kZCoksSyOtRLFwM+YOf1A7/XkOhPbnxampXu56usGoDwr
	 q8pNR1Nrx3nbJ9dCWZlC54jqKk3Rgnb8IpNaitBPEqfh3NlIgcQ1IVYNQOJtWbsUlv
	 xKeWX98TCIc+enasQydTKUMmOTTJa6Y3jIRUBA7nTlC+dhYIUpmW7FYqM+N/DeiO08
	 L4smorw3UD7CMHwZW7S89meyo/eff1/Oa8cdH5+6PQTJZFzlccoIma2sG9igz36c/R
	 fHjE/rsLPl/qqZArEMojqD+KuU/Eg6Kc92WMgW+/D7z7emfBKn8LDvNWwLNZJrmj7e
	 8ycj/qOKMx9ew==
Subject: Re: [PATCH v7 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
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
 andrew@lunn.ch, netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
 bpf@vger.kernel.org
Date: Wed, 23 Dec 2026 15:13:39 +0000
Message-ID: <179803881974.179043.3418396988199386561@kernel.org>
In-Reply-To: <20261218-stmmac-safety-fixes-v7-1-389c805d33e1@oss.qualcomm.com>
References: <20261218-stmmac-safety-fixes-v7-1-389c805d33e1@oss.qualcomm.com>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message does not explain the real precondition for the
  failure, and part of its wording is wrong.
- [Low] The comment added above qcom_ethqos_dma_pre_reset() (dwmac-qcom-
  ethqos.c:635-639) says that "QCOM GMAC4 DMA soft reset requires an…

--

net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error

This adds a pre_reset hook to plat_stmmacenet_data. stmmac_reset() calls
it before the DMA soft reset. The Qualcomm ETHQOS glue uses the hook to
enable SGMII TX-to-RX loopback and the functional clock, so the DMA reset
no longer times out after safety error recovery does
dev_close()/dev_open().

> After a functional safety error (TXUES), stmmac_reset_subtask() performs
> dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
> the SerDes. When dev_open() calls stmmac_reset() shortly after
> serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
>
> Add a new pre_reset hook to plat_stmmacenet_data, and assign callback
> in Qualcomm ETHQOS glue driver implementing pre-reset setup (SGMII loopback
> and function clock enable), and performing the pre-reset check in
> stmmac_reset() before the actual DMA reset in stmmac core.

[Severity: Low]
Does this description leave out the real precondition for the timeout?

ethqos_mac_finish_serdes() turns the loopback off on every phylink major
config:

ethqos_mac_finish_serdes() {
    ...
	qcom_ethqos_set_sgmii_loopback(ethqos, false);
    ...
}

Before this patch, the only runtime path that turned it back on was
ethqos_clks_config(true). That function is only reached through
stmmac_runtime_resume()->stmmac_bus_clks_config().

stmmac_release() drops its reference with the asynchronous
pm_runtime_put(). stmmac_reset_subtask() then calls dev_open() right after
dev_close():

	dev_close(priv->dev);
	dev_open(priv->dev, NULL);

The device usually never runtime suspends in between, so no resume runs.
This path then runs with the loopback still off from the last mac_finish:

stmmac_open()->__stmmac_open()->stmmac_hw_setup()->
    stmmac_init_dma_engine()->stmmac_reset()

Could the commit message mention this runtime PM dependence? It could
also say what was incomplete in the Fixes: target 3c466d6537b9, rather
than only the PHY CDR lock.

The subject and body also tie the problem to TXUES safety errors. The hook
is called from the generic stmmac_reset(), though, so it runs on every DMA
reset. That includes any quick close/open, stmmac_resume(), and possibly
stmmac_change_mtu() via __stmmac_release()/__stmmac_open(). Should the
description reflect this wider scope?

The phrase "performing the pre-reset check in stmmac_reset()" also seems
off. plat->pre_reset() only writes registers and doesn't check anything.

Finally, the hook is installed for RGMII-only compatibles too, where it
only sets RGMII_CONFIG_FUNC_CLK_EN again. That looks harmless, since the
bit is already set after the POR writes and nothing clears it. Could the
commit message say so?

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index d24509a4b4d7f..6596b5b9d74ca 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -632,6 +632,20 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
>  	ethqos_pcs_set_inband(ethqos, interface == PHY_INTERFACE_MODE_SGMII);
>  }
>  
> +/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGMII
> + * TX-to-RX loopback) when the external PHY clock is unavailable (e.g. after
> + * a safety error brings the link down). Without this loopback, the DMA
> + * reset bit never auto-clears and the reset times out.
> + */

[Severity: Low]
This isn't a bug, but this comment reads as if all QCOM GMAC4 hardware
needs the loopback.

qcom_ethqos_probe() installs qcom_ethqos_dma_pre_reset() for every
compatible. However, qcom_ethqos_set_sgmii_loopback() returns early unless
needs_sgmii_loopback is set:

	if (!ethqos->data->needs_sgmii_loopback ||
	    (ethqos->phy_mode != PHY_INTERFACE_MODE_2500BASEX &&
	     ethqos->phy_mode != PHY_INTERFACE_MODE_SGMII))
		return;

Only emac_v4_0_0_data (sa8775p) and emac_v4_0_0_scmi_data (sa8255p) set
that flag. On other GMAC4 variants such as emac_v3_0_0_data (sc8280xp),
the hook only sets RGMII_CONFIG_FUNC_CLK_EN.

Commit 3c466d6537b9 limited the loopback to sa8775p-ride-r3 on purpose,
because its AQR115C PHY gives no RX clock at reset time. Could the comment
say that only platforms with needs_sgmii_loopback need the loopback?

> +static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
> +{
> +	struct plat_stmmacenet_data *plat = priv->plat;
> +	struct qcom_ethqos *ethqos = plat->bsp_priv;
> +
> +	qcom_ethqos_set_sgmii_loopback(ethqos, true);
> +	ethqos_set_func_clk_en(ethqos);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-stmmac-safety-fixes-v7-0-389c805d33e1%40oss.qualcomm.com

