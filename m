Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E6C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 20:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kp/3Bnp9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzD2x3ly
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PpjHeTy+oIq6ufTwcZxFMsucLNjlVurvphi/s9/plME=; b=kp/3Bnp9Crbv3zcyhxfX6KK10r
	WMLZP3bfgjtJCXVQaD5l7OvpvELPrhRwI+hg7K4xCNV9r2GmJKomnNoN13PetVoCH+c/zWqBrD3m0
	s9pWOII7qNBEFSdhIcAYHzlAH5z5vRoD3IYswYDpQcLd3E/V8Y7HSosZsrlRF++QSXG6iK4PWpUTT
	+68bc8n+HnelyYDz9y206jt/5zkiQ8deUex1uQs7ZuCiklgmw8CplvHAJXOvIMy2Z1j1kDIoOY9gF
	rGnctudNrXJWxrIKM/NbXMeu+UewruTind3FagFZdcvPcXroUpL3oWIxiCLsFK1IYeNZyQDXbRhpb
	egt8+IzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1PK-0000000ADaB-33Db;
	Tue, 08 Dec 2026 20:03:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1PJ-0000000ADa3-2dXS
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 20:03:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B994C6023A;
	Tue,  8 Dec 2026 20:03:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDC1B1F0092B;
	Tue,  8 Dec 2026 20:03:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760204;
	bh=PpjHeTy+oIq6ufTwcZxFMsucLNjlVurvphi/s9/plME=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JzD2x3lykekk5mL76pz/tkKSh9AV1pVb0flr+UtvbALCu/U+Lu+gDXjtYs/Nebka/
	 NnJDY1jcXzIDMjxKTe7MMwcZr5xJ3ICdI1q/WrYfC6AbclJFzGB9Miec1lJiuMIWHU
	 j4FkTEmMxRfCEkwrtikg2uQ4coDCCXZSkge72ZXHUhf8CduHDtLVKM0GG+cF9yix6b
	 oB+qIPznB/CxqOiDI0ikEy2OKH4zpLrREZLFLpXQ35RLaz8/3+EfLQzWIQ57CvWk3G
	 y4I41gLfH/dgYnSr+fr3HUuHOPG4yjFnUb4U2TqgWPE/f9bFJDNFvzHo0aujFL+rc3
	 tq76IQBxsr/wg==
Date: Tue, 8 Dec 2026 20:03:19 +0000
From: Mark Brown <broonie@kernel.org>
To: Olivier MOYSAN <olivier.moysan@foss.st.com>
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
Subject: Re: [PATCH] ASoC: stm32: spdifrx: Stop control DMA before disabling
 kclk
Message-ID: <3bbef3e8-2392-4361-9371-b5a2a4f1f68f@sirena.org.uk>
References: <20261208-upstream_spdifrx_patches-v2-0-a99668ea19f8@foss.st.com>
 <3fd398db-43bb-4c58-b760-e557023e7963@sirena.org.uk>
 <0e94dc87-b177-4237-954d-12c9ad09cbd8@foss.st.com>
 <e15118c0-a231-44f2-839c-d2ece7504d35@sirena.org.uk>
 <daa7f93f-9ad2-4677-ad8e-0b48b2fbe7cd@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ajuJgorzrKGiKULO"
Content-Disposition: inline
In-Reply-To: <daa7f93f-9ad2-4677-ad8e-0b48b2fbe7cd@foss.st.com>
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


--ajuJgorzrKGiKULO
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 08, 2026 at 06:44:15PM +0100, Olivier MOYSAN wrote:
> The control capture path can start DMA before kclk is enabled and
> release kclk before the transfer has stopped. Sashiko flagged the
> teardown ordering.

Please don't send new patches in reply to old patches or serieses, this
makes it harder for both people and tools to understand what is going
on - it can bury things in mailboxes and make it difficult to keep track
of what current patches are, both for the new patches and the old ones.

--ajuJgorzrKGiKULO
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsYYoYACgkQJNaLcl1U
h9CXTAf9HmP1yzOF7HiNj9banni2dzgFX5J23K4/Hj/AvPUMRgdcmLfN6e0Z8Cj4
ZB/fwY1F62NKznxhm5gPrVM3gSjsb62lSSmMcjuqVihYwOQvOENWMiElmmTeSPRu
vsXMa0klhQxB4VThgS1G+cVHPZo5waK1tKF2ZigSKKj1m7V9CR9H01bImG7tikQH
M5lbz4uB+cgT1YuSO22HO/htZT8X0QkP3WuyZS6gwY6vlY23Zg4yGgjbbW0Q0awF
z9W39t9sTxEgQrhLUmi3rLjf3PvXQ7kFx8qUCbYgOQxGkWmRIExkPW/pSXp4XknG
9jYjoNUz5IEceZKmdbelf43CCMufow==
=DHkF
-----END PGP SIGNATURE-----

--ajuJgorzrKGiKULO--

