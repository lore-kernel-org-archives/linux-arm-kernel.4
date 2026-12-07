Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B576B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UVVdL9a+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=La3HIL1H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/dvCu48KQVtpWTdJeOnu8sK000HmpEZLF6I2SXBDbqs=; b=UVVdL9a+/ZvzVwNj2145PxsZVN
	cdFYMD88Re9m2EJ0jgLNvTPRjW5YJFolBP0sXIUJQv3GNzBKsQghud9Hu27G8yIB43YpVXEZVBaoP
	GLbbfGff+fY2wqHjXc5k/ohiUSG/NH5XGTyPyGHD6ZyQTgJaIKT8zk8nSTtt4L1C4hYYsAW7vddn4
	4nRinJkByF+21S3HWzYfZS9D0/wJcTvM4mw/BTs8J2cIYgw89vtXJNuUbqZOT+jZWDHBB6yUcvLbD
	/iE96kuhDmW3un6f1KcAshB3EyNW7oRSKZFTCFPCix6h19NXV328leQnaAav16en21JuUan1BX1Gc
	3aQt8ftw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXdR-00000005Z9O-2M4g;
	Mon, 07 Dec 2026 12:16:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXdQ-00000005Z9G-1nUu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:16:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9AF57415FF;
	Mon,  7 Dec 2026 12:15:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D0A01F00936;
	Mon,  7 Dec 2026 12:15:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796645759;
	bh=/dvCu48KQVtpWTdJeOnu8sK000HmpEZLF6I2SXBDbqs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=La3HIL1H3r8R4oMT3AUGX/L+dDCGuoYqCSmNTJOg879au/QBLcDPE6ueBWIHm0oo0
	 gnmVB12HibV1WiOd3PMJbNIYJfAOG5FHczfY9IsVs5vZcXQaJddzWMhbnqmv2dCkNC
	 YswfQvNziyTTI0BLYFusQL0/WOmoO6yDMC3bRvloPNll6wueWYBrvIxmEBIbzomu2I
	 9U6q7QWAkSDucKS0yYJW5lZvFUr+bVcluHczOq2T7OXtGQ2gegx3gKxmBnlklsq4+H
	 b3UcEepfio+rquGSlJZq95iYuiwsaNXX7dELzPeGh8JjWdEiubweLikh6jYDg3NPaA
	 neZxI1vtL+Yzw==
Date: Mon, 7 Dec 2026 12:15:54 +0000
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
Message-ID: <1ff26cb3-f0a6-4adc-b7ba-c8cf32c6291c@sirena.org.uk>
References: <20261129234207.138115-1-pmazzini@gmail.com>
 <20261129234207.138115-3-pmazzini@gmail.com>
 <20261205014712.44844-1-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="I/kcfhQNf3pAVUoI"
Content-Disposition: inline
In-Reply-To: <20261205014712.44844-1-pmazzini@gmail.com>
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


--I/kcfhQNf3pAVUoI
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Dec 05, 2026 at 01:47:12AM +0000, Pablo Mazzini wrote:
> On Sun, Nov 29, 2026 at 11:42:07PM +0000, Pablo Mazzini wrote:
> > The SY7636A is no longer bound through an MFD.

> Could you ack this, so Mark can take both patches? 1/2 is acked by
> Guenter, and both depend on 5f828ac25ef9 in regulator for-7.5.

defconfig updates generally go through the SoC tree.

--I/kcfhQNf3pAVUoI
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsWo3kACgkQJNaLcl1U
h9CJiQf+MhWoAf4VhSPvE0euFWP4GLfJkEotaF64vTZskNLjvxf1uJvfGRFD8Ob0
x/ZB3bRNmtfP3dlCGhk+keESA6VIWhKZmr6KwhJydxQajqncj2QT0hIJNNJUMfFe
OnAMEhwbkcZZDaAkNhETbXTtKgN7t/etmVPnzuRIfNI5ab6bgUVVYekzbGrjOtL7
ocKcaOshmefebkWI6yiGInxPkGn1nx14Jb1VhMjJPSIzS4cLKS9k64+XWdo+Fiqt
uVQ7jKlK2ObmnqeWLbFMYK2u8osd2qjgHGc9ZzWtuhjf5Pbztt7RDMkcd0xb5J5N
r3cttAzRz6WncvJnhRdjX9Xh7S79NQ==
=iHdR
-----END PGP SIGNATURE-----

--I/kcfhQNf3pAVUoI--

