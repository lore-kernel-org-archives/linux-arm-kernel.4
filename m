Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6852D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 17:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eV23MKPg;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=PhSX/jxZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mxBplWgQxTskP91sYdqrwPyEvqoweUhNLkQaBtmrQ1Q=; b=eV23MKPgILiDE+
	6i841/uKNN22psrx9tY2f50P7IwQpJS0R0CMQrY/f1S+I3hPXaRDSKDXqVBMQ8GcYZulwSDCcv7NI
	fRDrzDJW3m9+WyFF+K3RWJvGvCjraTJ1QMx2GslW25Wrvj9mstCaMIG/spFPlPTFneuTqx9fEYUZ4
	rQTxtdM9GWTeVCezW6L8BU4/sFjKZvW2V0u8HxbjlV4gIpzRTXhUqo8XK7Ek8zA0ugHyUfT0u0FtI
	JLEkXC6wpWNFxx3tEbnzEKdPlp4FjV6JG87wgssU25TFaxCOjW7ni+8uuk7+7t1PQeR+7UZSHeM2L
	aP0m5bqCQupdq5UP80Ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWu2-000000012YU-2erX;
	Fri, 04 Dec 2026 17:16:58 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWtr-000000012X0-1Wg9
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:16:57 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id A121BC026D8;
	Fri,  4 Dec 2026 17:16:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B060D603C4;
	Fri,  4 Dec 2026 17:16:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 599F911EA1834;
	Fri, 04 Dec 2026 18:16:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796404599; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=mxBplWgQxTskP91sYdqrwPyEvqoweUhNLkQaBtmrQ1Q=;
	b=PhSX/jxZVWayikqs6S2Wtve1ziaQ5U09DdTXMTtH5p6Tlzza2W0CsJBlFUS1m5bIGnP4sH
	xKZVHhGNGPzsQF46sOP3qIkm9wZp8VR23KyjXG8woIFMXTtbqLjO3O3AndSmgKltoAqjTX
	LGVx4kaIph9VclwnVZ63rHkhazxrSNeF6jhu1azJiDZiTrfnifcV8rAcDxrcpO7bZdkpoc
	xy3MZ6FAY3E7msYFUkwM8UjcIF09OKYulmOvVNJh/cZt4+b3MIe8jihNiZ1o2fzpGLRtYF
	j1N3WUgi9ZF2r6VCUUjYJC5zBoHGPmaZZtFnc4Js6EbbyPCkidGsvLcPTj0a+w==
Message-ID: <d4eda519-290f-46c3-bb39-51428869ef23@bootlin.com>
Date: Fri, 4 Dec 2026 18:16:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v5 2/2] net: stmmac: Add glue layer for Synaptics
 SL2610 SoC
To: Jisheng Zhang <jszhang@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 richard.genoud@bootlin.com
References: <20261204152836.31432-1-jszhang@kernel.org>
 <20261204152836.31432-3-jszhang@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261204152836.31432-3-jszhang@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_091652_551969_94CE00AC 
X-CRM114-Status: GOOD (  29.11  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/4/26 16:28, Jisheng Zhang wrote:
> Add dwmac glue driver to support the DesignWare-based GMAC controllers
> in the Synaptics SL2610 SoC.
> 
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> ---
>  drivers/net/ethernet/stmicro/stmmac/Kconfig   |  11 ++
>  drivers/net/ethernet/stmicro/stmmac/Makefile  |   1 +
>  .../net/ethernet/stmicro/stmmac/dwmac-syna.c  | 165 ++++++++++++++++++
>  3 files changed, 177 insertions(+)
>  create mode 100644 drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/Kconfig b/drivers/net/ethernet/stmicro/stmmac/Kconfig
> index c6559e749c0c..79ffebcaba0e 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/Kconfig
> +++ b/drivers/net/ethernet/stmicro/stmmac/Kconfig
> @@ -310,6 +310,17 @@ config DWMAC_SUN55I
>  	  stmmac device driver. This driver is used for A523/T527
>  	  GMAC200 ethernet controller.
>  
> +config DWMAC_SYNA
> +	tristate "Synaptics SL2610 DWMAC support"
> +	depends on OF && HAS_DMA && (ARCH_BERLIN || COMPILE_TEST)
> +	select MFD_SYSCON
> +	help
> +	  Support for the Synaptics SL2610 DesignWare Ethernet MAC glue.
> +	  This configures the PHY interface through the system controller.
> +
> +	  To compile this driver as a module, choose M here. The module
> +	  will be called dwmac-syna.
> +
>  config DWMAC_THEAD
>  	tristate "T-HEAD dwmac support"
>  	depends on OF && (ARCH_THEAD || COMPILE_TEST)
> diff --git a/drivers/net/ethernet/stmicro/stmmac/Makefile b/drivers/net/ethernet/stmicro/stmmac/Makefile
> index b16a456b730e..d132353e9403 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/Makefile
> +++ b/drivers/net/ethernet/stmicro/stmmac/Makefile
> @@ -35,6 +35,7 @@ obj-$(CONFIG_DWMAC_STM32)	+= dwmac-stm32.o
>  obj-$(CONFIG_DWMAC_SUNXI)	+= dwmac-sunxi.o
>  obj-$(CONFIG_DWMAC_SUN8I)	+= dwmac-sun8i.o
>  obj-$(CONFIG_DWMAC_SUN55I)	+= dwmac-sun55i.o
> +obj-$(CONFIG_DWMAC_SYNA)	+= dwmac-syna.o
>  obj-$(CONFIG_DWMAC_THEAD)	+= dwmac-thead.o
>  obj-$(CONFIG_DWMAC_ULTRARISC)	+= dwmac-ultrarisc.o
>  obj-$(CONFIG_DWMAC_DWC_QOS_ETH)	+= dwmac-dwc-qos-eth.o
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c
> new file mode 100644
> index 000000000000..b2cb47c0d39e
> --- /dev/null
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c
> @@ -0,0 +1,165 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Synaptics DWMAC platform driver
> + *
> + * Copyright (C) 2026 Synaptics Incorporated
> + * Author: Jisheng Zhang <jszhang@kernel.org>
> + *
> + */
> +
> +#include <linux/bitfield.h>
> +#include <linux/bitops.h>
> +#include <linux/module.h>
> +#include <linux/mfd/syscon.h>
> +#include <linux/of.h>
> +#include <linux/of_device.h>
> +#include <linux/of_net.h>
> +#include <linux/platform_device.h>
> +#include <linux/regmap.h>
> +
> +#include "stmmac_platform.h"
> +
> +#define CTL_PHY_INTF_SEL	GENMASK(4, 1)
> +#define CTL_PHY_INTF_RGMII	FIELD_PREP(CTL_PHY_INTF_SEL, PHY_INTF_SEL_RGMII)
> +#define CTL_PHY_INTF_RMII	FIELD_PREP(CTL_PHY_INTF_SEL, PHY_INTF_SEL_RMII)
> +
> +#define SYNA_RGMII0_CTRL	0xa18
> +#define SYNA_RGMII1_CTRL	0xa3c
> +#define SYNA_TW_PORT_CTRL	0xa04
> +#define SYNA_MDIO_MASTER_SEL	BIT(4)
> +
> +struct syna_dwmac {
> +	struct plat_stmmacenet_data *plat;
> +	struct regmap *regmap;
> +	u32 rgmii_ctl;
> +	struct device *dev;
> +};
> +
> +/* Only one MAC can provide the shared external MDIO bus. */
> +static unsigned long syna_mdio_claimed;

If another SoC with this glue comes up without that muxing logic but instead
uses one mdio per MAC, this won't work anymore :) But I don't see another
clean way of doing the validation, let's roll with this for now,

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> +
> +static void syna_dwmac_release_mdio(void *data)
> +{
> +	clear_bit(0, &syna_mdio_claimed);
> +}
> +
> +static int syna_dwmac_claim_mdio(struct syna_dwmac *dwmac)
> +{
> +	if (!dwmac->plat->mdio_node ||
> +	    !of_device_is_available(dwmac->plat->mdio_node))
> +		return 0;
> +
> +	if (test_and_set_bit(0, &syna_mdio_claimed))
> +		return dev_err_probe(dwmac->dev, -EINVAL,
> +				     "Shared MDIO bus already claimed\n");
> +
> +	return devm_add_action_or_reset(dwmac->dev, syna_dwmac_release_mdio, NULL);
> +}
> +
> +static int syna_dwmac_set_phy_intf_sel(void *bsp_priv, u8 phy_intf_sel)
> +{
> +	struct syna_dwmac *dwmac = bsp_priv;
> +	u32 phyif;
> +
> +	switch (phy_intf_sel) {
> +	case PHY_INTF_SEL_RMII:
> +		phyif = CTL_PHY_INTF_RMII;
> +		break;
> +	case PHY_INTF_SEL_RGMII:
> +		phyif = CTL_PHY_INTF_RGMII;
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	return regmap_update_bits(dwmac->regmap, dwmac->rgmii_ctl, CTL_PHY_INTF_SEL, phyif);
> +}
> +
> +static int syna_dwmac_init(struct device *dev, void *priv)
> +{
> +	struct syna_dwmac *dwmac = priv;
> +	u32 mdio_sel;
> +
> +	/* Only the MAC providing the shared MDIO bus selects its master. */
> +	if (!dwmac->plat->mdio_node ||
> +	    !of_device_is_available(dwmac->plat->mdio_node))
> +		return 0;
> +
> +	/* Interface-control offsets identify the hardware MAC, unlike aliases. */
> +	switch (dwmac->rgmii_ctl) {
> +	case SYNA_RGMII0_CTRL:
> +		mdio_sel = 0;
> +		break;
> +	case SYNA_RGMII1_CTRL:
> +		mdio_sel = SYNA_MDIO_MASTER_SEL;
> +		break;
> +	default:
> +		return dev_err_probe(dev, -EINVAL,
> +				     "Unknown Ethernet interface register %#x\n",
> +				     dwmac->rgmii_ctl);
> +	}
> +
> +	return regmap_update_bits(dwmac->regmap, SYNA_TW_PORT_CTRL,
> +				  SYNA_MDIO_MASTER_SEL, mdio_sel);
> +}
> +
> +static int syna_dwmac_probe(struct platform_device *pdev)
> +{
> +	struct stmmac_resources stmmac_res;
> +	struct plat_stmmacenet_data *plat;
> +	struct syna_dwmac *dwmac;
> +	int ret;
> +
> +	ret = stmmac_get_platform_resources(pdev, &stmmac_res);
> +	if (ret)
> +		return dev_err_probe(&pdev->dev, ret,
> +				     "failed to get resources\n");
> +
> +	plat = devm_stmmac_probe_config_dt(pdev, stmmac_res.mac);
> +	if (IS_ERR(plat))
> +		return dev_err_probe(&pdev->dev, PTR_ERR(plat),
> +				     "dt configuration failed\n");
> +
> +	dwmac = devm_kzalloc(&pdev->dev, sizeof(*dwmac), GFP_KERNEL);
> +	if (!dwmac)
> +		return -ENOMEM;
> +
> +	dwmac->regmap = syscon_regmap_lookup_by_phandle_args(pdev->dev.of_node,
> +							     "syna,syscon", 1,
> +							     &dwmac->rgmii_ctl);
> +	if (IS_ERR(dwmac->regmap))
> +		return dev_err_probe(&pdev->dev, PTR_ERR(dwmac->regmap),
> +				     "Failed to get syscon regmap\n");
> +
> +	dwmac->dev = &pdev->dev;
> +	dwmac->plat = plat;
> +	plat->bsp_priv = dwmac;
> +	plat->init = syna_dwmac_init;
> +	plat->set_phy_intf_sel = syna_dwmac_set_phy_intf_sel;
> +
> +	ret = syna_dwmac_claim_mdio(dwmac);
> +	if (ret)
> +		return ret;
> +
> +	return devm_stmmac_pltfr_probe(pdev, plat, &stmmac_res);
> +}
> +
> +static const struct of_device_id syna_dwmac_match[] = {
> +	{ .compatible = "syna,sl2610-dwmac" },
> +	{ /* sentinel */ }
> +};
> +MODULE_DEVICE_TABLE(of, syna_dwmac_match);
> +
> +static struct platform_driver syna_dwmac_driver = {
> +	.probe = syna_dwmac_probe,
> +	.driver = {
> +		.name = "syna-dwmac",
> +		.pm = &stmmac_pltfr_pm_ops,
> +		.of_match_table = syna_dwmac_match,
> +	},
> +};
> +module_platform_driver(syna_dwmac_driver);
> +
> +MODULE_AUTHOR("Jisheng Zhang <jszhang@kernel.org>");
> +MODULE_DESCRIPTION("Synaptics DWMAC platform driver");
> +MODULE_LICENSE("GPL");


