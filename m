Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775FD606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pWz+Ft9l;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CS1f6KTo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g1CeznbmZqKIiXakwSMsMRRuIBqJGQQ84O6lfNWvyOg=; b=pWz+Ft9lRfCZASdyHNV9gsq5wg
	RdpVeVFKbtelQ0mkN4a9kZYHfbGNnU+Rt3sAD+olyqfGjFycqbC2+XD5Up7DtrSeFzcURGh7o4pK9
	Vc7YWNRw0W389FUZuO2rDxMEHXag6yKjTx1Z/BT7nnmW55P7hFXaZc4RrEOhGDbVhAPXXQT4phYG7
	zv7LAWYGp6moZavl9YqcgCtk6a6ayAVHVBOIC8ClWvlIPznsbqIc2Y7aMZdJ89l/OfInHHiBOonij
	+vLBivJwvXLgHGus07Rge6XY4YgdXi0fRvJrvA2dehii0yHNGjqdXP4+MnUeyo2tHdfvavQN+5KcQ
	bqq6JO9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafCL-00000007D2T-252T;
	Mon, 07 Dec 2026 20:20:33 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafCK-00000007D1k-0vHk
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:20:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AF50A4399B;
	Mon,  7 Dec 2026 20:20:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3F171F0093B;
	Mon,  7 Dec 2026 20:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674831;
	bh=g1CeznbmZqKIiXakwSMsMRRuIBqJGQQ84O6lfNWvyOg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CS1f6KTov0JfB8RIFLoDslFYy4T9PyzLSB8+TcDCKKwmpsp3KZHuZpEByJg1k63S6
	 +9ZrAtfRLNhvEYgH+SPqbugJoUQrs9ci6s2DIZqYg+YEv86CkTM+X/2VZnjJljZwcG
	 gHet5NOzBLp5B9G3uOC0FHze60vXI6ogf6Uv2ixChhx3IaUUUh6NCei3+cb5pxztPv
	 zOILUAwGQ6/hNjX6rbixDRedWaSjJZ+kz8CyhYKkoy7Bs5YjWBuC5H6zBAnbgyN6rY
	 FIlb8cQSD6RIj4CefTTIHKvFF1sYpBw6/AeG2g0cPxUmePg83BTR/to+WdRAeuaEMa
	 M8iWdjyWqDcZg==
Date: Mon, 7 Dec 2026 20:20:25 +0000
From: Conor Dooley <conor@kernel.org>
To: Wadim Mueller <wafgo01@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2 1/2] dt-bindings: net: Add Broadcom BCMBCA
 SYSTEMPORT
Message-ID: <20261207-sagging-clarify-6be52e1684f7@spud>
References: <20261206193516.136771-1-wafgo01@gmail.com>
 <20261206193516.136771-2-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="/dTXwdxCCsw+FgaI"
Content-Disposition: inline
In-Reply-To: <20261206193516.136771-2-wafgo01@gmail.com>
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

--/dTXwdxCCsw+FgaI
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 06, 2026 at 08:35:15PM +0100, Wadim Mueller wrote:
> Add binding for the SYSTEMPORT Ethernet controller in BCM47622 family
> SoCs. It uses the same UniMAC as brcm,systemport but the DMA engine is
> different, so it is not compatible.
>=20
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  .../net/brcm,bcm47622-systemport.yaml         | 81 +++++++++++++++++++
>  1 file changed, 81 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-s=
ystemport.yaml
>=20
> diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systempo=
rt.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.ya=
ml
> new file mode 100644
> index 000000000000..ab489ec1a6ef
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
> @@ -0,0 +1,81 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/net/brcm,bcm47622-systemport.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Broadcom BCMBCA SYSTEMPORT Ethernet controller
> +
> +maintainers:
> +  - Wadim Mueller <wafgo01@gmail.com>
> +
> +description:
> +  SYSTEMPORT Ethernet controller in BCM47622 family SoCs (e.g. BCM6755).
> +  Not compatible with brcm,systemport, the DMA engine is different.
> +
> +allOf:
> +  - $ref: ethernet-controller.yaml#
> +
> +properties:
> +  compatible:
> +    const: brcm,bcm47622-systemport

Not too keen on the familial compatible here, without any soc-specific
ones because it seems like they have different features depending on
device? At least, that's the only logic explanation I can come up with
for why the number of interrupts varies.

> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    minItems: 2
> +    items:
> +      - description: INTRL2_0 interrupt controller output
> +      - description: INTRL2_1 interrupt controller output
> +      - description: INTRL2_2 interrupt controller output
> +      - description: INTRL2_3 interrupt controller output
> +      - description: INTRL2_4 interrupt controller output

These descriptions are odd. Why are the inputs to this device named
after the output port for the controller? Why are they not named after
their functions, like I assume WoL is?


pw-bot: changes-requested

Thanks,
Conor.

> +      - description: Wake-on-LAN (MPD) interrupt
> +
> +  interrupt-names:
> +    minItems: 2
> +    items:
> +      - const: intrl2-0
> +      - const: intrl2-1
> +      - const: intrl2-2
> +      - const: intrl2-3
> +      - const: intrl2-4
> +      - const: wol
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - interrupt-names
> +  - phy-mode
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    ethernet@80400000 {
> +        compatible =3D "brcm,bcm47622-systemport";
> +        reg =3D <0x80400000 0x10000>;
> +        interrupts =3D <GIC_SPI 96 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 98 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 99 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 100 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 101 IRQ_TYPE_LEVEL_HIGH>;
> +        interrupt-names =3D "intrl2-0", "intrl2-1", "intrl2-2", "intrl2-=
3",
> +                          "intrl2-4", "wol";
> +        phy-handle =3D <&phy8>;
> +        phy-mode =3D "internal";
> +    };
> +
> +    mdio {
> +        #address-cells =3D <1>;
> +        #size-cells =3D <0>;
> +
> +        phy8: ethernet-phy@8 {
> +            reg =3D <8>;
> +        };
> +    };
> --=20
> 2.56.1
>=20

--/dTXwdxCCsw+FgaI
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcVCQAKCRB4tDGHoIJi
0jJ7AQD+v5rEtXtR7MLAsMtQBHv9tZcgprKGYq75ZMykIZG0NgEA6VOtC2TsODhE
MQIkYBJUWXrFIfDEte8SJ9/dDqj/Egc=
=uhcI
-----END PGP SIGNATURE-----

--/dTXwdxCCsw+FgaI--

