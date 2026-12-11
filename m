Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A34606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bUc4b8xH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q38McJQf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/9mr/RJw+L1kFb+OUt3vN4wMuXNB3YAaOtEx8/KIRag=; b=bUc4b8xHatTLFyJsqY3dzRhDJA
	lrJokh5OnNW1MdXlKsUF5dknUJBKUS1NqGeFfBaMrEN8xJbqv2aiI7pGZrn2G/aaR4AcUXC6B41vX
	u42AdhEusb+dPmt6mjReM/A8mOSLXENX7koAP1PDVw0gKNrQxr/6BlLx4uoC2PnL2lLT6MBZzkEc3
	JxR7fYlpAbyj/O99vSouQ5xPWNoHJ7xipVxnR0FMyhigRjdl0kk6OSAXlzh1IBn1IDTRM5SSzdRLU
	iv4ouyL/b3Md3G17d7917aeO2jVEbawJbYbsxURNbHYQP/QY3I4P68/kcUME4uVoHftTHUpA1oNho
	t0b6JiFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4TR-00000001TZr-0fWC;
	Fri, 11 Dec 2026 17:32:01 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4TN-00000001TZC-37bL
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:31:59 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so9593845e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797010316; x=1797615116; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/9mr/RJw+L1kFb+OUt3vN4wMuXNB3YAaOtEx8/KIRag=;
        b=q38McJQfyeJYMBRdXdTi5MNjubaOeITEvv5JSyTJvZfFO+G+THPeBaBBlLk8IPuL63
         C4Sg+bm5y4+XS96aDm6nKbh3kt7O+d3LljCerFUSs0RwxhfrJxunqysqGTZ7PbHr590X
         MgjDAIe6pWlWPHYtv63ER7QBn88x91imM3JN5CR7PR4xJmpxMYEFxgq6CAM5KoWM+k39
         J9gr8ukLpBNpSi3xp7TxE3Znn8/a6chguRvzPmOhQFMNQ+X+hpxPZad6pg+vbSltYpru
         JFIdduSgNKS3o732H1CuseL0qW22HP5jBSajs2BRN0D+Z/S3sUktWvy0svWFvPJgBTk9
         0AhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010316; x=1797615116;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/9mr/RJw+L1kFb+OUt3vN4wMuXNB3YAaOtEx8/KIRag=;
        b=q/cQr9DasxVNoWN0kEeTcQ6v/F5TK9sPnlR+jck1sQ7ZwGjWRNJaSpZPieDufpTvIc
         tzqKSYDhELAPmjNA/UYw6XQ/zbpXn7+wNrI1gkh/2W5FpC2uee/GsRkZSmz5Efn+wunA
         JXrLXaW92eVofEiyE49dlig34jfZpB0FKEq7GPLaUdC3HmsABwLTmG8rbvyBVCwE6SqW
         JqGlAfGsLzBMbFZE11jm1sJjQ3X8RhivMmYHJ5rZ5paxDcj3Ws6g8678YkLwyguJdLiD
         8xdm0jlffwXqL5dxGfb94A0P9NyIZHyulNEVe3eyKzjhq4v5X083kynMkj1dEoXRpxLU
         dRRQ==
X-Forwarded-Encrypted: i=1; AL+hErGKcABgbfqrfTtwjRF/WOmPzJX8EKbGK6ZPSJqpYEPXpG/VpDVNYmWc+0vwckGnIsbZVY8ctmYVd2KuBYXc9F5i@lists.infradead.org
X-Gm-Message-State: APuU4Z/9RuLuSfCgw+N3FD75Z5mG8Je55fxZ1D5Cy7kQC9gk4o3AJ9j0
	bEovLcHtQodS/K+jDAUkAg4kfxnZfD7xssLh5vPI7BMSMC8BtT+kRyOl
X-Gm-Gg: AZFdTZeTKWz746/+bVAcHWic/pevPn78jTHDERadNhYAuNn/p2mNnSmjIYLWXN1h4zx
	yj+GgiHDzizBueVY9fEn1NK5/tVFHeBONfMecVa+9+gzvSVq5vCzMwQINUqgFI5NhaXNJ3aKoCt
	IdvF5H08LhB94zjmKevuq0KR1RSRRro/1HUxZ0FIy6GM06TB+J/Jf+0N4WLaeMZjCmoa7leWkNd
	dikOecyA3CFKBwYeIcGlyUN6ow8Sswst7pmjyu1T/1/8bNwc21LptIRJLSm8jWbRWKfp/IZIcc9
	k1rEl+oTskMcyTy/z6gM6nhfstJYBkS/4anDcUazYUqQGjQv/i6sE7jB37IyrMo1t7rqXMjTVIC
	alO1L1XPj+rYUb4WxTPu9AV/NP49hvu9nJGUtejsTtKo0NRNT3OcH9Hop3t/abXVvdar2jdRQ4H
	n3wNDcDYXAm4VK+B9OmZYSU+QeVkxeo5mBxkAktW0MNncIBqcp0vW8dXJVMvRnnvZv6xSGaNqMa
	5KUGuExUfDuVXc4/GRKwZ/c7w0vwTeLAMugkqWnIs4SHaI4u/AfVC3azGvJUcFFgthdfDpFdaHj
	WT+HfDSbvqOvlX00UB+HYOUU3MPJRAe/n9ZwZo0pXSge5v60ALr3+RLnfnYpjYh9xIgWv6mAfbO
	rc5Sbn/tuTbhRJGUlyrWt4k66xjItsSdicXMJAS+OWGewWRWdkcDc3KbKIVs7NUTlFPr7ACkDma
	FLqPYgTPrN0bo5DZeeXDRaIRuwhYMjb32fsru2CR5dtgndg4irSRyWuWMxoznqQv4auY9u/rb9J
	0O/Tnwcg1YIfy59llj6jmDlyrPrlHGENFw11FrzA0HNwk3qZ0bAtIZjwj52i2HBeQ==
X-Received: by 2002:a05:600c:8b6f:b0:4bc:1355:47d9 with SMTP id 5b1f17b1804b1-4bc27a3df65mr62355725e9.26.1797010315612;
        Fri, 11 Dec 2026 09:31:55 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm67876235e9.15.2026.12.11.09.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:31:55 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>,
 rajanyadav0307@gmail.com
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 Andre Przywara <andre.przywara@arm.com>,
 Paul Kocialkowski <paulk@sys-base.io>, Rajan Yadav <rajanyadav0307@gmail.com>
Subject: Re: [PATCH v3 4/4] arm64: dts: allwinner: a133: Add KickPi K5C
Date: Fri, 11 Dec 2026 18:31:53 +0100
Message-ID: <LvYxWYr2RQGcc4T2_oG6ig@gmail.com>
In-Reply-To: <20261207-k5c-dt-v1-v3-4-e133fc771748@gmail.com>
References: <20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com>
 <20261207-k5c-dt-v1-v3-4-e133fc771748@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_093157_832571_537E41F2 
X-CRM114-Status: GOOD (  31.05  )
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

Dne torek, 8. december 2026 ob 03:19:39 Srednjeevropski standardni =C4=8Das=
 je Rajan Yadav via B4 Relay napisal(a):
> From: Rajan Yadav <rajanyadav0307@gmail.com>
>=20
> The KickPi K5C is a Single Board Computer (SBC).
> It uses an Allwinner A133.
> Add a device tree for PCB V1.3.
>=20
> Features:
> - 2 GB DDR3, 8-bit eMMC (HS200), microSD (card detect on PF6)
> - the AXP707 PMIC, DCDC2 + DCDC3 in dual phase for CPU
> - HYM8563 RTC on I2C3 (PH12/PH13)
> - power input: 12V jack or USB-C (5V)
> - 2 USB-A ports are behind a USB hub, power switch on PL8
> - blue status LED on PL10
> - debug UART on PB9/PB10
>=20
> The values come from board schematic V1.3.
> Checked them on the running board; register reads and the tests
> (eMMC, SD, USB, RTC, LED).
>=20
> Not described yet:
> - Ethernet: V1.3 schematic shows a Realtek RTL8211F PHY;
>   this board has a Maxio MAE0621A-Q2C (PHY ID 0x7b744411);
>   so left out for now.
> - Wi-Fi/BT module on MMC1
> - USB data on the USB-C port (not yet tested)
> - RTC alarm interrupt
> - display, camera, audio, IR, fan, battery
>=20
> Suggested-by: Andre Przywara <andre.przywara@arm.com>
> Link: https://lore.kernel.org/all/d4d89cf9-884d-424b-927d-5b6692f50327@ar=
m.com/
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
> Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
> ---
> Changes in v3:
> - empty lines before the status were removed in
>   &i2c3, &mmc0, &mmc2, &uart0 and &usbphy as asked
>   by Andre
> - long comment on ALDO3 dropped;
>   PL supply shown as comment in &r_pio (Andre)
> - Andre's Reviewed-by was added
>=20
> Anthropic's Claude Code (Opus 5.5) removed the empty lines,
> moved ALDO3 comment into &r_pio, added Andre's Reviewed-by,
> re-ran dtbs_check, a W=3D1 build and checkpatch.
> I reviewed the code line by line, ensuring
> correctness and purpose of change.
> I tested it on my K5C board.
>=20
> Changes in v2:
> - rebased on next-20261127; DTS unchanged
> - dropped the AXP707/AXP803 explanation (Andre)
> - corrected Ethernet note: v1 only discussed Maxio PHY,
>   now it also says schematic's RTL8211F (Andre).
> - moved AI note below "---" line
>=20
> Anthropic's Claude Code (Opus 5.5) drafted board file and Makefile in v1
> from board schematic (V1.3), KickPi's documentation,
> vendor's device tree (only for reference values), board measurements.
> For v2 it rebased the patch onto next-20261127;
> ran dtbs_check, a W=3D1 build and checkpatch.
> I reviewed the code line by line, ensuring correctness and purpose
> of change. I tested it on my K5C board.
> ---
>  arch/arm64/boot/dts/allwinner/Makefile             |   1 +
>  .../boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts  | 226 +++++++++++++++=
++++++
>  2 files changed, 227 insertions(+)
>=20
> diff --git a/arch/arm64/boot/dts/allwinner/Makefile b/arch/arm64/boot/dts=
/allwinner/Makefile
> index d1f768dd6461..43c347ce1300 100644
> --- a/arch/arm64/boot/dts/allwinner/Makefile
> +++ b/arch/arm64/boot/dts/allwinner/Makefile
> @@ -25,6 +25,7 @@ dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-a64-teres-i.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-h64-remix-mini-pc.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-a100-allwinner-perf1.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-a133-helperboard.dtb
> +dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-a133-kickpi-k5c.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-a133-liontron-h-a133l.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-a133-teclast-p80.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun50i-h5-bananapi-m2-plus.dtb
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts b/a=
rch/arm64/boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts
> new file mode 100644
> index 000000000000..75ea2a107481
> --- /dev/null
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-a133-kickpi-k5c.dts
> @@ -0,0 +1,226 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
> +/*
> + * Copyright (c) 2026 Rajan Yadav <rajanyadav0307@gmail.com>
> + */
> +
> +/dts-v1/;
> +
> +#include "sun50i-a100.dtsi"
> +#include "sun50i-a100-cpu-opp.dtsi"
> +
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/interrupt-controller/irq.h>
> +#include <dt-bindings/leds/common.h>
> +
> +/{
> +	model =3D "KickPi K5C";
> +	compatible =3D "kickpi,k5c", "allwinner,sun50i-a133";
> +
> +	aliases {
> +		serial0 =3D &uart0;
> +	};
> +
> +	chosen {
> +		stdout-path =3D "serial0:115200n8";
> +	};
> +
> +	leds {
> +		compatible =3D "gpio-leds";
> +
> +		led {
> +			function =3D LED_FUNCTION_STATUS;
> +			color =3D <LED_COLOR_ID_BLUE>;
> +			gpios =3D <&r_pio 0 10 GPIO_ACTIVE_HIGH>; /* PL10 */
> +		};
> +	};
> +
> +	reg_usb1_vbus: regulator-usb1-vbus {
> +		/* USB-A port power switch, also powers the on-board USB hub */
> +		compatible =3D "regulator-fixed";
> +		enable-active-high;
> +		gpio =3D <&r_pio 0 8 GPIO_ACTIVE_HIGH>; /* PL8 */
> +		regulator-min-microvolt =3D <5000000>;
> +		regulator-max-microvolt =3D <5000000>;
> +		regulator-name =3D "usb1-vbus";
> +		vin-supply =3D <&reg_vcc5v>;
> +	};
> +
> +	reg_vcc5v: regulator-vcc5v {
> +		/* 5V rail, powered from the USB-C port or the 12V DC jack */
> +		compatible =3D "regulator-fixed";
> +		regulator-always-on;
> +		regulator-min-microvolt =3D <5000000>;
> +		regulator-max-microvolt =3D <5000000>;
> +		regulator-name =3D "vcc-5v";
> +	};
> +};
> +
> +&cpu0 {
> +	cpu-supply =3D <&reg_dcdc2>;
> +};
> +
> +&ehci1 {
> +	status =3D "okay";
> +};
> +
> +&i2c3 {
> +	pinctrl-0 =3D <&i2c3_ph_pins>;
> +	pinctrl-names =3D "default";
> +	status =3D "okay";
> +
> +	rtc@51 {
> +		compatible =3D "haoyu,hym8563";
> +		reg =3D <0x51>;
> +		#clock-cells =3D <0>;
> +	};
> +};
> +
> +&mmc0 {
> +	bus-width =3D <4>;
> +	cd-gpios =3D <&pio 5 6 GPIO_ACTIVE_LOW>; /* PF6 */
> +	disable-wp;
> +	vmmc-supply =3D <&reg_dcdc1>;
> +	status =3D "okay";
> +};
> +
> +&mmc2 {
> +	bus-width =3D <8>;
> +	cap-mmc-hw-reset;
> +	mmc-ddr-1_8v;
> +	mmc-hs200-1_8v;
> +	non-removable;
> +	vmmc-supply =3D <&reg_dcdc1>;
> +	vqmmc-supply =3D <&reg_eldo1>;
> +	status =3D "okay";
> +};
> +
> +&ohci1 {
> +	status =3D "okay";
> +};
> +
> +&pio {
> +	vcc-pb-supply =3D <&reg_dcdc1>;
> +	vcc-pc-supply =3D <&reg_eldo1>;
> +	vcc-pd-supply =3D <&reg_dcdc1>;
> +	vcc-pe-supply =3D <&reg_dldo2>;
> +	vcc-pf-supply =3D <&reg_dcdc1>;
> +	vcc-pg-supply =3D <&reg_dldo1>;
> +	vcc-ph-supply =3D <&reg_dcdc1>;
> +};
> +
> +&r_i2c0 {
> +	status =3D "okay";
> +
> +	axp803: pmic@34 {
> +		compatible =3D "x-powers,axp803";
> +		reg =3D <0x34>;
> +		interrupt-parent =3D <&r_intc>;
> +		interrupts =3D <0 IRQ_TYPE_LEVEL_LOW>;
> +	};
> +};
> +
> +&r_pio {
> +	/*
> +	 * PL0/PL1 are the I2C connection to the PMIC, so this would
> +	 * create a circular dependency:
> +	 * vcc-pl-supply =3D <&reg_aldo3>;
> +	 */
> +};
> +
> +#include "axp803.dtsi"
> +
> +&reg_aldo1 {
> +	/* AVCC, PLL and DRAM 1.8V */
> +	regulator-always-on;
> +	regulator-min-microvolt =3D <1800000>;
> +	regulator-max-microvolt =3D <1800000>;
> +	regulator-name =3D "vcc-pll-avcc";
> +};
> +
> +/* ALDO2 is for LPDDR and not used with the DDR3 on this board */
> +
> +&reg_aldo3 {
> +	regulator-always-on;
> +	regulator-min-microvolt =3D <3300000>;
> +	regulator-max-microvolt =3D <3300000>;
> +	regulator-name =3D "vcc-pl";
> +};
> +
> +&reg_dcdc1 {
> +	/* SoC I/O, USB analog, eMMC and SD card */
> +	regulator-always-on;
> +	regulator-min-microvolt =3D <3300000>;
> +	regulator-max-microvolt =3D <3300000>;
> +	regulator-name =3D "vcc-3v3";
> +};
> +
> +&reg_dcdc2 {
> +	regulator-always-on;
> +	regulator-min-microvolt =3D <810000>;
> +	regulator-max-microvolt =3D <1200000>;
> +	regulator-name =3D "vdd-cpux";
> +};
> +
> +/* DCDC3 runs in dual phase with DCDC2 for VDD-CPUX and has no node */
> +
> +&reg_dcdc4 {
> +	/* VDD-SYS, also used as VDD-USB */
> +	regulator-always-on;
> +	regulator-min-microvolt =3D <950000>;
> +	regulator-max-microvolt =3D <950000>;
> +	regulator-name =3D "vdd-sys";
> +};
> +
> +&reg_dcdc5 {
> +	/* DDR3 */
> +	regulator-always-on;
> +	regulator-min-microvolt =3D <1500000>;
> +	regulator-max-microvolt =3D <1500000>;
> +	regulator-name =3D "vcc-dram";
> +};
> +
> +/* DCDC6 is not connected */
> +&reg_dcdc6 {
> +	status =3D "disabled";
> +};

This node is redundant.

Best regards,
Jernej

> +
> +&reg_dldo1 {
> +	regulator-min-microvolt =3D <1800000>;
> +	regulator-max-microvolt =3D <1800000>;
> +	regulator-name =3D "vcc-pg";
> +};
> +
> +&reg_dldo2 {
> +	regulator-min-microvolt =3D <1800000>;
> +	regulator-max-microvolt =3D <1800000>;
> +	regulator-name =3D "vcc-pe";
> +};
> +
> +&reg_eldo1 {
> +	regulator-min-microvolt =3D <1800000>;
> +	regulator-max-microvolt =3D <1800000>;
> +	regulator-name =3D "vcc-pc";
> +};
> +
> +&reg_fldo1 {
> +	/* VDD-CPUS */
> +	regulator-always-on;
> +	regulator-min-microvolt =3D <900000>;
> +	regulator-max-microvolt =3D <900000>;
> +	regulator-name =3D "vdd-cpus";
> +};
> +
> +&uart0 {
> +	pinctrl-0 =3D <&uart0_pb_pins>;
> +	pinctrl-names =3D "default";
> +	status =3D "okay";
> +};
> +
> +&usb_power_supply {
> +	status =3D "okay";
> +};
> +
> +&usbphy {
> +	usb1_vbus-supply =3D <&reg_usb1_vbus>;
> +	status =3D "okay";
> +};
>=20
>=20





