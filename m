Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7D3606A6B1
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 00:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=grI3txXj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkKF4tRd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/1/an/oHs8/AQB2sfXJjUkfQtbH6WHbg+Bq9gYWcxkk=; b=grI3txXj0YpzWwAyj2DJ5HCGis
	SzqmKGZ6jvWDKYY4dGI4y3p3I8In3CQel/18P7fDWSXc1FPYTpfilcJVt6+10dDy6sNsZDPXmrshw
	OKiOXfstYrnI51ux2F2lh+dcJUs5XIVz4hLQaOcxei0URedRqBO6CbcffLweq4cDHXaqoAGTh10yY
	A18MmMahzUa2Fm1YId0CivYUd+CWSbL+i2hRRrTqpzbEgztljXT27/nS+K0oqxVcoD6dutV+03R4i
	QKNdwZF/9WesoJoInmwzC8V+C/WjMp54bcdDI+80Nn9PSkxSzuDjOS2zR3HDGsQzT4FNABwzuuYfm
	CpMJSRlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5D0-00000005Vaf-2A6q;
	Sun, 20 Dec 2026 00:55:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5Cv-00000005VYs-0DD2
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 00:55:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CA80740729;
	Sun, 20 Dec 2026 00:55:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31CA11F000DA;
	Sun, 20 Dec 2026 00:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728124;
	bh=/1/an/oHs8/AQB2sfXJjUkfQtbH6WHbg+Bq9gYWcxkk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SkKF4tRdlfz21Cvgfga0s0sRi+YKWzju6uFvdp+s3kfIRzZa07YNVBgpLVmmdfOVd
	 5AIrm48ox02fdpdvHbu5uyaLNBHLUo+14JmPEwfo7mB0tv7GWwJw3NJrmS0aHd0gAz
	 9/17f3BjEUgTUHPjX/AvwVO3ghaEVChuDjmLIqdM/TIDYvUmowHNPj4qWwL/Vu8Btp
	 b6/ZisS0stFUMfQBQsSjpRe4/5R/yPVqrsJrTWGcB+hrUllmJUTbUuN5ZV7MvSM0Xj
	 qNcMmMTPGmWwpKs1//0155hVGXnhE82M0Oeg7eMjY8UNyjW3Rv1zDlpfm34I2O/7vX
	 OGJcJfCXwwoGw==
Subject: Re: [PATCH net-next v6 09/10] net: stmmac: qcom-ethqos: add Shikra
 EMAC support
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
Date: Sun, 20 Dec 2026 00:55:22 +0000
Message-ID: <179772812273.3147.18286591281008801475@kernel.org>
In-Reply-To: <20261218-shikra_ethernet-v6-9-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-9-c0f7e076b0b3@oss.qualcomm.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says "Other RGMII modes produce the shared
  probe warning and are not supported by this descriptor", but no such…
- [Medium] shikra_noc_clk_names puts "stmmaceth" in the multi-clock OPP
  whose required-opps vote VDD_CX.
- [Medium] Shikra is the first descriptor that enables phy_managed_delays
  with no rgmii_por table ("no POR table is needed for that bypass…

--

net: stmmac: qcom-ethqos: add Shikra EMAC support

This adds a qcom,shikra-ethqos compatible backed by a new shikra_data
descriptor. The descriptor enables three NOC clocks (stmmaceth, axi-noc,
pcie-tile-axi-noc) whose rates are voted through an OPP table, and sets a
36-bit DMA address width. It also sets phy_managed_delays so rgmii-id uses
the DLL-bypass sequence.

> Shikra's rgmii-id configuration supplies both TX and RX delays in the
> PHY. Therefore, enable phy_managed_delays to select the DLL-bypass
> sequence. This descriptor supports RGMII_ID; no POR table is needed
> for that bypass operation. Other RGMII modes produce the shared probe
> warning and are not supported by this descriptor.

[Severity: Medium]
Which probe warning does this refer to? qcom_ethqos_probe() accepts every
RGMII variant and logs nothing:

	switch (ethqos->phy_mode) {
	case PHY_INTERFACE_MODE_RGMII:
	case PHY_INTERFACE_MODE_RGMII_ID:
	case PHY_INTERFACE_MODE_RGMII_RXID:
	case PHY_INTERFACE_MODE_RGMII_TXID:
		break;

The only WARN_ON() in probe checks for a missing data->setup.

After that, ethqos_hlos_setup() installs ethqos_fix_mac_speed_rgmii() for
all four modes. With phy_managed_delays set, that function always goes to
ethqos_configure_rgmii_bypass(), and ethqos_set_clk_tx_rate() always picks
the bypass rates, whatever the mode.

So a Shikra DT with phy-mode = "rgmii", "rgmii-rxid" or "rgmii-txid" looks
like it probes silently in DLL-bypass mode. Should these modes get a
warning or be rejected, or should the commit message be reworded?

The follow-up commit "net: stmmac: qcom-ethqos: add QCS615 EMAC support"
makes the same claim and doesn't add a warning either.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index f3c5090a470d5..73ae0797ada6b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -331,6 +331,24 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
>  	.setup = ethqos_scmi_setup,
>  };
>  
> +static const char * const shikra_noc_clk_names[] = {
> +	"stmmaceth",

[Severity: Medium]
Can putting "stmmaceth" in the OPP-voted clock list leave that clock
running with no VDD_CX vote? The stmmac core holds its own enable
reference on the same clock through plat->stmmac_clk, and that reference
is outside the window where the glue driver holds the OPP vote.

On runtime resume (for example ndo_open after the interface was down, or
system resume through pm_runtime_force_resume()), stmmac_bus_clks_config()
enables stmmaceth before it calls clks_config():

stmmac_bus_clks_config() {
	if (enabled) {
		ret = clk_prepare_enable(plat_dat->stmmac_clk);
		...
		if (plat_dat->clks_config) {
			ret = plat_dat->clks_config(plat_dat->bsp_priv, enabled);

The vote is only restored later, inside ethqos_clks_config():

		if (ethqos->num_noc_clks) {
			ret = qcom_ethqos_set_opp(ethqos, ULONG_MAX);

On the suspend before that, ethqos_clks_config(false) called
dev_pm_opp_set_rate(dev, 0). That ends in _disable_opp_table(), which
drops the bandwidth, level and required-opps votes but leaves clock rates
alone. The RCG keeps the highest OPP rate, so stmmaceth is ungated at that
rate before the CX vote comes back.

Remove and probe-failure unwind have a similar window. Devres runs in LIFO
order:

- ethqos_clks_disable() and qcom_ethqos_noc_opp_cleanup() drop the vote
  first.
- devm_stmmac_remove_config_dt() was registered earlier, so it disables
  stmmaceth only afterwards.

The commit message notes part of this ordering:

  The stmmac core enables stmmaceth before the glue driver applies the
  OPP vote, both at probe and on resume.

It doesn't say why this is safe, and it doesn't mention the remove path.
axi-noc and pcie-tile-axi-noc are enabled after the vote and disabled
before it is dropped, so only stmmaceth has this gap.

Is the unvoted window for stmmaceth intended? Whether it causes a real
problem depends on the CX corner other consumers are voting for at the
time.

> +	"axi-noc",
> +	"pcie-tile-axi-noc",
> +	NULL,
> +};
> +
> +static const struct ethqos_emac_driver_data shikra_data = {
> +	.dma_addr_width = 36,
> +	.has_emac_ge_3 = true,
> +	.noc_clk_names = shikra_noc_clk_names,
> +	.num_noc_clks = ARRAY_SIZE(shikra_noc_clk_names) - 1,
> +	.rgmii_config_loopback_en = false,
> +	.phy_managed_delays = true,

[Severity: Medium]
With phy_managed_delays set and no rgmii_por table, does
RGMII_IO_MACRO_CONFIG ever get a known baseline on Shikra?
ethqos_fix_mac_speed_rgmii() returns before the POR writes:

	if (ethqos->data->phy_managed_delays) {
		ethqos_configure_rgmii_bypass(ethqos, speed);
		return;
	}

ethqos_rgmii_bypass_macro_init() writes DDR_MODE, BYPASS_TX_ID_EN,
POS_NEG_DATA_SEL, PROG_SWAP, DATA_DIVIDE_CLK_SEL, TX_CLK_PHASE_SHIFT_EN,
RSVD_CONFIG15, LOOPBACK_EN and RX_PROG_SWAP. It never writes
RGMII_CONFIG_INTF_SEL, RGMII_CONFIG_MAX_SPD_PRG_2 or
RGMII_CONFIG_MAX_SPD_PRG_9.

The DLL path restores the POR word (INTF_SEL=0, MAX_SPD_PRG_2=1,
MAX_SPD_PRG_9=19) on every link-up. In bypass mode these fields keep
whatever reset or the bootloader left. Meanwhile ethqos_set_clk_tx_rate()
now programs 25/2.5 MHz instead of 50/5 MHz at 100M/10M.

If a bootloader leaves these fields at non-default values, could 100M/10M
links fail on Shikra?

Shikra is the first descriptor to use the bypass sequence with no POR
table. That sequence came from "net: stmmac: qcom-ethqos: add DLL-bypass
for PHY-managed RGMII delays", which says it configures all required
fields.

The POR words used by other descriptors suggest the reset values of these
fields already match what the DLL path programs. The QCS615 follow-up also
reports hardware testing of the same bypass sequence. So this would mostly
matter when a bootloader has changed the fields.

> +	.dwmac4_addrs = &ethqos_dwmac4_addrs,
> +	.setup = ethqos_hlos_setup,
> +};

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-shikra_ethernet-v6-0-c0f7e076b0b3%40oss.qualcomm.com

