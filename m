Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6DA606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LBpXIjh8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZE7Sy1u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZKichylIECV7EZUWIkhNnj03etdHcsYJdGniajcQbnA=; b=LBpXIjh8m2pcKuOzuKwKZsa1/k
	q64xC+0qZU6z44Z7B6xO09oEwcri1HwmYG1Bl5tER4wvHVqxDoroosSdqLcKOYG2SJNyt/C1VgnKJ
	xU+FSwD2r2kSnY/rgXIojdvu+/mSJj7MfApR2siDrgdMt1QMJCLTQnjj8l0oWlPkZxeKG+1KXYzz6
	hsvCZ9SiBucXFl3i6mu/jPNopN735xylsx40IvOYA0KzJBhNw4Mh9l+NVy7YW/H0KE1I4ByRDGVOT
	wFMDRDXHMJa+BLMXrBgEFOVhvW332Lzznqcn1Z//wJ20ivPAVpwlTzczOxBWTnq6sluy0Bt4Lca2T
	deWsGm6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduDR-0000000Eq59-2e0I;
	Wed, 16 Dec 2026 18:59:05 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduDP-0000000Eq51-3xiU
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 18:59:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 904C045E61;
	Wed, 16 Dec 2026 18:59:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B6AE1F00936;
	Wed, 16 Dec 2026 18:59:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447543;
	bh=ZKichylIECV7EZUWIkhNnj03etdHcsYJdGniajcQbnA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JZE7Sy1ur/vASFnIp7j5I4kK+K03SPBk7ojG9RgGb1AsHx24CTH5R9e7+ow3GP/y0
	 Xp6RNTHXfXFEXVAzBvtfvHT1HxQiL14ErT18zEDkesBKkqvWNBAGrKtp763J0GRuS0
	 fm8bfpWPrR6mu9KNMlW6jyp/lttq/9Qi41tQef0GPQEEkB4/N1VrNDorZzrjeeX1Ib
	 64CjvMpCeah0WpUWkVUlZcN849K81KVOYFLgyd5srpPGN4i/NzDV4Iux5QqsXdPmoS
	 1o/73N8VxQ6+86aMd8YwIoVCu/mb3gliq7eJq/XiW1s8pObBvhxl6RYBtAIt4MOfML
	 EFjce7uNo5sxg==
Date: Wed, 16 Dec 2026 18:58:59 +0000
From: Conor Dooley <conor@kernel.org>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: Add SigmaStar SSD20xD pin
 controller
Message-ID: <20261216-mortuary-wobble-8d26449cf9d5@spud>
References: <20261216093224.1123412-1-angelo.compagnucci@gmail.com>
 <20261216093224.1123412-2-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="0x5TjUuI0hEtqhLX"
Content-Disposition: inline
In-Reply-To: <20261216093224.1123412-2-angelo.compagnucci@gmail.com>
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

--0x5TjUuI0hEtqhLX
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:32:23AM +0100, Angelo Compagnucci wrote:
> Add a binding for the pin controller in the CHIPTOP block of the
> SigmaStar SSD201 and SSD202D SoCs.
>=20
> Each peripheral has a mode field that selects one of a few sets of
> pads. A function is a peripheral. A group is one value of its mode
> field, named like the datasheet field: UART1_MODE =3D 4 is "uart1_mode4".
>=20
> Only the modes whose pads are bonded on the SSD20xD package are listed.
> Mode 0 gives the pads back to the GPIO controller, so it has no group.
>=20
> The compatible names the SSD20xD family, like sstar,ssd20xd-gpio and
> sstar,ssd20xd-timer. The SSD201 and SSD202D report the same chip ID
> and differ in the DRAM in the package (64 MB of DDR2 and 128 MB of
> DDR3). Their device trees already share one dtsi, so a compatible per
> SoC would not tell them apart.
>=20
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
> Changes in v2:
> - Add the file to the ARM/MStar entry of MAINTAINERS.
> - Explain mode 0 and the family compatible in the commit message.
>=20
>  .../pinctrl/sstar,ssd20xd-pinctrl.yaml        | 88 +++++++++++++++++++
>  MAINTAINERS                                   |  1 +
>  2 files changed, 89 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/pinctrl/sstar,ssd20=
xd-pinctrl.yaml
>=20
> diff --git a/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinc=
trl.yaml b/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.=
yaml
> new file mode 100644
> index 0000000000000..a59ba5bebb3f1
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
> @@ -0,0 +1,88 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/pinctrl/sstar,ssd20xd-pinctrl.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: SigmaStar SSD20xD pin controller
> +
> +maintainers:
> +  - Angelo Compagnucci <angelo.compagnucci@gmail.com>
> +
> +description: |
> +  The CHIPTOP block of the SigmaStar SSD201 and SSD202D SoCs routes each

SoC names do not match the compatible, which is a big red flag.
Each integration needs a specific compatible with no wild cards.
pw-bot: changes-requested

Thanks,
Conor.

> +  peripheral to one of a few sets of pads. Every peripheral has a mode
> +  field: 0 leaves its pads to the GPIO controller, any other value selec=
ts
> +  one set of pads.
> +
> +  A function is a peripheral. A group is one mode of that peripheral and
> +  is named <function>_mode<n>, where n is the value of its mode field.
> +
> +properties:
> +  compatible:
> +    const: sstar,ssd20xd-pinctrl
> +
> +  reg:
> +    maxItems: 1
> +
> +patternProperties:
> +  '-pins$':
> +    type: object
> +    $ref: pinmux-node.yaml#
> +    additionalProperties: false
> +
> +    properties:
> +      function:
> +        enum: [ fuart, uart0, uart1, uart2, pwm0, pwm1, pwm2, pwm3, sdio=
, i2c0,
> +                i2c1, pm_spicz2, spi0, bt1120, ttl, tx_mipi, eth0, eth1,=
 ej,
> +                dmic, i2s ]
> +
> +      groups:
> +        maxItems: 1
> +        items:
> +          enum: [ fuart_mode1, fuart_mode2, fuart_mode3, fuart_mode4,
> +                  fuart_mode5, fuart_mode6, fuart_mode7, uart0_mode1,
> +                  uart0_mode2, uart0_mode3, uart0_mode4, uart1_mode1,
> +                  uart1_mode2, uart1_mode3, uart1_mode4, uart2_mode1,
> +                  uart2_mode2, uart2_mode4, pwm0_mode1, pwm0_mode2, pwm0=
_mode3,
> +                  pwm0_mode4, pwm0_mode5, pwm1_mode1, pwm1_mode2, pwm1_m=
ode3,
> +                  pwm1_mode4, pwm2_mode1, pwm2_mode2, pwm2_mode4, pwm2_m=
ode5,
> +                  pwm2_mode6, pwm3_mode1, pwm3_mode2, pwm3_mode3, pwm3_m=
ode4,
> +                  pwm3_mode5, sdio_mode1, sdio_mode2, i2c0_mode2, i2c0_m=
ode3,
> +                  i2c0_mode4, i2c1_mode1, i2c1_mode3, i2c1_mode4, i2c1_m=
ode5,
> +                  pm_spicz2_mode1, pm_spicz2_mode2, spi0_mode1, spi0_mod=
e2,
> +                  spi0_mode3, spi0_mode4, spi0_mode5, spi0_mode6, bt1120=
_mode1,
> +                  bt1120_mode2, ttl_mode1, ttl_mode2, ttl_mode3, ttl_mod=
e4,
> +                  ttl_mode5, ttl_mode6, ttl_mode7, ttl_mode8, ttl_mode9,
> +                  ttl_mode10, ttl_mode11, ttl_mode12, ttl_mode13, tx_mip=
i_mode1,
> +                  tx_mipi_mode2, eth0_mode1, eth1_mode1, eth1_mode2, eth=
1_mode3,
> +                  eth1_mode4, eth1_mode5, eth1_mode6, eth1_mode7, eth1_m=
ode8,
> +                  eth1_mode9, ej_mode1, ej_mode2, ej_mode3, dmic_mode1,
> +                  dmic_mode3, dmic_mode4, i2s_mode1, i2s_mode2, i2s_mode=
3 ]
> +
> +    required:
> +      - function
> +      - groups
> +
> +required:
> +  - compatible
> +  - reg
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    pinctrl@203c00 {
> +        compatible =3D "sstar,ssd20xd-pinctrl";
> +        reg =3D <0x203c00 0x200>;
> +
> +        uart1-pins {
> +            function =3D "uart1";
> +            groups =3D "uart1_mode4";
> +        };
> +
> +        sdio-pins {
> +            function =3D "sdio";
> +            groups =3D "sdio_mode1";
> +        };
> +    };
> diff --git a/MAINTAINERS b/MAINTAINERS
> index d8493a7a2c692..52b064c9bcc18 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -3331,6 +3331,7 @@ T:	git https://github.com/linux-chenxing/linux.git
>  F:	Documentation/devicetree/bindings/arm/mstar/*
>  F:	Documentation/devicetree/bindings/clock/mstar,msc313-mpll.yaml
>  F:	Documentation/devicetree/bindings/gpio/mstar,msc313-gpio.yaml
> +F:	Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
>  F:	arch/arm/boot/dts/sigmastar/
>  F:	arch/arm/mach-mstar/
>  F:	drivers/clk/mstar/
> --=20
> 2.53.0
>=20

--0x5TjUuI0hEtqhLX
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLfcwAKCRB4tDGHoIJi
0vmPAP49BXEvsBaeE0zSu/IpS67Wa4KjG7IiGxY/TSQKqQFdBgEAmD/Uc3AtT3UM
9oV4KfYx9R0TT2gKWnhg/0KlLfVKQwM=
=0rnA
-----END PGP SIGNATURE-----

--0x5TjUuI0hEtqhLX--

