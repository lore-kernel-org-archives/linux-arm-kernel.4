Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5407606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 17:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZfUB8myg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5qtoRDs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MDaWDxLkxcVUZEbmUCxu2++OM/6UMaJ7gPPpcFvTmHY=; b=ZfUB8mygskbMYnJ1RCZVOEJWNb
	9v+t2zwpx47LLlINydnH61sYruu7yuYcfHOjm4Xu3f+iOL58J66YJ0seKYlPitO6jT/8K/HllH4T4
	b1StIERA+SoVEeZ0hpoDoGaTRzw9TEVKzw2AbJnQRlnhf5m2uDBYC5NRBjNBhJZLI2QNqwZV0rKde
	kEeZmluV3VV2KlV3l7EacJzzuQP327QRCB/zIDvi71j2181qI7Wc5F7aM5Aa1yLMrqgp2X4qE9S6C
	5njuIPklDc5kLvHBm7xJlCTgCFANcAwpvc2MHAhOKiA2N3D4zKDEOxZhSuY/om41XpE2TmiuPE00l
	7a+8JcMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFfX-0000000006S-1r5l;
	Thu, 17 Dec 2026 17:53:31 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFfT-00000000055-02Y0
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 17:53:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 72426600F6;
	Thu, 17 Dec 2026 17:53:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F0F51F000DA;
	Thu, 17 Dec 2026 17:53:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530006;
	bh=MDaWDxLkxcVUZEbmUCxu2++OM/6UMaJ7gPPpcFvTmHY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=C5qtoRDs/U+/bVlAXDs1TyYNki5unjwJhkk6fXkQM/io7H/hPWAiUhegM394IvwdF
	 czbxQe3WPkugtLjtDKJ0Mwz92IloGflUCpcVC1abqJq0NK9qD9nI7nyXkiRcH3hXZi
	 VzpUfZA0X4IuWuQwDVroJ3nb51GYtoc1K7LSB71w6kijmI4A59Zm/ub954FFzWqT1K
	 qBe8LefH6dPJsrc0xXZ+r5A+autnB7366WYu/lipjJtPcejXb2Kx2DivfgpcsRn2Ww
	 h0/G8kg9Xo19NrDRaLjgFqiWrEl0G3w8jjnzPm8dzoIfNLSWb/iMX1sMhABHCOskLk
	 ax3cF3qQlAhkQ==
Subject: Re: [PATCH net-next v5 06/10] net: stmmac: qcom-ethqos: set initial
 RGMII link clock to lowest speed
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
Date: Thu, 17 Dec 2026 17:53:24 +0000
Message-ID: <179753000402.3147.6549717750969515177@kernel.org>
In-Reply-To: <20261214-shikra_ethernet-v5-6-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-6-ea0221089a80@oss.qualcomm.com>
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

- [Medium] After this patch, the first 1G link-up after probe runs the
  RGMII DLL lock and DDR calibration while link_clk is still at 5 MHz…

--

net: stmmac: qcom-ethqos: set initial RGMII link clock to lowest speed

At probe, this patch sets the RGMII link clock using SPEED_10 instead of
SPEED_1000, so the source clock is not left at 250 MHz before a link
comes up. The commit message says that set_clk_tx_rate raises the rate
once a link is up, and that DLL locking does not depend on the current
clock rate.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index d14bfbcabbdff..3c5b0acbb2dd4 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -829,7 +829,7 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
>  	if (ret)
>  		return ret;
>  
> -	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_1000);
> +	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_10);

[Severity: Medium]
After this change, does the first 1G link-up after probe lock and
calibrate the RGMII DLL while link_clk is still at 5 MHz instead of
250 MHz?

In stmmac_mac_link_up(), fix_mac_speed() runs before set_clk_tx_rate():

stmmac_mac_link_up() {
    ...
	if (priv->plat->fix_mac_speed)
		priv->plat->fix_mac_speed(priv->plat->bsp_priv, interface,
					  speed, mode);
    ...
	if (priv->plat->set_clk_tx_rate) {
		ret = priv->plat->set_clk_tx_rate(priv->plat->bsp_priv,
    ...
}

For SPEED_1000, ethqos_fix_mac_speed_rgmii() resets the DLL, sets DLL_EN
and CK_OUT_EN, and polls for lock:

		if (read_poll_timeout_atomic(rgmii_readl, val,
					     val & SDC4_STATUS_DLL_LOCK,
					     1000, 1000000, true,
					     ethqos, SDC4_STATUS))
			dev_err(dev, "Timeout while waiting for DLL lock\n");
	}

	if (speed == SPEED_1000)
		ethqos_dll_configure(ethqos);

ethqos_dll_configure() enables CDR, polls CK_OUT_EN twice and sets
DDR_CAL_EN. On non-GE3 parts it also hard-codes MCLK_FREQ_CALC to 26.
With a 19.2 MHz XO, that value corresponds to an mclk of about 125 MHz:

	rgmii_updatel(ethqos, SDCC_DLL_CONFIG2_MCLK_FREQ_CALC,
		      FIELD_PREP(SDCC_DLL_CONFIG2_MCLK_FREQ_CALC, 26),
		      SDCC_HC_REG_DLL_CONFIG2);

The clock only moves to 250 MHz afterwards, in set_clk_tx_rate(). Nothing
resets, re-locks or recalibrates the DLL after that.

Before this patch the probe rate was 250 MHz, so the normal boot to 1G
path locked the DLL at the rate it then runs at. Only a runtime 10/100 to
1G change went through the low-clock path.

The commit message says:

    The DLL locking is not affected by the current clock rate. This has
    been confirmed with actual hardware testing as well as the fact that
    the existing code performs the DLL lock first before changing the clock
    rate when the link speed changes.

The ordering it relies on seems fairly recent. Commit 9192320a65b7 ("net:
stmmac: qcom-ethqos: convert to set_clk_tx_rate() method") removed
ethqos_update_link_clk() from ethqos_fix_mac_speed(). Before that commit
the link clock was set before ethqos_configure() ran the DLL init.

Which platforms did the hardware testing cover? The existing RGMII users
(qcs404 emac_v2_3_0, sm8150 emac_v2_1_0, sc8280xp emac_v3_0_0 and sa8775p
emac_v4_0_0) all run the full DLL lock sequence. The new QCS615 and
Shikra entries later in this series set phy_managed_delays. In RGMII_ID
mode they skip the DLL entirely through ethqos_configure_rgmii_id().

No later patch in the series appears to change this. SPEED_10 stays the
probe rate, and fix_mac_speed() still runs before set_clk_tx_rate().

If a variant's DLL runs from link_clk and cannot lock at 5 MHz, each
read_poll_timeout_atomic() call could busy-wait for up to 1 s and then
only log an error. That is up to about 3 s per link-up. The DLL and CDR
could also end up tuned for the wrong frequency at 1G.

Would it be safer to set link_clk to the target rate before the DLL init
in fix_mac_speed(), as the driver did before commit 9192320a65b7? Another
option would be to re-run the DLL init after the rate change.

>  	qcom_ethqos_set_sgmii_loopback(ethqos, true);
>  	ethqos_set_func_clk_en(ethqos);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-shikra_ethernet-v5-0-ea0221089a80%40oss.qualcomm.com

