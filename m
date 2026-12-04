Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC3B606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 03:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=skeu4oST;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TInjEo5W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jY86/WebrkeqQf4d4XjL7++pScmr5cWEvKta8oSfdHw=; b=skeu4oSTqQZAMD+AySv2FvS0Di
	T4yikDmWaYmPDoAzpzmBKR0mt7N3oL7fNhp3RjFbLouaEB/ifCmYYhBqDp9e+FP77Mf+onMjaD46P
	rBpXhX+rMndAtM8Jd81ZrIgzhDbOifNL09B0QWbeTcCZ0Ezg++jaY8+K6qtqHkXpxjKrhwfZop8NA
	4drE+UeB5X6pxHHucsx+86lU7J9JtGUERur15qOWkRIStvKw/U0P6e8tz4X7klWbv+nHy+kIWk1P3
	3hJm/HCbhPofHrb6QCh7oUgKqq5disq4eDSTXYR9UkAJbGhrhUnO7O5Xx3TT4rxXwsNQIkDzHwQ0X
	wjYFx7mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJp6-0000000GUJt-3I3j;
	Fri, 04 Dec 2026 03:19:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJok-0000000GUHh-30Lv
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 03:18:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 232684585F
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 03:18:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0245A1F0093B
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 03:18:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796354318;
	bh=jY86/WebrkeqQf4d4XjL7++pScmr5cWEvKta8oSfdHw=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=TInjEo5WZ77z71IlS7lp7J0lfMhqxWwdzKmxyC3sFra6qdkLVDE9xq77WNgHuxJCo
	 tVjxTqi6ficLNzcQOp8b6qH4u2FtDXa7uUllA0nJF4zAYgQZg/Og+gLfh3Rg5kjb4k
	 J/jy5Dv/eg2ifW+YCEp1z3fR/l6haW5ZfKqC+7+NoGr2dFr1yLP075fWqev0pMi3gJ
	 AEw5Bg3iFFLEjcn1nAjEM3X1JaQ6ZlpHoNGQi3EkcbgD2VY9QPC95S1azGFWQosaW0
	 9ozSQcjkRtV9YiRt0iJozfP8knbja6/LqbXbZwjeoHbjWXHl6UYbWab8CZ9S2r0kGX
	 IzPIgxs3055Ag==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3afeb9b16e8so3910401fa.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 19:18:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHD0eGrxBSxmPW9WJw53BqyKr1y+FWJTqfno1zz6GmplFronTiNQRNa0HK4klBbQVN46lYF21K2wVIi+arGxlqB@lists.infradead.org
X-Gm-Message-State: APuU4Z8IioRau7JLXi3VSvFQwK5M/Gzs1deSmB4USy6bExz3sYml5o2v
	2MNDsJZk+tspf3BHCw4g2HMiwi0Qtoeq+7yKg3Y9qD1Di3bvEZyBIRoBA/WsePdVXm6PkFfm3N4
	RIyl9YXX0bvxwoinZuuoz3b6B6UDrr9Q=
X-Received: by 2002:a2e:a54d:0:b0:3ab:2d74:720 with SMTP id
 38308e7fff4ca-3b00445d280mr1482151fa.19.1796354316206; Thu, 03 Dec 2026
 19:18:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com> <20261203-a733-cubie-a7s-dt-v7-5@gmail.com>
In-Reply-To: <20261203-a733-cubie-a7s-dt-v7-5@gmail.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 4 Dec 2026 12:18:22 +0900
X-Gmail-Original-Message-ID: <CAGb2v643D+5GhVyNSfXS94VLsOufM65--WSspg=RYsvgKMvUaQ@mail.gmail.com>
X-Gm-Features: Aa3M54rMaoM7PDLrTXjveMgUvcyoCQZQdkhSCc_X0rIkYmxO4YQkEZ2DSd1crYo
Message-ID: <CAGb2v643D+5GhVyNSfXS94VLsOufM65--WSspg=RYsvgKMvUaQ@mail.gmail.com>
Subject: Re: [PATCH v7 5/5] arm64: dts: allwinner: add Radxa Cubie A7A board
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: andre.przywara@arm.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org, 
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
	Jerome Brunet <jbrunet@baylibre.com>, Pablo Mazzini <pmazzini@gmail.com>, 
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, Alexander Sverdlin <alex@sverdlin.org>, 
	Jun Yan <jerrysteve1101@gmail.com>, Lukas Schmid <lukas.schmid@netcube.li>, 
	Cristian Filipescu <filipescu.cristian@gmail.com>, Norman Herms <dockseed@proton.me>, 
	Daniel Golle <daniel@makrotopia.org>, "Alastair D'Silva" <alastair@d-silva.org>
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 1:31=E2=80=AFAM Enzo Adriano <enzo.adriano.code@gmai=
l.com> wrote:
>
> From: Andre Przywara <andre.przywara@arm.com>
>
> The Radxa Cubie A7A is a single board computer using the Allwinner A733
> SoC. It features:
>   - Allwinner A733 SoC (6*Arm Cortex-A55 + 2*Arm Cortex-A76)
>   - Imagination BXM-4-64 MC1 GPU and 3 TOPS NPU
>   - 2-16 GiB LPDDR5 DRAM
>   - AXP318W PMIC
>   - eMMC and UFS socket
>   - single lane PCIe 3.0 via FPC connector
>   - microSD card slot
>   - bootable SPI NOR flash
>   - HDMI 2.0 and MIPI-DSI connector
>   - MIPI-CSI camera connector
>   - GBit Ethernet socket, with optional POE support
>   - unknown Bluetooth and WiFi
>   - USB-C 2.0 OTG port (also primary power supply)
>   - USB-A 3.1 host port
>   - 3* USB-A 2.0 host ports (via hub)
>   - 40 pin GPIO connector
>
> Add initial support for the peripherals we have DT bindings for so far,
> including UART, PMIC, SD card, some EEPROM and an external RTC chip.
> The PMIC rails assignment has been determined by the schematic.
>
> Signed-off-by: Andre Przywara <andre.przywara@arm.com>
> [enzo: use BLDO1 for vcc-pk as Jerome found, constrain ELDO1 to
>  0.87-1.12 V as agreed for LPDDR5 VDD2L, rename the 32 kHz clock node,
>  drop cap-sdio-irq and always-on from SWOUT2 and the fixed regulators,
>  use interrupts-extended and a level-low RTC interrupt, sort nodes and
>  drop unused labels]
> Signed-off-by: Enzo Adriano <enzo.adriano.code@gmail.com>
> ---

[...]

> +                       dcdc7 {
> +                               /* Voltage set by DRAM init routine */
> +                               regulator-name =3D "vcc-dram";
> +                               regulator-min-microvolt =3D <1050000>;
> +                               regulator-max-microvolt =3D <1100000>;

This is vcc-dram on the SoC side and VDD2H on the LPDDR5 DRAM side.
There's no given range for the SoC side, but for VDD2H it is 1.01 ~ 1.12V,
and nominally at 1.05V.

At least we should align the max with the other boards at 1.12V? Not sure
why the bootloader is pushing it so hard though. If nothing else comes up
I can fix it while applying.

> +                               regulator-always-on;
> +                       };
> +
> +                       dcdc8 {
> +                               regulator-name =3D "vcc-ufs-io";
> +                               regulator-min-microvolt =3D <1200000>;
> +                               regulator-max-microvolt =3D <1200000>;
> +                       };
> +
> +                       reg_dcdc9: dcdc9 {
> +                               regulator-name =3D "eldo-input";
> +                               /*
> +                                * The schematic says 1.25V, but the
> +                                * granularity of DCDC9 is 20mV in this r=
ange.
> +                                */
> +                               regulator-min-microvolt =3D <1240000>;
> +                               regulator-max-microvolt =3D <1260000>;
> +                       };
> +
> +                       dldo1 {
> +                               regulator-name =3D "vcc-efuse";
> +                               regulator-min-microvolt =3D <1800000>;
> +                               regulator-max-microvolt =3D <1800000>;
> +                               regulator-always-on;
> +                       };
> +
> +                       dldo6 {
> +                               regulator-name =3D "vcc-ufs";
> +                               regulator-min-microvolt =3D <2500000>;
> +                               regulator-max-microvolt =3D <2500000>;
> +                       };
> +
> +                       eldo1 {
> +                               regulator-name =3D "vcc09-lpddr5";
> +                               regulator-min-microvolt =3D <870000>;
> +                               regulator-max-microvolt =3D <1120000>;
> +                               regulator-always-on;

And just FTR, this is VDD2L, which is either 0.87-0.97V, nominally 0.9V,
for dual power rail operation, or the same as VDD2H for single rail operati=
on.


ChenYu

