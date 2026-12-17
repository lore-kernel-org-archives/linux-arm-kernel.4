Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00034606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 17:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ayta2hfV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQNT0qEk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=10CJRQvRDuDhrQlVL90FLG2cDWDaKc/zuPcFDLhOmNE=; b=Ayta2hfVgYzS0fUA5J5vx7mLFf
	BqG8DX3QGLZMSYlP0AYrUUu05nSJh6jPdEqLbMeK7pn5XzetYvcKuEEt39+NBkrFWGY5fMZ+YmNB0
	jOzZjTFi5oslNuWif7ceSDwumwiUmPwQyaQcV1UQZffbJ3jsrdGvlbIPG4rrMU/yr/7Aqv+5NwTLX
	ERDKTl2jNC8Fdq4fcFdjVvNZUleCHYyWM8y5fJwRietZex2O8tO22Ts6+nmhDlQYgzweJlKMfgd2D
	9q0/hqYI0dWaMe948IDg2WCxOxM0BHefiejPJD8oKmdp+R1RRcMjk+m6TLRWpdqlCqUmxPyQ/mNlA
	W3kxRKhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFfX-0000000006o-2SoE;
	Thu, 17 Dec 2026 17:53:31 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFfU-0000000005W-2jM9
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 17:53:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6734540103;
	Thu, 17 Dec 2026 17:53:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C53361F000D9;
	Thu, 17 Dec 2026 17:53:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530008;
	bh=10CJRQvRDuDhrQlVL90FLG2cDWDaKc/zuPcFDLhOmNE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PQNT0qEks7Z+bYbzQHdBs6J4qErSYy841Yj6J0CEBkrtn7ZJN2ns0k2Bqd9vA+0zY
	 gMw/Eu/sP/MGk+uJvq/Iw/hBCN0OKmu5DmUdJ859IcD/46P4ASBk0YiCoJDvyWZPkT
	 TsuK9JoBE4sZvcz+gca9UB/8QReqJZDfRoK5AJJndJe+yLKfnY05LWVOIQd5U/Xdl9
	 +K4f19HiZsKx6wq6lkCBjTuVpDbG0TcjPgbbEdlv5RQEs0kjndIu4QXzGDREGGIUM+
	 JQ9VjKLWAkF/kTkPZZn04O9lGJ0SqA7fo6LUB0JO33FmyKMXwNop3vobTkhSWkvQsd
	 8bdPxw7HMOy/A==
Subject: Re: [PATCH net-next v5 08/10] net: stmmac: qcom-ethqos: add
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
Date: Thu, 17 Dec 2026 17:53:26 +0000
Message-ID: <179753000635.3147.3852298589653309021@kernel.org>
In-Reply-To: <20261214-shikra_ethernet-v5-8-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-8-ea0221089a80@oss.qualcomm.com>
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
> @@ -726,18 +731,62 @@ static int ethqos_mac_finish_serdes(struct net_device *ndev, void *priv,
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
The VDD_CX vote here only covers the clocks that ethqos_clks_config()
toggles itself. The Shikra follow-up puts "stmmaceth" in
noc_clk_names. The stmmac core already owns that clock as
plat_dat->stmmac_clk and enables and disables it on its own schedule.
So gcc_emac0_axi_clk can run at the OPP rate with no voltage vote in
place.

The orderings I can see:

- Runtime and noirq resume: stmmac_bus_clks_config(priv, true)
  enables plat_dat->stmmac_clk before it calls
  plat_dat->clks_config(). On the previous suspend,
  ethqos_clks_config(false) dropped the vote with
  dev_pm_opp_set_rate(dev, 0) inside __genpd_runtime_suspend(). That
  means genpd saved rpm_pstate as 0 and restores 0 on resume.
  gcc_emac0_axi_clk_src uses clk_rcg2_shared_ops, so enabling
  stmmac_clk unparks the RCG straight back to the cached high rate in
  parked_cfg. This happens before qcom_ethqos_set_opp() raises CX.

- Remove: devm teardown runs ethqos_clks_disable() before
  devm_stmmac_remove_config_dt(). The bulk disable only drops the
  stmmaceth enable count to 1, and then the OPP vote goes to 0 while
  the clock is still running.

- Error unwind in this function: if clk_prepare_enable(link_clk) or
  clk_bulk_prepare_enable() fails, dev_pm_opp_set_rate(dev, 0) runs
  while the caller still has plat_dat->stmmac_clk enabled.

- Probe: devm_stmmac_probe_config_dt() enables plat->stmmac_clk
  before ethqos_hlos_setup() has even created the OPP table.

Whether this actually hangs the bus depends on some other consumer
holding CX at SVS or above. After rpmpd sync_state that is not
guaranteed.

How do you want to deal with the shared stmmaceth clock? One option is
to keep it out of the NOC list. Another is to make sure the
performance state is in place before the stmmac core touches
stmmac_clk, and is only dropped after the core lets go of it. I am not
sure which fits Shikra better, so I would like to hear your view.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-shikra_ethernet-v5-0-ea0221089a80%40oss.qualcomm.com

