Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6B9606A682
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lha40GTv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SlE65NoZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1bZKj6e0ORwhm3+20kuNBZd8WwXpddR0IV0tHoPtglY=; b=Lha40GTv0I7szNVB3u1mYM8Sxo
	maCPOdat20Y7ieaG19ou0U4Wb75O13DyMYJBVKqYdhpVdj3H2LNeKPyqllk+HpyU/DyHY3ptgrX0z
	sgiYicK1YeDT2A4ZmLZiBWq0LjZiAec10oyUmlg+Q0neb0jcf62YV7nn1ieh2kF4kbVjFB34sRnXk
	ZZ3kRAxqGEhe/Kcj2gQMt9iBkAEHJpD9+L37/U+2gvbgVVYdkoTfdaL5HR3wHoQW1NV7xjCtQKxvA
	mLu0okqpNnY2jZxhfUQMK9ebnRmlS8EHAv9GLcdQJh0F7yhiZhEQvOoG7wafoZ/4oJfWzrfApbVc4
	cSix2VeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayVa-00000009jFl-10Tk;
	Tue, 08 Dec 2026 16:57:43 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayVY-00000009jFM-29BQ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:57:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9E57E620B7;
	Tue,  8 Dec 2026 16:57:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF8761F00A06;
	Tue,  8 Dec 2026 16:57:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749059;
	bh=1bZKj6e0ORwhm3+20kuNBZd8WwXpddR0IV0tHoPtglY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SlE65NoZ7jsr5J+KSwjAqFsh18T8rHoqe4/BfYL/SqnDh2HPvWj5cJ9Z5XFEC+zqm
	 mENj72L7bh9nK0BNijpPcJr5N69aq8FCDbVxNUOG4+ZB0GUqg/x5aQD1b8cZK1M8bk
	 2IhEf+fqog/A0BV+oK9slRvfcO68xgYcA78Z0DQXlAssQ3fZsBgaYo78oUVuH46hGZ
	 cCaLDY9UO6QeTN8nq164DeeAfAIkCFoD8Yju6xOJ4RuWd3IgP4Ghhgfw5R4Tc1UA8G
	 clrEkIMztVD5DQC2QnAzoiu1tSH3/HofianuVWBYalAwdEdg7FiSaOZyPbjjFtDcM6
	 Ln+ACntTo3LxQ==
Date: Tue, 8 Dec 2026 16:57:34 +0000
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
Subject: Re: [PATCH v2 0/2] ASoC: stm32: spdifrx: Fix control capture error
 handling
Message-ID: <e15118c0-a231-44f2-839c-d2ece7504d35@sirena.org.uk>
References: <20261208-upstream_spdifrx_patches-v2-0-a99668ea19f8@foss.st.com>
 <3fd398db-43bb-4c58-b760-e557023e7963@sirena.org.uk>
 <0e94dc87-b177-4237-954d-12c9ad09cbd8@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="5Xmc4aVRelpglpBU"
Content-Disposition: inline
In-Reply-To: <0e94dc87-b177-4237-954d-12c9ad09cbd8@foss.st.com>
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


--5Xmc4aVRelpglpBU
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 08, 2026 at 05:53:31PM +0100, Olivier MOYSAN wrote:

> I can send an incremental change on v1. However, I can see that sashiko
> reported two additional issues on v2:

> - [Medium] ASoC: stm32: spdifrx: refcount leak on trigger start sync
>   failure
> - [Low] ASoC: stm32: stm32_spdifrx_trigger() leaks refcount on
>   start_sync() error

> So, incremental change on v1 won't be enough.

> How would you like me to handle this?

Whatever you send should be sent against v1 since that's what's in my
queue.  If additional fixes that apply to v1 were found with v2 then fix
those with patches on top of v1.

--5Xmc4aVRelpglpBU
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsYNv0ACgkQJNaLcl1U
h9C6BAf8Dey6bf2R5cs2YCjQxM/AW9irLTeaCyVAv7BWmbY+SuvtzLQu+yl5IfMM
iCDxnnT9zi0+OBQYq19ZteqUcc69l+jy7Fmf0FJfx3A4rl/ldeXyZxE3vFBN0+vC
kZ8TAemytgL1HgtXDzGAuTZ779RtYZZQpQoUjzhbSZKcFJ2rV/SeV49PXq2Qg6sW
1jGMQGYwdgu2C6+P98ZYMWCSD7jeZsUvKWru72rcYFPzoMNq6qf67fTr2zSnwe/3
xGWMEdSfI+KFXNknw8SiYjfAX/CgHxxlu0u9LZrVvLGMteQZ/ZHRCvol6wBm7IMP
hnbC+lp2WQXmEv/tWQMsguM9rsRRyw==
=KcgS
-----END PGP SIGNATURE-----

--5Xmc4aVRelpglpBU--

