Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6CEF606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 07:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=reP1Eu8v;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gC8Ap9fu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nTpALvGUKAat4zKeNXDQns1bzbVMjSP32id3RkXiAh0=; b=reP1Eu8vcBn8yXQkYmKmZWXYt/
	WkhooENUJQpYuOfbY3iazA9jKsxOdR5AS58jaUJKLNh+caioketkChps44NodpHsvL2QC3QKu0vW5
	Tyg4hdMAlK9xDsth8XxbdEl5a728uxsMTvn7bCZDUGmNK+ifqToAED0Zu3hvSiEd9IbeawaMihMeq
	F3z6ayUv5fs2pQgwR/wVi9Bsg44HQGY9zvo0DyZVCLkklzhmOmpOz2EQGLwf7MPNPyIKD6lwqORei
	ng3hsndHZG0dAg7hZ9WkWM494iCRp0CUTlgiKMwhE84/omgUvs3UGo288af47L2dTzggSHZG87Kdx
	3O7gWdlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYIj-00000007PT9-3W9E;
	Mon, 21 Dec 2026 07:59:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYIi-00000007PSa-0rZp
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 07:59:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9BA9961B29;
	Mon, 21 Dec 2026 07:59:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C19EC1F000D9;
	Mon, 21 Dec 2026 07:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839959;
	bh=nTpALvGUKAat4zKeNXDQns1bzbVMjSP32id3RkXiAh0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gC8Ap9fupgzR3eYzbitPYS6U+EAgVkhZZnA8TX9XEIgjGwbGuhlJKDMlPjRUmjW0M
	 av0ihNCfu833171Jm1X+XBbHblkukVPXZ9TZyDDsX/8mzJh39lhaqZtXdLWpIUmH9z
	 zKcC5ECg+egjeBGMZZc7r6qWN6doBN6LhIe3b89rDpSgx4UWsZDfmqTETLewBm+sFO
	 6qzo5K1ZcpX6WpQ8fisIRRdFgRm3xRfdryPX+ETvsAillvxD24jH3Xx6qyIPJEG2vE
	 B5DjYxW/A7FAYWVoxeKoYjEAEADCcHf+o2lkZQuP2HolfGVyBanAvCL0y2w6eZrXTM
	 5HU/3cSE81zvg==
Subject: Re: [PATCH v6 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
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
Date: Mon, 21 Dec 2026 07:59:17 +0000
Message-ID: <179783995732.3147.10385315819650287785@kernel.org>
In-Reply-To: <20261217-stmmac-safety-fixes-v6-1-faa1ed842f2e@oss.qualcomm.com>
References: <20261217-stmmac-safety-fixes-v6-1-faa1ed842f2e@oss.qualcomm.com>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message understates where the fix applies and
  misdescribes what the code does.
- [Low] After this patch, the comment in ethqos_scmi_setup() (dwmac-qcom-
  ethqos.c lines 848-859) no longer explains why the code is there.

--

net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error

This patch adds a pre_reset hook to plat_stmmacenet_data, and
stmmac_reset() calls it before the DMA reset. The Qualcomm ETHQOS glue
uses the hook to turn on SGMII TX-to-RX loopback and the functional
clock. Without this, the DMA soft reset can time out when the SerDes has
just been powered back up after a safety error triggered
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
Is the safety error path the only way to reach this timeout? Two
userspace paths do the same release/open back to back:
stmmac_reinit_ringparam() (ethtool -G) and stmmac_reinit_queues()
(ethtool -L).

stmmac_reinit_ringparam()
    if (netif_running(dev))
        stmmac_release(dev);
    ...
    if (netif_running(dev))
        ret = stmmac_open(dev);

Both paths run the same sequence: serdes_powerdown(), serdes_powerup(),
then stmmac_reset(). By then ethqos_mac_finish_serdes() has already
cleared the SGMII loopback.

stmmac_release() drops its runtime PM reference with the asynchronous
pm_runtime_put(). stmmac_open() takes it back right away with
pm_runtime_resume_and_get(). So ethqos_clks_config(true) never runs in
between.

The new hook in stmmac_reset() covers these paths too. The only caller
of stmmac_reset() is stmmac_init_dma_engine(), so the hook runs before
every DMA reset on every ETHQOS variant. That includes RGMII-only parts,
where qcom_ethqos_set_sgmii_loopback() returns early and only
RGMII_CONFIG_FUNC_CLK_EN gets set.

Could the commit message mention these other paths? Someone bisecting an
ethtool -G or -L "Failed to reset the dma" failure could then find this
fix.

Also, plat->pre_reset() returns void and only writes two wrapper
registers. Would "pre-reset setup" be more accurate than "performing
the pre-reset check"?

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
> +static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
> +{
> +	struct plat_stmmacenet_data *plat = priv->plat;
> +	struct qcom_ethqos *ethqos = plat->bsp_priv;
> +
> +	qcom_ethqos_set_sgmii_loopback(ethqos, true);
> +	ethqos_set_func_clk_en(ethqos);
> +}

[Severity: Low]
This isn't a bug, but should the comment in ethqos_scmi_setup() be
updated? It still says the explicit ethqos_clks_config() call is what
sets up the wrapper before the first DMA reset:

drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c:ethqos_scmi_setup() {
    ...
	 * whether the device has already gone through one real suspend/resume
	 * cycle in the meantime. Call it here explicitly so the wrapper is
	 * always configured before the first DMA reset regardless of that
	 * timing.
	 */
	plat_dat->clks_config = ethqos_clks_config;

	ret = ethqos_clks_config(ethqos, true);
    ...
}

With this patch, stmmac_reset() sets the SGMII loopback and FUNC_CLK_EN
bits through pre_reset before every DMA reset. That guarantee now comes
from the hook. The rgmii_base mapping and the link_clk handling in
clks_config are still needed.

Neither comment mentions the other mechanism. Could the ethqos_scmi_setup()
comment point to pre_reset, or the new comment mention the older path?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e%40oss.qualcomm.com

