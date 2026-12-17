Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 069C1606A699
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 19:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rUnYDi/w;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiiHgPZX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j1Jt/xrZrSYtPW6mHDupgXNHQXpI/FuIbwu+voxdHzM=; b=rUnYDi/wtCAHCept+bNK/pX58Q
	fSXDWX7fIU8qmDB3QtglUnZj9C1bzqA3o8ZZ6dr3vQPBXpxjMme+c3VdWr8yjvHfE4SZabp3N/aED
	FNZThoDnGQmR3kVm4BHcEcgVT2lUgiwvUoIOFjFvXeTuYcUZFQyRZ1kto52aEMdNnu74AwHjGmE7d
	RbvfxKOatUgU1vAgp7swbxnkffub01Gi4iuTHNibrot/Z/DhWetnbM6yugSeNR9EzIXN7v4CAwmxs
	3hVMBtvGYaEpj73hgTv7JrIQ4JQuVl8HK8zXKROa1MmU3JT8ea37H4L4fONZzrnv3POdVzY4XkOtS
	1ucYarzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHAG-00000000FWT-3aPz;
	Thu, 17 Dec 2026 19:29:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHAF-00000000FW6-2qpS;
	Thu, 17 Dec 2026 19:29:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BB78960D68;
	Thu, 17 Dec 2026 19:29:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F1BF1F000D9;
	Thu, 17 Dec 2026 19:29:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535758;
	bh=j1Jt/xrZrSYtPW6mHDupgXNHQXpI/FuIbwu+voxdHzM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QiiHgPZXuCdh1VvZymBg+aHKsufkxves6jfQ6CswHm+X5wGG6Qkp9Wg7vEgKYYUIA
	 xHrq70THmw5vXv6m0ymUl4fTprY+Rhj5qFD/6JUQag+S/mvHMKEuRwrCbFSNTnkjDk
	 74BifL9xFggTEOHXj1nUFdUlsy3kPrUT4WTfRN7cpRpJzx7uBEw0on3s6TcnA9tIZn
	 qPfIONNiUFTgOn/YEzC+vdYmXGOQf8WFts9zLYIwHztSGD8wsDVFic1FERguSCgiIg
	 YeekhOlhtnpw2MdItUSWqL7S62SD23jLshNonqCerSwsvo8qIOz7bAkivVEQjSiECz
	 gFkMTWL95rJyA==
Date: Thu, 17 Dec 2026 19:29:13 +0000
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
Message-ID: <20261217-moisten-provable-1ba66fd90543@spud>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
 <20261216135757.2179563-2-weihong.guan@gmail.com>
 <20261216-scotch-richness-b5003fe6564e@spud>
 <20261217020610.2225085-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="C2LdtsnqN2NNNVL5"
Content-Disposition: inline
In-Reply-To: <20261217020610.2225085-1-weihong.guan@gmail.com>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--C2LdtsnqN2NNNVL5
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 02:06:06AM +0000, Weihong Guan wrote:
> On Wed, Dec 16, 2026 at 06:44:43PM +0000, Conor Dooley wrote:
> > Compatibles should be for the company, not the brand.
> > Company appears to be called "Gedu Information Technology (Shanghai)"
> > not GEDU Tech.
> > We typically use the website url for compatibles in these kinds of
> > situations, so this would become "nanoland,.*"
>=20
> Thanks, that makes sense. The website is nanocode.cn, so I take it you
> mean "nanocode,.*"? Then v2 would have:

Yup, I meant nanocode of course.. Sorry.

>=20
>   "^nanocode,.*":
>     description: <registered English name> (YourLand)
>=20
> with the company's exact registered name, which I'm checking with them.
> 2/4 and 4/4 change accordingly: "nanocode,codebook" as the board
> compatible and rk3588-nanocode-codebook.dts; the model string stays
> "YourLand CodeBook", as that is the product's name.
>=20
> I'll wait for the rest of the review before sending v2.
>=20
> Thanks,
> Weihong

--C2LdtsnqN2NNNVL5
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayQ4BgAKCRB4tDGHoIJi
0mp4AQDT7aXGYIca54v+VqbBxKNyh81HQte0RHRUnrdklYLHygEAlcjE0knY/U9m
BRUEpLOGbEm6VpDUSpxOxhd7PoN0hAU=
=Opyy
-----END PGP SIGNATURE-----

--C2LdtsnqN2NNNVL5--

