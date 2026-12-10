Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34085606A330
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MJG7SQe2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maqrMVaF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MVv05lSBU+ikcZWNSvGlsxPJKM2wrxelX9tgmcJYACQ=; b=MJG7SQe203tIFU6KMn/87s6x8b
	g3KcQ0JZ2LISXRynTw2lBlI99wBH/1LnM0sG9bvbAXduGqQMNcBKlJElUuSxCWJv8ROm6CKxa3bho
	3dwevXWv2iFuqgYyJKIRiHj1W+uKkhtM/GNA07oyh/It2KrNKRNyQl2f7NS3ExEnzf1wdC6rmDHo+
	88P5tvujXtKElAli4fDBQQ8h2z2U2M/1jKsyCfQdS6JgCV1ZF4Mee3wfMN31i5NaN0TGGtmKmOK0z
	Vvi/LURtcJ9AmuiFG//24eTSw2Hki/Wblm1Fm+MryqZuMlFLp+IWkJUTfVrvYyURhhnHJ6BSPeQVl
	BY82gB9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjHu-0000000GLd8-0RzL;
	Thu, 10 Dec 2026 18:54:42 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjHt-0000000GLcv-2Z0c
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:54:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 13AA3600FD;
	Thu, 10 Dec 2026 18:54:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D3431F0092B;
	Thu, 10 Dec 2026 18:54:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928880;
	bh=MVv05lSBU+ikcZWNSvGlsxPJKM2wrxelX9tgmcJYACQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=maqrMVaF3XO9wZfz0UEz/G1jLWRMgiEG7Pqe3vX7tO/8FOoBef2vCTazaB8YWgJBh
	 EjzqjAadozO2Ivc5+5l2G34zyP6yXaY69RQiNvDCtYYUF+kqsuNThn6N4WIAz3zLPb
	 6nUUYsJjhVU761m8oEGY8r7MZyYSDYehpEBmZY8a8eS7yzDaQDRePRLYrwUpJmLOrr
	 AXI1jjTVAx3ysOjy0z10RzN1T79F677gk+J/hbbRRKIKrJysn/aJABTlLjGGRrtiCq
	 EtiVLzjA8fgzt+Ipeua5wA+mBUWf6F4VjkBuRWoPgs/vSW9tbKjkMQu2sv2JdKhykl
	 F13Ih+e7lx8qA==
Date: Thu, 10 Dec 2026 18:54:36 +0000
From: Conor Dooley <conor@kernel.org>
To: Emfox Zhou <emfox@debian.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: clock: add the MStar M7642 eMMC PLL
Message-ID: <20261210-aviation-catcall-6e911dcccdd3@spud>
References: <20261210082710.7-1-emfox@debian.org>
 <20261210082710.7-2-emfox@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Yr3tf83WmYOnmqGd"
Content-Disposition: inline
In-Reply-To: <20261210082710.7-2-emfox@debian.org>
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

--Yr3tf83WmYOnmqGd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 04:27:09PM +0800, Emfox Zhou wrote:
> The eMMC PLL on the MStar M7642 (MediaTek MT9652) has no continuous
> frequency control: it is programmed from a table of sixteen enumerated
> settings, each an integer part, a 16-bit fractional part and a post
> divider.
>=20
> The gate is not part of the PLL block but lives in CLKGEN0, hence the two
> register ranges.
>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
>  .../bindings/clock/mstar,m7642-emmc-pll.yaml  | 71 +++++++++++++++++++
>  MAINTAINERS                                   |  1 +
>  2 files changed, 72 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/clock/mstar,m7642-e=
mmc-pll.yaml
>=20
> diff --git a/Documentation/devicetree/bindings/clock/mstar,m7642-emmc-pll=
=2Eyaml b/Documentation/devicetree/bindings/clock/mstar,m7642-emmc-pll.yaml
> new file mode 100644
> index 000000000000..03da95b40ba7
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/mstar,m7642-emmc-pll.yaml
> @@ -0,0 +1,71 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/clock/mstar,m7642-emmc-pll.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: MStar M7642 eMMC PLL
> +
> +maintainers:
> +  - Emfox Zhou <emfox@debian.org>
> +
> +description: |
> +  The eMMC PLL on the MStar M7642 (sold by MediaTek as the MT9652).
> +
> +  The block has no continuous frequency control: it is programmed from a
> +  table of enumerated settings, each an integer part, a 16-bit fractional
> +  part and a post divider.  Only the rates present in that table are
> +  accepted by the driver.
> +
> +properties:
> +  compatible:
> +    const: mstar,m7642-emmc-pll
> +
> +  reg:
> +    items:
> +      - description: eMMC PLL programming registers
> +      - description: clock gate for the eMMC PLL in CLKGEN0
> +
> +  reg-names:
> +    items:
> +      - const: pll
> +      - const: gate
> +
> +  clocks:
> +    items:
> +      - description: reference oscillator the PLL multiplies
> +
> +  clock-names:
> +    items:
> +      - const: ref
> +
> +  "#clock-cells":
> +    const: 0
> +
> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - clocks
> +  - clock-names
> +  - "#clock-cells"
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    xtal: oscillator {
> +        compatible =3D "fixed-clock";
> +        #clock-cells =3D <0>;
> +        clock-frequency =3D <12000000>;
> +    };

Please drop the provider node, the tooling will falsify one for you.

> +
> +    emmc-pll@1f247e00 {
> +        compatible =3D "mstar,m7642-emmc-pll";
> +        reg =3D <0x1f247e00 0x100>, <0x1f201790 0x4>;

This looks wrong, probably the "gate" register region should actually be
a reference to some other syscon.

Additionally, perhaps the whole model here is wrong and instead of
having one clock, you actually have two: the pll itself and the gate.

Given the name of the region the gate is in, I find that to be probable.

pw-bot: changes-requested

Thanks,
Conor.

> +        reg-names =3D "pll", "gate";
> +        clocks =3D <&xtal>;
> +        clock-names =3D "ref";
> +        #clock-cells =3D <0>;
> +    };
> +...
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 2f49dfb82fa2..4cc274b02d8b 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -3328,6 +3328,7 @@ S:	Maintained
>  W:	http://linux-chenxing.org/
>  T:	git https://github.com/linux-chenxing/linux.git
>  F:	Documentation/devicetree/bindings/arm/mstar/*
> +F:	Documentation/devicetree/bindings/clock/mstar,m7642-emmc-pll.yaml
>  F:	Documentation/devicetree/bindings/clock/mstar,msc313-mpll.yaml
>  F:	Documentation/devicetree/bindings/gpio/mstar,msc313-gpio.yaml
>  F:	arch/arm/boot/dts/sigmastar/
>=20
> base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c

--Yr3tf83WmYOnmqGd
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxr1bAAKCRB4tDGHoIJi
0kC8AQDwp8ijFWsBwCGzfsKqcsnhnPRxIc4v64b5/B1FBz8RSgEAlgIa15WeD+WR
DMCPXLxKV7aog6vchjA4d+VUVRsVRwc=
=Zwbb
-----END PGP SIGNATURE-----

--Yr3tf83WmYOnmqGd--

