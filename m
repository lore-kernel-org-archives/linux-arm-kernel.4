Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01033606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 23:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PkVG+gkC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cLepqjyA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Oe95R1dMbsoG8wJPSI04ajk2nGDTgIRP7xqeb/zpQSI=; b=PkVG+gkCMQloQo
	/CcAt+bSQw01Q4/5nEKl4B9UeMNe/ygnWNotFT9hqsdBw74/u1+NQSkiehIwi2eGspPG7JDLLWB+B
	KdsWR9QAKZP13kx7FyLIMrHlx8cxOZ8mVgRQPVnyvU2fp6l2Qdv1YQtBzOG/q5bypNQm8KrDqHjZj
	MU7RLLXatRcQKt/IJJNE9pimLUtBv/aesaZXhxjUviADgVJDvFfyaumLh2GsSE9LAxriARUeCg/uQ
	GcXLJQ4cYgOYvusv4FPaAdEjPk3R0bXP8LU/xr79X32Gd1gLNJS+6KxMPjHwhfEpVhM+jJolOQTbt
	65EKF0OXoUoC+jEgha6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQeo-0000000DPwd-08Ok;
	Wed, 09 Dec 2026 23:01:06 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQem-0000000DPwT-0g3m
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 23:01:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3F94D612A1;
	Wed,  9 Dec 2026 23:01:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B52961F0092B;
	Wed,  9 Dec 2026 23:01:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796857263;
	bh=Oe95R1dMbsoG8wJPSI04ajk2nGDTgIRP7xqeb/zpQSI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=cLepqjyA+XKR1RO2O46dXu6aLbLFs4eFR+QaPcHP6SkeFPVW6ktb3UrwP7cnlbbHU
	 92zFcKB53kmQkW+R+LqM4cYWsTvt3+1Gr7Iktv2FGYfshEhHI1cYcPigzKaRlqaeTN
	 qVBA67TgJc1cc5XBk3sfyZQ9Qug+yTAkb3/v+W6sUaaUyGSe/iVWAxomer4otsrfpa
	 f+DPs1SdfdQj6vdzPsq58qLObhNtYSUBRwybpK0/7wVq/AdpqDSVKsQeyuLpsA9VvM
	 AUP48SJA8e3NtQbSJsLhF4Z/zk0hgRm2oJP46WSeFnEs1eqS7bhT/ZRXxkAvowavXl
	 /WpYJQaZ6Li7A==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 3/6] clk: Add Cortina Systems CS7542 clocks
From: Brian Masney <masneyb@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <masneyb@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
In-Reply-To: <20261208-cs7542-syscon-v7-3-94bc3b586968@gmail.com>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
 <20261208-cs7542-syscon-v7-3-94bc3b586968@gmail.com>
Date: Wed, 09 Dec 2026 18:00:57 -0500
Message-Id: <179685725722.364129.13176771017870447526.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=3992; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=x4fLaTxUWmpRc03Fix/5dtUKSnLF+ZbFdHBRTrnybTo=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIl766anvDL/ZiodO2kkMm+Wg78ymGJHaEWf6fM2iV10
 FmnLGhKRykLgxgXg6yYIsuSXKOCiNRVtvfuaLLAzGFlAhnCwMUpABOJ6WZkeBbhylQ+9/6TVRIf
 7505vq3HZ8oXQ8+vZZ6Bp/6oyfyQsWdkOHvdgCev/UTKT8+EsL1NPX0b5O7K5l77/i33M7OFwba
 HrAA=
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
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fil,

> Register the strap-selected APB clock early so the Cortex-A9 timers
> can use it during time initialization. Register CPU and AXI clocks
> at platform probe and defer lookups until both are available.
> 
> The rates are the seven hardware modes reported by the vendor
> kernel and bootloader. The upstream mapping is limited to these
> outputs until the parents of the PCIe clock gates are known.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  drivers/clk/Kconfig      |  12 ++++
>  drivers/clk/Makefile     |   1 +
>  drivers/clk/clk-cs7542.c | 172 +++++++++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 185 insertions(+)
>
> diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
> index 97db129f184e..9121f15bcff8 100644
> --- a/drivers/clk/Kconfig
> +++ b/drivers/clk/Kconfig
> @@ -66,6 +66,18 @@ config COMMON_CLK_APPLE_NCO
>  	  found on Apple SoCs such as t8103 (M1). The blocks are typically
>  	  generators of audio clocks.
>  
> +config COMMON_CLK_CS7542
> +	bool "Cortina Systems CS7542 clocks" if COMPILE_TEST && !ARCH_CORTINA_ACCESS

ARCH_CORTINA_ACCESS is not defined in this series, nor in next right
now.

> +	depends on ARCH_CORTINA_ACCESS || COMPILE_TEST
> +	depends on OF && HAS_IOMEM
> +	default ARCH_CORTINA_ACCESS
> +	select MFD_SYSCON
> +	help
> +	  Provide the APB, CPU and AXI clock rates selected by the boot
> +	  straps on the Cortina CS7542 SoC. The Cortex-A9 timer needs its
> +	  APB clock before platform devices probe. CPU and AXI are
> +	  registered when the clock controller platform device probes.
> +
>  config COMMON_CLK_MAX77686
>  	tristate "Clock driver for Maxim 77620/77686/77802 MFD"
>  	depends on MFD_MAX77686 || MFD_MAX77620 || COMPILE_TEST
> diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
> index 99377a13ebc5..c0411a6376ac 100644
> --- a/drivers/clk/Makefile
> +++ b/drivers/clk/Makefile
> @@ -66,6 +66,7 @@ obj-$(CONFIG_COMMON_CLK_CDCE706)	+= clk-cdce706.o
>  obj-$(CONFIG_COMMON_CLK_CDCE925)	+= clk-cdce925.o
>  obj-$(CONFIG_ARCH_CLPS711X)		+= clk-clps711x.o
>  obj-$(CONFIG_COMMON_CLK_CS2000_CP)	+= clk-cs2000-cp.o
> +obj-$(CONFIG_COMMON_CLK_CS7542)		+= clk-cs7542.o
>  obj-$(CONFIG_COMMON_CLK_EP93XX)		+= clk-ep93xx.o
>  obj-$(CONFIG_ARCH_SPARX5)		+= clk-sparx5.o
>  obj-$(CONFIG_COMMON_CLK_EN7523)		+= clk-en7523.o
> diff --git a/drivers/clk/clk-cs7542.c b/drivers/clk/clk-cs7542.c
> new file mode 100644
> index 000000000000..e97024549fa8
> --- /dev/null
> +++ b/drivers/clk/clk-cs7542.c
> @@ -0,0 +1,172 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/* Cortina Systems CS7542 global clocks. */
> +
> +#include <linux/bitfield.h>
> +#include <linux/clk-provider.h>
> +#include <linux/err.h>
> +#include <linux/init.h>
> +#include <linux/mfd/syscon.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>
> +#include <linux/printk.h>
> +#include <linux/regmap.h>
> +#include <linux/smp.h>
> +
> +#include <dt-bindings/clock/cortina,cs7542-clock.h>
> +
> +#define CS7542_GLOBAL_STRAP	0x0c
> +#define CS7542_STRAP_SPEED	GENMASK(3, 1)
> +#define CS7542_NUM_CLKS		3
> +
> +/* Rates from the GPL vendor kernel's get_platform_clk(). */
> +static const unsigned long cs7542_rates[][CS7542_NUM_CLKS] = {
> +	/* APB, CPU, AXI */

You should be able to model these at dividers so that you have an actual
clock tree in debugfs. For example:

> +	{ 100000000, 400000000, 133333333 },

CPU=400 MHz, AXI=CPU/3, APB=CPU/4

> +	{ 100000000, 600000000, 150000000 },

CPU=600 MHz, AXI=CPU/4, APB=CPU/6

> +	{ 100000000, 700000000, 140000000 },

CPU=600 MHz, AXI=CPU/5, APB=CPU/7

For the rest of the series, you can get a clk.md file that you can pass
it to a LLM to have it help you with some other subsystem rules. Sashiko
will start to flag these issues once this is merged.

https://github.com/masoncl/review-prompts/pull/123

Brian

-- 
Brian Masney <masneyb@kernel.org>

