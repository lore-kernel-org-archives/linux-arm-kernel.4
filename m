Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513C8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 19:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MyT9NjPa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyJ+aRFW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lWOGKpZhBK4ovH/c0Qu63edRGTGjSblF2m7B3Q6t6/c=; b=MyT9NjPa/z15duP3RnvbBbJ3ZP
	Nh6fT0FSV+u6z0d/MVMnbmJczNposGwl/+eYX4ft1OuUei+VpM1q8WP/3XTbu01zdZiNW+YzoMheq
	7WZNcPROSmn3c4UBo/RaXS8zKgndUshC8N1XpjxBDjX5vD1JP/cyjO0x3PQMJeJJrXoFF7PK1eJ14
	jSRisf/amL877ThFkL9dv6rTog4FZnCirg3rDDreg4W17oEWSoTtiP71E4ZeNiQzwdSAbFh5679ng
	aPamp/m1q84ltBw0QCVNAVnQrdO9dCq3Q5iZTdUwwX+dld/iI1hH+LP4J+jn3CkAcLHTcPes3oii5
	OjXjJ9dQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXwD-0000000BQpy-3dIY;
	Tue, 15 Dec 2026 19:11:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXwD-0000000BQps-0NOO
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 19:11:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 87ACC4243A;
	Tue, 15 Dec 2026 19:11:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A38D11F01565;
	Tue, 15 Dec 2026 19:11:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361908;
	bh=lWOGKpZhBK4ovH/c0Qu63edRGTGjSblF2m7B3Q6t6/c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HyJ+aRFWTJGrofhlLt4EEG4QIZRak++Pa7Ko7lkQ4p9CikXI3x7jIP/fAKr7zop9I
	 dYydI9ZB908iw4iTthsL4sfpTyaIlWT3LGktDEm1+7VxwcSS6r4NnunHdeeO7k1I83
	 AX8bXkD0jbzltlDTur2lFY8BRyiLg/fBfjc6Ru2uiiCRAl+0vZS1OaxGsxML0Zg6WW
	 rgum0XBnM3QjzcOAeqTkWzFAh/5pd+IgbGj9/KiIxUqXMe04vaMLOH6vRIL56xRBh9
	 DoteD+cwE4hJD4bzqc0+GPpdHoNwkq3feRg0Q+uptTRfA7L3e9XFllFHp91SQ6hoXv
	 zjojQVKJM1dzA==
Date: Tue, 15 Dec 2026 19:11:42 +0000
From: Conor Dooley <conor@kernel.org>
To: =?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Juan Yescas <jyescas@google.com>, kernel-team@android.com,
	linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Vincent Guittot <vincent.guittot@linaro.org>
Subject: Re: [PATCH 02/11] dt-bindings: iio: adc: add samsung,s2mpg10-meter
Message-ID: <20261215-bring-brisket-683fb5f88e6b@spud>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
 <20261215-s2mpg1x-odpm-v1-2-4e28d6b77caf@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ncuHxibeFSmQKz2J"
Content-Disposition: inline
In-Reply-To: <20261215-s2mpg1x-odpm-v1-2-4e28d6b77caf@linaro.org>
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--ncuHxibeFSmQKz2J
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 03:44:12PM +0000, Andr=E9 Draszik wrote:
> The Samsung S2MPG10 and S2MPG11 PMICs contain a power meter that
> measures current and power using a multiplexed 12-bit ADC. Its inputs
> are the outputs of the PMIC's buck converters and LDOs, and three
> external rails per PMIC, each sensed across a shunt resistor. The power
> meter also measures the voltage on the VSEN_P pin of each external rail
> and the battery voltage. Up to eight inputs can be measured at a time.
>=20
> Add a binding and specifier header for the power meter covering optional
> channel labels, shunt resistors on external sense inputs, and consumer
> references. All outputs of the PMIC's regulators can be measured
> without further description. A channel node gives an internal rail a
> label, or describes an external rail's label and the value of its
> shunt resistor. Consumers refer to a measurement of an input using two
> cells.
>=20

Please note in your commit message why a fallback compatible is not
suitable, or use one.

> Signed-off-by: Andr=E9 Draszik <andre.draszik@linaro.org>
> ---
>  .../bindings/iio/adc/samsung,s2mpg10-meter.yaml    | 123 +++++++++++++++=
++++++
>  MAINTAINERS                                        |   2 +
>  .../dt-bindings/iio/adc/samsung,s2mpg10-meter.h    |  74 +++++++++++++
>  3 files changed, 199 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-me=
ter.yaml b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.=
yaml
> new file mode 100644
> index 000000000000..9533915acd57
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.yaml
> @@ -0,0 +1,123 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/iio/adc/samsung,s2mpg10-meter.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Samsung S2MPG10 and S2MPG11 PMIC Power Meter
> +
> +maintainers:
> +  - Andr=E9 Draszik <andre.draszik@linaro.org>
> +
> +description:
> +  This is part of the device tree bindings for the S2MPG10 and S2MPG11 P=
ower
> +  Management ICs (PMIC).
> +
> +  The power meter measures current and power using a multiplexed 12-bit =
ADC.
> +  Its inputs are the outputs of the PMIC's buck converters and LDOs, and=
 three
> +  external rails per PMIC. An external rail is sensed across a shunt res=
istor
> +  connected between a pair of VSEN_P and VSEN_N pins. The power meter al=
so
> +  measures the voltage at each VSEN_P pin and the battery voltage. Up to=
 eight
> +  inputs can be measured at a time.
> +
> +  The outputs of the PMIC's buck converters and LDOs can always be measu=
red.
> +  A channel node for one of them is only needed to give it a label. An
> +  external rail can only be measured if it has a channel node.
> +
> +  See also Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.ya=
ml and
> +  Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml for
> +  additional information and examples.
> +
> +properties:
> +  compatible:
> +    enum:
> +      - samsung,s2mpg10-meter
> +      - samsung,s2mpg11-meter
> +
> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 0
> +
> +  "#io-channel-cells":
> +    const: 2
> +    description: |
> +      The first cell is the measurement (defined in
> +      dt-bindings/iio/adc/samsung,s2mpg10-meter.h):
> +        - 0: power
> +        - 1: current
> +        - 2: energy
> +        - 3: voltage
> +      The second cell is the meter input (S2MPG10_METER_* in the same he=
ader),
> +      matching the reg property of the channel nodes. For voltage,
> +      S2MPG10_METER_VBAT (0) selects VBAT and S2MPG10_METER_EXT1 ..
> +      S2MPG10_METER_EXT3 (1 .. 3) select the VSEN_P voltage of that exte=
rnal
> +      rail.
> +
> +patternProperties:
> +  "^channel@[1-3]$":
> +    type: object
> +    $ref: adc.yaml
> +    description: An external rail.
> +
> +    properties:
> +      reg:
> +        description: |
> +          The external meter input (S2MPG10_METER_EXT1 .. S2MPG10_METER_=
EXT3):
> +            1 .. 3 - VSEN_P1 / VSEN_N1 .. VSEN_P3 / VSEN_N3 (S2MPG10)
> +                     VSEN_P4 / VSEN_N4 .. VSEN_P6 / VSEN_N6 (S2MPG11)
> +        minimum: 1
> +        maximum: 3
> +
> +      shunt-resistor-micro-ohms:
> +        description:
> +          Value of the shunt resistor connected between the VSEN_P and V=
SEN_N
> +          pins of this input.
> +
> +    required:
> +      - reg
> +      - label
> +      - shunt-resistor-micro-ohms
> +
> +    unevaluatedProperties: false
> +
> +  "^channel@([4-9a-f]|1[0-9a-f]|2[0-9a-f])$":
> +    type: object
> +    $ref: adc.yaml
> +    description: An output of one of the PMIC's buck converters or LDOs.
> +
> +    properties:
> +      reg:
> +        description: |
> +          The regulator meter input (S2MPG10_METER_BUCK* / S2MPG10_METER=
_LDO*):
> +            4 .. 13  - buck1m .. buck10m (S2MPG10), buck1s .. buck10s (S=
2MPG11)
> +            14 .. 16 - buckd, bucka, buckboost (S2MPG11 only)
> +            17 .. 31 - ldo1m .. ldo15m (S2MPG10), ldo1s .. ldo15s (S2MPG=
11)
> +            32 .. 47 - ldo16m .. ldo31m (S2MPG10 only)
> +        minimum: 4
> +        maximum: 47

I think this should be presented in hex, to match the node address.
Otherwise this is going to be a massive source of confusion I think.

pw-bot: changes-requested

Thanks,
Conor.

> +
> +    required:
> +      - reg
> +      - label
> +
> +    unevaluatedProperties: false
> +
> +required:
> +  - compatible
> +
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: samsung,s2mpg10-meter
> +    then:
> +      patternProperties:
> +        "^channel@(e|f|10)$": false
> +    else:
> +      patternProperties:
> +        "^channel@2[0-9a-f]$": false
> +
> +additionalProperties: false
> diff --git a/MAINTAINERS b/MAINTAINERS
> index a6474e59d1e5..d0c08afffe97 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -25447,6 +25447,7 @@ L:	linux-samsung-soc@vger.kernel.org
>  S:	Maintained
>  B:	mailto:linux-samsung-soc@vger.kernel.org
>  F:	Documentation/devicetree/bindings/clock/samsung,s2mps11.yaml
> +F:	Documentation/devicetree/bindings/iio/adc/samsung,s2mpg*.yaml
>  F:	Documentation/devicetree/bindings/mfd/samsung,s2*.yaml
>  F:	Documentation/devicetree/bindings/mfd/samsung,s5m*.yaml
>  F:	Documentation/devicetree/bindings/regulator/samsung,s2m*.yaml
> @@ -25456,6 +25457,7 @@ F:	drivers/mfd/sec*.[ch]
>  F:	drivers/regulator/s2*.c
>  F:	drivers/regulator/s5m*.c
>  F:	drivers/rtc/rtc-s5m.c
> +F:	include/dt-bindings/iio/adc/samsung,s2mpg*.h
>  F:	include/dt-bindings/regulator/samsung,s2m*.h
>  F:	include/linux/mfd/samsung/
> =20
> diff --git a/include/dt-bindings/iio/adc/samsung,s2mpg10-meter.h b/includ=
e/dt-bindings/iio/adc/samsung,s2mpg10-meter.h
> new file mode 100644
> index 000000000000..7d5e4b0a65c7
> --- /dev/null
> +++ b/include/dt-bindings/iio/adc/samsung,s2mpg10-meter.h
> @@ -0,0 +1,74 @@
> +/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
> +/*
> + * Copyright 2026 Linaro Ltd.
> + * Author: Andr=E9 Draszik <andre.draszik@linaro.org>
> + *
> + * Device Tree binding constants for the Samsung S2MPG10 and S2MPG11 PMIC
> + * power meters
> + */
> +
> +#ifndef _DT_BINDINGS_IIO_ADC_SAMSUNG_S2MPG10_METER_H
> +#define _DT_BINDINGS_IIO_ADC_SAMSUNG_S2MPG10_METER_H
> +
> +/* Measurement: first cell of the io-channels specifier */
> +#define S2MPG10_METER_POWER		0
> +#define S2MPG10_METER_CURRENT		1
> +#define S2MPG10_METER_ENERGY		2
> +#define S2MPG10_METER_VOLTAGE		3
> +
> +/* Meter input: channel reg and second cell of the io-channels specifier=
 */
> +#define S2MPG10_METER_VBAT		0
> +
> +#define S2MPG10_METER_EXT1		1
> +#define S2MPG10_METER_EXT2		2
> +#define S2MPG10_METER_EXT3		3
> +
> +#define S2MPG10_METER_BUCK1		4
> +#define S2MPG10_METER_BUCK2		5
> +#define S2MPG10_METER_BUCK3		6
> +#define S2MPG10_METER_BUCK4		7
> +#define S2MPG10_METER_BUCK5		8
> +#define S2MPG10_METER_BUCK6		9
> +#define S2MPG10_METER_BUCK7		10
> +#define S2MPG10_METER_BUCK8		11
> +#define S2MPG10_METER_BUCK9		12
> +#define S2MPG10_METER_BUCK10		13
> +/* S2MPG11 only */
> +#define S2MPG10_METER_BUCKD		14
> +#define S2MPG10_METER_BUCKA		15
> +#define S2MPG10_METER_BUCKBOOST		16
> +
> +#define S2MPG10_METER_LDO1		17
> +#define S2MPG10_METER_LDO2		18
> +#define S2MPG10_METER_LDO3		19
> +#define S2MPG10_METER_LDO4		20
> +#define S2MPG10_METER_LDO5		21
> +#define S2MPG10_METER_LDO6		22
> +#define S2MPG10_METER_LDO7		23
> +#define S2MPG10_METER_LDO8		24
> +#define S2MPG10_METER_LDO9		25
> +#define S2MPG10_METER_LDO10		26
> +#define S2MPG10_METER_LDO11		27
> +#define S2MPG10_METER_LDO12		28
> +#define S2MPG10_METER_LDO13		29
> +#define S2MPG10_METER_LDO14		30
> +#define S2MPG10_METER_LDO15		31
> +/* S2MPG10 only */
> +#define S2MPG10_METER_LDO16		32
> +#define S2MPG10_METER_LDO17		33
> +#define S2MPG10_METER_LDO18		34
> +#define S2MPG10_METER_LDO19		35
> +#define S2MPG10_METER_LDO20		36
> +#define S2MPG10_METER_LDO21		37
> +#define S2MPG10_METER_LDO22		38
> +#define S2MPG10_METER_LDO23		39
> +#define S2MPG10_METER_LDO24		40
> +#define S2MPG10_METER_LDO25		41
> +#define S2MPG10_METER_LDO26		42
> +#define S2MPG10_METER_LDO27		43
> +#define S2MPG10_METER_LDO28		44
> +#define S2MPG10_METER_LDO29		45
> +#define S2MPG10_METER_LDO30		46
> +#define S2MPG10_METER_LDO31		47
> +
> +#endif
>=20
> --=20
> 2.56.1.987.g2ec0ab4260-goog
>=20
>=20

--ncuHxibeFSmQKz2J
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayGQ7gAKCRB4tDGHoIJi
0mtvAP9G+pId1vN9HMb4RI+b45sYX1XZcRN5duDHgMLsM67ScwD+IWSdF+t4Jo2O
w+4SCBAEditLJpNTSsO2yZOm8WZmQAM=
=b3FW
-----END PGP SIGNATURE-----

--ncuHxibeFSmQKz2J--

