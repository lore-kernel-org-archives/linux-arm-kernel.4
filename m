Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 506ED606A331
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 19:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JlEpJrta;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k80cGwmS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j6YgRjE8LW52mGV3LNDFb2owsAPwRmOTxhe9jTm1mUE=; b=JlEpJrta2AiTCm80zMKILy366O
	82IxeHIzLREs7uNb7eQE01aLCjvXcvoML3jZjPswMA//wTeNHrXtZcm5If1uU/rDLent7c4cf7zn+
	LLXhn9FUZ4BO4JgMoyHDX00AqZlMsYvTyZKEeJ1V6csdqM4WzlvYy/7MLYbTfzUYY9gfCKcXV0b2r
	Jgsep+3LGO0HpzzxM9VQ9o32sIDLI2MLw1tasIHbMY6ZgjaXOyi+Xz/V9b2fWF5t4sP/vTdVXBsi1
	P3oTfA4W8qEsExh772yibhyVESnBzP/Vmiuga1pILFrSuAE3ln/d/pBeKXvPZpsAtZOBMiInKTycQ
	TZOqAwOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbk3y-0000000GRNt-0qQS;
	Thu, 10 Dec 2026 19:44:22 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbk3v-0000000GRMk-0Qyz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 19:44:20 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-498f5fa5103so69264f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 11:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931857; x=1797536657; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j6YgRjE8LW52mGV3LNDFb2owsAPwRmOTxhe9jTm1mUE=;
        b=k80cGwmSHVsejkwHaawWFjr3cOq9cOaYSsSQPmV0hlvE9rByELiltJ0ImKeSQTJhj8
         JykjBWKDNPT8dIC5Sd5dLqfG5Ufy8o8NcRygR/5seGRbCDS336LlzhsYAJ0mngpNlhLU
         besDhoGbtIFS6PbMdzUqdsvt6n6sTsSQ9e2Ghi34k3eylzMargB+ZMHKqtFcCRphXRMp
         LB/doZoVCeMVJhqjGANIeNVlLmz6Er2ZQfnEAU/XRftrxW+TBeuwLJ/81OSlltIPXiLk
         2nwW/m5/+oKP+viYLenkeQsgGAXalUmhSwtZIS23lS6SEChr+XvHwDsZMZ1qH1K7PsPx
         +94w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931857; x=1797536657;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j6YgRjE8LW52mGV3LNDFb2owsAPwRmOTxhe9jTm1mUE=;
        b=b24ejPIUawn4hjVGcUmE5t8HnxZK9rG3B9apmTcdDztTBH4/CSy9zjYZtjA3fkycHj
         lJd8qKNRuEzkWTSqsSI6L83afKeurnx6zmjgmXyGB1xDYEr9Dp55hi+Xp2EqruD4oFKP
         DOcAPBMz2Je9fD6iihiD+Wu2dgnZppu7KNYzg7rk3kMU4F0jCy2+X5QyRwo6EVxkruks
         hqqQH8lGMJxJ+iXqiG9GJcE/vyddfloZkU7w1r2twa6c4pEXgR4mnWvKYTmj0ILaXSZW
         uXhQ8jTyzms3MpjEvcP+4+E2fisQgJFansOO/PzOE//R09jH0KojtoIujT2SWoPziU8l
         n8EA==
X-Forwarded-Encrypted: i=1; AL+hErFWB5SYbeGJx7K7tkTDQuQOc0fW3yN6nT7gs1Zy3PMv6SruqlEdp8++ZunTbHJ6JU66KwlmIxZzYrtrR0DkevR8@lists.infradead.org
X-Gm-Message-State: AB4q+uHK7hhRcuvZvR7lVqwMYipXuACyz1dc0+FnlisN3i1fRY3DdEy9
	wyYhviF+dlK7jNHuq8jAQNGM10pU1TXCoIHidZG9/48INFIuL3TUazvG
X-Gm-Gg: AZFdTZdsAHFD6Ev1b7+45t/T+Nx58Mdxz+hQNTT+4cRRLfwHEHuAw2/rNG/0ub5pnt4
	TY6Qp/dHgthDsUSxd05MUYac+Ee4yyWMQIUO8iaStTstS0yT8fW4bzI2mMv7AjF6cdvhsoFjuVp
	1JnSBV61quLhlCTC+shqWPEre5SA74V+d+p1xuM8WyyGOkndGL62MrMQaPv5H77b8HO2KjN0wbZ
	GS2kVjEkjJ7BA+2NESf1Pi6nIAvojHr6ui7qie8AuoaZnmgunTq0rSbzojpB9fiKFLpsHuaBQ4P
	zL3P3ndnacb1mTckoJL+Jz9u1AE7uwtfANTAFvigo9xrvwRES0GHD7Z213B+cA7spdVjjS5gvWB
	nSMko8BEuVbyMJKKp78gy+VMbH7MXv9nLlzxWirJdRWoAh/ivE1cEKcaYHIkJzibAu6dfL/cBFE
	0AVr5RHSUnCNXPvM8fxQWuj7yW7FspeUA4LAEHSRy2vW9nF8kvy/Myl9eacJD8PAz+fv5VmnFzW
	vv+sFFCptBW0qTmdIu+3yb8z8bSCErhZOmjt6M6VSIXEeRhCULaCZPxSJT15QWnU7vadCaXjDKK
	KR8AOmdqln8eVgwIvf6nmvms6CJQQvU44O+7OudsMuD3Y+jMThYyU27KW2UodKfofjJCYPc4p0n
	fGt3T4kHH+yyGXvGMCyPsa+xi2bD73jfHGWwOw132hVCp5cnRHL5bBBy9Xgng16ZIAxlfVm6OO1
	+FMuzhEHGntYZGem89zqcxs90ew4p0j/iDkgnKhzxTecI+8Calf7mlD7ELntYTAp4/zURWOOfwy
	pWf4zoaqITXLW4XamvuE0o0dXE6uw7vnZIEmSQykCpuxa9ZjNu8akdr4rJT3Ecc3Q==
X-Received: by 2002:a05:6000:22c2:b0:48e:5e20:1371 with SMTP id ffacd0b85a97d-4e33abe66f7mr498079f8f.4.1796931856990;
        Thu, 10 Dec 2026 11:44:16 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8aa4sm457227f8f.55.2026.12.10.11.44.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:44:16 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Guo Ren <guoren@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Samuel Holland <samuel.holland@sifive.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Inochi Amaoto <inochiama@outlook.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Han Gao <gaohan@iscas.ac.cn>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Maxime Ripard <mripard@kernel.org>, gaohan@iscas.ac.cn
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 Paul Walmsley <paul.walmsley@sifive.com>, Palmer Dabbelt <palmer@sifive.com>,
 Conor Dooley <conor@kernel.org>, devicetree@vger.kernel.org,
 linux-csky@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-rtc@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>,
 Han Gao <rabenda.cn@gmail.com>
Subject: Re: [PATCH v2 10/17] clk: sunxi-ng: add support for the Allwinner V861 PRCM
 CCU
Date: Thu, 10 Dec 2026 20:44:14 +0100
Message-ID: <LDlagQycS_uzTCwPiIXOYw@gmail.com>
In-Reply-To: <20261208-v861-v2-10-5f227d05c20a@iscas.ac.cn>
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-10-5f227d05c20a@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_114419_187784_4224A8DB 
X-CRM114-Status: GOOD (  26.52  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dne ponedeljek, 7. december 2026 ob 17:09:49 Srednjeevropski standardni =C4=
=8Das je Han Gao via B4 Relay napisal(a):
> From: Han Gao <gaohan@iscas.ac.cn>
>=20
> Add the PRCM CCU driver for the V861. It provides the R-AHB and R-APB0
> bus clocks and the PPU and RTC gates and resets.
>=20
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> ---
>  drivers/clk/sunxi-ng/Kconfig              |  10 +++
>  drivers/clk/sunxi-ng/Makefile             |   2 +
>  drivers/clk/sunxi-ng/ccu-sun252i-v861-r.c | 110 ++++++++++++++++++++++++=
++++++
>  3 files changed, 122 insertions(+)
>=20
> diff --git a/drivers/clk/sunxi-ng/Kconfig b/drivers/clk/sunxi-ng/Kconfig
> index 890a0cbb45b6..0c591b24f085 100644
> --- a/drivers/clk/sunxi-ng/Kconfig
> +++ b/drivers/clk/sunxi-ng/Kconfig
> @@ -32,6 +32,16 @@ config SUN252I_V861_CCU
>  	  reset lines of most peripherals, so it is required on boards
>  	  based on this SoC.
> =20
> +config SUN252I_V861_R_CCU
> +	tristate "Support for the Allwinner V861 PRCM CCU"
> +	default ARCH_SUNXI
> +	depends on RISCV || COMPILE_TEST
> +	help
> +	  Support for the PRCM clock control unit of the Allwinner V861
> +	  SoC. It provides the bus clocks and reset lines of the always-on
> +	  blocks, such as the RTC and the power management unit, so it is
> +	  required on boards based on this SoC.
> +
>  config SUN50I_A64_CCU
>  	tristate "Support for the Allwinner A64 CCU"
>  	default ARCH_SUNXI
> diff --git a/drivers/clk/sunxi-ng/Makefile b/drivers/clk/sunxi-ng/Makefile
> index 01869330dc4e..851c5ae6dc21 100644
> --- a/drivers/clk/sunxi-ng/Makefile
> +++ b/drivers/clk/sunxi-ng/Makefile
> @@ -28,6 +28,7 @@ obj-$(CONFIG_SUNIV_F1C100S_CCU)	+=3D suniv-f1c100s-ccu.o
>  obj-$(CONFIG_SUN20I_D1_CCU)	+=3D sun20i-d1-ccu.o
>  obj-$(CONFIG_SUN20I_D1_R_CCU)	+=3D sun20i-d1-r-ccu.o
>  obj-$(CONFIG_SUN252I_V861_CCU)	+=3D sun252i-v861-ccu.o
> +obj-$(CONFIG_SUN252I_V861_R_CCU)	+=3D sun252i-v861-r-ccu.o
>  obj-$(CONFIG_SUN50I_A64_CCU)	+=3D sun50i-a64-ccu.o
>  obj-$(CONFIG_SUN50I_A100_CCU)	+=3D sun50i-a100-ccu.o
>  obj-$(CONFIG_SUN50I_A100_R_CCU)	+=3D sun50i-a100-r-ccu.o
> @@ -57,6 +58,7 @@ suniv-f1c100s-ccu-y		+=3D ccu-suniv-f1c100s.o
>  sun20i-d1-ccu-y			+=3D ccu-sun20i-d1.o
>  sun20i-d1-r-ccu-y		+=3D ccu-sun20i-d1-r.o
>  sun252i-v861-ccu-y		+=3D ccu-sun252i-v861.o
> +sun252i-v861-r-ccu-y		+=3D ccu-sun252i-v861-r.o
>  sun50i-a64-ccu-y		+=3D ccu-sun50i-a64.o
>  sun50i-a100-ccu-y		+=3D ccu-sun50i-a100.o
>  sun50i-a100-r-ccu-y		+=3D ccu-sun50i-a100-r.o
> diff --git a/drivers/clk/sunxi-ng/ccu-sun252i-v861-r.c b/drivers/clk/sunx=
i-ng/ccu-sun252i-v861-r.c
> new file mode 100644
> index 000000000000..9c8de9643722
> --- /dev/null
> +++ b/drivers/clk/sunxi-ng/ccu-sun252i-v861-r.c
> @@ -0,0 +1,110 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) 2026 Han Gao <gaohan@iscas.ac.cn>
> + *
> + * Based on the A523 PRCM CCU driver:
> + *   Copyright (C) 2024 Arm Ltd.

That's not really needed, as all these drivers are similar. But anyway:

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> + */
> +
> +#include <linux/clk-provider.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +
> +#include <dt-bindings/clock/sun252i-v861-r-ccu.h>
> +#include <dt-bindings/reset/sun252i-v861-r-ccu.h>
> +
> +#include "ccu_common.h"
> +#include "ccu_reset.h"
> +
> +#include "ccu_gate.h"
> +#include "ccu_mp.h"
> +
> +static const struct clk_parent_data r_ahb_apb_parents[] =3D {
> +	{ .fw_name =3D "hosc" },
> +	{ .fw_name =3D "losc" },
> +	{ .fw_name =3D "iosc" },
> +	{ .fw_name =3D "pll-periph" },
> +};
> +
> +static SUNXI_CCU_MP_DATA_WITH_MUX(r_ahb_clk, "r-ahb", r_ahb_apb_parents,=
 0x000,
> +				  0, 5,		/* M */
> +				  8, 2,		/* P */
> +				  24, 3,	/* mux */
> +				  0);
> +static const struct clk_hw *r_ahb_hws[] =3D { &r_ahb_clk.common.hw };
> +
> +static SUNXI_CCU_MP_DATA_WITH_MUX(r_apb0_clk, "r-apb0", r_ahb_apb_parent=
s,
> +				  0x00c,
> +				  0, 5,		/* M */
> +				  8, 2,		/* P */
> +				  24, 3,	/* mux */
> +				  0);
> +static const struct clk_hw *r_apb0_hws[] =3D { &r_apb0_clk.common.hw };
> +
> +static SUNXI_CCU_GATE_HWS(bus_r_ppu_clk, "bus-r-ppu", r_apb0_hws, 0x1ac,
> +			  BIT(0), 0);
> +static SUNXI_CCU_GATE_HWS(bus_r_rtc_clk, "bus-r-rtc", r_ahb_hws, 0x20c,
> +			  BIT(0), 0);
> +
> +static struct ccu_common *sun252i_v861_r_ccu_clks[] =3D {
> +	&r_ahb_clk.common,
> +	&r_apb0_clk.common,
> +	&bus_r_ppu_clk.common,
> +	&bus_r_rtc_clk.common,
> +};
> +
> +static struct clk_hw_onecell_data sun252i_v861_r_hw_clks =3D {
> +	.num	=3D CLK_BUS_R_RTC + 1,
> +	.hws	=3D {
> +		[CLK_R_AHB]		=3D &r_ahb_clk.common.hw,
> +		[CLK_R_APB0]		=3D &r_apb0_clk.common.hw,
> +		[CLK_BUS_R_PPU]		=3D &bus_r_ppu_clk.common.hw,
> +		[CLK_BUS_R_RTC]		=3D &bus_r_rtc_clk.common.hw,
> +	},
> +};
> +
> +static const struct ccu_reset_map sun252i_v861_r_ccu_resets[] =3D {
> +	[RST_BUS_R_PPU]		=3D { 0x1ac, BIT(16) },
> +	[RST_BUS_R_RTC]		=3D { 0x20c, BIT(16) },
> +};
> +
> +static const struct sunxi_ccu_desc sun252i_v861_r_ccu_desc =3D {
> +	.ccu_clks	=3D sun252i_v861_r_ccu_clks,
> +	.num_ccu_clks	=3D ARRAY_SIZE(sun252i_v861_r_ccu_clks),
> +
> +	.hw_clks	=3D &sun252i_v861_r_hw_clks,
> +
> +	.resets		=3D sun252i_v861_r_ccu_resets,
> +	.num_resets	=3D ARRAY_SIZE(sun252i_v861_r_ccu_resets),
> +};
> +
> +static int sun252i_v861_r_ccu_probe(struct platform_device *pdev)
> +{
> +	void __iomem *reg;
> +
> +	reg =3D devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(reg))
> +		return PTR_ERR(reg);
> +
> +	return devm_sunxi_ccu_probe(&pdev->dev, reg, &sun252i_v861_r_ccu_desc);
> +}
> +
> +static const struct of_device_id sun252i_v861_r_ccu_ids[] =3D {
> +	{ .compatible =3D "allwinner,sun252i-v861-r-ccu" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, sun252i_v861_r_ccu_ids);
> +
> +static struct platform_driver sun252i_v861_r_ccu_driver =3D {
> +	.probe	=3D sun252i_v861_r_ccu_probe,
> +	.driver	=3D {
> +		.name			=3D "sun252i-v861-r-ccu",
> +		.suppress_bind_attrs	=3D true,
> +		.of_match_table		=3D sun252i_v861_r_ccu_ids,
> +	},
> +};
> +module_platform_driver(sun252i_v861_r_ccu_driver);
> +
> +MODULE_IMPORT_NS("SUNXI_CCU");
> +MODULE_DESCRIPTION("Support for the Allwinner V861 PRCM CCU");
> +MODULE_LICENSE("GPL");
>=20
>=20





