Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713B9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 20:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a1Vmbqo2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAVZIOAp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YbYCz/92FAxxl5ed/RrxT8eWsuSw7i+USXT9MtrB1LM=; b=a1Vmbqo2gqZK6CJouo3qceTiT0
	HaB+P1gG5RaLxL/oebRXvJ5phZySmFZoC0w/61nMDPkRAc74Tqpje2ggqE3teEtJ//MCnYlXOaAT1
	1J1R/kIeURupO8IWqjcIxDP7T9D7vvlFP605hKu13cHr4QIFJ1Ntcu7EqQ0jRBIjL5dWR6rkcD0Ox
	Avmz9WU0XpimIDs/X/k9squFxxPrT30g+Dr2VkAooET8eUeBFkUO63UwB3/gomC5iwspllqkFmUuW
	vXht3pK6kRhpn98zO+elySVQhO4jJ223eNoGGS4Pwle9n2mXOnvgmhZkum9m3O2JSJkUIDDUMMuIY
	L+Bir5ZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjna-00000009AdP-2tVd;
	Mon, 21 Dec 2026 20:15:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjnY-00000009Ad9-2SrI
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 20:15:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C6C0A61B1D;
	Mon, 21 Dec 2026 20:15:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07AB11F000D9;
	Mon, 21 Dec 2026 20:15:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797884155;
	bh=YbYCz/92FAxxl5ed/RrxT8eWsuSw7i+USXT9MtrB1LM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GAVZIOApZjEH6XSfOBUZyxIXqc+TtucP6X7U6n9XPs/ciSN9GoLxHq76AzxDBIPsT
	 I14WoYAu1BKrW8Tyjd6oytMwRTCVK9muND/OcjjazvZ1FbuSROKkdyBqodnFRsV72J
	 RBErH6APWsSNQPxUyCLX53lwCQ883lf10uv5bmlR1Jh18XQOXqG8ZZJvsOMyA9YVqr
	 DHtz8R2gy5krydGgCmP08/8P8dfpcBgNdgt5FxUwIimWFO24rg8f6mgVJSWV0aklIe
	 MCL5lXJhQamS8Xi3jRyZDX9MFj3ZFBOuPoqECxbnAn7ww0zNYDjFIB+P+Q+hcuEvCF
	 jX2dRkVmhcS2Q==
Date: Mon, 21 Dec 2026 20:15:50 +0000
From: Conor Dooley <conor@kernel.org>
To: Mikhail Kalashnikov <iuncuim@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: vendor-prefixes: Add vendor prefix for
 WalnutPi
Message-ID: <20261221-detached-santa-a2c2e1a3a8e4@spud>
References: <cover.1797812116.git.iuncuim@gmail.com>
 <3cc7f62fbe7a2e19d7d9a777da87e1e8018834a4.1797812116.git.iuncuim@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="/uBJC8eWSbSw62X1"
Content-Disposition: inline
In-Reply-To: <3cc7f62fbe7a2e19d7d9a777da87e1e8018834a4.1797812116.git.iuncuim@gmail.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--/uBJC8eWSbSw62X1
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 08:45:31AM +0800, Mikhail Kalashnikov wrote:
> WalnutPi is a single-board computer brand of Shenzhen Lingyi Electronic
> Technology Co., Ltd. Another English name is Shenzhen Zero One
> Electronic Technology Co., Ltd. Add its vendor prefix so that board
> compatible strings can use it.
>=20
> Assisted-by: OpenCode:DeepSeek-V4.1-Flash

These tags are nolonger used.

We do not add vendor prefixes for brands. If anything, it seems like
these people (based on their alibaba page) use "lingyi" as their
shorthand.

I looked at the walnutpi.com site, but nothing there seems to mention
lingyi. I did see mention of a 01studio though.

There's two company names in what you mention, I doubt the walnutpi
brand is owned by two companies?
The latter seems more plausible given the stuff on walnutpi's site.

> Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Doc=
umentation/devicetree/bindings/vendor-prefixes.yaml
> index 5471a06f93..f1d53eaf9f 100644
> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> @@ -1887,6 +1887,8 @@ patternProperties:
>      description: VXT Ltd
>    "^wacom,.*":
>      description: Wacom
> +  "^walnutpi,.*":
> +    description: Shenzhen Lingyi Electronic Technology Co., Ltd.
>    "^wanchanglong,.*":
>      description: Wanchanglong Electronics Technology=EF=BC=88SHENZHEN=EF=
=BC=89Co.=EF=BC=8CLtd.
>    "^wand,.*":
> --=20
> 2.56.1
>=20

--/uBJC8eWSbSw62X1
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymI9gAKCRB4tDGHoIJi
0pH0AQCHkfyPBsaXl30O5Q6a9dJEG2c+nTLkp0lALoXVeG0ajAD/Uoil2hjwUaVT
1UjeJWFOGVG/Bt/JGzSOW/lXRiITegA=
=ZdLc
-----END PGP SIGNATURE-----

--/uBJC8eWSbSw62X1--

