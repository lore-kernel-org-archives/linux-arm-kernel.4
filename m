Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC1AC606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sA6Sml0Q;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZgziZwD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XaWA2rlm2RJ5Ed0hp8ls+0jIr4YGHA/qPDPdicAqszE=; b=sA6Sml0QEC5rQN/O1Be+IOCwWl
	qGg02lwfS5T4896txLMsqbaqgKf9nwwT5VXyL8joxmKHHmgeqrhTGh63ExoyfI3kVuIBMS7KpiEFk
	lGK9KZaVeSYlNeJ22rqRvJrwzgxidgovbRA5jsplsi5pxDluMOnhtWMoQQTn2rLq3zloqOtrfbDHz
	2GeAhJ4i18J1Aud0IqW+oiNAUpQabJqX9MQWZI2aJhf7e9qRVwXz7/Sio6E5LKvYtuot2yE7NWT8x
	6b/f7Iup2bvTONr8Pvt5SzwQbs4gNyITNkWdxSt9DOGet+wWQ1WInWmV5kti+Oh5FVnd9SvHjGjMR
	7m1xpiqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Vb-0000000F6FY-2BQU;
	Thu, 03 Dec 2026 15:14:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Va-0000000F6Ei-3Cj2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:14:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5627045552
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 15:14:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03D0D1F00934
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 15:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310845;
	bh=XaWA2rlm2RJ5Ed0hp8ls+0jIr4YGHA/qPDPdicAqszE=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=oZgziZwDZpSBXlyY6i/zqa5+9pOg6/CUNm/9q0tHZP75ZLqQzi46HZOQGYcxH35va
	 Ve7g/FSOWNNGj3AUGjeyImY6j1S7qWdG2PofPweWXIPAjNBGXviAcC0IgQjSPTQWsv
	 rjfLyJsEQssp89mrOYhyBXoAfF9Jl3UKDBp/MpRks+VN947CXH/EKT0hO9yyWteaql
	 1LuDdnrT4LxRPuicDl6BkYdjPbnl80W4dU0E4KnKjMAX5LwLN/4IzA5Z0WLXQQkxws
	 r4/6lvbErixcDqcmOHogafWouv/ZvIrMwYPIwqPr7LQ6bmqI8ZkxUm4pWPFlumcXYh
	 V7vYC+QT2ktyA==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3ae85add4dcso99673271fa.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 07:14:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFSHw1G9VmtV1S7vg2ND6LLgyW2fcMOPhEmsW3AEUSFmX0/xtflh+QjV9ySawECGr6hdb5ybLSTS57Ge839xs0t@lists.infradead.org
X-Gm-Message-State: APuU4Z9pus6r6x91ghKyoMLZix98w0GFV1lir9J7xAxdJq0XJWqBxeiL
	WrCPodyFvEYPdIVf1xy1Aar6rTC40pA3dPZXx/rBpyesBIzbp/+nT8unq9p7W6k03RzswGn65Oc
	4cn5XYaCIow1Us4QPtMEq0iLL+vKF5eM=
X-Received: by 2002:a05:651c:2214:b0:3ac:4854:9701 with SMTP id
 38308e7fff4ca-3ae7f9da09dmr123673631fa.13.1796310843414; Thu, 03 Dec 2026
 07:14:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-4@gmail.com>
In-Reply-To: <20261126-a733-cubie-a7s-dt-v6-4@gmail.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 4 Dec 2026 00:13:49 +0900
X-Gmail-Original-Message-ID: <CAGb2v66W29xPZaktoiTCnRoMU1JA0B1L962Z+4zoqjUViY0yHw@mail.gmail.com>
X-Gm-Features: Aa3M54qet7BYshPoCHeXQPd0203JW05TY8e3c57X4jfHbztj1QRGp-ZJjgZPosk
Message-ID: <CAGb2v66W29xPZaktoiTCnRoMU1JA0B1L962Z+4zoqjUViY0yHw@mail.gmail.com>
Subject: Re: [PATCH v6 4/5] arm64: dts: allwinner: add Radxa Cubie A7Z board
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: andre.przywara@arm.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org, 
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
	Jerome Brunet <jbrunet@baylibre.com>, Pablo Mazzini <pmazzini@gmail.com>, 
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, Alexander Sverdlin <alex@sverdlin.org>, 
	Jun Yan <jerrysteve1101@gmail.com>, Lukas Schmid <lukas.schmid@netcube.li>, 
	Cristian Filipescu <filipescu.cristian@gmail.com>, Norman Herms <dockseed@proton.me>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 5:36=E2=80=AFAM Enzo Adriano
<enzo.adriano.code@gmail.com> wrote:
>
> From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
>
> Add the device tree for the Radxa Cubie A7Z, an Allwinner A733
> board with LPDDR4, a microSD slot and a 40-pin header.
>
> Enable the UART0 console, AXP318W PMIC on R-I2C0, MMC0, RTC and
> green user LED, and describe the board regulators and pin bank supplies.
>
> The device tree is based on Enzo Adriano's Cubie A7S board description
> and has been tested on A7Z v1.11 hardware.
>
> Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
> [enzo: use regulator-ps-output to satisfy the DT schema unit-suffix check=
]
> Signed-off-by: Enzo Adriano <enzo.adriano.code@gmail.com>
> ---
> Changes since the DT series v5:
> - Bring in the standalone Cubie A7Z v2 patch. Rename the PS supply
>   node to regulator-ps-output because the -ps suffix is matched as
>   a picosecond unit by the DT schema. The regulator properties and
>   connections are unchanged. The hardware report is in the cover.
>
> Link: https://lore.kernel.org/r/20261125131435.33190-1-vinicius.eduardo.p=
edrosa@gmail.com
>
>  arch/arm64/boot/dts/allwinner/Makefile        |   1 +
>  .../dts/allwinner/sun60i-a733-cubie-a7z.dts   | 349 ++++++++++++++++++
>  2 files changed, 350 insertions(+)
>  create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.d=
ts
>
> diff --git a/arch/arm64/boot/dts/allwinner/Makefile b/arch/arm64/boot/dts=
/allwinner/Makefile
> index 9d1e740ff19e..62fab1d727d0 100644
> --- a/arch/arm64/boot/dts/allwinner/Makefile
> +++ b/arch/arm64/boot/dts/allwinner/Makefile
> @@ -70,3 +70,4 @@ dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-h728-x96qpro+.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-t527-avaota-a1.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-t527-orangepi-4a.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun60i-a733-cubie-a7s.dtb
> +dtb-$(CONFIG_ARCH_SUNXI) +=3D sun60i-a733-cubie-a7z.dtb
> diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts b/ar=
ch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
> new file mode 100644
> index 000000000000..049e6b67c23a
> --- /dev/null
> +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
> @@ -0,0 +1,349 @@

A couple more.

> +&mmc0 {
> +       bus-width =3D <4>;
> +       cap-mmc-highspeed;
> +       cap-sd-highspeed;
> +       /* v1.11 has an external 10k pull-up on PF6, v1.10 does not. */
> +       cd-gpios =3D <&pio 5 6 (GPIO_ACTIVE_HIGH | GPIO_PULL_UP)>;

Add /* PF6 */ comment after this for easy reading.

> +       disable-wp;
> +       vmmc-supply =3D <&reg_swout2>;
> +       status =3D "okay";
> +};

[...]

> +                       reg_bldo4: bldo4 {
> +                               regulator-name =3D "vcc18-codec";
> +                               regulator-min-microvolt =3D <1800000>;
> +                               regulator-max-microvolt =3D <1800000>;
> +                       };

This is unused. vcc18-codec leads nowhere. Drop all the properties
andthe label and just keep an empty node here.
> +                       };
> +
> +                       reg_bldo5: bldo5 {
> +                               regulator-name =3D "vcc-pg";
> +                               regulator-min-microvolt =3D <1800000>;
> +                               regulator-max-microvolt =3D <1800000>;
> +                       };
> +
> +                       reg_cldo1: cldo1 {

If there is no reference to it, drop the label. Generally don't add
unused labels.


ChenYu

