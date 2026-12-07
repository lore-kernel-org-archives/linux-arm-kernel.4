Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D63F606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 22:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CUWFUJXG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCRgvtb8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xGntNIHGy/lwDdTOWOGiAxS9FqdkTACUOW1fkAQQ9pM=; b=CUWFUJXGMTei03
	KyledxcIujvYu/6whVHSCPcWzAlQ3ax826/DhCvpbC6k6QsSRe76aOetWBiZhHouL580ia9db5Szd
	280+b5GoPdZTtqkPjaJEhbw3RElMmiakIhS3g9QXblOq69QcAabOPCixeZvTrRvXCObf2zI+pUMQX
	txbhpLTc/HvwXDx6onqYBeq7OHDt3XsXbb/Atirkn2d3f/6n5CBQ/xoTN6m5NIcnBBr6pvWYRa0tN
	MBKiqaM0xsPYsvx2FbjgX6C4EEzMKZKXB2gKeQTE874SYdTAfV1tidQpPiBGQjhNQxhk/MadCx8yF
	BjTMOE8aCuZaWoTItx6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahQE-00000007fl2-2TcV;
	Mon, 07 Dec 2026 22:43:02 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahQD-00000007fkw-0Xyk
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 22:43:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6358E60CF6;
	Mon,  7 Dec 2026 22:43:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A64E21F00936;
	Mon,  7 Dec 2026 22:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796683380;
	bh=xGntNIHGy/lwDdTOWOGiAxS9FqdkTACUOW1fkAQQ9pM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=BCRgvtb84IUNsUAqHu5Jq0nkl5jk83QdvOB5OCB0jNGZI/147QMPfx135WFfZNHES
	 k0bpL9LAjqKs4zwaaMBnr0VLKMUt6mWkGSUwRNag/K5tFRktsFWkhcy/5eYOy928+w
	 gl6aHdDzFsOxn99xuTtYFTKReumgjH2m4qug3hWbrEQ6yL7/Fg5KVCREzNgWdVp3qm
	 vuZY9wXF7MexVlmDTsS7XyWbDStCaVHXgpIzi+jKg0a1pydzCAlMHluudwU5wrl4pE
	 8ntVryPoD9bsAYG91H2xB1mrA4ucFmQL5lKu0Zp3iM4uMMIL/cJk96Ra4VLrKFqsea
	 s50dCXzE7Tlqg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 3/6] clk: Add Cortina Systems CS7542 clocks
From: Brian Masney <masneyb@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261129-cs7542-syscon-v6-3-553dc4c01460@gmail.com>
References: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
 <20261129-cs7542-syscon-v6-3-553dc4c01460@gmail.com>
Date: Mon, 07 Dec 2026 17:42:53 -0500
Message-Id: <179668337328.43109.6911296838204536087.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=7021; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=a9ajQGVeAYX5WGTNIGCepgb034njl8eTRX9Ap8/BIDU=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFzfJufnid6Ksl8vXN3D+5zaUvj8yefuaI9YG1qRejm
 o/2Ll93pKOUhUGMi0FWTJFlSa5RQUTqKtt7dzRZYOawMoEMYeDiFICJ9MxgZJgU35l79IffV2fV
 KqmCI467nhr72HPt/eUiFc5dtXOeYBcjw/zVFjp3mDf1b/U5xmpau9dT2X9mZtqWC6/0tnkvMvm
 lxw0A
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fil,

> Register the APB, CPU and AXI clocks from the boot strap and the three
> PCIe gates through one provider on the global syscon. Timers require
> the APB rate before platform device registration.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  drivers/clk/Kconfig      |   9 +++
>  drivers/clk/Makefile     |   1 +
>  drivers/clk/clk-cs7542.c | 161 +++++++++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 171 insertions(+)
>
> diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
> index 97db129f184e..1922c91e4b3e 100644
> --- a/drivers/clk/Kconfig
> +++ b/drivers/clk/Kconfig
> @@ -58,6 +58,15 @@ config LMK04832
>  	  Say yes here to build support for Texas Instruments' LMK04832 Ultra
>  	  Low-Noise JESD204B Compliant Clock Jitter Cleaner With Dual Loop PLLs
>  
> +config COMMON_CLK_CS7542
> +	bool "Cortina Systems CS7542 clocks"
> +	depends on OF && HAS_IOMEM

Which platform is this on? Is there an existing corresponding ARCH_XXX
defined? Please please add COMPILE_TEST like so:

    depends on <ARCH_XXX> || COMPILE_TEST

Also I see APPLE_NCO below, so this doesn't appear to be sorted.

> +	select MFD_SYSCON
> +	help
> +	  Read the boot straps to provide the APB, CPU and AXI clocks.
> +	  Also provide the three PCIe clock gates. The APB clock is needed
> +	  by the timers before platform devices probe.
> +
>  config COMMON_CLK_APPLE_NCO
>  	tristate "Clock driver for Apple SoC NCOs"
>  	depends on ARCH_APPLE || COMPILE_TEST
> diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
> index 99377a13ebc5..06bc2589338b 100644
> --- a/drivers/clk/Makefile
> +++ b/drivers/clk/Makefile
> @@ -63,6 +63,7 @@ obj-$(CONFIG_ARCH_AXXIA)		+= clk-axm5516.o
>  obj-$(CONFIG_COMMON_CLK_BD718XX)	+= clk-bd718x7.o
>  obj-$(CONFIG_COMMON_CLK_BM1880)		+= clk-bm1880.o
>  obj-$(CONFIG_COMMON_CLK_CDCE706)	+= clk-cdce706.o
> +obj-$(CONFIG_COMMON_CLK_CS7542)		+= clk-cs7542.o

Please keep the list sorted.

>  obj-$(CONFIG_COMMON_CLK_CDCE925)	+= clk-cdce925.o
>  obj-$(CONFIG_ARCH_CLPS711X)		+= clk-clps711x.o
>  obj-$(CONFIG_COMMON_CLK_CS2000_CP)	+= clk-cs2000-cp.o
> diff --git a/drivers/clk/clk-cs7542.c b/drivers/clk/clk-cs7542.c
> new file mode 100644
> index 000000000000..643bfaf8456f
> --- /dev/null
> +++ b/drivers/clk/clk-cs7542.c
> @@ -0,0 +1,161 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/* Cortina Systems CS7542 global clocks. */
> +
> +#include <linux/bitfield.h>
> +#include <linux/clk-provider.h>
> +#include <linux/err.h>
> +#include <linux/init.h>
> +#include <linux/mfd/syscon.h>
> +#include <linux/of.h>
> +#include <linux/printk.h>
> +#include <linux/regmap.h>
> +#include <linux/slab.h>
> +
> +#include <dt-bindings/clock/cortina,cs7542-clock.h>
> +
> +#define CS7542_GLOBAL_STRAP	0x0c
> +#define CS7542_STRAP_SPEED	GENMASK(3, 1)
> +#define CS7542_NUM_FIXED_CLKS	3
> +#define CS7542_NUM_CLKS		6
> +
> +/* Rates from the GPL vendor kernel's get_platform_clk(). */
> +static const unsigned long cs7542_rates[][CS7542_NUM_FIXED_CLKS] = {
> +	/* APB, CPU, AXI */
> +	{ 100000000, 400000000, 133333333 },
> +	{ 100000000, 600000000, 150000000 },
> +	{ 100000000, 700000000, 140000000 },
> +	{ 100000000, 800000000, 160000000 },
> +	{ 100000000, 900000000, 150000000 },
> +	{ 150000000, 750000000, 150000000 },
> +	{ 170000000, 850000000, 141666667 },
> +};

Please model these clocks as an actual tree, rather than having a
hardcoded rate table. More on this below.

> +
> +static const char * const cs7542_clock_names[] = {
> +	[CS7542_CLK_APB] = "cs7542-apb",
> +	[CS7542_CLK_CPU] = "cs7542-cpu",
> +	[CS7542_CLK_AXI] = "cs7542-axi",
> +	[CS7542_CLK_PCIE0] = "cs7542-pcie0",
> +	[CS7542_CLK_PCIE1] = "cs7542-pcie1",
> +	[CS7542_CLK_PCIE2] = "cs7542-pcie2",
> +};
> +
> +#define CS7542_PORTS	3
> +#define GLOBAL_CONFIG	0x10

Prefix with CS7542_

> +
> +struct cs7542_gate {
> +	struct clk_hw hw;
> +	struct regmap *map;
> +	u32 mask;
> +};
> +
> +struct cs7542_clocks {
> +	struct cs7542_gate gates[CS7542_PORTS];
> +	struct clk_hw_onecell_data *clks;
> +};
> +
> +static int cs7542_gate_prepare(struct clk_hw *hw)
> +{
> +	struct cs7542_gate *gate = container_of(hw, struct cs7542_gate, hw);
> +
> +	return regmap_update_bits(gate->map, GLOBAL_CONFIG, gate->mask, gate->mask);
> +}
> +
> +static void cs7542_gate_unprepare(struct clk_hw *hw)
> +{
> +	struct cs7542_gate *gate = container_of(hw, struct cs7542_gate, hw);
> +
> +	regmap_update_bits(gate->map, GLOBAL_CONFIG, gate->mask, 0);
> +}
> +
> +static int cs7542_gate_is_prepared(struct clk_hw *hw)
> +{
> +	struct cs7542_gate *gate = container_of(hw, struct cs7542_gate, hw);
> +
> +	return regmap_test_bits(gate->map, GLOBAL_CONFIG, gate->mask) > 0;
> +}
> +
> +static const struct clk_ops cs7542_gate_ops = {
> +	.prepare = cs7542_gate_prepare,
> +	.unprepare = cs7542_gate_unprepare,
> +	.is_prepared = cs7542_gate_is_prepared,

Since this is MMIO-based, you should use enable instead of prepare.

> +};
> +
> +static void __init cs7542_clk_init(struct device_node *np)
> +{
> +	struct cs7542_clocks *ctl;
> +	struct regmap *map;
> +	unsigned int strap, speed;
> +	int i, j, ret;

Reverse Christmas tree.

> +
> +	map = syscon_node_to_regmap(np);
> +	if (IS_ERR(map)) {
> +		pr_err("%pOF: cannot get global regmap: %ld\n", np, PTR_ERR(map));
> +		return;
> +	}
> +
> +	ret = regmap_read(map, CS7542_GLOBAL_STRAP, &strap);
> +	if (ret) {
> +		pr_err("%pOF: cannot read clock strap: %d\n", np, ret);
> +		return;
> +	}
> +
> +	speed = FIELD_GET(CS7542_STRAP_SPEED, strap);
> +	if (speed >= ARRAY_SIZE(cs7542_rates)) {
> +		pr_err("%pOF: unsupported clock strap %u\n", np, speed);
> +		return;
> +	}
> +
> +	ctl = kzalloc(sizeof(*ctl), GFP_KERNEL);
> +	if (!ctl)
> +		return;
> +	ctl->clks = kzalloc_flex(*ctl->clks, hws, CS7542_NUM_CLKS);
> +	if (!ctl->clks) {
> +		kfree(ctl);
> +		return;
> +	}
> +	ctl->clks->num = CS7542_NUM_CLKS;
> +
> +	for (i = 0; i < CS7542_NUM_FIXED_CLKS; i++) {
> +		ctl->clks->hws[i] = clk_hw_register_fixed_rate(NULL,
> +							       cs7542_clock_names[i], NULL,
> +							       0, cs7542_rates[speed][i]);
> +		if (IS_ERR(ctl->clks->hws[i])) {
> +			ret = PTR_ERR(ctl->clks->hws[i]);
> +			goto err_unregister_fixed;
> +		}
> +	}
> +
> +	for (j = 0; j < CS7542_PORTS; j++) {
> +		struct cs7542_gate *gate = &ctl->gates[j];
> +		struct clk_init_data init = {
> +			.name = cs7542_clock_names[CS7542_CLK_PCIE0 + j],
> +			.ops = &cs7542_gate_ops,

Where's the parents?

> +		};
> +
> +		/* Gate-only controls: no source frequency is assumed. */

Because there is no parent.

> +		gate->map = map;
> +		gate->mask = BIT(10 + 2 * j);
> +		gate->hw.init = &init;
> +		ret = clk_hw_register(NULL, &gate->hw);

Only register the system timer from __init, and do the rest from a
platform device.

Brian

-- 
Brian Masney <masneyb@kernel.org>

