Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6084E606A6B3
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 00:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i+Xr72WH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IeUksQSt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PTMAs4EXX2scuOJzbpa6bEoyLl2eCiGYd1L7h5sY40c=; b=i+Xr72WHufoSOrHkMJgPdaEF08
	d/q7cXT6xgJAREXoT4RoKcYMK0TNLdd7NHjW2DxEtNu8ih8V4mBqGRwzQwddSu7tE9PcBLcZa3E/J
	JO5CuFU8hh/Vuf3pgpF1Jbug8CXQKxTt+vK0GmOk/ecVEg84TDESBRNPkjrwDVpxdvaBq1aaAOBNk
	Djurg1z0Y8/87Dm6BQqB3xwxSSBdJTYtzFb143ER9VtsFFgt1nxrtGWo8LTgWIejI2wX8vMfxAeli
	Lz2YYHRsli3XeZjp0BQwQn3niABHYJCjoWwVJ1gPE0PHeYYXGxXD4cMqYUtCQxY4hqNg7g60LCL4t
	BP7XClmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5D0-00000005Va5-14cc;
	Sun, 20 Dec 2026 00:55:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5Ct-00000005VYT-0IBv
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 00:55:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A8991429FD;
	Sun, 20 Dec 2026 00:55:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 324FC1F000E4;
	Sun, 20 Dec 2026 00:55:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728122;
	bh=PTMAs4EXX2scuOJzbpa6bEoyLl2eCiGYd1L7h5sY40c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IeUksQStVTo/FzugspHtowu8r/lkj9vOIb8XnhK3aCpf3Nf/G2JMhet5NC2WHJSTO
	 z03KwjDYlxrFsshPpDQt8565lX65D66pqr9+pVn9b98sJMkQJc3JyYb0QUoi3L6ApX
	 rIoSUcqz/i84YsMcrnuuSrJmRhx9CMFrNKkU2THA4MQ80/WzuIHwINoKuALw8c4VcA
	 8cw4AtDjLeHVC7KiwvYQ0zorJHt4OBWmROgKW/yVZbtJ93RZ+l3aG/rRpq9PjRSzgZ
	 v5jZgGlZBWsycrTa2lw5pzMqAO73Vo/sMi2Ql0OaGlo8gFN3Fw2w0p2nFrt780nciI
	 OB82LfRNJYZZA==
Subject: Re: [PATCH net-next v6 08/10] net: stmmac: qcom-ethqos: add
 per-platform NOC clock voting
From: netdev-bot+sashiko@kernel.org
To: mohd.anwar@oss.qualcomm.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, afd@ti.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, richardcochran@gmail.com, andersson@kernel.org,
 konradybcio@kernel.org, alexandre.torgue@foss.st.com, peppe.cavallaro@st.com,
 joabreu@synopsys.com, maxime.chevallier@bootlin.com,
 mcoquelin.stm32@gmail.com, lorenzo.bianconi@oss.qualcomm.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Date: Sun, 20 Dec 2026 00:55:20 +0000
Message-ID: <179772812077.3147.7136277062070432947@kernel.org>
In-Reply-To: <20261218-shikra_ethernet-v6-8-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-8-c0f7e076b0b3@oss.qualcomm.com>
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

- [Medium] net: stmmac: qcom-ethqos: stmmaceth clocked without VDD_CX OPP
  vote

--

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -725,18 +730,62 @@ static int ethqos_mac_finish_serdes(struct net_device *ndev, void *priv,
>  	return ret;
>  }
>  
> +static int qcom_ethqos_set_opp(struct qcom_ethqos *ethqos,
> +			       unsigned long requested_freq)
> +{
> +	struct device *dev = &ethqos->pdev->dev;
> +	unsigned long freq = requested_freq;
> +	struct dev_pm_opp *opp;
> +	int ret;
> +
> +	opp = dev_pm_opp_find_freq_floor_indexed(dev, &freq, 0);
> +	if (IS_ERR(opp)) {
> +		ret = PTR_ERR(opp);
> +		dev_err(dev, "Failed to find AXI NOC OPP: %d\n", ret);
> +		return ret;
> +	}
> +
> +	ret = dev_pm_opp_set_opp(dev, opp);
> +	dev_pm_opp_put(opp);
> +
> +	return ret;
> +}
> +
>  static int ethqos_clks_config(void *priv, bool enabled)
>  {
>  	struct qcom_ethqos *ethqos = priv;
>  	int ret = 0;
>  
>  	if (enabled) {
> +		if (ethqos->num_noc_clks) {
> +			ret = qcom_ethqos_set_opp(ethqos, ULONG_MAX);
> +			if (ret) {
> +				dev_err(&ethqos->pdev->dev,
> +					"NOC OPP set failed: %d\n", ret);
> +				return ret;
> +			}
> +		}
> +
>  		ret = clk_prepare_enable(ethqos->link_clk);
>  		if (ret) {
>  			dev_err(&ethqos->pdev->dev, "link_clk enable failed\n");
> +			if (ethqos->num_noc_clks)
> +				dev_pm_opp_set_rate(&ethqos->pdev->dev, 0);
>  			return ret;
>  		}
>  
> +		if (ethqos->num_noc_clks) {
> +			ret = clk_bulk_prepare_enable(ethqos->num_noc_clks,
> +						      ethqos->noc_clks);
> +			if (ret) {
> +				dev_err(&ethqos->pdev->dev,
> +					"NOC clocks enable failed: %d\n", ret);
> +				clk_disable_unprepare(ethqos->link_clk);
> +				dev_pm_opp_set_rate(&ethqos->pdev->dev, 0);
> +				return ret;
> +			}
> +		}
> +
>  		/* Enable functional clock to prevent DMA reset to timeout due
>  		 * to lacking PHY clock after the hardware block has been power
>  		 * cycled. The actual configuration will be adjusted once

[Severity: Medium]
On Shikra, which is added later in this series, noc_clk_names
includes stmmaceth. That is the same clock the stmmac core takes as
plat_dat->stmmac_clk and enables and disables on its own, outside
ethqos_clks_config(). Because of that, the voltage-before-frequency
ordering this patch tries to set up does not hold.

Runtime resume: stmmac_bus_clks_config() enables
plat_dat->stmmac_clk before it calls ->clks_config(). Enabling
gcc_emac0_axi_clk goes through clk_rcg2_shared_enable(), which
unparks gcc_emac0_axi_clk_src straight back to the cached high OPP
rate. That happens before qcom_ethqos_set_opp() has voted VDD_CX.

genpd does not cover this either. ethqos_clks_config(false) has
already dropped the vote with dev_pm_opp_set_rate(dev, 0) inside the
runtime suspend callback. genpd_runtime_suspend() therefore records
rpm_pstate as 0 and restores 0 on resume. The noirq resume path via
pm_runtime_force_resume() behaves the same way.

The other places stmmaceth is toggled have the same problem:

 - devm_stmmac_probe_config_dt() enables stmmac_clk before
   ethqos_hlos_setup() has created the OPP table. On a rebind this
   unparks the RCG to the old rate with no CX vote.

 - On remove, devres runs ethqos_clks_disable() before
   devm_stmmac_remove_config_dt(). The vote drops to 0 while
   stmmac_clk is still enabled at the OPP rate.

 - In ethqos_clks_config(true), the error paths after
   qcom_ethqos_set_opp() call dev_pm_opp_set_rate(dev, 0) while the
   core still holds stmmac_clk enabled.

Whether this bites in practice depends on no other consumer keeping
VDD_CX at SVS or above after rpmpd_sync_state(). We should not rely
on that.

How do you want to handle the shared stmmaceth clock? Two options I
can see:

 - Hold the OPP vote for the lifetime of the binding and only drop
   it once the core has released stmmac_clk.

 - Make sure the core does not toggle stmmaceth independently of the
   OPP-managed set.

Which one fits depends on what the hardware actually requires, so
I'd like to hear from you on that.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-shikra_ethernet-v6-0-c0f7e076b0b3%40oss.qualcomm.com

