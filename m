Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D11D1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NA5db9ii;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=G8FKO7S2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wFIRS+/OB9Keb8ARLCAPa2BdeurMZ4jV4TboQ2Kh4dA=; b=NA5db9ii4zmPmi
	rUfmkud2gg8TIu4OgUayT76VSwjBaJy4NXUVVBpGTAHN3SygQ30x9lirSNbF/AUTP0p3R+cuZZRCT
	LGx2XXj63XLdaf2tt1Spnfse7nivL96EI3vXl45h/P/cRuJySqsgORmOH6aTpO3CdMNexw2fAgTcM
	ajZCpkb1H5lYWrDTGUabDS1whQaCYj9nQUs5LjytIQUj7YdCZxrU74AK0xOEcVSIhCcmfU6W/vRB5
	XvHVJ7dOg1VPdMzrHmKfEcgMswkKxiMYmk/wVQf+G6Op/5ibUYimzUNsnB02ZKyupXvhQju6rKS+/
	/hEOWrSMG1ILefLHiqeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc21x-000000013Z7-3Tju;
	Fri, 11 Dec 2026 14:55:29 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc21v-000000013Yl-21LQ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 14:55:28 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E860B1A1A4E;
	Fri, 11 Dec 2026 14:55:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BC3E460223;
	Fri, 11 Dec 2026 14:55:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B63C711ED0B67;
	Fri, 11 Dec 2026 15:55:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797000921; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=wFIRS+/OB9Keb8ARLCAPa2BdeurMZ4jV4TboQ2Kh4dA=;
	b=G8FKO7S2P46UECsWHKngNMF9sBxUc45Q2DXYHXhOZodd+ZhckJ7etUjvUGl3b5ih2J2+El
	1b/3XBMsIMgT6YWLv8EY5gjMacHg2ranjvMpqyK/2o/DWdClo+fPl0CUEcHkRgbbkJe1kD
	ER4tqQk3QkUb5s99eTLWP7GS1w3tMOReSxW942qJOutX6VG8OBg7jn65t6Q2JLEwBKhT+x
	iQvlmFzr7eJJ24E0x5/8r4HwCzL+761o1bIB023isCfHPw+1bNqcEWZSmx61B6iW8MxLle
	GDAMKOFsosOON855g2B1uq7WuYcXS03IWv1fcgNAZGivgj4eBfiU5tTjlQSKFg==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: Rosen Penev <rosenp@gmail.com>, linux-arm-kernel@lists.infradead.org
Cc: Andrew Lunn <andrew@lunn.ch>, Sebastian Hesselbarth
 <sebastian.hesselbarth@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE
 BINDINGS" <devicetree@vger.kernel.org>
Subject: Re: [PATCH v2] ARM: dts: helios5: sort pins alphabetically
In-Reply-To: <20261128064938.9951-1-rosenp@gmail.com>
References: <20261128064938.9951-1-rosenp@gmail.com>
Date: Fri, 11 Dec 2026 15:55:19 +0100
Message-ID: <877bhf3m08.fsf@BLaptop.bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_065527_657428_9C80D44F 
X-CRM114-Status: GOOD (  12.36  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rosen Penev <rosenp@gmail.com> writes:

> Rename some pins to have helios prefixes for consistency.
>
> Also use hyphens in fan pinctrl node names.
>
> dtc W=3D1 warns about the underscores in the fan pinctrl group node
> names:
>
>   Warning (node_name_chars_strict): .../helios_fan1_pins: Character '_' n=
ot recommended in node name
>
> Use hyphens like every other pin group in this file. The labels are
> unchanged, so no references need updating.
>
> Signed-off-by: Rosen Penev <rosenp@gmail.com>


Applied on mvebu/dt

Thanks,

Gregory

> ---
>  v2: sort pins alphabetically instead of just fixing fan1 pins
>  .../boot/dts/marvell/armada-388-helios4.dts   | 38 +++++++++----------
>  1 file changed, 19 insertions(+), 19 deletions(-)
>
> diff --git a/arch/arm/boot/dts/marvell/armada-388-helios4.dts b/arch/arm/=
boot/dts/marvell/armada-388-helios4.dts
> index d4ed47ae73c5..50a80ae659c4 100644
> --- a/arch/arm/boot/dts/marvell/armada-388-helios4.dts
> +++ b/arch/arm/boot/dts/marvell/armada-388-helios4.dts
> @@ -164,7 +164,7 @@ expander0: gpio-expander@20 {
>  					reg =3D <0x20>;
>  					vcc-supply =3D <&reg_3p3v>;
>  					pinctrl-names =3D "default";
> -					pinctrl-0 =3D <&pca0_pins>;
> +					pinctrl-0 =3D <&helios_pca0_pins>;
>  					interrupt-parent =3D <&gpio0>;
>  					interrupts =3D <23 IRQ_TYPE_LEVEL_LOW>;
>  					interrupt-controller;
> @@ -268,18 +268,32 @@ usb3@f8000 {
>  			};
>=20=20
>  			pinctrl@18000 {
> -				pca0_pins: pca0-pins {
> -					marvell,pins =3D "mpp23";
> +				helios_fan1_pins: helios-fan1-pins {
> +					marvell,pins =3D "mpp41", "mpp43";
>  					marvell,function =3D "gpio";
>  				};
> -				microsom_phy0_int_pins: microsom-phy0-int-pins {
> -					marvell,pins =3D "mpp18";
> +				helios_fan2_pins: helios-fan2-pins {
> +					marvell,pins =3D "mpp48", "mpp55";
>  					marvell,function =3D "gpio";
>  				};
>  				helios_i2c1_pins: i2c1-pins {
>  					marvell,pins =3D "mpp26", "mpp27";
>  					marvell,function =3D "i2c1";
>  				};
> +				helios_io_led_pins: helios-io-led-pins {
> +					marvell,pins =3D "mpp49", "mpp50",
> +						       "mpp52", "mpp53",
> +						       "mpp54";
> +					marvell,function =3D "gpio";
> +				};
> +				helios_pca0_pins: pca0-pins {
> +					marvell,pins =3D "mpp23";
> +					marvell,function =3D "gpio";
> +				};
> +				helios_phy0_int_pins: microsom-phy0-int-pins {
> +					marvell,pins =3D "mpp18";
> +					marvell,function =3D "gpio";
> +				};
>  				helios_sdhci_cd_pins: helios-sdhci-cd-pins {
>  					marvell,pins =3D "mpp20";
>  					marvell,function =3D "gpio";
> @@ -294,20 +308,6 @@ helios_system_led_pins: helios-system-led-pins {
>  					marvell,pins =3D "mpp24", "mpp25";
>  					marvell,function =3D "gpio";
>  				};
> -				helios_io_led_pins: helios-io-led-pins {
> -					marvell,pins =3D "mpp49", "mpp50",
> -						       "mpp52", "mpp53",
> -						       "mpp54";
> -					marvell,function =3D "gpio";
> -				};
> -				helios_fan1_pins: helios_fan1_pins {
> -					marvell,pins =3D "mpp41", "mpp43";
> -					marvell,function =3D "gpio";
> -				};
> -				helios_fan2_pins: helios_fan2_pins {
> -					marvell,pins =3D "mpp48", "mpp55";
> -					marvell,function =3D "gpio";
> -				};
>  			};
>  		};
>  	};
> --=20
> 2.56.1
>

--=20
Gr=C3=A9gory CLEMENT, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

