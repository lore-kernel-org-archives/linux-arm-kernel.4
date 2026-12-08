Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 866F7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z+BKoSUw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4er4668
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8HP7h5xChKQ6KVJe4dux8JGHOTxz9fSVvwu93vnFBoc=; b=z+BKoSUwbw34pUHFQT2gvf/MDs
	Za1imJNa+Uwa4b92FHHHY5saDgkEdix4KQ5xyVHfsgZadZBFNT4zefd8py1CvK35aRpvQ2SPSmRcY
	j5P6voiPX2GR6r9whx/v5o8Ops5MjjYFiQ6W9GcTwComYq+UeNQQtLnlWUzjlSNsRv/pOUYVWNO10
	iSo9w0BMoVA4DW1CyMZ472eeE29LPFowK1TEEcE4FwyAzQVs+3UbVcOe5nAfyKCirHjoEoD4xNweY
	yKYH3i68/9C+UYj6xdoHfj/XeKtmvWj+3yXM28E4Gt0oz3NEOi0hr4JH16UQzEFDB5JLgnqvCjImG
	1XKB+5PQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayBb-00000009eOg-0sFq;
	Tue, 08 Dec 2026 16:37:03 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayBZ-00000009eOJ-4AEg
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:37:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5555E61133;
	Tue,  8 Dec 2026 16:37:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 942FA1F00A04;
	Tue,  8 Dec 2026 16:36:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747821;
	bh=8HP7h5xChKQ6KVJe4dux8JGHOTxz9fSVvwu93vnFBoc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=S4er4668CTN1uqDyE7OJ3ck16tDc0hG11QwjBFOQ8Y9jTc1tSOBp/y1tblIMw+vof
	 YsLH5b6d69eqhahyKDRJgCMHZpI295a4NivaqGbqowIw90afCog/mI2luCSRVdR8Zv
	 fNgE/irE3Fm0D1DeMWdYdvuSuhuwflRPNmzUUM7e/sp8VmmmlB+n9cqZe6BmWjT+qD
	 FG+hhx4X1+Xge+B+3mV8aCXUXJvpopw3oA+JCUbCRz5h8XTCkBNlsPTzbyqHqRte93
	 KOw9NyNW+FUuO7pQZM0+gtTLUqoREZp65EM9MOxDd0U/YaQxJkGi55jhkNnA78Pd8g
	 4PdE8r8MfM4NA==
Date: Tue, 8 Dec 2026 16:36:56 +0000
From: Mark Brown <broonie@kernel.org>
To: Olivier Moysan <olivier.moysan@foss.st.com>
Cc: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Amelie Delaunay <amelie.delaunay@foss.st.com>,
	phucduc.bui@gmail.com, olivier moysan <olivier.moysan@st.com>,
	linux-sound@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 0/2] ASoC: stm32: spdifrx: Fix control capture error
 handling
Message-ID: <3fd398db-43bb-4c58-b760-e557023e7963@sirena.org.uk>
References: <20261208-upstream_spdifrx_patches-v2-0-a99668ea19f8@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="kZ+aUrHxYsPUZgx6"
Content-Disposition: inline
In-Reply-To: <20261208-upstream_spdifrx_patches-v2-0-a99668ea19f8@foss.st.com>
X-Cookie: Vax Vobiscum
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--kZ+aUrHxYsPUZgx6
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 05:23:12PM +0100, Olivier Moysan wrote:

> Changes in v2:
> - Fix sashiko issue "kclk disabled before DMA stop"

Please submit an incremental change for this, I've already queued v1 for
CI. =20

--kZ+aUrHxYsPUZgx6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsYMicACgkQJNaLcl1U
h9D3QAf+K7rz0OnJ9/BBf8CuTmdk3R0FasmFkKOgLbvCY/FU6ZPt153vM9g8lUKQ
3HqzeL0eEsDbZF7sIPk1tJfVgXCLvGDGDjBOTAsU1WOziOMR/t4I4tI4blQOxb5f
1xjhPZ/BMZ+jJAjKyKLp82aEZOMgzR9pucGffA5fEiYcKsawZLmlpt/T9pdnHY8H
uKnr7FLDLLBAc+ApGf+Sm7ElCENZZNzuCX2xT5Y7HubB0NqXkctKFxfVWa6dROe3
n9DUJ+Cm7BnGcR4GJ8Ka54drqyE0/kuFYMyS9w1qKaneTmJ+Dqc429RTKXpEQ4SU
fBGaNExoO7+Cw3ak8NF16/xqVIpYXg==
=oUPq
-----END PGP SIGNATURE-----

--kZ+aUrHxYsPUZgx6--

