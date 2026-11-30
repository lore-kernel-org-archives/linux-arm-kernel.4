Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51143606A683
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AFm92zzd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ovSrkobc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8BtrMFNvG+biT4L58zqc52JS5UlbxvWeUAZFJgKH2NM=; b=AFm92zzdKmb/RUQrauhcG/5RZm
	ppgvxn9PDMmuU1LtuCPE8inzLqoPsUMNjWD/Yf9hsTm6Xn0SP4/bM0DO1t1pOGFwXRX2ISll963F9
	Ti0Jv/JRLBJUXGxKpI6Uh3DNvZ/w0FZSvOebntXuF9zWOP7sGSOL1yA9+qlb3GAFQB/yHZEIfsZG6
	tV9i/JDKMo34gfRCzPOPjnFBtRzwHaq3JHqvY2IgQHDLoq9oyKIwQtbYKhgL9bx96e9ExZnAhAsx3
	PZh8opqUsjEs8RTQlZ9HCUe9elNy5AfMAw0lqvfsxvbKGFyo66LjQNP26DJbawmzFFEF61QdYyjIu
	OANivCPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2C2-00000004qTj-1uCU;
	Mon, 30 Nov 2026 14:17:22 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2C0-00000004qTd-2dUW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 14:17:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D9C50605C9;
	Mon, 30 Nov 2026 14:17:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7EE41F00897;
	Mon, 30 Nov 2026 14:17:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796048239;
	bh=8BtrMFNvG+biT4L58zqc52JS5UlbxvWeUAZFJgKH2NM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ovSrkobcuFhX8FPfrW4UjRVz56KBkkzetm/+hDsXATyxo8kWWZRVnk6KjUP2CF6Em
	 yKf7UxPj+WROkTbRCor5c+zOtBhOisL1RNTBRuS2XLe7EwQbSCDMlN4pJMOhsteOzV
	 MuZa5ReODGOTyKI4N0zwZVRjg+wttsXVzQeALpoNnyD2kyIkbWJagb2/4D/yDoBocy
	 hKcB+erXRxPFPxeF/MOqamSk244E/lhLNIZDvELbI3FeO/tkrJJ4mTtIQzaRthljOY
	 6oLmln1hWaGjxBH3uyDvEeGS+rbhqItc54NAF5jzzB0aC268jEpuHOzjaqtTayymiM
	 pDOX9v620BHtA==
Date: Mon, 30 Nov 2026 14:17:15 +0000
From: Mark Brown <broonie@kernel.org>
To: Alain Volmat <alain.volmat@foss.st.com>
Cc: Pengpeng Hou <hppiscas@163.com>, mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com, linux-spi@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] spi: stm32: select GENERIC_ALLOCATOR
Message-ID: <5d993c47-3e17-42f2-9249-408aa799d0c3@sirena.org.uk>
References: <20261130124050.73934-1-hppiscas@163.com>
 <aw2BKKZYx8SJEqdj@gnbcxd0016.gnb.st.com.gnb.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="dSIPUgIAGFbIZlLA"
Content-Disposition: inline
In-Reply-To: <aw2BKKZYx8SJEqdj@gnbcxd0016.gnb.st.com.gnb.st.com>
X-Cookie: The Moral Majority is neither.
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--dSIPUgIAGFbIZlLA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 02:59:04PM +0100, Alain Volmat wrote:
> Hi,
>=20
> thanks for your patch.
>=20
> On Mon, Nov 30, 2026 at 08:40:50PM +0800, Pengpeng Hou wrote:
> > The STM32 SPI SRAM-buffer path calls of_gen_pool_get() and gen_pool
> > allocation helpers. SPI_STM32 does not select GENERIC_ALLOCATOR, so
> > a COMPILE_TEST configuration can build the SPI driver without the

Please delete unneeded context from mails when replying.  Doing this
makes it much easier to find your reply in the message, helping ensure
it won't be missed by people scrolling through the irrelevant quoted
material.

--dSIPUgIAGFbIZlLA
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNhWoACgkQJNaLcl1U
h9AJ7Af/ew/SwJxQeMbiRY3ZivT9+BS4eTwtfGBCNfDiiAhEzn90OCTy9ffdlMHD
Ee4FMVgZZ/ciyKdNS1sSSMXyGhasUsCS8qLkTiKyHS/Jwx2B/AQwSiDZJdGUWe+O
SuAIwUSrnY3SAPY+PmdolOhZv9i+E5qZYUtt6QmMMHpqMqSsxlhsw1rEfrjL3pYj
qDO/GTd3bcNl79BarRmnOzFkjX04f4tNMdiHAWQnad355yn+ND3EwDNyQvmk/Izd
yvxpxfcZufeklIgWuOqUlyzAhwQBDrAx3GEL2w3/BbUhub2TbtK2ae0DnjR43Off
c+l2sADNpcJARsLihOLN9SG6EjsOJQ==
=iEL2
-----END PGP SIGNATURE-----

--dSIPUgIAGFbIZlLA--

