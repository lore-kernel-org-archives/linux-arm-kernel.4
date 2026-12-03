Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E47606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D+RTzkee;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lk+HrLJX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OLBnDoae0oMsQTN96Ar1ULirmaAGJEHJ/x4VUF1wJec=; b=D+RTzkeeKvCIcA
	v8Rn8fb6jPu7lPqXhfz4hQp61aHhqPygDDRZcGi7PSI6h4YZJGqWC9IG2lewXmpemsbVZd3j1Q3Ty
	f/s20R8QArHtOVs1WxwmOPomKmvY/1r7ZxJH6+c9d67Z1ERWdclA31xV4VWWhNx4oLCiPmuIyP9eA
	OP5D8uSVy5/JnGtgBnulgY7eDoVYB+2zitI9ZNYg3H3CLBlVy4FmpcjJ67PfTT20jYOomHoScxZ2W
	uw6IGOzjS0lXBTS59QeG/TPXvJuQRKAe+/cPT9GZbGIP8sxUY9jhNtCEZQd/+45w7AuFfMPMg8ZTk
	ZYGo3F+ANufm7KOCGadA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Vs-0000000F6O3-0MJ6;
	Thu, 03 Dec 2026 15:14:24 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Vo-0000000F6Lw-2M9M
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:14:22 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B4BF4497;
	Thu,  3 Dec 2026 07:14:16 -0800 (PST)
Received: from [192.168.178.24] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A74493F7D8;
	Thu,  3 Dec 2026 07:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796310859; bh=vdWTmNtKHCrXD2IrFj048HtEJ8hZMle8A+R91A2suVU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=lk+HrLJXH+Hgw4tfCCo8Gdsiz50n5LylAQXDH3LhqEC3bpEaFVmk5uSNlXw/p1UHx
	 hCqyQMrEWpkIxe/mBEuO2Tx2/KMK7Tfb6xrIXKHd9+7WjtNfsL44AW0UQxl1cEc+nh
	 z2t5RagmM+KHRv896BzmXoDvOy068kSHlhsO17JM=
Message-ID: <682ea800-3745-47d4-bdc4-85c0cbab4af4@arm.com>
Date: Thu, 3 Dec 2026 16:14:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] pinctrl: sunxi: use automatic voltage detection on
 A733
To: Enzo Adriano <enzo.adriano.code@gmail.com>, linusw@kernel.org,
 wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org
Cc: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
 linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Alastair D'Silva <alastair@d-silva.org>, Norman Herms <dockseed@proton.me>
References: <20261125-a733-pinctrl-v4@gmail.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261125-a733-pinctrl-v4@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_071420_790494_1020850D 
X-CRM114-Status: GOOD (  27.76  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Enzo,

On 11/26/26 21:33, Enzo Adriano wrote:
> A733 uses two-bit voltage-mode fields, but the handlers selected when
> v7.4-rc1 added A733 support program them as one-bit fields. The R-PIO
> handler also writes an A523 control register absent on A733.
> 
> Add BIAS_VOLTAGE_PIO_POW_AUTO to select auto (01) in every field of
> POW_MOD_SEL at controller init and skip per-pin voltage setup. Use it
> for both A733 controllers: the A733 User Manual v1.00 documents 01 as
> auto in sections 18.14.6.1 and 18.14.7.20. Give A733-R a separate
> descriptor so A523-R keeps its existing voltage handling.

Thanks for the changes, that looks good to me now.
I did run some tests on A733, A523 and H616, but nothing that really 
would affect this code, I think this requires eMMC or Ethernet on A733.
But others have reported that this fixes Ethernet.

Linusw: from my point of view this is good to be taken into 
pinctrl/fixes, for v7.4 still.

> On Orange Pi 4 Pro, the one-bit handler leaves bank H in 1.8 V mode
> while supplied at 3.3 V, breaking RGMII Gigabit TX. Alastair D'Silva
> reported that selecting auto mode restores TX.
> 
> Fixes: 0535bfbfa97b ("pinctrl: sunxi: add support for the Allwinner A733")
> Fixes: 31d68e10381c ("pinctrl: sunxi: a523-r: add a733-r compatible string")
> Link: https://lore.kernel.org/r/20261107000135.6b684277@ryzen.lan
> Reported-by: Alastair D'Silva <alastair@d-silva.org>
> Closes: https://lore.kernel.org/r/20261125115703.3724690-1-alastair@d-silva.org
> Suggested-by: Andre Przywara <andre.przywara@arm.com>
> Suggested-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
> Tested-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com> # Radxa Cubie A7Z
> Tested-by: Norman Herms <dockseed@proton.me> # Radxa Cubie A7S (A733)
> Signed-off-by: Enzo Adriano <enzo.adriano.code@gmail.com>

Reviewed-by: Andre Przywara <andre.przywara@arm.com>

Cheers,
Andre

> ---
> Changes in v4:
> - Rebase onto pinctrl fixes after the EINT-mux fix (context only).
> - Carry Vinicius' and Norman's Tested-by tags from v3 (code unchanged),
>    and credit Alastair's report.
> 
> v3: https://lore.kernel.org/r/20261109-a733-pinctrl-v3@gmail.com
> v2: https://lore.kernel.org/r/20261104-a733-pinctrl-v2@gmail.com
> Replaces Andre's RFT: https://lore.kernel.org/r/20261013142351.771229-1-andre.przywara@arm.com
> 
> Tests: arm64 defconfig and W=1 sunxi build. Vinicius tested v3 on A7Z.
> Norman tested on Cubie A7S with v7.3.6 plus A733 patches, this patch
> and Pablo's IRQ-bank series backported, with his voltage-mode patches
> removed. POW_VAL matched the schematic; 3.3 V SD High Speed and GPIO
> IRQs on PK0, PB0 and PJ24 worked.
> Not tested: v4 on hardware, 1.8 V SD switching, A523, pad voltages.
> 
>   drivers/pinctrl/sunxi/pinctrl-sun55i-a523-r.c | 19 +++++++++++++++----
>   drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c   |  2 +-
>   drivers/pinctrl/sunxi/pinctrl-sunxi.c         |  7 ++++++-
>   drivers/pinctrl/sunxi/pinctrl-sunxi.h         |  2 ++
>   4 files changed, 24 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/pinctrl/sunxi/pinctrl-sun55i-a523-r.c b/drivers/pinctrl/sunxi/pinctrl-sun55i-a523-r.c
> index cffc1e53eef1..006754c0645f 100644
> --- a/drivers/pinctrl/sunxi/pinctrl-sun55i-a523-r.c
> +++ b/drivers/pinctrl/sunxi/pinctrl-sun55i-a523-r.c
> @@ -30,17 +30,28 @@ static struct sunxi_pinctrl_desc a523_r_pinctrl_data = {
>   	.pin_base = PL_BASE,
>   };
>   
> +static struct sunxi_pinctrl_desc a733_r_pinctrl_data = {
> +	.irq_banks = ARRAY_SIZE(a523_r_irq_bank_map),
> +	.irq_bank_map = a523_r_irq_bank_map,
> +	.io_bias_cfg_variant = BIAS_VOLTAGE_PIO_POW_AUTO,
> +	.pin_base = PL_BASE,
> +};
> +
>   static int a523_r_pinctrl_probe(struct platform_device *pdev)
>   {
> +	struct sunxi_pinctrl_desc *desc;
> +
> +	desc = (struct sunxi_pinctrl_desc *)of_device_get_match_data(&pdev->dev);
>   	return sunxi_pinctrl_dt_table_init(pdev, a523_r_nr_bank_pins,
> -					   a523_r_irq_bank_muxes,
> -					   &a523_r_pinctrl_data,
> +					   a523_r_irq_bank_muxes, desc,
>   					   SUNXI_PINCTRL_NCAT2_REG_LAYOUT);
>   }
>   
>   static const struct of_device_id a523_r_pinctrl_match[] = {
> -	{ .compatible = "allwinner,sun55i-a523-r-pinctrl", },
> -	{ .compatible = "allwinner,sun60i-a733-r-pinctrl", },
> +	{ .compatible = "allwinner,sun55i-a523-r-pinctrl",
> +	  .data = &a523_r_pinctrl_data },
> +	{ .compatible = "allwinner,sun60i-a733-r-pinctrl",
> +	  .data = &a733_r_pinctrl_data },
>   	{}
>   };
>   
> diff --git a/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c b/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
> index 456d9170c2a2..c66f57385075 100644
> --- a/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
> +++ b/drivers/pinctrl/sunxi/pinctrl-sun60i-a733.c
> @@ -23,7 +23,7 @@ static const u8 a733_irq_bank_muxes[SUNXI_PINCTRL_MAX_BANKS] =
>   
>   static struct sunxi_pinctrl_desc a733_pinctrl_data = {
>   	.irq_banks = 10,
> -	.io_bias_cfg_variant = BIAS_VOLTAGE_PIO_POW_MODE_SEL,
> +	.io_bias_cfg_variant = BIAS_VOLTAGE_PIO_POW_AUTO,
>   };
>   
>   static int a733_pinctrl_probe(struct platform_device *pdev)
> diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.c b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
> index bf4ec4665e2b..e54ed9e0b403 100644
> --- a/drivers/pinctrl/sunxi/pinctrl-sunxi.c
> +++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
> @@ -732,7 +732,8 @@ static int sunxi_pinctrl_set_io_bias_cfg(struct sunxi_pinctrl *pctl,
>   	u32 val, reg;
>   	int uV;
>   
> -	if (!pctl->desc->io_bias_cfg_variant)
> +	if (pctl->desc->io_bias_cfg_variant == BIAS_VOLTAGE_NONE ||
> +	    pctl->desc->io_bias_cfg_variant == BIAS_VOLTAGE_PIO_POW_AUTO)
>   		return 0;
>   
>   	uV = regulator_get_voltage(supply);
> @@ -1655,6 +1656,10 @@ int sunxi_pinctrl_init_with_flags(struct platform_device *pdev,
>   	if (IS_ERR(clk))
>   		return PTR_ERR(clk);
>   
> +	/* Select auto (01) for every bank, including shared VCC-IO. */
> +	if (desc->io_bias_cfg_variant == BIAS_VOLTAGE_PIO_POW_AUTO)
> +		writel(0x55555555, pctl->membase + pctl->pow_mod_sel_offset);
> +
>   	/*
>   	 * Seed the output latch shadow from the hardware so pins the
>   	 * bootloader left in output mode keep their state; see
> diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.h b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
> index 7c2f29e75519..7b36c5c2263e 100644
> --- a/drivers/pinctrl/sunxi/pinctrl-sunxi.h
> +++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
> @@ -130,6 +130,8 @@ enum sunxi_desc_bias_voltage {
>   	 */
>   	BIAS_VOLTAGE_PIO_POW_MODE_CTL,
>   	BIAS_VOLTAGE_PIO_POW_MODE_CTL_INV,
> +	/* Two-bit PIO_POW_MOD_SEL fields set to automatic voltage detection. */
> +	BIAS_VOLTAGE_PIO_POW_AUTO,
>   };
>   
>   struct sunxi_desc_function {
> 
> base-commit: 721850a3086d109c7ea5841673766a393747e4f1


