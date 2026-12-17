Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C57606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DYK8kwav;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdXq1ih5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SDYejg0i99Rly2QQBgRTiFN5kf8Ebz8Fwp7vBw7ocDg=; b=DYK8kwavO9MqYYg4fvDXr0Viet
	GkXHHEnK3F5a8RNABL+O+7+ONERyNqJfZf25fervLWV9tFi3wf0MsZvCznsIoIRZwe4uup8mtA0ig
	E2m4X6cHbsHJ9GgpJ2y0JK4P27aeCfMXuaZq7RopenEB5fb7pGIoJUNxFKPiqQsszeDg8gOX2hati
	dxQPLjSV3umRkZudCaPqRglHlw+WZNGj9yUHqMHLpr6CdVHKAaGX+rSqbXUNh+COM6dzSjHnLDdFS
	pOXv0MtPyHqBProIx9QMTg3m+8AGleogxloMWodFwlx5h3JhOmljmZ7/4ngYgb3GcV2ZT3dTdFodV
	eU/xoM/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAw9-0000000GlMk-2bQF;
	Thu, 17 Dec 2026 12:50:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAw8-0000000GlMS-1y8O
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:50:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 835C6618A1;
	Thu, 17 Dec 2026 12:50:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 897851F00936;
	Thu, 17 Dec 2026 12:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511819;
	bh=SDYejg0i99Rly2QQBgRTiFN5kf8Ebz8Fwp7vBw7ocDg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DdXq1ih550ieULLdicaKfosqf5li046V5C06RECbewSbtbWtZZViugNbDrFY43Qk6
	 3GsxDvkmyTxTwcSIwMh44YcHLm2CjtSzxaDp+l6cINoQ+JOty2of7kDIcFf5dlGri0
	 E5afF69Y4gcgZzNxCMoSH6zF3hKGU7zKHQdbwBuOycCIznTC+StFhezd4Fglgmj5/A
	 HzPi1KcHCn57mr6Jsn3ATLP4GJw6u9SU4SCJ+szkQM5cIZDBBpItnbful+hiiEf6UV
	 NdHGftv0nvd/T+jyFNMPCvaanMLLYZkf/bsRg/XYtxWXb1yW2SfdBx6tfZJQ4iIxlL
	 MLcbJByZSMF6A==
Date: Thu, 17 Dec 2026 12:50:15 +0000
From: Mark Brown <broonie@kernel.org>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] spi: ma35d1-qspi: Fix continuous reads
Message-ID: <4b958fa7-deb0-4056-9be8-4ae2b1b44f19@sirena.org.uk>
References: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-0-49a7b573eb40@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="diEULdWX8lBOoEDD"
Content-Disposition: inline
In-Reply-To: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-0-49a7b573eb40@bootlin.com>
X-Cookie: You are magnetic in your bearing.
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


--diEULdWX8lBOoEDD
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 17, 2026 at 12:44:29PM +0100, Miquel Raynal wrote:
> The controller is arbitrarily limiting the size of the SPI
> accesses. Patch 1 drops that limitation, which makes it suitable for
> flash continuous reads.

This doesn't apply against current code, please check and resend.

--diEULdWX8lBOoEDD
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsj2oYACgkQJNaLcl1U
h9BZTgf/cr4cAeNEj+dYmH1q+r+QH8BQ7f2iZ0RPSsoX5LTHriXvbjh1rd8ioxBB
eYkV5v6a7PYg1IpkcRKAOLk75BV0JqIdPr+f+iuAIZf2gGH+V8F91oHJLyFjomuP
5cf2uQaoRFEKMM6x6trt7AYVlQDnw8HC8ayKFvCUNi3NQBfKDf6Xxhcgz+d2ayqS
Ume3m+TAQrrOJ4WCOix92KyUmibKw+ADrpZHEDaZhHqT7FwwpmxYAT543jQN+xRR
NP8OcurNffjvhVKFPY0ipr5qvPcsZwC/LIiYVb//0rIEHIYhHkySTenUtCvVSOKh
WiM+ZfiVvtaf4i59pBPtB3z9U9oJig==
=ZglP
-----END PGP SIGNATURE-----

--diEULdWX8lBOoEDD--

