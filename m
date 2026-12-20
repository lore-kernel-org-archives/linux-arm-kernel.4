Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B541606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 00:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2BB3S3QD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQZ/v9CE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bIboO2EhWOB9Ydi3nAwJvxigFFVZCGAhO7UhYjbzjEI=; b=2BB3S3QDc6vIyOWXaQUtHevTQS
	K29S5yRiGjSexjhfvlNUhVNMtqBJxNYpLntBAfCk95RFyhzRLn2+UrRQv+yfDZVIgEetDAk1+a9d3
	mWHjhHDyr2iGPttFOOIHSNusU/gSRISNCUmz2vmRNXTL6X0aj/4F85jgwWWSJHjZ73i1opC4gnIlT
	3e8sEU7FC4tpbfWDODZUqxOuJMZ8oqDvdVt/1/j6RejMiD6EQ7zt8bMwA2uKbI5FaFqoptkoGOdxy
	siRklohwjj3n886XfU8AnLHfvk4Ixn9tWCnqZfzJp3+qnqgEd7SKtyHbbp28KaaN8yQtU+YE/tMw+
	WpeG2d7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5D0-00000005Vax-2xAs;
	Sun, 20 Dec 2026 00:55:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5Cx-00000005VZO-0jjj
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 00:55:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E6E554042B;
	Sun, 20 Dec 2026 00:55:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 547EA1F000DA;
	Sun, 20 Dec 2026 00:55:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728126;
	bh=bIboO2EhWOB9Ydi3nAwJvxigFFVZCGAhO7UhYjbzjEI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nQZ/v9CEe4hpyeR7TBKbepG3EiK2s/dqyfbO2R8mfPlrMTmK8HW6iSKTRm4C0C40L
	 8qgmo+nzuyMWH9bmxL/i3U1nKqUWsIC/iJLREyXx2lBB+D/gsgKAO9XmgFexB72O8Y
	 RRa0kUYsrwZGwgeJwpbV2ddPu7hD4e5gzutWFeCdDuObzf+XIyFU+eICyd/B9UrG7W
	 IBrEygtuN1qBhR52pFB1R+OSGQfZAFCNogTSEB1hfuDDUWXiYpk8bpKnnk/X5eOhrq
	 2aOK3qz4ArbO0n91oHU/WXSfMAGWcvR5dq1a4fl5p7MuuwVmkRapb3DYQhC97+0fwZ
	 XFytbc3PSZZPA==
Subject: Re: [PATCH net-next v6 10/10] net: stmmac: qcom-ethqos: add QCS615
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
Date: Sun, 20 Dec 2026 00:55:24 +0000
Message-ID: <179772812489.3147.18280416504779847837@kernel.org>
In-Reply-To: <20261218-shikra_ethernet-v6-10-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-10-c0f7e076b0b3@oss.qualcomm.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message does not match what the code does, and
  existing QCS615 device trees get a different RGMII setup without being…
- [Low] QCS615 now uses the DLL-bypass path, so it no longer gets the
  known register baseline that the qcs404 fallback set up on every link-…

--

net: stmmac: qcom-ethqos: add QCS615 EMAC support

This adds a qcom,qcs615-ethqos match entry and a qcs615_data descriptor
with phy_managed_delays enabled. QCS615 now uses the DLL-bypass RGMII
setup instead of the QCS404 POR table and the MAC delay path.

> Add a dedicated qcom,qcs615-ethqos match and descriptor and enable
> phy_managed_delays so rgmii-id uses the DLL-bypass configuration. The
> descriptor supports RGMII_ID and does not use the QCS404 POR table.
> Other RGMII modes produce the shared probe warning; their initialisation
> is not implemented by this descriptor.

[Severity: Medium]
Where is the shared probe warning for the other RGMII modes?

The only warning in dwmac-qcom-ethqos.c seems to be WARN_ON(!data->setup)
in qcom_ethqos_probe(). The phy mode switch there accepts all four RGMII
variants and prints nothing:

qcom_ethqos_probe() {
    ...
	switch (ethqos->phy_mode) {
	case PHY_INTERFACE_MODE_RGMII:
	case PHY_INTERFACE_MODE_RGMII_ID:
	case PHY_INTERFACE_MODE_RGMII_RXID:
	case PHY_INTERFACE_MODE_RGMII_TXID:
		break;
    ...
}

ethqos_hlos_setup() then installs ethqos_fix_mac_speed_rgmii() for all
four modes. That callback checks only phy_managed_delays:

ethqos_fix_mac_speed_rgmii() {
    ...
	if (ethqos->data->phy_managed_delays) {
		ethqos_configure_rgmii_bypass(ethqos, speed);
		return;
	}
    ...
}

With qcs615_data, wouldn't rgmii, rgmii-rxid and rgmii-txid also run with
the DLL powered down, DDR_BYPASS set and TX_CLK_PHASE_SHIFT_EN cleared?
In that case the MAC adds no delay in any mode.

ethqos_rgmii_macro_init() is the only place that reads ethqos->phy_mode to
set the TX phase shift and the RX delay. It is never reached on this path.

> The bypass sequence has been tested on three QCS615 board designs,
> two with a Micrel KSZ9031 PHY and one with a TI DP83867 PHY. The
> existing compatible binding and qcom,qcs404-ethqos fallback remain
> unchanged.

The binding in qcom,ethqos.yaml only allows QCS615 as the pair
"qcom,qcs615-ethqos", "qcom,qcs404-ethqos". Before this patch such a node
matched emac_v2_3_0_data, which gave it:

  - the POR reset
  - an RX delay (PRG_RCLK_DLY at 1G, EXT_PRG_RCLK_DLY at 10/100)
  - the TX phase shift for rgmii and rgmii-rxid
  - 50/5 MHz link clocks at 100M/10M

The new match entry is more specific, so the same DT now takes the bypass
path. ethqos_set_clk_tx_rate() also gives it 25/2.5 MHz link clocks.

Given that, is it accurate to say the fallback remains unchanged?

Some QCS615 DTs may use rgmii, rgmii-rxid or rgmii-txid and rely on the
MAC to add delays. Those boards would lose the delays with nothing logged,
which could cause CRC errors or no link at 1G. There is no in-tree QCS615
ethernet DTS at this revision.

Could the non-RGMII_ID modes get the warning or rejection the commit
message describes when phy_managed_delays is set? If not, could the
message say that every RGMII variant uses the bypass and that the PHY or
PCB must provide all delays?

The same "shared probe warning" wording is in the earlier Shikra EMAC
support commit in this series. The warning does not appear to be added
anywhere in the series.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index 73ae0797ada6b..144dfadb5afa9 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -249,6 +249,13 @@ static const struct ethqos_emac_driver_data emac_v2_3_0_data = {
>  	.setup = ethqos_hlos_setup,
>  };
>  
> +static const struct ethqos_emac_driver_data qcs615_data = {
> +	.rgmii_config_loopback_en = true,
> +	.phy_managed_delays = true,
> +	.has_emac_ge_3 = false,
> +	.setup = ethqos_hlos_setup,
> +};

[Severity: Low]
With phy_managed_delays set, ethqos_fix_mac_speed_rgmii() calls
ethqos_configure_rgmii_bypass() and returns before the POR loop:

	if (ethqos->data->phy_managed_delays) {
		ethqos_configure_rgmii_bypass(ethqos, speed);
		return;
	}

	dev = &ethqos->pdev->dev;

	/* Reset to POR values and enable clk */
	for (i = 0; i < ethqos->data->num_rgmii_por; i++)

Under the qcs404 fallback, the emac_v2_3_0_por table was written on every
link-up. It set RGMII_IO_MACRO_CONFIG to 0x00C01343, DDR_CONFIG to 0 and
DLL_CONFIG2 to 0x00200000.

ethqos_configure_rgmii_bypass() and ethqos_rgmii_bypass_macro_init() only
set PDN and DDR_BYPASS, then read-modify-write a few IO_MACRO bits. These
fields are never written:

  RGMII_IO_MACRO_CONFIG: INTF_SEL, MAX_SPD_PRG_9, MAX_SPD_PRG_2,
                         GPIO_CFG_RX_INT, GPIO_CFG_TX_INT
  SDCC_HC_REG_DDR_CONFIG: PRG_DLY_EN, PRG_RCLK_DLY, EXT_PRG_RCLK_DLY(_EN)
  SDCC_HC_REG_DLL_CONFIG: DLL_EN, CK_OUT_EN, CDR_EN
  SDCC_HC_REG_DLL_CONFIG2: DDR_CAL_EN

Do these fields keep whatever boot firmware or a previous kernel (for
example via kexec) left in them?

The earlier DLL-bypass commit says the retained DLL/DDR delay fields are
outside the timing path once the DLL is powered down and DDR bypass is
selected. That does not seem to cover the IO_MACRO_CONFIG fields such as
INTF_SEL, which ethqos_rgmii_macro_init() clears explicitly on the
non-bypass path.

Adding rgmii_por to qcs615_data would not help, because the bypass branch
returns before the POR loop. Would it make sense to reset these fields
inside the bypass sequence so QCS615 starts from a known baseline?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-shikra_ethernet-v6-0-c0f7e076b0b3%40oss.qualcomm.com

