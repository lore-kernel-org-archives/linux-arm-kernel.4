Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8CE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uCLhLGjN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HovEwJGi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XEuilQNF1cL377PgKp+Uj7pLPLw6tmaGhQNt1qFgsUw=; b=uCLhLGjNnyF1IXziIWg67B9Wp/
	JemyQNGwvMDP693HvWKjlBI8D3YbMixYl8r9bySO3KbolYVGAMwn4/9n5PtiFi8rYYfjZFfmH+6sG
	RWmjk/KLKyIFHXVR6syK43wHAFnW1DjX2wguLc4atrLUtLIVjc1iXwJo0pT+y/rmTB1XiIQbZmu1G
	QTRQ0wSqSfyUA0EX2tjmcjgrmCInAPQC4Ow1C5L/JEl/HiOqiOPBg7tkyl+r5aCdBXrUpTBqikraG
	xQLSb6t57QHO/c2ecfHxab5U6a+ia4gQOmiBse+rk33NEVHikkE1v86ERUh0ooKN1PlaiHOmFwJSg
	bJlufoxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIZt-0000000CG4i-432y;
	Wed, 09 Dec 2026 14:23:29 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIZs-0000000CG4D-3DrW
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:23:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3BA5044F5E
	for <linux-arm-kernel@lists.infradead.org>; Wed,  9 Dec 2026 14:23:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 200201F00A07
	for <linux-arm-kernel@lists.infradead.org>; Wed,  9 Dec 2026 14:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826208;
	bh=XEuilQNF1cL377PgKp+Uj7pLPLw6tmaGhQNt1qFgsUw=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=HovEwJGiY6Y1wzMxYTRfhy5EIG5NSLU8k4lsk1BeUOgbABjaQkgq2ZEHbkjCs7JbE
	 YyTUKpG2MKn2bBr1U+BGkM8ReJGjEuseuSmRHZyg3RtROoEQmNLJVKBaEERSKi84C6
	 JZJPKDkp8s3wEFn4mC/aMlCCydgwUaPN7TYhnMl3g7jVHwYdf/SFiZHierjtV3Ml7h
	 yqZgNY2lqWERmGOYXBj+8uql1ECx6tzcL4sJBzsQSTHc9v0GgogyODdEpTBh7YYQNi
	 pB1Lzs5V6uhJzCHYjiV0x5Kr2kLFMEcZYJkMzQxJLpRUMm0XC+NaghuorwIiYhoDaU
	 C2WFsABan+dHA==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so8932891fa.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 06:23:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEv7vTbz2xYDATqepMbx9RvhaqgxrrYP/GhOorL+NErGb4JdmyVI7edb95hnAFvPnF5nSCCvCoZll+/6r90zmbl@lists.infradead.org
X-Gm-Message-State: AB4q+uFfe7V2G6zwmfgpVSufZLFlE6lJMbsEgGG0AGtdfBfEMoMcad/2
	U0nggE3K1lLnkJ5P82jJ49omH/UiniBGMlP9Ukogcs2i11hXzuiT48FMw9fIq0CRFgfExHetNGW
	RPVMAr+MaK3itlstNvAUIhHBurMzexQQ=
X-Received: by 2002:a2e:a99f:0:b0:3a3:3170:5420 with SMTP id
 38308e7fff4ca-3b044595cf2mr7099541fa.3.1796826206534; Wed, 09 Dec 2026
 06:23:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130052956.216825-1-alastair@d-silva.org> <20261130052956.216825-3-alastair@d-silva.org>
In-Reply-To: <20261130052956.216825-3-alastair@d-silva.org>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Wed, 9 Dec 2026 22:23:12 +0800
X-Gmail-Original-Message-ID: <CAGb2v67ZSrsgpBojRAE08QWvBeiHY=o2A4Cv=W8JbukRyOhvwQ@mail.gmail.com>
X-Gm-Features: Aa3M54osC6erGYVgE1Mdo8-Xgbiz3HiPjn6OipQg-pSyh3tsGwXZ7tCc19jtAVI
Message-ID: <CAGb2v67ZSrsgpBojRAE08QWvBeiHY=o2A4Cv=W8JbukRyOhvwQ@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro board
To: "Alastair D'Silva" <alastair@d-silva.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, 
	Enzo Adriano <enzo.adriano.code@gmail.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: wens@kernel.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 1:30=E2=80=AFPM Alastair D'Silva <alastair@d-silva.=
org> wrote:
>
> Add the initial devicetree for the Xunlong OrangePi 4 Pro board.
>
> Enable UART0 console, SD card (MMC0), and the AXP318W PMIC on R-I2C0.
> Omit audio, WiFi, USB, and Ethernet for follow-on series.
>
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  arch/arm64/boot/dts/allwinner/Makefile        |  1 +
>  .../allwinner/sun60i-a733-orangepi-4-pro.dts  | 72 +++++++++++++++++++
>  2 files changed, 73 insertions(+)
>  create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-=
pro.dts
>
> diff --git a/arch/arm64/boot/dts/allwinner/Makefile b/arch/arm64/boot/dts=
/allwinner/Makefile
> index cdeb966031ee..199ce022d94d 100644
> --- a/arch/arm64/boot/dts/allwinner/Makefile
> +++ b/arch/arm64/boot/dts/allwinner/Makefile
> @@ -72,3 +72,4 @@ dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-t527-orangepi-4a.d=
tb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun60i-a733-cubie-a7a.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun60i-a733-cubie-a7s.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun60i-a733-cubie-a7z.dtb
> +dtb-$(CONFIG_ARCH_SUNXI) +=3D sun60i-a733-orangepi-4-pro.dtb
> diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts=
 b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
> new file mode 100644
> index 000000000000..68ad09bb5d3b
> --- /dev/null
> +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
> @@ -0,0 +1,72 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
> +/*
> + * Copyright (C) 2026 Alastair D'Silva <alastair@d-silva.org>
> + */
> +
> +/dts-v1/;
> +
> +#include "sun60i-a733.dtsi"
> +
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/interrupt-controller/irq.h>
> +
> +/ {
> +       model =3D "Xunlong OrangePi 4 Pro";
> +       compatible =3D "xunlong,orangepi-4-pro", "allwinner,sun60i-a733";
> +
> +       aliases {
> +               serial0 =3D &uart0;
> +       };
> +
> +       chosen {
> +               stdout-path =3D "serial0:115200n8";
> +       };
> +};
> +
> +&hosc {
> +       clock-frequency =3D <26000000>;
> +};
> +
> +&mmc0 {
> +       bus-width =3D <4>;
> +       cd-gpios =3D <&pio 5 6 (GPIO_ACTIVE_HIGH | GPIO_PULL_UP)>; /* PF6=
 */
> +       disable-wp;
> +       vmmc-supply =3D <&reg_swout2>;
> +       status =3D "okay";
> +};

Add &pio and add all the pin group power supplies.

> +&r_i2c0 {
> +       pinctrl-names =3D "default";
> +       pinctrl-0 =3D <&r_i2c0_pl_pins>;
> +       clock-frequency =3D <400000>;
> +       status =3D "okay";
> +
> +       axp318w: pmic@36 {
> +               compatible =3D "x-powers,axp318w";
> +               reg =3D <0x36>;

> +               interrupt-parent =3D <&nmi_intc>;
> +               interrupts =3D <0 IRQ_TYPE_LEVEL_LOW>;

Use interrupts-extended.

> +               interrupt-controller;
> +               #interrupt-cells =3D <1>;

All supplies should be listed.

> +
> +               regulators {
> +                       reg_dcdc2: dcdc2 {
> +                               regulator-name =3D "vdd-cpu";
> +                               regulator-min-microvolt =3D <500000>;
> +                               regulator-max-microvolt =3D <1400000>;

The schematic I have (from Orange Pi website) shows this at 0.8V,
powering VDD-SYS among other things. 0.5V is definitely too low, while
1.4V is likely too high.

> +                               regulator-always-on;
> +                       };
> +
> +                       reg_swout2: swout2 {
> +                               regulator-name =3D "vcc-io-card";

And this could be named vcc-3v3. Since it just provides 3.3V to a lot of
things. And if you have this, then you also need to describe dcdc1, which
supplies swout2.

> +                               regulator-always-on;
> +                       };

Please describe all the regulators. Either they are used, for which you
need to add constraints, or unused, which you add an empty node for.

The schematics should show what output connects to what consumer. For
the SoC, the datasheet gives recommended voltages ranges for each power
input.

> +               };
> +       };
> +};

Missing 32.768kHz crystal for the RTC. Add it now so the clock tree is
correct.

And you can consider adding the LEDs and external RTC. Any other additions
that don't require extra bindings or driver changes that haven't been
merged, you can fold in directly.


ChenYu

> +&uart0 {
> +       pinctrl-names =3D "default";
> +       pinctrl-0 =3D <&uart0_pb_pins>;
> +       status =3D "okay";
> +};
> --
> 2.53.0
>
>

