Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F272606A339
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U4Hcg2q0;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=GGbXONsX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fJXtsqJsg0KtDIgzoCv4AuoZ6pWzV62KP9/46GgGu2w=; b=U4Hcg2q0eQnqOyCNLcSFLQO0TE
	8ej0vsmgfMCUxk/afpIITc1bdNodcUM/L6qhgC/0McwvOUg9dSZaMsG1KW2SNCSYV/7dhS4nrLjDz
	RRoHC66/1wTM9iR7Mwy5t5ocekxZg17Ruo9DJDLknhq/Vu7eOs04nnvN6j+vzhA0S/ivjo0PPRs3p
	InmZMJALdiZAKf+qeFXVl9cFgDF//YU+BGVXoM/fRIouFQM80OVqhFqQtgiSxUQrCq8lJKs87e9oQ
	8La4KUeYyQOq+RpflkS2u0nG6UBI5NNyYt0mRpgMNiy+ngFop4YuZUQZqBLMPun8UDFI+dnvIfXak
	71Rlacsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8T0-0000000F4x2-1FE1;
	Thu, 03 Dec 2026 15:11:26 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Sw-0000000F4wI-2ifV
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:11:24 +0000
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2804120071A;
	Thu, 03 Dec 2026 16:11:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796310674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fJXtsqJsg0KtDIgzoCv4AuoZ6pWzV62KP9/46GgGu2w=;
	b=GGbXONsXVtkDaJSK3tFmaI5d20bfCEgXleZYm+sogxfHbggtW2mU2+aHQcBw1CNtVcJADS
	QBHOVuXbDbAbf274PreWP8WCbvmhnfEc5gLZfMYlbH1iZ7fKgqqQryOsBW2zEO4pxJK6zq
	xkmFEJ4yQ+oXhMh9mNdeI8Sp7uJ+RslHVNdMeQnE7TTGCyXHvkQF1p77FPaZDe29qDJcaV
	hW6REjJ9Af+NZgE66ND6RWIXZ9VnprNp8lN+kr6tewMvBR1qCyts1ED3UPSCplxaQFGXEb
	qTfPfkAhVeCayrXQKGILjo0ACRAiS0R2Ms4TzQ7AYGXsdH6LJyCByAlP/XTqXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796310674;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fJXtsqJsg0KtDIgzoCv4AuoZ6pWzV62KP9/46GgGu2w=;
	b=OU9QbArv8CAW++O6Wlgp4LNGT6qbfw+GVPElv7B/O93eTlMvxBD7VrftfyJ/S6SStugKDJ
	xS39qNvbZNNlqWkBj9109KDl3i2FodjRkxcf61WRjqHJ8ZU2ZdjvwWO89IYPjZdpJ7DpdV
	yUvFfTvrhXytUJNy72dQCppTeExLmvDfo93nMCBaKqtvmaPuuNotbVl0AQB9VLuOa6Sb5O
	I/Q8dljmYVFWo0hPHc8EC8d9t32vdhtN8f4zmu5tXCVZkv2NB2RIrmIeMnVSp7WvlZo2Xl
	desAt2zw4jDdPfQ1gkbpYAh4PRcMyc/8Hk1+sl39eXoWRwzykXIGZHoHmy9/Nw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796310674; a=rsa-sha256;
	cv=none;
	b=HZ2kI04usKe5pYw0rpT0BcYkgoDPCUH74DYPMywEJKo8JydYa5y4ZR6RC7PBrr0KkxaK7k
	/d4dpuhHm9xX3JlrcsI63XoRJd9Qx3aIxtF0LS5MQmpdrc92B57sKJTakr77BpMnlRpAWc
	5CbcM2jcgElBQNITqohzyFstWB2ojkyCDn+NZm3GNd8gQsO5qK2bmKzzd2zekBlXzhbsRj
	51sa+YhS9ENyLO+GMemlCC+d1lej9mMfHG6q2DlIVK45b9hbZ99QY97beg5cRGUsv0cODy
	f5ELhzCt8W78AzXpM1R43pMUKbOuvaZQ5+2ZtvISfvtm5fIY4oQw5nIx3aCEKQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
Message-ID: <28907f7771b114d200baca6dec48d171fe54e0cf.camel@pengutronix.de>
Subject: Re: [PATCH v3 07/13] reset: add Synaptics SL2610 reset controller
 support
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Jisheng Zhang <jszhang@kernel.org>, Richard GENOUD
	 <richard.genoud@posteo.net>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon	 <will@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Sebastian Hesselbarth	
 <sebastian.hesselbarth@gmail.com>, Stephen Boyd <sboyd@kernel.org>, Brian
 Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Linus Walleij	 <linusw@kernel.org>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, 	linux-arm-kernel@lists.infradead.org,
 linux-clk@vger.kernel.org, 	linux-gpio@vger.kernel.org
Date: Thu, 03 Dec 2026 16:11:14 +0100
In-Reply-To: <axFLENpRAYMS7omd@xhacker>
References: <20261130170352.12853-1-jszhang@kernel.org>
	 <20261130170352.12853-8-jszhang@kernel.org>
	 <cebd31b1-a246-4c58-8a97-f784a0c612dd@posteo.net>
	 <axFLENpRAYMS7omd@xhacker>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_071122_837040_3A434CCA 
X-CRM114-Status: GOOD (  28.10  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Do, 2026-12-03 at 18:57 +0800, Jisheng Zhang wrote:
> On Thu, Dec 03, 2026 at 10:29:02AM +0000, Richard GENOUD wrote:
> > Hi Jisheng,
> >=20
> > Le 30/11/2026 =C3=A0 18:03, Jisheng Zhang a =C3=A9crit=C2=A0:
> > > Support the SoC and MCU reset controls exposed by the SL2610 system
> > > controllers. Match the MFD-created platform devices, use the parent
> > > syscon regmap and register each reset provider against the parent DT =
node.
> > >=20
> > > Handle both pulse resets and sticky resets with assert/deassert contr=
ols.
> > >=20
> > > Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> > > ---
> > >   drivers/reset/Kconfig        |  13 ++
> > >   drivers/reset/Makefile       |   1 +
> > >   drivers/reset/reset-sl2610.c | 224 ++++++++++++++++++++++++++++++++=
+++
> > >   3 files changed, 238 insertions(+)
> > >   create mode 100644 drivers/reset/reset-sl2610.c
> > >=20
> > > diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
> > > index eda9c698a95f..981d3ec29595 100644
> > > --- a/drivers/reset/Kconfig
> > > +++ b/drivers/reset/Kconfig
> > > @@ -358,6 +358,19 @@ config RESET_SUNXI
> > >   	help
> > >   	  This enables the reset driver for Allwinner SoCs.
> > > +config RESET_SL2610
> > > +	tristate "Synaptics SL2610 Reset Driver"
> > > +	depends on ARCH_BERLIN || COMPILE_TEST
> > > +	depends on OF && HAS_IOMEM
> > > +	depends on MFD_SL2610_SYSCON
> > > +	help
> > > +	  Support the reset controllers in the SoC and MCU system control
> > > +	  blocks of Synaptics SL2610 SoCs. Both pulse and sticky reset line=
s
> > > +	  are supported.
> > > +
> > > +	  To compile this driver as a module, choose M here. The module wil=
l
> > > +	  be called reset-sl2610.
> > > +
> > >   config RESET_TENSTORRENT_ATLANTIS
> > >   	tristate "Tenstorrent atlantis reset driver"
> > >   	depends on ARCH_TENSTORRENT || COMPILE_TEST
> > > diff --git a/drivers/reset/Makefile b/drivers/reset/Makefile
> > > index 489fafd6bbe3..d28276a4f2ea 100644
> > > --- a/drivers/reset/Makefile
> > > +++ b/drivers/reset/Makefile
> > > @@ -42,6 +42,7 @@ obj-$(CONFIG_RESET_SCMI) +=3D reset-scmi.o
> > >   obj-$(CONFIG_RESET_SIMPLE) +=3D reset-simple.o
> > >   obj-$(CONFIG_RESET_SKY1) +=3D reset-sky1.o
> > >   obj-$(CONFIG_RESET_SKY1_AUDSS) +=3D reset-sky1-audss.o
> > > +obj-$(CONFIG_RESET_SL2610) +=3D reset-sl2610.o
> > >   obj-$(CONFIG_RESET_SOCFPGA) +=3D reset-socfpga.o
> > >   obj-$(CONFIG_RESET_SUNPLUS) +=3D reset-sunplus.o
> > >   obj-$(CONFIG_RESET_SUNXI) +=3D reset-sunxi.o
> > > diff --git a/drivers/reset/reset-sl2610.c b/drivers/reset/reset-sl261=
0.c
> > > new file mode 100644
> > > index 000000000000..dc55a05d29d8
> > > --- /dev/null
> > > +++ b/drivers/reset/reset-sl2610.c
> > > @@ -0,0 +1,224 @@
> > > +// SPDX-License-Identifier: GPL-2.0
> > > +/*
> > > + * Copyright (C) 2026 Synaptics Incorporated
> > > + *
> > > + * Synaptics SL2610 reset driver
> > > + *
> > > + * Author: Jisheng Zhang <jszhang@kernel.org>
> > > + */
> > > +
> >=20
> > [...]
> >=20
> > > +
> > > +static int sl2610_reset_assert(struct reset_controller_dev *rcdev,
> > > +			       unsigned long id)
> > > +{
> > > +	struct sl2610_reset_priv *priv =3D to_sl2610_reset_priv(rcdev);
> > > +	const struct sl2610_reset_cfg *cfg =3D &priv->cfgs[id];
> > > +
> > > +	if (!cfg->sticky)
> > > +		return -ENOTSUPP;
> >=20
> > Prefer EOPNOTSUPP over ENOTSUPP
>=20
> The reset core use ENOTSUPP, so I follow its style.
>=20
> Hi Philipp,
>=20
> which do you prefer?

I'd prefer ENOTSUPP for consistency.

I'm not against transitioning to EOPNOTSUPP, but that should also
include the reset core, the reset-simple and reset-ti-syscon drivers,
and all callers that depend on the specific error code, such as i2c-
rcar and stmmac.

regards
Philipp

