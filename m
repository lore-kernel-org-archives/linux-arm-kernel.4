Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B35606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 10:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QEKGJSoH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wdl686cN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0hHXhKx9EC8Is/lFWjwNz2KCkQdO7f6Yn93DyYgVhpk=; b=QEKGJSoH7yvRkxKAYOMnk8m8w/
	dVXT1/EmLk69UDg1+AVsCgVJJiCe8vVnO1Inmk98goRNfeI4JeGRHYosjYc/CH3aOGEiPqCrntqlF
	xHF4ZSoJr+4RdAvsZOtrB4XnAB1cjuSLead7sAE7ONBOZfhJqPsB+Zg6i2A7xmJNouc9TcA9s8nXo
	yLoPE/HSb2uYDPz0XHiE5IV0Bm1IHgQEMf4WTyJ1/1O4Uzi79dnXgXs/If819ZbWka1cY4NTFXjVS
	vFlyBWLCiLh8zRV3h8++nvckQa7HUuWwws3w73BH60nna2qVhXRkN5RPpudSnjOSRBGqOgym0nyO1
	06JpJ5sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDxE-0000000629y-2VKL;
	Sun, 20 Dec 2026 10:15:48 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDxD-0000000629q-3vXB
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 10:15:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4D3ED42E9C
	for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 10:15:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3221F1F000E4
	for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 10:15:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761746;
	bh=0hHXhKx9EC8Is/lFWjwNz2KCkQdO7f6Yn93DyYgVhpk=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=Wdl686cNpeLPvvPklHKF0wB5xuf0TtlVZE3dZbbnKVShAPK5yqXnLT5q4Gdu197sK
	 ezk/eVZYrvNEDcW0CLTxy4LHD0wcbZjUYhvkoxeOBeab62TBhUNIW64JukXXphohUV
	 rKjl0ojxK8Lm6rHO54q2uzZ3665LdgPJmHFpTax6EvBXUVrKV+N0ugRfnQTXuxWtv4
	 02e7l1ReG6J9K47V18DBZ4OI0A6lBD3nMR4HW6SI9gSItFN76WjN4/l7pOEB+PLaIu
	 GVo4P4cIk2X4bL1R2P5Js+n245pupPcmqdJxaW+u42VAah0Y/lBGQ+rEJJfkj7N/Qs
	 hchFTeNmSeJSQ==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso3236042e87.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 02:15:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEGyYProVyfAkttA93YawR+uXs6lRK9KTuSrpImw5YMZGU73cdJdAYJ9zSr7G/UHP227wnx8cDS/LQZsuuSABWM@lists.infradead.org
X-Gm-Message-State: AB4q+uEEbVSSgrWBBljolVzi5UJt4J72FydES8izqe/V5bDTsrzoJAPq
	Dg7y6L/T4xdFMksYYGg+WIHD+SFJxHXxy1w+c+aw8zd279njSMQZx5szAqi7tznJPKjVZ+rv2Fw
	6hu/7Rssp78+m2/obYNI27jfQt2KNZ7U=
X-Received: by 2002:a05:6512:3095:b0:5c1:5b6d:af59 with SMTP id
 2adb3069b0e04-5c580a90b16mr807947e87.66.1797761744520; Sun, 20 Dec 2026
 02:15:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com> <20261217-a733-dma-spi-v1-2-6c4db198b44e@baylibre.com>
In-Reply-To: <20261217-a733-dma-spi-v1-2-6c4db198b44e@baylibre.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sun, 20 Dec 2026 18:15:31 +0800
X-Gmail-Original-Message-ID: <CAGb2v65p8kr5J9cR5chfedtdgxDJ_yOc9oymJsgWmBt3DQCYOA@mail.gmail.com>
X-Gm-Features: Aa3M54ovqMqZiUBnLIy4E2XeqJzKDs2bwDGnndUaQZmu81UZY4t56CQFPqbnrMw
Message-ID: <CAGb2v65p8kr5J9cR5chfedtdgxDJ_yOc9oymJsgWmBt3DQCYOA@mail.gmail.com>
Subject: Re: [PATCH 2/3] arm64: dts: allwinner: sun60i-a733: add spi support
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, devicetree@vger.kernel.org, 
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 4:12=E2=80=AFAM Jerome Brunet <jbrunet@baylibre.com=
> wrote:
>
> The A733 has five SPI controllers with the same IP as the A523.
> Like the A523, one of them (spi1) also supports DBI mode.
>
> Add device nodes for them, and the spi0 pin groups on port C.
>
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
> ---
>  arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi | 92 ++++++++++++++++++++=
++++++
>  1 file changed, 92 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/=
boot/dts/allwinner/sun60i-a733.dtsi
> index 108eb3103109..d1988d7930bc 100644
> --- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
> @@ -197,6 +197,22 @@ mmc2_pins: mmc2-pins {
>                                 allwinner,pinmux =3D <3>;
>                         };
>
> +                       /omit-if-no-ref/
> +                       spi0_pins: spi0-pins {
> +                               pins =3D "PC12", "PC2", "PC4";
> +                               function =3D "spi0";
> +                               allwinner,pinmux =3D <5>;

This property comes after the common ones, so after drive-strength.

> +                               drive-strength =3D <20>;

Maybe the drive strength should be left to the board to set? Let me know
what you think.

> +                       };
> +
> +                       /omit-if-no-ref/
> +                       spi0_cs0_pins: spi0-cs0-pins {
> +                               pins =3D "PC3";
> +                               function =3D "spi0";
> +                               allwinner,pinmux =3D <5>;
> +                               drive-strength =3D <20>;
> +                       };
> +
>                         uart0_pb_pins: uart0-pb-pins {
>                                 pins =3D "PB9", "PB10";
>                                 function =3D "uart0";
> @@ -507,6 +523,67 @@ i2c12: i2c@251c000 {
>                         status =3D "disabled";
>                 };
>
> +               spi0: spi@2540000 {
> +                       compatible =3D "allwinner,sun60i-a733-spi",
> +                                    "allwinner,sun55i-a523-spi";
> +                       reg =3D <0x02540000 0x1000>;
> +                       interrupts =3D <GIC_SPI 24 IRQ_TYPE_LEVEL_HIGH 0>=
;
> +                       clocks =3D <&ccu CLK_BUS_SPI0>, <&ccu CLK_SPI0>;
> +                       clock-names =3D "ahb", "mod";
> +                       dmas =3D <&dma 23>, <&dma 23>;
> +                       dma-names =3D "rx", "tx";
> +                       resets =3D <&ccu RST_BUS_SPI0>;
> +                       status =3D "disabled";

"status" is always the last property within the same node. (I know it's a
bit weird since technically the two *-cells properties apply to child nodes=
.)


The ordering issues are fixed when applying.


> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +               };
> +
> +               spi1: spi@2541000 {
> +                       compatible =3D "allwinner,sun60i-a733-spi-dbi",
> +                                    "allwinner,sun55i-a523-spi-dbi",
> +                                    "allwinner,sun55i-a523-spi";
> +                       reg =3D <0x02541000 0x1000>;
> +                       interrupts =3D <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH 0>=
;
> +                       clocks =3D <&ccu CLK_BUS_SPI1>, <&ccu CLK_SPI1>;
> +                       clock-names =3D "ahb", "mod";
> +                       dmas =3D <&dma 24>, <&dma 24>;
> +                       dma-names =3D "rx", "tx";
> +                       resets =3D <&ccu RST_BUS_SPI1>;
> +                       status =3D "disabled";
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +               };
> +
> +               spi2: spi@2542000 {
> +                       compatible =3D "allwinner,sun60i-a733-spi",
> +                                    "allwinner,sun55i-a523-spi";
> +                       reg =3D <0x02542000 0x1000>;
> +                       interrupts =3D <GIC_SPI 26 IRQ_TYPE_LEVEL_HIGH 0>=
;
> +                       clocks =3D <&ccu CLK_BUS_SPI2>, <&ccu CLK_SPI2>;
> +                       clock-names =3D "ahb", "mod";
> +                       dmas =3D <&dma 25>, <&dma 25>;
> +                       dma-names =3D "rx", "tx";
> +                       resets =3D <&ccu RST_BUS_SPI2>;
> +                       status =3D "disabled";
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +               };
> +
> +               spi3: spi@2543000 {
> +                       compatible =3D "allwinner,sun60i-a733-spi",
> +                                    "allwinner,sun55i-a523-spi";
> +                       reg =3D <0x02543000 0x1000>;
> +                       interrupts =3D <GIC_SPI 27 IRQ_TYPE_LEVEL_HIGH 0>=
;
> +                       clocks =3D <&ccu CLK_BUS_SPI3>, <&ccu CLK_SPI3>;
> +                       clock-names =3D "ahb", "mod";
> +                       dmas =3D <&dma 26>, <&dma 26>;
> +                       dma-names =3D "rx", "tx";
> +                       resets =3D <&ccu RST_BUS_SPI3>;
> +                       status =3D "disabled";
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +               };
> +
>                 gic: interrupt-controller@3400000 {
>                         compatible =3D "arm,gic-v3";
>                         reg =3D <0x03400000 0x10000>, <0x03460000 0x10000=
0>;
> @@ -736,5 +813,20 @@ rtc: rtc@7090000 {
>                         clock-names =3D "bus", "hosc", "ahb";
>                         #clock-cells =3D <1>;
>                 };
> +
> +               r_spi: spi@7092000 {
> +                       compatible =3D "allwinner,sun60i-a733-spi",
> +                                    "allwinner,sun55i-a523-spi";
> +                       reg =3D <0x07092000 0x1000>;
> +                       interrupts =3D <GIC_SPI 210 IRQ_TYPE_LEVEL_HIGH 0=
>;
> +                       clocks =3D <&r_ccu CLK_BUS_R_SPI>, <&r_ccu CLK_R_=
SPI>;
> +                       clock-names =3D "ahb", "mod";
> +                       dmas =3D <&dma 53>, <&dma 53>;
> +                       dma-names =3D "rx", "tx";
> +                       resets =3D <&r_ccu RST_BUS_R_SPI>;
> +                       status =3D "disabled";
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <0>;
> +               };
>         };
>  };
>
> --
> 2.53.0
>

