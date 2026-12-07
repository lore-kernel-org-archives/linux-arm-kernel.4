Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ADE0606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=33ICWnid;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hoiYJ9iO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ht3hMeEIl9WfEeellLEaSx2w+Q9BSkznlv86GUrXeiY=; b=33ICWnidon9PiUXwvakvi1CLmE
	M9PEvqVqKaoJmi4gO4qrFMQBSu2rj7GerklpHxhxv6qxMBaXjN6seP0hfniOHOOQIa75xyR6wOAdj
	zG7da0CpuMh8p1WiMsDonG90x/TlbcaBoQ1nft614efuYHu3xNuKPQF1yhwcvfPxqozj0GPXDTgJY
	8IZeja8+ZAMrUkzjAbzNsHplH12H7e+6pCnJmnZSaJItIAHa3r9gBD36IcxabUHgsLuO7KG1p79Y4
	FtThuIvURwztwB8FbnEI6ZaQg9o89lPxJfq9xIm15Wj6qsTxDRAkp849lRVeQL6cYO9s2SUHy1xW1
	z9L1r41Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeUc-000000075DA-2yCm;
	Mon, 07 Dec 2026 19:35:22 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeUa-000000075Co-1tVQ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 19:35:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EDD4A409FF;
	Mon,  7 Dec 2026 19:35:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E32FB1F0093B;
	Mon,  7 Dec 2026 19:35:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672119;
	bh=Ht3hMeEIl9WfEeellLEaSx2w+Q9BSkznlv86GUrXeiY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hoiYJ9iOZgIyZQ+3Ka2huOXpyUcVMGDVsBsUMHzIj0nIUOrKwI1Lf5EEMvd6vN4J0
	 NkA98tYUW4rcG+Cs1m2D+fbP8gIjlMbfg+Vp/7p9ENDn+rG2cyEte4LWs6ZNfbaJwr
	 YvW/Er6/DcIBonM0qaBdbGzQV2gysXWpesPLjipvBTTDByNWGIbICbIh7Ld10s1hNI
	 9v9t5JKOTfaSEonrZbEVZtlV7E1u+pyLWMBGTGQ+lcfO+ZQvnkMIkZDLbG2LJ4cgrm
	 C3HyxtfB6/Cj0ifdD5pAxqK4x4l/aeLrZe9NqSpWIxHwhguH8f60UogJ5PFSRN19yE
	 h/D5q+zSATr4Q==
Date: Mon, 7 Dec 2026 19:35:14 +0000
From: Conor Dooley <conor@kernel.org>
To: michael.reeves077@gmail.com
Cc: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>, Jassi Brar <jassisinghbrar@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>, asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux-input@vger.kernel.org
Subject: Re: [PATCH v6 3/8] dt-bindings: input: apple: Add DockChannel HID
 transport
Message-ID: <20261207-untrimmed-justice-525cc8fe8bed@spud>
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-3-5981a5a9700d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="qU50jzTWvSr6Pvv2"
Content-Disposition: inline
In-Reply-To: <20261207-b4-apple-mtp-keyboard-v6-3-5981a5a9700d@gmail.com>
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

--qU50jzTWvSr6Pvv2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 12:34:59PM +0000, Michael Reeves via B4 Relay wrote:
> From: Michael Reeves <michael.reeves077@gmail.com>
>=20
> Apple internal keyboards and trackpads behind MTP are exposed through a
> DockChannel HID transport.
>=20
> Describe the transport's mailboxes, DART, and input properties, and
> reference the common HID schema for hid-country-code. An optional
> apple,has-stm property indicates shared device identifiers and serial
> numbers are detectable via the attached trackpad hardware.
>=20
> Reviewed-by: Neal Gompa <neal@gompa.dev>
> Signed-off-by: Michael Reeves <michael.reeves077@gmail.com>
> ---
>  .../input/apple,t8112-dockchannel-hid.yaml         | 90 ++++++++++++++++=
++++++
>  MAINTAINERS                                        |  1 +
>  2 files changed, 91 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/input/apple,t8112-dockchan=
nel-hid.yaml b/Documentation/devicetree/bindings/input/apple,t8112-dockchan=
nel-hid.yaml
> new file mode 100644
> index 000000000000..bc8a8d0b8c4f
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/input/apple,t8112-dockchannel-hid=
=2Eyaml
> @@ -0,0 +1,90 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/input/apple,t8112-dockchannel-hid.yam=
l#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Apple DockChannel HID Transport
> +
> +maintainers:
> +  - Michael Reeves <michael.reeves077@gmail.com>
> +
> +description:
> +  HID transport for keyboard and trackpad devices connected via the
> +  DockChannel FIFO mailbox on Apple Silicon SoCs. The endpoint includes a
> +  small RTKit coprocessor called MTP which must be booted before the HID
> +  transport becomes available.
> +
> +allOf:
> +  - $ref: hid.yaml#
> +
> +properties:
> +  compatible:
> +    oneOf:
> +      - const: apple,t8112-dockchannel-hid
> +      - items:
> +          - enum:
> +              - apple,t6020-dockchannel-hid
> +              - apple,t6030-dockchannel-hid
> +              - apple,t6031-dockchannel-hid
> +              - apple,t8122-dockchannel-hid
> +          - const: apple,t8112-dockchannel-hid
> +
> +  reg:
> +    items:
> +      - description: Coprocessor ASC registers
> +      - description: Coprocessor SRAM/mailbox registers
> +
> +  reg-names:
> +    items:
> +      - const: asc
> +      - const: sram
> +
> +  mboxes:
> +    items:
> +      - description: ASC mailbox used for RTKit control
> +      - description: DockChannel FIFO mailbox used for HID packets
> +
> +  mbox-names:
> +    items:
> +      - const: asc
> +      - const: dockchannel
> +
> +  iommus:
> +    maxItems: 1
> +
> +  apple,has-stm:
> +    type: boolean
> +    description:
> +      Specifies that the attached trackpad hardware provides STM device =
and
> +      serial number query endpoints via MTP that must be ready before
> +      registering HID devices. STM presence depends on the trackpad hard=
ware
> +      rather than the SoC or MTP coprocessor itself.

I'm curious here, where is the actual variance seen here?
e.g. what causes a, for example, t8122-dockchannel-hid to see both trackpads
with STM and without? Different SKUs of the laptop?

Cheers,
Conor.

> +
> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - mboxes
> +  - mbox-names
> +  - iommus
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    soc {
> +        #address-cells =3D <2>;
> +        #size-cells =3D <2>;
> +
> +        hid@24e400000 {
> +            compatible =3D "apple,t8112-dockchannel-hid";
> +            reg =3D <0x2 0x4e400000 0x0 0x4000>,
> +                  <0x2 0x4ec00000 0x0 0x100000>;
> +            reg-names =3D "asc", "sram";
> +            mboxes =3D <&mtp_mbox>, <&mtp_dockchannel>;
> +            mbox-names =3D "asc", "dockchannel";
> +            iommus =3D <&mtp_dart 1>;
> +            apple,has-stm;
> +        };
> +    };
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 0460fa60b458..cc44fbe5be9e 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -2713,6 +2713,7 @@ F:	Documentation/devicetree/bindings/gpio/apple,smc=
-gpio.yaml
>  F:	Documentation/devicetree/bindings/gpu/apple,agx.yaml
>  F:	Documentation/devicetree/bindings/hwmon/apple,smc-hwmon.yaml
>  F:	Documentation/devicetree/bindings/i2c/apple,i2c.yaml
> +F:	Documentation/devicetree/bindings/input/apple,t8112-dockchannel-hid.y=
aml
>  F:	Documentation/devicetree/bindings/input/touchscreen/apple,z2-multitou=
ch.yaml
>  F:	Documentation/devicetree/bindings/interrupt-controller/apple,*
>  F:	Documentation/devicetree/bindings/iommu/apple,dart.yaml
>=20
> --=20
> 2.56.0
>=20
>=20

--qU50jzTWvSr6Pvv2
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcKcgAKCRB4tDGHoIJi
0srKAQDHkTeYkiwsIGCsTNNhkGj7880075/74YmyZPZOM3Al6QD/eQJob/Je9UQW
OntiboMjZsZ+bi9tukj0hlCz581/uAg=
=BpHR
-----END PGP SIGNATURE-----

--qU50jzTWvSr6Pvv2--

