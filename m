Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54937606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0JCjjHGv;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Whc1BkdR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YhOjr16tppq2w4cvAPydhdQAb6PLlWVvsGYshihffv8=; b=0JCjjHGvo/bYmO
	HMJg36Bv5vbo9XwwVhwJOSHe1rL2gAt6GEQMMB+ii0/9016e2Zy0s9O9JMyg0lkbdJMkOUgkGZvsc
	4wP3nA0PbzC05pbnd4G4USf4h5iKcTqvi4yjh4vpKEguFRji9w8bXct/51qmqOrkcA8Kv53gi3hSW
	unwpy0pSZxK4uaGhUvxWtoF9mSyTmbqFdCcKeZz57jvw5XGfMd4lFk9ZrSoQuPcRoy6URC32nMSMD
	TdAHhzWB8EcjqPSLqcj0PqTD8QXQ3/7OOEhabr1/R+oAs+3S6S9X0BJHwCOoWEPDO1IKQMgYVwjvP
	x0x6Wcg+mJeoWxRhXYug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2nZ-00000001DAF-1Cga;
	Fri, 11 Dec 2026 15:44:41 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2nX-00000001D8l-1C5c
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:44:40 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 89EDA1A1A4E;
	Fri, 11 Dec 2026 15:44:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5599C60223;
	Fri, 11 Dec 2026 15:44:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 849FF11ED0BBD;
	Fri, 11 Dec 2026 16:44:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797003872; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=YhOjr16tppq2w4cvAPydhdQAb6PLlWVvsGYshihffv8=;
	b=Whc1BkdR69nqJP8nuymzBqIIUNgr7B5ntPJFJT9S48+ARsKaIrtRIHXG7+K4yRniGozoVm
	i63LO8WumkO5P6Js3RZmBlTPZFqIglt4GN5RuYbaA+Uq2TvPJt42XMm6NAJpwaAqj6rX4+
	EdpYozR2fwiqAgeNiUom4naSpWzsWasAGvjjonfV7CgTe9Hibl0/03C6bZ8ZyYgXn9l444
	ka5vJ3MTgFgxWxVqrhC3RUh3CWmQ5ER8bZLkGjL6nowcwfKo7SHla0237RbuaJzetCaoPC
	Rk28pTD9eVi3pcjJaGhgOTSABP8kEA52o2DCeI7GjK/CBc0RiLYr6ik2qhfk4w==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: Michele Salerno <mikysal78@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, Michele Salerno
 <mikysal78@gmail.com>
Subject: Re: [PATCH] ARM: dts: marvell: armada-385-linksys-rango: fix wifi
 card resets described as LEDs
In-Reply-To: <20261023175302.2102555-1-mikysal78@gmail.com>
References: <20261023175302.2102555-1-mikysal78@gmail.com>
Date: Fri, 11 Dec 2026 16:44:29 +0100
Message-ID: <874icj3jqa.fsf@BLaptop.bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_074439_734129_31DE0C28 
X-CRM114-Status: GOOD (  15.45  )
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Michele Salerno <mikysal78@gmail.com> writes:

> On the WRT3200ACM, mpp45 (gpio1 13) and mpp46 (gpio1 14) are described as
> the "wlan_2g" and "wlan_5g" LEDs, but they are the PERST# lines of the
> 2.4GHz and 5GHz 88W8964 cards: driving them low holds the card in reset.
> With a LED trigger on them (e.g. netdev on the wifi interface, or
> phyXradio) the card disappears from the bus, its config space reads
> 0xffffffff, and mwlwifi logs "adapter does not exist", "buffer is NULL for
> tx done ring" and "can't get hw specs" until the next reboot.
>
> Drop the two LEDs and describe the lines as the reset GPIOs of the PCIe
> ports they belong to (pcie1: 5GHz card, pcie2: 2.4GHz card).
>
> Link: https://github.com/openwrt/openwrt/issues/9517
> Fixes: 41c865209626 ("ARM: dts: mvebu: add support for Linksys WRT3200ACM=
 (Rango)")
> Signed-off-by: Michele Salerno <mikysal78@gmail.com>

Applied on mvebu/dt

Thanks,

Gregory
> ---
>  .../dts/marvell/armada-385-linksys-rango.dts  | 31 +++++++++++++------
>  1 file changed, 22 insertions(+), 9 deletions(-)
>
> diff --git a/arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts b/arc=
h/arm/boot/dts/marvell/armada-385-linksys-rango.dts
> index 4ab45f2..5209e06 100644
> --- a/arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts
> +++ b/arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts
> @@ -63,20 +63,33 @@
>  		gpios =3D <&gpio0 21 GPIO_ACTIVE_LOW>;
>  		label =3D "rango:white:sata";
>  	};
> +};
>=20=20
> -	led-wlan_2g {
> -		gpios =3D <&gpio1 13 GPIO_ACTIVE_LOW>;
> -		label =3D "rango:white:wlan_2g";
> -	};
> +&gpio_leds_pins {
> +	marvell,pins =3D "mpp21", "mpp56";
> +};
>=20=20
> -	led-wlan_5g {
> -		gpios =3D <&gpio1 14 GPIO_ACTIVE_LOW>;
> -		label =3D "rango:white:wlan_5g";
> +&pinctrl {
> +	pcie_reset_pins: pcie-reset-pins {
> +		/* mpp45: 2.4GHz card reset, mpp46: 5GHz card reset */
> +		marvell,pins =3D "mpp45", "mpp46";
> +		marvell,function =3D "gpio";
>  	};
>  };
>=20=20
> -&gpio_leds_pins {
> -	marvell,pins =3D "mpp21", "mpp45", "mpp46", "mpp56";
> +&pciec {
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&pcie_reset_pins>;
> +};
> +
> +&pcie1 {
> +	/* 5GHz card */
> +	reset-gpios =3D <&gpio1 14 GPIO_ACTIVE_LOW>;
> +};
> +
> +&pcie2 {
> +	/* 2.4GHz card */
> +	reset-gpios =3D <&gpio1 13 GPIO_ACTIVE_LOW>;
>  };
>=20=20
>  &nand {
> --=20
> 2.47.3
>

--=20
Gr=C3=A9gory CLEMENT, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

