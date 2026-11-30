Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C733606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 20:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VUENEmFd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0vLx9xm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Hky6VYPXdPeFQZqdeUMMRZWwYrGfKcXIlaHgxZDjpIY=; b=VUENEmFdjlUjh1dohcgkDFBxoR
	f0m0MrFWzAgUeatJ3tRxlGP8DZZOYZX8hdKJ2lN6GRbTcZ8LYZpQG49BUt/lb0Mdw7Mcf51pQgrzX
	rjR25/TK0ZnYCsO0r31jGbBT6mrpz+hiuACb4KbbZ909OZNw+kDxuwurH3km4zx2wa/TzMx8xOpL6
	fziTlATDggYla4dWOzanGusuowwYygqTueSvCRuelTZUxHk5Pyvhw7RrKfOmxy08PU/u8FCCAXMdY
	bV/foXkFgE3gZnrs3MNiIrLGE17/AAVjUCFos0NGsAdEpw3MNmgKs5MwkXGEwhI39I5TnpPP+YRKk
	OolEXsWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7k6-00000005mmO-2ITz;
	Mon, 30 Nov 2026 20:12:54 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7k4-00000005mls-3iJX;
	Mon, 30 Nov 2026 20:12:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3EC8F41073;
	Mon, 30 Nov 2026 20:12:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1C171F00896;
	Mon, 30 Nov 2026 20:12:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796069572;
	bh=Hky6VYPXdPeFQZqdeUMMRZWwYrGfKcXIlaHgxZDjpIY=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=e0vLx9xmVhXZNrFwq+lF0zqOBAKz+V2wrkMIUEJ/xE4lCy8ik9WC6VzItPfW/deka
	 RN1yJ+98Q+0hpjnejS2+vhHyRW+Z9qmZzNusWWvO2nVH2gSSHthqWqGOoE4YgO0iIn
	 2BM1x9dFa8cnkmbljHozIxacEvrSxv4VfFuvIpXNJZz5FTK+19yTatEeN5Tso+J1KJ
	 Q7QV6heR2DoWNwkNF/MTwNZn/lMoQnmZnkIlKylYqiqyRubLOWUUXHJNz4gK4alicU
	 948RI12OF1Q6xXQD10IQN2EJIvL5BqEuW5oG6mnCJvuGNqNjrilNINe/AwkRFoRK1n
	 LU7+a/pgldxVg==
Date: Mon, 30 Nov 2026 14:12:50 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Vinod Koul <vkoul@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, Lee Jones <lee@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	devicetree@vger.kernel.org, linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/9] PCI: sunxi: Add Allwinner A733 DesignWare PCIe
 host controller driver
Message-ID: <20261130201250.GA339623@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130052450.177136-5-alastair@d-silva.org>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 04:24:45PM +1100, Alastair D'Silva wrote:
> Add a DesignWare PCIe Root Complex glue driver for Allwinner A733
> (sun60i) SoCs using dw_pcie_host_init().

> +++ b/drivers/pci/controller/dwc/Kconfig
> @@ -487,6 +487,21 @@ config PCIE_STM32_EP
>  	  This driver can also be built as a module. If so, the module
>  	  will be called pcie-stm32-ep.
>  
> +config PCIE_SUNXI
> +	tristate "Allwinner A733 (sun60i) PCIe host controller"

Reorder this so the Kconfig menu stays sorted by vendor.

> +#define SII_INT_MASK0			0x0e00
> +#define INTX_RX_ASSERT_SHIFT		5

Remove *_SHIFT definitions and use FIELD_GET() etc.  See other drivers
for examples.

> +#define INTX_RX_ASSERT_MASK		GENMASK(8, 5)
> +#define INTX_RX_ASSERT(x)		BIT((x) + INTX_RX_ASSERT_SHIFT)

> +static int sunxi_pcie_start_link(struct dw_pcie *pci)
> +{
> +	struct sunxi_pcie *sunxi = to_sunxi_pcie(pci);
> +	u32 val;
> +
> +	if (sunxi->rst_gpio) {
> +		/* Ensure T_PERST-CLK (>= 100 us) after REFCLK is stable */
> +		usleep_range(100, 200);

Use #define from drivers/pci/pci.h for the sleep.  Add one if needed.

> +static int sunxi_pcie_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct sunxi_pcie *sunxi;
> +	int ret;
> +
> +	sunxi = devm_kzalloc(dev, sizeof(*sunxi), GFP_KERNEL);
> +	if (!sunxi)
> +		return -ENOMEM;
> +
> +	sunxi->pci.dev = dev;
> +	sunxi->pci.ops = &sunxi_dw_pcie_ops;
> +	sunxi->pci.pp.ops = &sunxi_pcie_host_ops;
> +	raw_spin_lock_init(&sunxi->intx_lock);
> +	platform_set_drvdata(pdev, sunxi);
> +
> +	ret = sunxi_pcie_get_resources(pdev, sunxi);
> +	if (ret)
> +		return ret;
> +
> +	ret = devm_pm_runtime_enable(dev);
> +	if (ret)
> +		return ret;
> +
> +	ret = pm_runtime_resume_and_get(dev);
> +	if (ret < 0)
> +		return ret;
> +
> +	if (sunxi->vpcie3v3) {
> +		ret = regulator_enable(sunxi->vpcie3v3);
> +		if (ret)
> +			goto err_pm;
> +	}
> +
> +	/* Ensure T_PVPERL (100 ms) from power/PERST# assertion before release */
> +	if (sunxi->vpcie3v3 || sunxi->rst_gpio)
> +		msleep(PCIE_T_PVPERL_MS);
> +
> +	ret = clk_set_rate(sunxi->clks[CLK_ID_SLV].clk, PCIE_SLV_CLK_RATE);
> +	if (ret)
> +		goto err_reg;
> +
> +	ret = clk_bulk_prepare_enable(NUM_SUNXI_PCIE_CLKS, sunxi->clks);
> +	if (ret)
> +		goto err_reg;
> +
> +	ret = reset_control_bulk_assert(NUM_SUNXI_PCIE_RSTS, sunxi->rsts);
> +	if (ret)
> +		goto err_clks;
> +
> +	usleep_range(10, 20);

Reference for this?

