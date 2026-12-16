Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216B9606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 19:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o+JR6PBx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQmurH0B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fnFlLDGqL81nclyXcSCF4UjyuY2hiKnkLa6fTUoDe20=; b=o+JR6PBx4GuaMAR32aQnGTE1qS
	zF5D4sWRcYKpFZVVklfEV3lWqFTOAn75jbgqOnDq0ByJviMs031HusmhKmUVUwTtZnX4rq4PxOxUo
	E2tuILRqey/NZE8/9eDFuTJHbUmY6MPypSWiX0AKKwvGBfBZt9wj3Pzr/3mthEWGfpiEk7m3o/ZYO
	4Ks338r5/KHm2ndXfoyjd5yYoQSSFhIoNiybsTWEuTuT2dF6M6RQBy2PmEX3u4kNRZGpSAtxYcf7x
	45xz+tn6tPlvnxcT/N8mLOW1B24C44+lhJtuHWNbNSn3w/W1qTw17MTpxHCu9LKNxBW7vmI4S+/be
	8BQuyfzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduEU-0000000EqIu-3p56;
	Wed, 16 Dec 2026 19:00:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduES-0000000EqIl-1FtN
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 19:00:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B73D562718;
	Wed, 16 Dec 2026 19:00:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE91D1F01565;
	Wed, 16 Dec 2026 19:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447607;
	bh=fnFlLDGqL81nclyXcSCF4UjyuY2hiKnkLa6fTUoDe20=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nQmurH0Bjz8ceMh2V7tV20O8ZI9HUwpWPXFYiPmvYF13VW1oa4NgDZ3ydgBvMY+lJ
	 z//HqLqc/T931c2s2d6/14itejJIcF5OfG5ijbbxnOTRBH1CI9sXtrtO5gfS6YKnBn
	 /lpr7LJt6EVdLeeppBuNGFA7NPElC/sZkKKSZOwBXG9jcol/gaWQ0E40ESZ1fvG3O9
	 hx+Y1FLxou2J6JPE2tJArsbvIiuUZf2TbI6523CifpdvvV1549aBzhHOn9UvMdYdjU
	 Gf0ERPfZJO8HWrRjGEmgCr0rX7YxVbuuATNv4Ml1HrukW/1bZbvp6NEaIfyA6Oj4SZ
	 P+p5ZH+bbC+GQ==
Date: Wed, 16 Dec 2026 19:00:02 +0000
From: Conor Dooley <conor@kernel.org>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: clock: Add SigmaStar SSD20xD CLKGEN
Message-ID: <20261216-blatancy-heavily-054e5ada9ff6@spud>
References: <20261216092127.1096401-1-angelo.compagnucci@gmail.com>
 <20261216092127.1096401-2-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="p2w5bP4ff3Jt66G6"
Content-Disposition: inline
In-Reply-To: <20261216092127.1096401-2-angelo.compagnucci@gmail.com>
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--p2w5bP4ff3Jt66G6
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:21:26AM +0100, Angelo Compagnucci wrote:
> The clock generator (CLKGEN) of the SigmaStar SSD201 and SSD202D provides
> the clocks of most peripherals. Each clock has a gate and a mux that
> selects one of the MPLL outputs or the 12 MHz reference.
>=20
> Describe the block as one clock provider. It takes the MPLL outputs and
> the reference as input clocks.
>=20
> The ID header has the clocks of the UARTs, the SPI and I2C masters, the
> EMAC bus and the memory-mapped window of the SPI flash controller. More
> IDs can be added at the end later.
>=20
> The compatible names the SSD20xD family, like sstar,ssd20xd-gpio,
> sstar,ssd20xd-timer and sstar,ssd20xd-qspi. The SSD201 and SSD202D
> report the same chip ID and differ in the DRAM in the package (64 MB of
> DDR2 and 128 MB of DDR3). Their device trees already share one dtsi, so
> a compatible per SoC would not tell them apart.
>=20
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
> Changes in v2:
> - Add the clock of the memory-mapped window of the SPI flash
>   controller (SSD20XD_CLK_SPI).
> - Add the files to the ARM/MStar entry of MAINTAINERS.
> - s/makes/provides/ in the description, as in the driver help.
> - Explain the family compatible in the commit message.
>=20
>  .../bindings/clock/sstar,ssd20xd-clkgen.yaml  | 80 +++++++++++++++++++
>  MAINTAINERS                                   |  2 +
>  .../dt-bindings/clock/sstar,ssd20xd-clkgen.h  | 22 +++++
>  3 files changed, 104 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/clock/sstar,ssd20xd=
-clkgen.yaml
>  create mode 100644 include/dt-bindings/clock/sstar,ssd20xd-clkgen.h
>=20
> diff --git a/Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen=
=2Eyaml b/Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
> new file mode 100644
> index 0000000000000..d479c73db23dd
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
> @@ -0,0 +1,80 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/clock/sstar,ssd20xd-clkgen.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: SigmaStar SSD20xD clock generator
> +
> +maintainers:
> +  - Angelo Compagnucci <angelo.compagnucci@gmail.com>
> +
> +description: |
> +  The clock generator (CLKGEN) of the SigmaStar SSD201 and SSD202D provi=
des

Same here as with pinctrl.
pw-bot: changes-requested

Thanks,
Conor.

> +  the clocks of most peripherals. Each clock has a gate and a mux that
> +  selects one of the MPLL outputs or the 12 MHz reference, some of them
> +  divided by a fixed factor. The clock of the memory-mapped window of the
> +  SPI flash controller can also select the memory clock.
> +
> +  The clock IDs are in include/dt-bindings/clock/sstar,ssd20xd-clkgen.h.
> +
> +properties:
> +  compatible:
> +    const: sstar,ssd20xd-clkgen
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: 12 MHz reference
> +      - description: MPLL 432 MHz output
> +      - description: MPLL 288 MHz output
> +      - description: MPLL 216 MHz output
> +      - description: MPLL 172.8 MHz output
> +      - description: MPLL 144 MHz output
> +      - description: MPLL 123.4 MHz output
> +      - description: MPLL 86.4 MHz output
> +
> +  clock-names:
> +    items:
> +      - const: xtal
> +      - const: mpll-432
> +      - const: mpll-288
> +      - const: mpll-216
> +      - const: mpll-172
> +      - const: mpll-144
> +      - const: mpll-123
> +      - const: mpll-86
> +
> +  "#clock-cells":
> +    const: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - "#clock-cells"
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/mstar-msc313-mpll.h>
> +
> +    clock-controller@1f207000 {
> +        compatible =3D "sstar,ssd20xd-clkgen";
> +        reg =3D <0x1f207000 0x200>;
> +        clocks =3D <&xtal_div2>,
> +                 <&mpll MSTAR_MSC313_MPLL_DIV2>,
> +                 <&mpll MSTAR_MSC313_MPLL_DIV3>,
> +                 <&mpll MSTAR_MSC313_MPLL_DIV4>,
> +                 <&mpll MSTAR_MSC313_MPLL_DIV5>,
> +                 <&mpll MSTAR_MSC313_MPLL_DIV6>,
> +                 <&mpll MSTAR_MSC313_MPLL_DIV7>,
> +                 <&mpll MSTAR_MSC313_MPLL_DIV10>;
> +        clock-names =3D "xtal", "mpll-432", "mpll-288", "mpll-216",
> +                      "mpll-172", "mpll-144", "mpll-123", "mpll-86";
> +        #clock-cells =3D <1>;
> +    };
> diff --git a/MAINTAINERS b/MAINTAINERS
> index bd762641de1df..0ec8c35e772dd 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -3346,6 +3346,7 @@ W:	http://linux-chenxing.org/
>  T:	git https://github.com/linux-chenxing/linux.git
>  F:	Documentation/devicetree/bindings/arm/mstar/*
>  F:	Documentation/devicetree/bindings/clock/mstar,msc313-mpll.yaml
> +F:	Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
>  F:	Documentation/devicetree/bindings/gpio/mstar,msc313-gpio.yaml
>  F:	arch/arm/boot/dts/sigmastar/
>  F:	arch/arm/mach-mstar/
> @@ -3355,6 +3356,7 @@ F:	drivers/gpio/gpio-msc313.c
>  F:	drivers/rtc/rtc-msc313.c
>  F:	drivers/watchdog/msc313e_wdt.c
>  F:	include/dt-bindings/clock/mstar-*
> +F:	include/dt-bindings/clock/sstar,ssd20xd-clkgen.h
>  F:	include/dt-bindings/gpio/msc313-gpio.h
> =20
>  ARM/NOMADIK/Ux500 ARCHITECTURES
> diff --git a/include/dt-bindings/clock/sstar,ssd20xd-clkgen.h b/include/d=
t-bindings/clock/sstar,ssd20xd-clkgen.h
> new file mode 100644
> index 0000000000000..f0a978297cd92
> --- /dev/null
> +++ b/include/dt-bindings/clock/sstar,ssd20xd-clkgen.h
> @@ -0,0 +1,22 @@
> +/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
> +/*
> + * Clock IDs of the SigmaStar SSD20xD CLKGEN
> + *
> + * Copyright (C) 2026 Angelo Compagnucci <angelo.compagnucci@gmail.com>
> + */
> +
> +#ifndef _DT_BINDINGS_CLOCK_SSTAR_SSD20XD_CLKGEN_H
> +#define _DT_BINDINGS_CLOCK_SSTAR_SSD20XD_CLKGEN_H
> +
> +#define SSD20XD_CLK_UART0	0
> +#define SSD20XD_CLK_UART1	1
> +#define SSD20XD_CLK_UART2	2
> +#define SSD20XD_CLK_FUART	3
> +#define SSD20XD_CLK_MSPI0	4
> +#define SSD20XD_CLK_MSPI1	5
> +#define SSD20XD_CLK_MIIC0	6
> +#define SSD20XD_CLK_MIIC1	7
> +#define SSD20XD_CLK_EMAC_AHB	8
> +#define SSD20XD_CLK_SPI		9
> +
> +#endif
> --=20
> 2.53.0
>=20
>=20

--p2w5bP4ff3Jt66G6
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLfsgAKCRB4tDGHoIJi
0iThAP49UsVgD0ePLXV+APOx5YFyjOrXjJ75eFMWKUfjseE9KgEAsHr9bXTap9kU
Mex8+g53R+pPsAiKNsXYxosvXs398QQ=
=mPkP
-----END PGP SIGNATURE-----

--p2w5bP4ff3Jt66G6--

