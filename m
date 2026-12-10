Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 441DA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 20:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QwiDzGz0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=h42HIWcHeiujPudvH/5MAPz8kVeCu66NgTY3XdzANnM=; b=QwiDzGz0KlbAl8G+NKww8mauME
	28ywgjZRmm9+sV+21kLFeft6dmhfhUHgHP+e9L6Xpp6AkfdF6XqD1jazOFpr6yuMvEyxDDP6Bpdfv
	0LdjMkTihy8nFGtBbVa+3qVBiHlMuhlrmar1LnrtxGGS8sguKE4X5vqgBZfj8RDWZLDUDy9FRVc0T
	G0T5vbDKf6vpAbDHEX9wDBCeXng1EVSQ7d2y5FTQp5Igw4/l2uGBD8vBAUSfAZ/IC5iLYp8ZLqLoG
	TUSPd7PN0vXTnQEBy34CxeWF+UTnJsM+4SOy2vN8raXgRuy+AnvbH0fqQHQB6GOY/4f9zfkAJT4b+
	BJAnGqEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkwZ-0000000GYxy-2dbZ;
	Thu, 10 Dec 2026 20:40:47 +0000
Received: from leonov.paulk.fr ([185.233.101.22])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkwP-0000000GYwL-1XRY
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 20:40:45 +0000
Received: from laika.paulk.fr (12.234.24.109.rev.sfr.net [109.24.234.12])
	by leonov.paulk.fr (Postfix) with ESMTPS id AD69E3700F71
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 20:40:34 +0000 (UTC)
Received: by laika.paulk.fr (Postfix, from userid 65534)
	id 640E3B8AE1E; Thu, 10 Dec 2026 20:40:33 +0000 (UTC)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
Received: from shepard (unknown [192.168.1.1])
	by laika.paulk.fr (Postfix) with ESMTPSA id 21E31B8AE1C;
	Thu, 10 Dec 2026 20:40:31 +0000 (UTC)
Date: Thu, 10 Dec 2026 21:40:30 +0100
From: Paul Kocialkowski <paulk@sys-base.io>
To: Zunyi Hu <roberhu001@163.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3 board
Message-ID: <axsOPtzQ59Vz2MQc@shepard>
References: <20261205154002.13537-1-roberhu001@163.com>
 <20261205154002.13537-2-roberhu001@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="c3ZFg9Lg2l2a7xv7"
Content-Disposition: inline
In-Reply-To: <20261205154002.13537-2-roberhu001@163.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_124039_685617_7B204386 
X-CRM114-Status: GOOD (  19.63  )
X-Spam-Score: -1.9 (-)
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

--c3ZFg9Lg2l2a7xv7
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

On Sat 05 Dec 26, 23:40, Zunyi Hu wrote:
> Add the ailian vendor prefix and document the MR-DHV3 V1.0 board
> compatible string.

You should split the vendor-prefixes addition into a separate commit.
Do you know more information about the company, like its full name?
Usually something like "Shenzhen AiLian Technology Co., Ltd.".

Do you know if this is really the designer of the board or just one of
the distributors of the board?

See more comments below.

> The MR-DHV3 V1.0 is a commercial Allwinner V3s OEM/B2B board used in
> China. PCB silkscreen reads "MR-DHV3_V1.0".
>=20
> Signed-off-by: Zunyi Hu <roberhu001@163.com>
> ---
>  Documentation/devicetree/bindings/arm/sunxi.yaml       | 5 +++++
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  2 files changed, 7 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documenta=
tion/devicetree/bindings/arm/sunxi.yaml
> index 28437c47ac01..f91c7f6159f0 100644
> --- a/Documentation/devicetree/bindings/arm/sunxi.yaml
> +++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
> @@ -579,6 +579,11 @@ properties:
>            - const: allwinner,mk808c
>            - const: allwinner,sun7i-a20
> =20
> +      - description: MR-DHV3 V1.0

You should include the vendor there too and drop the pcb revision,
like "AiLian MR-DHV3".

> +        items:
> +          - const: ailian,mr-dhv3
> +          - const: allwinner,sun8i-v3s
> +
>        - description: MSI Primo81 Tablet
>          items:
>            - const: msi,primo81
> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Doc=
umentation/devicetree/bindings/vendor-prefixes.yaml
> index 5471a06f93f1..80315fd860b9 100644
> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> @@ -76,6 +76,8 @@ patternProperties:
>      description: Aeroflex Gaisler AB
>    "^aesop,.*":
>      description: AESOP Embedded Forum
> +  "^ailian,.*":
> +    description: AiLian

You can use the full company name there if you know it.

All the best,

Paul

>    "^airoha,.*":
>      description: Airoha
>    "^al,.*":
> --=20
> 2.17.1
>=20
>=20

--=20
Paul Kocialkowski,

Independent contractor - sys-base - https://www.sys-base.io/
Free software developer - https://www.paulk.fr/

Expert in multimedia, graphics and embedded hardware support with Linux.

--c3ZFg9Lg2l2a7xv7
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEAbcMXZQMtj1fphLChP3B6o/ulQwFAmsbDj4ACgkQhP3B6o/u
lQyIqA//ZfoK2xBdDhIcVNWMNjx1eVXVsT4dF2RXC6WrGQi3GvxYz5CbE9XpQw8Q
tf1aA6iXJtwh/PuPMd5xET6zufdYKXGdK+xhwR/Ft9UN4sLRZr2PtDRquOBCtpek
9NmnuGu78b2xXh4yg4xjrZ700tvPFHStIg5vscmOb1FonkFOTVRFbg6I58t/td/F
JnALwPUn/mlrZEDFn5sO5sN0ez1Oug9Gpk5PtZprhX0h1scVzzgz3xtYFsUT/quH
cWS7pM1JGbsxmHiizYfFLfD5Wn1KkcfY3XJzAOQTMpK6DmQ6ZMiqRCBOsmJH98Yu
ctX7j0Uqly+AyCcOzPoW6wrc5ltADEGry12P5QmTYDDut8M64pAHu2bjS3fq+fQR
f05yhUD/Kv+grgFMuBCPY6pKql1nxjaE3JrUTxMpWNTPM1EugIHaKlDqFtdy6LGK
mcvTPjgAFKp/LhR50kARqTLBrYtAcQh9RJgaYs29XLhDz5D3PXtdYfZTd0kXf30N
8FaI9ihnItG1JhBrR2p5G4zTgcNfk5Ko3M+D8Q+ggFfLxCOm/2sEnYwEPCcOIHz+
kO9ap9mmPBJRMeVJV+eodYSEmM9ru0rxRo6rnAPsJdd2l0dJIJWyRGWaPJ5Ef6yR
7+CvC1RuO22bnSCOY8rTekiQCql4bYcx85z7VycAKKXmDAmX8tc=
=Wbnj
-----END PGP SIGNATURE-----

--c3ZFg9Lg2l2a7xv7--

