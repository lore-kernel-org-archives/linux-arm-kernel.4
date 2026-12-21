Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38659606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 15:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sY/k/9sB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRt/wJh+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nIyoy01PNmyI3hCv74UhEdscF4PgbRRX3qk6uWWz6so=; b=sY/k/9sBHXw+KocHJ0KNrObxkb
	niCAocyJZVYMNr7h2Nj50hTfI1d+4ehb5OngX7Z18JIPXYzE9HZ9ZaOdf8/PyynGpBzTnqe7J+xK4
	KBRAo6Ap7GxCIMuVEzIyAXBcYcV8YQY+xfK8ymVJgasvRdYsHEnTcPDuIhakLnEU3JNQQaeZ8anF7
	Jb897p26l5GvDT63A3frXNRsvh15AG6FcqOWKtTaNssrbVnUvXXqlM/vT+vZuN2n1r4d8+E6Jsc0S
	JaUriKTeiHTkOG8zEHHiZGWWGFMmzb3jgM4c9E1j2Y22jEI5rKPQuD0h0EVUQn+imfPIaKeeSLpCi
	obI8RoYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xff86-00000008M6Q-1BcF;
	Mon, 21 Dec 2026 15:16:50 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xff84-00000008M68-440Y
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 15:16:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 59DC84227C;
	Mon, 21 Dec 2026 15:16:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B060A1F000DA;
	Mon, 21 Dec 2026 15:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797866208;
	bh=nIyoy01PNmyI3hCv74UhEdscF4PgbRRX3qk6uWWz6so=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LRt/wJh+upB3M6Ct7zPJRO0sJN/Y8YUxt7wQGzdGRVoX5mj87z4Ne3JyZlOJcOqmy
	 B+8DvgiAxIBi758qR2lBcQUEvLLPWa6lJOfVRi+1IFPH5MH4f2kj4zFIsMjfDzdx8k
	 8aqRmFo9/TOghRnomwcNthOh6mcz4894KEK6HaS29V/LHF8Ce+J4oLUinll/cflGW2
	 0u/5BOig7ceURXFJ+B/e0SfxiqGG1LjpVK35kQf/0sNbpE7oIk8r3ymzrTieanRt93
	 tKhD4IN2uErnGFnwQMQ8KnwlP8eONBfgAZTSvL1rUfGdvMoGWrptFDIAq1tYkQwJJC
	 FKz6CTiGHpcxA==
Date: Mon, 21 Dec 2026 16:16:45 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Mateusz <matjss3346@gmail.com>
Cc: krzk@kernel.org, alim.akhtar@samsung.com, peter.griffin@linaro.org, 
	linux-pwm@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pwm: samsung: keep the output running after a polarity
 change
Message-ID: <aylBqVHXFdx9t_18@monoceros>
References: <20261220221714.982616-1-matjss3346@gmail.com>
 <ayjZcIqAa4DD2QzZ@monoceros>
 <CAHuHQG1Z5Xf8d_zAsPMd5K0Mk1R=vqBFmLi_9ziEyO0yjLzbsw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="a5lngma4iugusm52"
Content-Disposition: inline
In-Reply-To: <CAHuHQG1Z5Xf8d_zAsPMd5K0Mk1R=vqBFmLi_9ziEyO0yjLzbsw@mail.gmail.com>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--a5lngma4iugusm52
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] pwm: samsung: keep the output running after a polarity
 change
MIME-Version: 1.0

Hello Mateusz,

On Mon, Dec 21, 2026 at 01:10:54PM +0100, Mateusz wrote:
> > > $An AI assistant (Claude) helped to find the bug, write the patch and
> > > test it.
> >
> > Did it help hitting the bug, or only fixing it?
>=20
> Only fixing it. Rani Hod hit the bug with an oscilloscope while testing
> the PWM support for the SF21 in OpenWrt. The assistant found the cause in
> the code, wrote the patch and tested it on the board. So my sentence was
> misleading (and the "$" in it is a mistake of my script). If you want to
> change it when you apply the patch:
>=20
> Reported-by: Rani Hod <rani.hod@gmail.com>
> Closes: https://github.com/openwrt/openwrt/pull/27465#issuecomment-789513=
1898
>=20
> An AI assistant (Claude) found the cause, wrote the patch and tested it.
>=20
> I can also send a v2 with that. The next merge window is fine for me.

No need for a resend. I updated the commit log accordingly. See=20

https://git.kernel.org/pub/scm/linux/kernel/git/ukleinek/linux.git/commit/?=
h=3Dpwm/fixes&id=3D9fc2e359e62c7ec5712215a280cf4e01eeee3d9c

Best regards
Uwe

--a5lngma4iugusm52
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmspQtsACgkQj4D7WH0S
/k50bAf9Gpx5fUzDGeGm5YzmnkU3LTURnlkxl1/ml2Q4vidKUdHHkhlj4we5GDq1
0l280xBc4P0ATfWtBfxhbEzhy/fCBqrjluJP+LTXT3QBlumEmYkjC+mWlrM14TSf
BmXjSdEH3PlIwES9YhFZVH83Bjhd2twuKB6JxjbFqHQbf42mTfwPqGvO47yTlR0Z
eqMd4k5Yaqw9BImmmM4ltT2e5rI/Rf+UuXi0B668T7OYao0QzlRTJx554N70pZAI
MFbgvHKhNAeqa9Us2I+CM+sk2G6I7CZTAcl8D+iQ4Iq6rgBQuZ9kS/NjmL5rS92f
E5g+KLDYg3Nv3Onsd6ns6iQDM+cfVg==
=kXWT
-----END PGP SIGNATURE-----

--a5lngma4iugusm52--

