Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22514606A6B1
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 00:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gQ1KBQCD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODRj+aro
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6QvSGpNvYQamhBphJqv4nXvg3QHZDHol21SaCXcqJkA=; b=gQ1KBQCDJZrZNV8DwLSNPISAId
	VPF2g76M8Ho2jEgGYPZVC8NOqC54LADWky0U3NmUOQvvxV2U56Wx4Z+ysvP8+dmVmr1lyKwFQQbXp
	KDyccdgbbiOuzi2eu89ZMWa5FGTy0SRvxbpZDUmMijy47XzH3Vjh24Eo/Y99EyHSgrVdXpPxt17cY
	VEt8pExWmcdCo16R6nJzIupEm8Ot+T/GLVXpnnIvlxOJny4jDgjtPqnM9IBLjn7SQhTtXwwXObhKA
	rp3AcBX6aB6I1KE2qooE7b4NrMGj1T3sdrS8+fHTX4DAc4ZzryZCtkcRJlUQTzLcRVQIVGHd948Uw
	Ybm6KzBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5D0-00000005VZv-0CBk;
	Sun, 20 Dec 2026 00:55:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5Cq-00000005VXt-43ES
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 00:55:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B39564074F;
	Sun, 20 Dec 2026 00:55:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4044A1F000E4;
	Sun, 20 Dec 2026 00:55:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728120;
	bh=6QvSGpNvYQamhBphJqv4nXvg3QHZDHol21SaCXcqJkA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ODRj+aroA1YG3Rg8OYoGBzJMQQ1+Lbr7PLrXrXpD00w4UxOViBDKC7Q1uOUgwOk8K
	 v/wELu2Hi5wmcuAOaOFcbjzOWmpl/u131Y7Uzwx5Kpsh/CRa3EDeLozChua7wggHWM
	 QJqUygNUHpXQArH+3pWXEvk8ZfJ3ED29VIFgA4e/b4u+7HjPsaTsNIcvdJ1Ou4m+qq
	 eQ8arj+Nz8LlTvteq1DM2NDnlgtabIAfylseC4wQvJ/DPMgUGkuSl+FnQCdS4odFgq
	 OZYBX/94oNTBcaHqPv4SxjX72El+E+8TQbZLut+LqnCLg3LLmQeYHBgBIPV4l6m1u1
	 qXAql2Nquz0Tw==
Subject: Re: [PATCH net-next v6 05/10] net: stmmac: qcom-ethqos: add
 DLL-bypass for PHY-managed RGMII delays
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
Date: Sun, 20 Dec 2026 00:55:18 +0000
Message-ID: <179772811884.3147.2154164646245175067@kernel.org>
In-Reply-To: <20261218-shikra_ethernet-v6-5-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-5-c0f7e076b0b3@oss.qualcomm.com>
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

- [Medium] When `phy_managed_delays` is set,
  `ethqos_fix_mac_speed_rgmii()` (dwmac-qcom-ethqos.c:592-595) returns…
- [Low] At 100M and 10M, `ethqos_rgmii_bypass_macro_init()` calls
  `rgmii_setmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15,…

--

net: stmmac: qcom-ethqos: add DLL-bypass for PHY-managed RGMII delays

This commit adds a DLL-bypass configuration path for qcom-ethqos platforms
where the PHY manages the RGMII delays. A new phy_managed_delays driver
data flag selects the path. It powers down the DLL, selects DDR bypass and
programs the IO_MACRO for operation without a MAC-added delay. On these
platforms the link clock is no longer doubled at 100M and 10M.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index f2428f0467bbb..3d91174816398 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c

[ ... ]

> @@ -515,6 +526,60 @@ static void ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
>  		      RGMII_IO_MACRO_CONFIG);
>  }
>  
> +static void ethqos_rgmii_bypass_macro_init(struct qcom_ethqos *ethqos,
> +					   int speed)
> +{
> +	rgmii_clrmask(ethqos, RGMII_CONFIG2_TX_TO_RX_LOOPBACK_EN,
> +		      RGMII_IO_MACRO_CONFIG2);
> +
> +	if (speed == SPEED_1000)
> +		rgmii_setmask(ethqos, RGMII_CONFIG_DDR_MODE, RGMII_IO_MACRO_CONFIG);
> +	else
> +		rgmii_clrmask(ethqos, RGMII_CONFIG_DDR_MODE, RGMII_IO_MACRO_CONFIG);
> +	rgmii_setmask(ethqos, RGMII_CONFIG_BYPASS_TX_ID_EN, RGMII_IO_MACRO_CONFIG);
> +	rgmii_clrmask(ethqos, RGMII_CONFIG_POS_NEG_DATA_SEL, RGMII_IO_MACRO_CONFIG);
> +	rgmii_clrmask(ethqos, RGMII_CONFIG_PROG_SWAP, RGMII_IO_MACRO_CONFIG);
> +

[ ... ]

> +	if (speed == SPEED_1000)
> +		rgmii_clrmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONFIG2);
> +	else
> +		rgmii_setmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONFIG2);

[Severity: Low]
At 100M and 10M, this writes all ones (0xFFFE0000) into bits 31:17 of
RGMII_IO_MACRO_CONFIG2. The driver defines that field as reserved:

#define RGMII_CONFIG2_RSVD_CONFIG15		GENMASK(31, 17)

The existing ethqos_rgmii_macro_init() path always clears this field.
Every POR table also programs RGMII_IO_MACRO_CONFIG2 to 0x00002060, which
leaves bits 31:17 at zero.

Does the bypass-mode programming guide really require all 15 reserved
bits to be set? If it calls for a specific encoding rather than 0x7fff,
this sets unintended bits in RGMII_IO_MACRO_CONFIG2 on every 10/100
link-up.

In either case, could this use a named value or a short comment
explaining the write?

> +
> +	if (ethqos->data->rgmii_config_loopback_en)
> +		rgmii_setmask(ethqos, RGMII_CONFIG_LOOPBACK_EN, RGMII_IO_MACRO_CONFIG);
> +	else
> +		rgmii_clrmask(ethqos, RGMII_CONFIG_LOOPBACK_EN, RGMII_IO_MACRO_CONFIG);
> +
> +	rgmii_setmask(ethqos, RGMII_CONFIG2_RX_PROG_SWAP, RGMII_IO_MACRO_CONFIG2);
> +}

[ ... ]

> @@ -524,6 +589,11 @@ static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
>  	unsigned int i;
>  	u32 val;
>  
> +	if (ethqos->data->phy_managed_delays) {
> +		ethqos_configure_rgmii_bypass(ethqos, speed);
> +		return;
> +	}

[Severity: Medium]
With this early return, does anything on the bypass path program
RGMII_CONFIG_INTF_SEL or RGMII_CONFIG_MAX_SPD_PRG_2/_9 in
RGMII_IO_MACRO_CONFIG?

The path is ethqos_fix_mac_speed_rgmii()->ethqos_configure_rgmii_bypass()
->ethqos_rgmii_bypass_macro_init(), so ethqos_rgmii_macro_init() never
runs. That function is the only place these fields are written:

ethqos_rgmii_macro_init() {
    ...
	/* Select RGMII, write 0 to interface select */
	rgmii_clrmask(ethqos, RGMII_CONFIG_INTF_SEL, RGMII_IO_MACRO_CONFIG);
    ...
	if (speed == SPEED_100)
		rgmii_updatel(ethqos, RGMII_CONFIG_MAX_SPD_PRG_2,
			      FIELD_PREP(RGMII_CONFIG_MAX_SPD_PRG_2, 1),
			      RGMII_IO_MACRO_CONFIG);
	else if (speed == SPEED_10)
		rgmii_updatel(ethqos, RGMII_CONFIG_MAX_SPD_PRG_9,
			      FIELD_PREP(RGMII_CONFIG_MAX_SPD_PRG_9, 19),
			      RGMII_IO_MACRO_CONFIG);
    ...
}

On the bypass path these fields keep whatever value the hardware already
held. That could be the reset default or a value left by a bootloader or
earlier software.

INTF_SEL selects the IO macro interface. MAX_SPD_PRG holds
speed-dependent divider values. Neither looks like one of the retained DLL
or DDR delay fields the commit message says are outside the timing path.

The bypass path also changes the 100M/10M link clock to 25/2.5 MHz in
ethqos_set_clk_tx_rate(), but MAX_SPD_PRG is not reprogrammed to match.

The commit message says:

    The bypass programming sequence explicitly configures all fields
    required for no-MAC-delay operation.

Is that accurate given the fields above? If they hold non-default values
at link-up, could the IO macro end up set for the wrong interface or
divider, so the link fails or runs with wrong timing at 10/100?

Separately, ethqos_configure_rgmii_bypass() only sets PDN in
SDCC_HC_REG_DLL_CONFIG and DDR_BYPASS in SDCC_USR_CTL. The other
DLL_CONFIG, USR_CTL and DDR_CONFIG bits keep their previous values, so
correctness depends on those bits being outside the timing path, as the
commit message states.

The platforms that set this flag later in the series (QCS615, Shikra)
have no POR table, so skipping the POR reset loop makes no difference for
them. Only the fields that are never written matter here.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-shikra_ethernet-v6-0-c0f7e076b0b3%40oss.qualcomm.com

