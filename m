Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803F3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 11:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fnGEN2n2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKHpPw+a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SAnunKWeARi6yZMC3EOldGSb7uJTYF33Sj22aqoNMpk=; b=fnGEN2n2+T/wDJs4FqkK65rh6b
	YP+y7aUR/pFJQH6itTdSFSvZX0/BFQ0g5MWLjUPJTaih74r4wasQzJRwt0IcxvClJNXsmDn1C/5hN
	QaBvaf/K+YVArknlEZ0GYfNsDgSu9x7A8j5uDfczsdN7z+PE7js9CGOIjUr4RtQS8KawiaiwCJG56
	2Dh+5O2n++96WUY/XFKRbE1HFdr3ZbkKn5oZjujIT/JNd9A1XojXXEj/9E23trh4ntVVhbFkLr7xu
	rmxGAHOPYhQc/7+9M+WA4CgcjsJe9SF+INSCff4d978f7BMOYNqtDyj/N8kvWnccanArQ++uOAu+P
	aQqYgicA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMEb-00000007dXY-1MoN;
	Tue, 01 Dec 2026 11:41:22 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMEa-00000007dXJ-14G8
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 11:41:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 70216605DF;
	Tue,  1 Dec 2026 11:41:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0DBF1F000C1;
	Tue,  1 Dec 2026 11:41:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125279;
	bh=SAnunKWeARi6yZMC3EOldGSb7uJTYF33Sj22aqoNMpk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mKHpPw+aQbbwM3JeR4zXJ1tFjNBXcU6Sa0dkKlxlvclPo1p41Z8lrRDgouqlZIvvp
	 b5TUYBfP71ZFS2WvqNuIF60r6qXVgf0itHixDs6YlkXr++iNjAOQTXnkSy9bVs7NLb
	 P/dzUS0QtevOpL53EJO/OjhNk+aA7aNTFYs2Hg5WB/BxFz4phGyPGKRmxRXecs+gdP
	 XvaoHtbnH2XCZMmx0antM4JRMMtAElqm7kFjJ7yzGjtduv3boOSqtRvkEluANkYFmx
	 H4LmI7UY9OnePVCuRk+w3CSufC4sIhpOTDWAeeVB5YB1t7g8VqS6jAX2zePE8Yb8VK
	 BKoWTJmh8vAZQ==
Date: Tue, 1 Dec 2026 11:41:14 +0000
From: Mark Brown <broonie@kernel.org>
To: Olivier MOYSAN <olivier.moysan@foss.st.com>
Cc: phucduc.bui@gmail.com, Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Subject: Re: [PATCH 1/3] ASoC: stm32: spdifrx: Use devm helpers and drop
 remove callback
Message-ID: <a62c6822-38c6-431a-8d3b-48cd563a6f6c@sirena.org.uk>
References: <20261127092345.12383-1-phucduc.bui@gmail.com>
 <20261127092345.12383-2-phucduc.bui@gmail.com>
 <ea11a98e-8dd3-4fce-bd29-b5cc387f78a7@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="qNwv93ODbVqkMDQD"
Content-Disposition: inline
In-Reply-To: <ea11a98e-8dd3-4fce-bd29-b5cc387f78a7@foss.st.com>
X-Cookie: Teutonic:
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


--qNwv93ODbVqkMDQD
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 01, 2026 at 09:52:25AM +0100, Olivier MOYSAN wrote:
> Hi,
>=20
> On 11/27/26 10:23, phucduc.bui@gmail.com wrote:
> > From: bui duc phuc <phucduc.bui@gmail.com>
> >=20
> > Use devm helpers to manage the DMA channel, DMA buffer, runtime PM,
> > PCM and component registration.

Please delete unneeded context from mails when replying.  Doing this
makes it much easier to find your reply in the message, helping ensure
it won't be missed by people scrolling through the irrelevant quoted
material.

--qNwv93ODbVqkMDQD
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsOslkACgkQJNaLcl1U
h9B2/wf+J7qM5XZ4ywlQ9KdNKv5ti1uPacjIvSoYe0BO3+1j1f4nj1mJUjYibP55
FFplC/sDypiTjBwbqymk8/hPwyXDskpk2dLxSmk6he6+fL1eCFd3dYHUp2TJ7gWr
quuyrwydSQAt74stC5547CTmDCavTRl3yDgsMxvV0kGIRLbiS+6D9Ze8+FjD/cEJ
82eUPp+k3m+7cKZliHUEXq4JiMsyXNEWc549w7kUp0sJmUx/yBtsmzrqwkfUC6oW
3zDRJFi1CdVQWRLar+WOGCS2aiYvTOrCe61fAF3PXrJNl23dwtdBzSQbzxaL+BJC
HYUr8bWcCZ/qSKHMEk6l7wHu7Q5aFg==
=haKt
-----END PGP SIGNATURE-----

--qNwv93ODbVqkMDQD--

