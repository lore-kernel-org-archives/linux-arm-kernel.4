Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F01606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qalll2L6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mW5ag+8C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vhXxCPxLhGS4de2NJrgPyNex9zph785TQXVICoDald4=; b=qalll2L617ChJO8A4sBTLbVmfr
	hXzHK9I2CZa04FUy+BpaEE/p5Q4SX2nHrpqYNGXRgsxLqYpl6m3WP3j6xVO5x2dizs0HZv+y5iZga
	LdbXG8QzfLtl35paUY1delwTKZ1W5BsB3DfqZIkpjpWnHeEE9NvY3rOJK7oNjXg8aFWb7JWJPLxJD
	BuXcjUSdjWnsuO9eT3lmfM1NarmclUMY5/V1tLnpLG71kL81euM21L+I4zhuFO7xDRYArkaOKb6ct
	mmcjUcDPLJYWYQyQcSl/Nr5ZyEYkzVCLeieT/xuIGQMcyU8I5mNfuSEjSDVj5YSsESEY8pRmgcKw9
	I5Y9G+Tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZQM-00000005vKF-3UKA;
	Mon, 07 Dec 2026 14:10:38 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZQL-00000005vJl-283g
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:10:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EE54D62166;
	Mon,  7 Dec 2026 14:10:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DB761F00A07;
	Mon,  7 Dec 2026 14:10:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652636;
	bh=vhXxCPxLhGS4de2NJrgPyNex9zph785TQXVICoDald4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mW5ag+8Cv/7YvY5FsDqMfkXcjtwOALbhGk27YkoqPn5ufolijTakpUbJ0sCRECV4x
	 MqcG7jfERbWdZoevT/7uFcx0xf3Uc/lwWcS8zdXF+vKiCZhLxhuEnFlvOF7BO44k4i
	 qtMwPP9UkdHPSV0KbNZuSQT4ZTFjSU0++LS+MGMkammEGbRtIxCBn6PoxynTac929y
	 MAODGA3lvlmCKHNI8pmIj5eRv/cajFPTYbznOpFDQVjbM5ubSAInNc9NgQajJBByJt
	 crlNVAm9aBlO5Pmms2qvMXDnvjgSqxsU7LpP0zvh6G/UkkHZVcmkenXoX9QUe1Dx+n
	 gFiql09+hqhFw==
Date: Mon, 7 Dec 2026 14:10:31 +0000
From: Mark Brown <broonie@kernel.org>
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Alistair Francis <alistair@alistair23.me>,
	Andreas Kemnade <andreas@kemnade.info>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 2/2] ARM: imx_v6_v7_defconfig: drop the SY7636A MFD
 option
Message-ID: <2fd9baf3-af58-4c9d-b904-55307b74f767@sirena.org.uk>
References: <20261129234207.138115-1-pmazzini@gmail.com>
 <20261129234207.138115-3-pmazzini@gmail.com>
 <20261205014712.44844-1-pmazzini@gmail.com>
 <1ff26cb3-f0a6-4adc-b7ba-c8cf32c6291c@sirena.org.uk>
 <CAAxh=juJdDXqv+Ta5yWTEyoZOsu23RPQm-zVSZn8NHEE2rUfBA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="5x/naZU9ZFWeHg5X"
Content-Disposition: inline
In-Reply-To: <CAAxh=juJdDXqv+Ta5yWTEyoZOsu23RPQm-zVSZn8NHEE2rUfBA@mail.gmail.com>
X-Cookie: Mother Earth is not flat!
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--5x/naZU9ZFWeHg5X
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 07, 2026 at 01:23:43PM +0000, Pablo Mazzini wrote:
> On Mon, Dec 07, 2026 at 12:15:54PM +0000, Mark Brown wrote:
> > defconfig updates generally go through the SoC tree.

> Ok, I'll resend 2/2 for the i.MX tree after 7.5-rc1. Could you take
> 1/2?

That's

   hwmon: sy7636a: read the temperature only while the rails are on

Why would I take a hwmon patch?  I have no idea why I'm even CCed on
this series.

--5x/naZU9ZFWeHg5X
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsWvlcACgkQJNaLcl1U
h9BIZQf/bQmrr1KYCpDtYiEZWiNYVvRgH2Ks0vON2stgyCbONP4ndAj3BNqt2XIt
bEvTf8CNrT3DqP1hf36EHJ1gI+ZXYWZyE/a7ve+YlLqp8y3Yu54KctDYfEFqkKpk
syobA/pQHs4RLu2U/o+a6z2ipTerfm6Xphq6U5E6pQaUmwb8KtcM1kn0G1+gLG6T
1FhzryyqjKAZp9TwwjWrFAmCuTsWVAx7B76PSC5tD9d2T19fk158mOHd94ZCMuRf
lPh0KRlBpftH3Ku7Plwk2G1R/FCTkPg/SaPbc2C/fg/LSgRQpU4Fiv73tWIVbtze
YjposIYgHlNf6E1ZiJds3tSzjgZlOg==
=79du
-----END PGP SIGNATURE-----

--5x/naZU9ZFWeHg5X--

