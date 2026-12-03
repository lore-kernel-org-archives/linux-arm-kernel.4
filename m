Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85345606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AJVFHBHD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qj8AVtKQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+QCFVQwai9xr/Qv15FcN7lCnqWHNFkMgiuoRKKVb19M=; b=AJVFHBHDJYFwcKOSmmnrvLCa/P
	yVG6OOQejgDWmNZYEt2bLn5zQ4WUdRHDqkhgBOJLMnCo3dI61vUAhno0bBXBEmeuhItnl5uedG4Qd
	72zUclwqOq++xnTsyzByDuRZe7u9kZ0LGAOs104TPPYmStJNXCoKN07HNCzFR9NOOVJ8x3SuWc7mL
	qRVnGAPmY/g4NAj5COcz4KBE+rBR8LVA/EW883ZQvanjPpihTLLFZrrtNwh4Glb6rk2gFORfbGsiO
	s7pUWAeiPpKRkWI5ccofYWBoD27juKSPqf7y+I20dUddYpbF5jEjHNoV2gso/aDma0vF/OoYzeYZk
	WqSwfXbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8N2-0000000F42O-3vxR;
	Thu, 03 Dec 2026 15:05:16 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8N1-0000000F41w-1XBf
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:05:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3695145921
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 15:05:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A8FC1F00927
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 15:05:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310314;
	bh=+QCFVQwai9xr/Qv15FcN7lCnqWHNFkMgiuoRKKVb19M=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=Qj8AVtKQLMNbjUPfis8nuUnuZImtmUwEp52u/R14XnpGhsUqJX+eYC3QDu3GqoOQg
	 wfM5cDMQC+E5CxH8wUgWp9VSjTWvc9Pg3YwUinzHfYiomm1iimNZ1UumowMP7h7PR1
	 M+aLzHS57rpkZBabwHZnhYi+0ZHNISg+SB0NP2cG+rfXtVk4+A39bcM00a79gk6pVA
	 p1e/B+Rdm+/sdHl1jbeT1WkTe0RJ/xSxHRpe+iCgi+g/92iqVZsXDL1vhvCn6/GhsX
	 L+tDLlfDuamLRdFzda6SF/ja8hnPAycRgMzKQUCJTpdABkq2bH7Tmt7mWs2h09RwCs
	 NedyJNSqrLwwg==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3afeb9b1549so14842901fa.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 07:05:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG0BTw7U9SBYG0tqhM085EH0Exu8TWzc8FfITVExzCpzGB28+ZKp/m0VNjkpGMFRXmdQcYX8+dEiMGdK11yzdjW@lists.infradead.org
X-Gm-Message-State: APuU4Z+oHE+wyooYKLO/N7Fi+Nd3ActOAEGMFIZuxmYCLHXquRpntxme
	X2WuTjHxdJN9jk30kzL3LV8xR65p7cArkkL7jYKibK743DRjk4ovIXR8xvI963DMSMaH5fPRnki
	UrSUSyXpwAzOdKXjqJvIaUkx8clcKjNA=
X-Received: by 2002:a2e:b8c3:0:b0:3ab:2d6a:1a18 with SMTP id
 38308e7fff4ca-3ae7f9d94a8mr137708871fa.10.1796310312540; Thu, 03 Dec 2026
 07:05:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-4@gmail.com>
In-Reply-To: <20261126-a733-cubie-a7s-dt-v6-4@gmail.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 4 Dec 2026 00:05:00 +0900
X-Gmail-Original-Message-ID: <CAGb2v66mvbLmBFpHZuF+nU=DG4TSAXVKBuvqE2o0Jikun7ZARw@mail.gmail.com>
X-Gm-Features: Aa3M54r-EkLlAMZHFf4_5BUqKNZd9XkA8Ha0QR9Ky2u71_heuvogdtMyULdGjd0
Message-ID: <CAGb2v66mvbLmBFpHZuF+nU=DG4TSAXVKBuvqE2o0Jikun7ZARw@mail.gmail.com>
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

Some comments from my review agent.

[...]

> +       /*
> +        * Discrete SY8089 step-down regulator, present on v1.11; v1.10
> +        * feeds BLDOIN from SWOUT2 and CLDOIN from PS instead. The schem=
atic
> +        * names this rail LDO2V5-INPUT, but it is set to 2.4 V.
> +        */
> +       reg_ldo_input: regulator-ldo2v5-input {
> +               compatible =3D "regulator-fixed";
> +               regulator-name =3D "ldo2v5-input";
> +               regulator-min-microvolt =3D <2400000>;
> +               regulator-max-microvolt =3D <2400000>;

> +               regulator-always-on;

Apparently we do not need regulator-always-on on uncontrolled fixed
regulators. The OS should just notice. Linux does. So please drop it.

> +               vin-supply =3D <&reg_ps>;
> +       };
> +
> +       /* PMIC PS output, fed from the DCIN pins. 5 V is nominal. */
> +       reg_ps: regulator-ps-output {
> +               compatible =3D "regulator-fixed";
> +               regulator-name =3D "ps";
> +               regulator-min-microvolt =3D <5000000>;
> +               regulator-max-microvolt =3D <5000000>;
> +               regulator-always-on;

Same here.


ChenYu

