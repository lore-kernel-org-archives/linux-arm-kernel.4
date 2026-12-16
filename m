Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62DA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GaW4DBA+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X83wUEPW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xDiqyJlJ0g36XG2k0TDrJLuURQ8U00ZKaRqd2X9QswY=; b=GaW4DBA+p3agGyMHR3p/1isi4J
	Xl7vHxD3UpkQ2HX/X3zp7sUvniEGdz5dTUqJB4Bq/J8b7qnDeaTK9BEm2gKViBPctVZHXVCNUP3sg
	vhG9JUeCLZS4c9yFeuuVeQ81J4+8ljOh5Subrys6mVH11O5srJAS8Z0RNEAYH96INy6Xq36cREQpt
	kWtLWUFB3/xLuXnLqscyZyZ17WJO/BF98RfFcCDD9E2J19D3dIz4ENUOtB1/nC0UoOkDRYh+owxQk
	elMSiB/c6s7sd8yM6KEp4JXhUGuwhsimnvlvbHtM2fJkPNTbXrcqKO59vrAWYVNzq8gq2CgollSwC
	l5s3UbQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtz3-0000000En6N-31DD;
	Wed, 16 Dec 2026 18:44:13 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtz1-0000000En5n-3Obo;
	Wed, 16 Dec 2026 18:44:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EA98A60F05;
	Wed, 16 Dec 2026 18:44:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C640A1F00936;
	Wed, 16 Dec 2026 18:44:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797446650;
	bh=xDiqyJlJ0g36XG2k0TDrJLuURQ8U00ZKaRqd2X9QswY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=X83wUEPWUFw1QoG6kIRtoWo9FaXAkB+rm/hA2RBhkSFlgXyeztPDSipkZTBEqXt6N
	 +cYTNhO2jXWydiuPn9CAhR5IR/vYCZmX8wMqZrrGwBOzluNarbhcDEpWchEYiY0xhE
	 TqnMCfiQv5dPU57Q3i3RPFFA4kmtKY7J6vFvI5S1PkC03yDo9iuF0LH5SPoRJIcNV6
	 axWeQeDgRhhWJ5/l9o8j458ClHZrUK6w1K30KfrmF4W+xVFWo2CIE40XIUwgvz4sY5
	 ZOHidm4N46ajkd4d8KkoRoEWQS4Q1CLkJcaOXSHHQwQswNyPHPg7WBdFOKl+WA5mgn
	 Uf7ln1kLJ0Tow==
Date: Wed, 16 Dec 2026 18:44:05 +0000
From: Conor Dooley <conor@kernel.org>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: vendor-prefixes: Add YourLand
Message-ID: <20261216-scotch-richness-b5003fe6564e@spud>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
 <20261216135757.2179563-2-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="HXdlDyRLI9sOBM2H"
Content-Disposition: inline
In-Reply-To: <20261216135757.2179563-2-weihong.guan@gmail.com>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--HXdlDyRLI9sOBM2H
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 01:57:54PM +0000, Weihong Guan wrote:
> GEDU Tech (https://www.nanocode.cn) of Shanghai makes the YourLand
> CodeBook, a laptop built around the Rockchip RK3588. YourLand is its
> brand.

Compatibles should be for the company, not the brand.
Company appears to be called "Gedu Information Technology (Shanghai)"
not GEDU Tech.
We typically use the website url for compatibles in these kinds of
situations, so this would become "nanoland,.*"

pw-bot: changes-requested

Thanks,
Conor.

>=20
> Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Doc=
umentation/devicetree/bindings/vendor-prefixes.yaml
> index 20a3b24319..aacef48553 100644
> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> @@ -1981,6 +1981,8 @@ patternProperties:
>      description: YSH & ATIL
>    "^yones-toptech,.*":
>      description: Yones Toptech Co., Ltd.
> +  "^yourland,.*":
> +    description: GEDU Tech (YourLand)
>    "^youyeetoo,.*":
>      description: Hong Kong Cybodev Tech Limited (youyeetoo)
>    "^ys,.*":
> --=20
> 2.47.3
>=20

--HXdlDyRLI9sOBM2H
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLb9QAKCRB4tDGHoIJi
0pW7AQCmxri8c46OPIRRd7/zvR+UoJalwCLbPntFci3QW1mmlwEA/T0sFXPPpaGE
F1a4onQCLUJlu6paWHhQDeW8eBAukQE=
=mWJi
-----END PGP SIGNATURE-----

--HXdlDyRLI9sOBM2H--

