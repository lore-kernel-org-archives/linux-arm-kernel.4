Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A02A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HTC4wSEO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyQtfCBh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rWd2TCy6ntu3p5337JmuzDLkwr2HYmNAPDaJeS0DgAE=; b=HTC4wSEOW11zirS7zuaZ4x1GYS
	xhHtyb+xU+xq9LKy/IVNX2cPW6NkGOg63vHIi2n8AkbCshs2f4sTCiC+2VcAvubIkJu4CzJJRaut1
	Buj5LQlKiIf0boHux9U6X7E6WgQv1GLWSJxOpty4Ftj6VTTeWlFDGJdTQa9dTR/M3EH92zM+P7GXC
	6E8JMcgSpIQtVUHCrRkvmFbEPBO9pVuENqmphJaGRl4dFtWIEAW5RhjXTgpLryPxuZUN28YTtxJBo
	4XCNR0NFh4YmPJkMAaROtkOKP/ebQt8zujiNT09BI3Rh4AtjmqkqZ9UOfmhGWFNvY7sUMUQj7oYWY
	lEFEyfBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeRk-000000074pp-1PuP;
	Mon, 07 Dec 2026 19:32:24 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeRi-000000074pE-1hmn
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 19:32:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 16723406E5;
	Mon,  7 Dec 2026 19:32:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC4A31F00936;
	Mon,  7 Dec 2026 19:32:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671942;
	bh=rWd2TCy6ntu3p5337JmuzDLkwr2HYmNAPDaJeS0DgAE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YyQtfCBhxnRigOeTMONqyeh5Ace4isU3ArxvinqvON2ZeJOTDWQzJd7eOWIADKz4O
	 qaGp3qMcUZShhvXYh4A46fv3YIzYBS/1xTyLZkycVZvWViWzOFGsZwdDwaxOzZBCz0
	 4yz/rWRhHvlHOQ1BiM/6Nen8yeoUsBhtu2zDmBrWmjV9GvG0GoED/bGMTp5tdjnWUl
	 NTHiGRZ2CHT0ViV+TqGjQ1Jdgr61P3TysJGBBS+oXnLVTMg1BkcLIiCXCigUkllL6Z
	 3496DaYjJJaji0tFQlMuJcKKiXdgS9uhqgO/8u5JAh1IHxn64lYp6CBl9Ec6IwTSoG
	 j7K+DsMbNDHgQ==
Date: Mon, 7 Dec 2026 19:32:16 +0000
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
Subject: Re: [PATCH v6 2/8] dt-bindings: input: Add common HID properties
 schema
Message-ID: <20261207-haven-arrive-8f07b1223590@spud>
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-2-5981a5a9700d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="nV6lKuOBJ07I/ddZ"
Content-Disposition: inline
In-Reply-To: <20261207-b4-apple-mtp-keyboard-v6-2-5981a5a9700d@gmail.com>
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

--nV6lKuOBJ07I/ddZ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 12:34:58PM +0000, Michael Reeves via B4 Relay wrote:
> From: Michael Reeves <michael.reeves077@gmail.com>
>=20
> Add a shared schema for generic HID device properties, defining
> hid-country-code to represent the USB HID bCountryCode value for
> localized keyboard layouts.
>=20
> Signed-off-by: Michael Reeves <michael.reeves077@gmail.com>
> ---
>  Documentation/devicetree/bindings/input/hid.yaml | 21 ++++++++++++++++++=
+++
>  1 file changed, 21 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/input/hid.yaml b/Documenta=
tion/devicetree/bindings/input/hid.yaml
> new file mode 100644
> index 000000000000..38a59e99e3cc
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/input/hid.yaml
> @@ -0,0 +1,21 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/input/hid.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: HID Devices Common Properties
> +
> +maintainers:
> +  - Michael Reeves <michael.reeves077@gmail.com>
> +
> +properties:
> +  hid-country-code:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    default: 0
> +    maximum: 255
> +    description:
> +      USB HID country code (bCountryCode) for the keyboard layout varian=
t.
> +      The default value of 0 indicates a non-localized layout.

What does "non-localised" mean? That whatever the device reports is
accurate, and the populating this means the device does not report
accurately?

I dunno enough about USB HID to know why this is needed, but it is odd
to me that something like this has only become required now.

> +
> +additionalProperties: true
>=20
> --=20
> 2.56.0
>=20
>=20

--nV6lKuOBJ07I/ddZ
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcJwAAKCRB4tDGHoIJi
0tE6AP0UvOG1SmUtfCio01UnRDutNrHAG0Glaj0ykqPJPZExBQD+LswCFup/ZpwB
2omM8FemnnZWLvI8ovD4jIKDrS9W0Q4=
=d+Ar
-----END PGP SIGNATURE-----

--nV6lKuOBJ07I/ddZ--

