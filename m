Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43F3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 12:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IkfGKsn4;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=UkfXi6d2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:In-Reply-To:From:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e5fMfIo0p+Grorr9jAhyn1yUdZKJlCl2+L5eeECw980=; b=IkfGKsn4woNfJ2
	lUWM1uYFnbyf1d5oiugL+83OdfiTfwQxqyEx9tqDftBuLqn6RPbF0tbCrv5Mm6oLKifT0lF/zCg3E
	8EhixmwRbtRTxRCSsQsgUFMy07bbYVyP2N3Y3yq2MUrrLR7zdGqi5svIGYhMxRwxeZzPP8Kih1daB
	JYntkM8tijDCch77gSt82JRq1iya2wp0RgEGpMWEFgOK8fGg4zwWHKSkEV0lHVbfFm1FtIyuAfBMF
	L0OueFMHEg1i/gH7s7PJa6wnN0BucUphmAJgZy+QkKMIjO/ciw7qXbtxNxA5yjXad97WCn0CE24E0
	8n5mWYwyebaDy7+kpplQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9R4-00000002AJD-1jEb;
	Mon, 28 Dec 2026 12:02:42 +0000
Received: from mailout1.w1.samsung.com ([210.118.77.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9Qx-00000002AGF-40X3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 12:02:40 +0000
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261228120230euoutp01e4e9f66919c4743f517bb1e76a2a0d02~1aUAwAZTE2095520955euoutp017
	for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 12:02:30 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261228120230euoutp01e4e9f66919c4743f517bb1e76a2a0d02~1aUAwAZTE2095520955euoutp017
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798459350;
	bh=e5fMfIo0p+Grorr9jAhyn1yUdZKJlCl2+L5eeECw980=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=UkfXi6d2mbpDFuGzFI2i68yC5dcLMN4d2n3Wwx5iJ4Jlua9SF1U/wi2RjldEWdvok
	 LyPi4nHCmRL82osfkWh8jp9wb0536L5fXLEan+paz8If4OMF21m68EbCWvmAyPSHra
	 u+ORdmoCvGhB8iTqtdKGJZfwHOBEpQLqYlvnDfP0=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261228120230eucas1p20f5f135bcf76dd909dcae51e57e98ca0~1aUAaekgZ2738827388eucas1p2M;
	Mon, 28 Dec 2026 12:02:30 +0000 (GMT)
Received: from [192.168.1.44] (unknown [106.210.136.40]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261228120229eusmtip1d3832ffeb6c6d6e5af25ab918455c506~1aT-bf0rM0306203062eusmtip1K;
	Mon, 28 Dec 2026 12:02:29 +0000 (GMT)
Message-ID: <8c18b015-75e5-4cc1-855b-65c5d65519e7@samsung.com>
Date: Mon, 28 Dec 2026 13:02:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 4/5] phy: starfive: Add jh7110-inno-hdmi-phy driver
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
	<neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, Krzysztof
	Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Heiko
	Stuebner <heiko@sntech.de>, Emil Renner Berthing <kernel@esmil.dk>, Hal Feng
	<hal.feng@starfivetech.com>, Dominique Belhachemi <db@domibel.de>, Andy Yan
	<andyshrk@163.com>, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
	linux-riscv@lists.infradead.org, Marek Szyprowski
	<m.szyprowski@samsung.com>, Icenowy Zheng <zhengxingda@iscas.ac.cn>, Chaoyi
	Chen <chaoyi.chen@rock-chips.com>, Joshua Peisach <jpeisach@ubuntu.com>,
	Byron Stanoszek <gandalf@winds.org>, OOHehir <oo.hehir@gmail.com>
Content-Language: en-US
From: Michal Wilczynski <m.wilczynski@samsung.com>
In-Reply-To: <ayukJZks8nbSOcoB@debian>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261228120230eucas1p20f5f135bcf76dd909dcae51e57e98ca0
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261124095558eucas1p1db26c8f9a467aaeb76446dd73ecaab70
X-EPHeader: CA
X-CMS-RootMailID: 20261124095558eucas1p1db26c8f9a467aaeb76446dd73ecaab70
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
	<CGME20261124095558eucas1p1db26c8f9a467aaeb76446dd73ecaab70@eucas1p1.samsung.com>
	<20261124-jh7110-inno-hdmi-phy-v8-4-5e3008122cba@samsung.com>
	<ayukJZks8nbSOcoB@debian>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_040236_608892_BC4CADE4 
X-CRM114-Status: GOOD (  34.17  )
X-Spam-Score: -5.7 (-----)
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hi Mani,
On 12/23/26 11:49, Manivannan Sadhasivam wrote:
> On Tue, Nov 24, 2026 at 10:54:01AM +0100, Michal Wilczynski wrote:
>> Add the HDMI PHY driver for the StarFive JH7110.
>>
> These details are not relevant in the Kconfig helper text. Please drop them.
> 
>> +	  It is responsible for two main functions:
>> +	  1. PHY Provider: It provides standard PHY operations (.power_on,
>> +	     .power_off) for the HDMI controller (bridge) driver. This
>> +	     involves configuring the Post-PLL and analog TMDS blocks.
>> +	  2. Clock Provider: It registers as a clock provider to supply the
>> +	     variable pixel clock (hdmi_pclk) to the HDMI controller and
>> +	     the VOUT subsystem, which it generates using the Pre-PLL.
>> +
> 
> Same here, but just shorten the text instead of dropping.

Will do

> 
>>  config PHY_STARFIVE_JH7110_PCIE
>>  	tristate "Starfive JH7110 PCIE 2.0/USB 3.0 PHY support"
>>  	depends on HAS_IOMEM
>> diff --git a/drivers/phy/starfive/Makefile b/drivers/phy/starfive/Makefile
>> index eedc4a6fec156320c99ac0a0da609083b6a6a695..e7b13f00880b500f933f21b6037384d5c6884e3e 100644
>> --- a/drivers/phy/starfive/Makefile
>> +++ b/drivers/phy/starfive/Makefile
>> @@ -1,5 +1,6 @@
>>  # SPDX-License-Identifier: GPL-2.0
>>  obj-$(CONFIG_PHY_STARFIVE_JH7110_DPHY_RX)	+= phy-jh7110-dphy-rx.o
>>  obj-$(CONFIG_PHY_STARFIVE_JH7110_DPHY_TX)	+= phy-jh7110-dphy-tx.o
>> +obj-$(CONFIG_PHY_STARFIVE_JH7110_INNO_HDMI)	+= phy-jh7110-inno-hdmi.o
>>  obj-$(CONFIG_PHY_STARFIVE_JH7110_PCIE)		+= phy-jh7110-pcie.o
>>  obj-$(CONFIG_PHY_STARFIVE_JH7110_USB)		+= phy-jh7110-usb.o
>> diff --git a/drivers/phy/starfive/phy-jh7110-inno-hdmi.c b/drivers/phy/starfive/phy-jh7110-inno-hdmi.c
>> new file mode 100644
>> index 0000000000000000000000000000000000000000..dced35c5c884b5348c575799f64ec349901ef371
>> --- /dev/null
>> +++ b/drivers/phy/starfive/phy-jh7110-inno-hdmi.c
>> @@ -0,0 +1,561 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/*
>> + * Copyright (c) 2017 Rockchip Electronics Co. Ltd.
>> + * Copyright (c) 2025 Samsung Electronics Co., Ltd.
> 
> Don't you need to update the year to 2026? I think by the time this series gets
> merged it will be 2027.

I think so, this series has been worked on for some time.

> 
>> + *
>> + * Author: Zheng Yang <zhengyang@rock-chips.com>
>> + * Author: Michal Wilczynski <m.wilczynski@samsung.com>
>> + *
>> + * The register layout and programming sequence derive from
>> + * drivers/phy/rockchip/phy-rockchip-inno-hdmi.c; the JH7110 places the
>> + * same Innosilicon PHY block at a 0x100 register offset.
>> + *
>> + * This driver handles the PHY portion of the StarFive Innosilicon HDMI IP,
>> + * which is part of a monolithic HDMI block. It provides the variable pixel
>> + * clock (from the Pre-PLL) and the PHY operations (for the Post-PLL/analog).
>> + */
>> +
>> +#include <linux/array_size.h>
>> +#include <linux/bitfield.h>
>> +#include <linux/bits.h>
>> +#include <linux/clk.h>
>> +#include <linux/clk-provider.h>
>> +#include <linux/delay.h>
>> +#include <linux/io.h>
>> +#include <linux/iopoll.h>
>> +#include <linux/math64.h>
>> +#include <linux/module.h>
>> +#include <linux/of.h>
>> +#include <linux/platform_device.h>
>> +#include <linux/regmap.h>
>> +#include <linux/phy/inno-hdmi-phy.h>
>> +#include <linux/phy/phy.h>
>> +#include <linux/slab.h>
>> +
>> +/*
>> + * StarFive (JH7110) Innosilicon HDMI PHY Register Definitions
>> + */
>> +
>> +/* REG: 0x1aa */
> 
> If you do not have definite register names, then there is no need to duplicate
> the register address in comment.

ok

> 
>> +
>> +struct starfive_hdmi_phy {
>> +	struct device *dev;
>> +	struct regmap *regmap;
>> +	struct phy *phy;
>> +	struct clk *refoclk;
> 
> refclk?

sure

> 
>> +
>> +	struct inno_hdmi_phy_pre_pll pre_pll;
>> +
>> +	struct clk_hw hw;
>> +	/* Last rate programmed into the pre-PLL, protected by the clk core. */
>> +	unsigned long pixclock;
>> +};
>> +
>> +static inline void inno_write(struct starfive_hdmi_phy *inno, u32 reg, u8 val)
>> +{
> 
> No inline keyword in .c file please. Compiler will inline the function on its
> own.

ok

> 
>> +	regmap_write(inno->regmap, reg * 4, val);
> 
> Is this 4 byte a register stride? Wondering why it is not computed directly in
> the offset.

Yes. The PHY registers are 8 bits wide, but each one occupies its own
32-bit word, so register N is at byte offset N * 4 in the parent's
regmap (e.g. 0x1a2 is at 0x688).

I kept the defines as register indices to match the Rockchip Innosilicon
PHY driver and the common helper which both take indices and do the
same conversion. Using byte offsets here would mix two numbering schemes
in one PHY.

> 
>> +}
>> +
>> +static inline void inno_update_bits(struct starfive_hdmi_phy *inno, u16 reg,
>> +				    u8 mask, u8 val)
>> +{
>> +	regmap_update_bits(inno->regmap, reg * 4, mask, val);
>> +}
>> +
>> +#define inno_poll(inno, reg, val, cond, sleep_us, timeout_us) \
>> +	regmap_read_poll_timeout((inno)->regmap, (reg) * 4, val, cond, \
>> +				 sleep_us, timeout_us)
> 
> Drop the macro please. It adds no value.

ok

> 

>> +		dev_err(inno->dev, "Failed to find Post-PLL config\n");
>> +		ret = -EINVAL;
>> +		goto err_power_down;
>> +	}
>> +	dev_dbg(inno->dev, "Inno HDMI PHY Power On: tmdsclk %lu\n", tmdsclock);
> 
> Driver name should get printed with 'dev' name.

yeah

> 
>> +
>> +	/* The post divider value is written to the register as-is. */
>> +	reg_1ad_value = cfg->post_div_en ? cfg->postdiv : 0x00;

>> +
>> +	inno->dev = dev;
>> +
>> +	/* Get the regmap from the parent device */
>> +	regmap = dev_get_regmap(parent, NULL);
>> +	if (!regmap) {
>> +		dev_err(dev, "Failed to get parent regmap\n");
> 
> Use dev_err_probe() throughout probe.
> 
> - Mani
> 

Thank you very much for your review. The changes will be applied, and I
think I will send the v9 in early January after the holiday season and
merge window closes.

Best regards,
-- 
Michal Wilczynski <m.wilczynski@samsung.com>

