Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D2B9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oUJgxLmZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WyNgLxW6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xJWRLSEByigqbwDnp/Y9LKeBZ0zWtUmfsQEgs0Y4JdI=; b=oUJgxLmZiKkWBdo6ELX+MEJcoP
	QUD9MAQPDiNkV+VzpFLjhxBxu5Kp8gwiMyFBdFjhtkA/loss9IJfjQgmqxVGCnV4Z8g93VQe4MmUT
	yCj212iu/lDLZlZclzewQvggoM9FMFzSwRONmOz2PJofbY4yWz+WQI6E2sN5TsY1STh1nSaVFqAJo
	CuBTAvw7D1dt2C2npEX2TMZO0BC+H9gSVpVKuKzEMHvZBANRUc6T9rxYdi1MAOkiu+SE2LU0XqMcq
	Qx+7N+56rDXNjNmd2rFTlpXGYAGTl329YiSgI9Nl8RPPVCmsttPCBZeK/XgFwWPeD2uFF2ZnnKizY
	k1I3j59g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2Zp-00000001ADy-0bKs;
	Fri, 11 Dec 2026 15:30:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2Zn-00000001ADq-38g6
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:30:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D5BBA62F67;
	Fri, 11 Dec 2026 15:30:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D7211F01562;
	Fri, 11 Dec 2026 15:30:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003026;
	bh=xJWRLSEByigqbwDnp/Y9LKeBZ0zWtUmfsQEgs0Y4JdI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WyNgLxW6xJe8RaRtLhFgLP1vpTcNTWV1Bb5BV7ZOqiQfsu0YQ74WnwMGg/YTvo4rz
	 J+pk0kZA1EYrlxQ8oDWJh6SIfK10LBugCCi+RkrVT6Wj06WYz8ijBL7aguJaLx5W7d
	 P/bIN2qMTmU+pas+7HEde46xVR26QUbj5qbkG3Okczu8cZwobQrj2FhCfCgUO0mdAb
	 RZIrWMYzJY1UpXfq41KnFnaFj3yxqqyxghMRcrPRYyLiXXUPWMpddwFzv86EzyK0UE
	 mwZiJZSVmcEEfXQxZcjHztC5yT3aiTZ+EAi6tuBABplqPxvqQ7lA00J8tXiaNvKVSh
	 uUX/kiBuc/ttw==
Date: Fri, 11 Dec 2026 16:30:23 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Valeriy.Yatsenko@bshg.com, simon.holesch@bshg.com, 
	michael@amarulasolutions.com, linux-amarula@amarulasolutions.com, 
	Leonhard Hesse <leonhard.hesse@bshg.com>, =?utf-8?B?TcOgeGlt?= Pedraza Padilla <maximpedraza@gmail.com>, 
	David Airlie <airlied@gmail.com>, Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Marek Vasut <marex@denx.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Simona Vetter <simona@ffwll.ch>, Stefan Agner <stefan@agner.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 4/6] drm/mxsfb: Implement hw state readout
Message-ID: <axwWzDCCK_OHmxZl@houat>
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
 <20261202103901.577431-5-dario.binacchi@amarulasolutions.com>
 <axlyHTzqvNwrLoRA@houat>
 <CABGWkvqoSV6c+Jc1jMxyLyGrW+DLw-3Nrm0xO8JXL_Y8y00svg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
	protocol="application/pgp-signature"; boundary="zkn4birumtkqahjo"
Content-Disposition: inline
In-Reply-To: <CABGWkvqoSV6c+Jc1jMxyLyGrW+DLw-3Nrm0xO8JXL_Y8y00svg@mail.gmail.com>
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


--zkn4birumtkqahjo
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [RFC PATCH v2 4/6] drm/mxsfb: Implement hw state readout
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 03:43:49PM +0100, Dario Binacchi wrote:
> Hi Maxime,
>=20
> On Wed, Dec 9, 2026 at 4:24=E2=80=AFPM Maxime Ripard <mripard@kernel.org>=
 wrote:
> >
> > Hi,
> >
> > On Wed, Dec 02, 2026 at 11:38:52AM +0100, Dario Binacchi wrote:
> > > +     /* The clock rate is rounded and may not match the one of the m=
ode */
> > > +     if (!drm_atomic_helper_sro_find_refresh_from_clk(mxsfb->drm, mx=
sfb->clk,
> > > +                                                      mode->htotal,
> > > +                                                      mode->vtotal,
> > > +                                                      &pixel_clock))
> > > +             return -EINVAL;
> > > +
> > > +     mode->clock =3D DIV_ROUND_CLOSEST(pixel_clock, 1000);
> > > +
> >
> > Why do you need to round things down here? the helper above should make
> > that unnecessary?
>=20
> You are right, a plain division is enough. Dropped in v3.

That's not what I meant, I was wondering why you were rounding down the
clock returned by the helper, but I just realized that it's because
mode->clock is in khz, when the helper returns a frequency in hertz.

Maxime

--zkn4birumtkqahjo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCaxwXCgAKCRAnX84Zoj2+
dveXAYCcmJX1dwTPqgo6te7FL9oeTa07Gyu4tPh2AORCrekwWKVhn3hexnq3uOyg
jkdVEU8BgKm5PGYM4GSoXUrPXAu5QGgMJc9UKmL4OzPvPgFB/TzjYYsyiaoQPi9V
8QXHpRuRmA==
=1gol
-----END PGP SIGNATURE-----

--zkn4birumtkqahjo--

