Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1466606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 00:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LHsZiRcf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wykk3dyI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5vO3blM05STpatjVpgMdDjTKgxE2szTfCptqkn/f4Ks=; b=LHsZiRcfZPT7mNl3v32+SbVgfj
	gxboYpZs7KyHuu9vmM7oxoiAXDUV6O0xek3+7fkMEw8XfL1wsgrcQs5EgZZy7pQq+JAO43t8eWlUp
	VLWqAaucKSd+0w03SwSvwZrQ2ojwuRHanrQlEhSB7YuW0ur574RaGGNQ/GhwHNHU/m7iiQXmkra2S
	Lp/AyTz4GlYPCBjw/1I3zFd7ONqDBOYQXMR0xghaOJH3w9CG2h0B4YeYgDu03ltzkgelH/h4FfzlE
	UIroJ1xiN0yUYZAXiRYC24LkXgO5sh08WzyaQ6Shz6l8af26eAiPs/P8IK20Hgg63BKCcLAC7ydpv
	zuGFcrUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhcA0-00000000N3q-2Zwq;
	Sun, 27 Dec 2026 00:30:52 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhc9z-00000000N3b-0cR1;
	Sun, 27 Dec 2026 00:30:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CCE7260A05;
	Sun, 27 Dec 2026 00:30:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66E371F000DA;
	Sun, 27 Dec 2026 00:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798331449;
	bh=5vO3blM05STpatjVpgMdDjTKgxE2szTfCptqkn/f4Ks=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Wykk3dyINOjdv9/dfQEM9gcKKsKO49Wn7prFz6WvgSO/3NUB0baTRKAgVtETqSAWp
	 D5HYCxtClRWBBBZ1gc4922tiPnredB5jhokuFnRrTo3WLPT7YXyXwM2rww/aM9kCKB
	 65v2SEAC14OaIdwvrQL7PzGK+v4kUvX8MfZrzbXh2i3VaVhUvRfcDmE4VlYusMOObB
	 6t5RocMmyo+pnXdVKNGc7ohS9QhzgZTOfwQlIx9Q60R0GkKCykalxIJRBScOCV+bDz
	 NRHxJP+cCCVzOWRXkysuf2kvqVMdqKZYC9ejSUaV75NLr3ayJWM3zTfKjE0J/BAK+/
	 XX3/OUJ1QF+Ug==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 263683F5301E; Sun, 27 Dec 2026 00:30:47 +0000 (GMT)
Date: Sun, 27 Dec 2026 00:30:47 +0000
From: Mark Brown <broonie@kernel.org>
To: Ruiqi Liu <Pnut@vip.qq.com>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Shengfei Xu <xsf@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>,
	Alexey Charkov <alchark@flipper.net>, linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH] regulator: rk808: Use write-masked is_enabled for RK806
 LDOs
Message-ID: <cc3c128c-8e16-4eda-ad4c-2c45f2c70bce@sirena.org.uk>
References: <20261225-b4-rk806-ldo-is-enabled-v1-1-87e33e2ce3be@vip.qq.com>
 <ay8B7eWYmNs_wHuF@saturn>
 <tencent_660D88991E79098FC13A759ACFFFBBDC640A@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="jnEGB2yvlixi7liZ"
Content-Disposition: inline
In-Reply-To: <tencent_660D88991E79098FC13A759ACFFFBBDC640A@qq.com>
X-Cookie: Phasers locked on target, Captain.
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


--jnEGB2yvlixi7liZ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Dec 26, 2026 at 12:33:46PM +0800, Ruiqi Liu wrote:

> Mark, would you prefer a v2 dropping Cc: stable@vger.kernel.org (with
> Sebastian's Reviewed-by added), or would you rather drop the Cc: stable
> tag when applying?

Please send v2.

--jnEGB2yvlixi7liZ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazBcNgAKCRAv73Ows9A4
iTDsAQDfNiwECqYredWAXAIRUw2P8JVtwVi2Rj2Fw/cvTzfeUgD+NSdmWuNaYC7o
DCDx2X82sjrgQJ5FkmFGvXjCl4GtQAc=
=/rBK
-----END PGP SIGNATURE-----

--jnEGB2yvlixi7liZ--

