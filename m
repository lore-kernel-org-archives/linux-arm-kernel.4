Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C23B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 13:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sw2W4qFF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JsQlDdJjuhgVZKFXwnO28nR6+Jx9y0+XAOZXGWgHS0A=; b=sw2W4qFFSOk4fje/Ulzmo4CZ3A
	qFFTOG8F8Ye0Ai1/HUZI5WtNZ4k+0+7tDPAV5KQfsspUuZ2lj024QhhOopz73IVwyruhQ7l3WQmFV
	5l2cPQu66ntvlLNSTWm6wr4/jTBaEECcekwbSjhbWughkhK87sfs9ZwhFRrcVOK+R/jliHCtIbsuu
	Lw8q0ygQCe/ty1d8p9F/Ok8a0BqOI0iK7FPg1aot8O//crl6KSnJ0CEGMRm2w5LxrbAsyVZD1Q40t
	EmaudKHEKpTfjeSIs5WF0IJ9ulNxmzWJTQPH1NnlkMiFz6vc8Yx6alcmcBwz6HWklXnAUXsvjJwKt
	lcfHMUvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfzxy-0000000Akv2-02mY;
	Tue, 22 Dec 2026 13:31:46 +0000
Received: from leonov.paulk.fr ([185.233.101.22])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfzxu-0000000Aktw-0C7Q
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 13:31:44 +0000
Received: from laika.paulk.fr (12.234.24.109.rev.sfr.net [109.24.234.12])
	by leonov.paulk.fr (Postfix) with ESMTPS id D8BED3700F72
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 13:31:36 +0000 (UTC)
Received: by laika.paulk.fr (Postfix, from userid 65534)
	id DDD51B91E88; Tue, 22 Dec 2026 13:31:35 +0000 (UTC)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Received: from collins (unknown [192.168.1.1])
	by laika.paulk.fr (Postfix) with ESMTPSA id EF1F2B91E87;
	Tue, 22 Dec 2026 13:31:34 +0000 (UTC)
Date: Tue, 22 Dec 2026 14:31:32 +0100
From: Paul Kocialkowski <paulk@sys-base.io>
To: Lorenz Barta <lorenz.b.barta@gmail.com>
Cc: error27@gmail.com, gregkh@linuxfoundation.org, jernej.skrabec@gmail.com,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev, linux-sunxi@lists.linux.dev,
	mchehab@kernel.org, mripard@kernel.org, samuel@sholland.org,
	wens@kernel.org
Subject: Re: [PATCH] staging: media: sunxi: cedrus: align arguments with open
 parenthesis
Message-ID: <ayp7tLLkgjOO_1Ai@collins>
References: <ayp0xSla3hptcnmS@stanley.mountain>
 <20261222132249.54344-1-lorenz.b.barta@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Mknn19NWDrFVbLWd"
Content-Disposition: inline
In-Reply-To: <20261222132249.54344-1-lorenz.b.barta@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_053142_266158_0B7B38A0 
X-CRM114-Status: GOOD (  16.72  )
X-Spam-Score: -1.9 (-)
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

--Mknn19NWDrFVbLWd
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

Le Tue 22 Dec 26, 14:22, Lorenz Barta a =C3=A9crit :
> On Tue, Dec 22, 2026 at 04:01:57PM +0300, Dan Carpenter wrote:
> > On Tue, Dec 22, 2026 at 01:39:43PM +0100, Lorenz Barta wrote:
> > > Align multi-line function call arguments with the opening parenthesis=
 in
> > > cedrus_device_run() to match the Linux kernel coding style. Some lines
> > > exceed 100 columns due to long V4L2 control macro names.
> >
> > So, you're just exchanging one checkpatch warning for another...  The
> > original was better.
>=20
> Hi Dan,
>=20
> Thanks for the review and the explanation. That makes sense =E2=80=94 I w=
ill
> drop this patch and avoid trading checkpatch warnings in the future.

Yes honestly this was done on purpose. The single-tab align is a lot
more readable than parenthesis align.

All the best,

Paul

--=20
Paul Kocialkowski,

Independent contractor - sys-base - https://www.sys-base.io/
Free software developer - https://www.paulk.fr/

Expert in multimedia, graphics and embedded hardware support with Linux.

--Mknn19NWDrFVbLWd
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEAbcMXZQMtj1fphLChP3B6o/ulQwFAmsqe7QACgkQhP3B6o/u
lQzzTg/+N5BHRHfnwHfXlJMBekLaeM51zDxRqNuT+0aj0YkxPN2lkBhGgjQarWnj
TNClAdR6QPycBpr+5QuYWoy6OYXmZnngVxg5ToUoW5CzEpxnN7Pxx3vDgyxbwSt2
QEeXFkTz6H9CtIgREdZXtEwgxagdeD2TbRvdV78bZqeZZqyCNCfuOXlfGRbERWco
qabppNR+1relKLu0YdwYERDTXvJEp7FsvWvD/kc2MX+p1mvZt6qUX+Sk4jxdV2R0
dhB0sS43jqhQpCJVtkbT3968ZYJ2Pl1Vi7ekToaJ/iv/nG+O7DElPoYAV8VP4QW/
xMrdK2TFo2C+ljBMX95PUJQSpTp0oBWdPYWdtvncyiUqPPlfbvW8mmXkE07/S2dE
5Zq10EThDPbPTiV2H1fZduB8g7sRurVKs9qykJG0OKKuUmBC1Pb5xelEed1c9DZ0
ifS4EyGvLuEY3vMWyo/rDuKFgQusZdpRsdfGXB9SuCUkHjaIiiUH0rfX6ODnIH0a
uGNmd+sINLobnaN5W18163UctrA6wh4zRNyJpNXkp03Wi/4WqPx1wpoU61zGINuQ
IYSgI7ICI27RsSeeLwd81H3Zzo5quBDCuo6acS4Nb1C6dkAM5tOCkmu6YKG7C/qI
Vg7c9C5cKCRzHeuIYzPTdZ4cNNll7F9YgvPWoJ2RRjN/cfWdHfY=
=sm+a
-----END PGP SIGNATURE-----

--Mknn19NWDrFVbLWd--

