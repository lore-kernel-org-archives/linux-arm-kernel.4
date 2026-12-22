Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F532606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 06:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3KRlJqaU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnT5F6KW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iUAI+qeMStiAlegE+w5FTrHTdFJWEbDP1APmK4+pKCg=; b=3KRlJqaUsq2NDQT0aP53QKM5YY
	+MfRLw1dETzpF8EctvOF3v7FhYOhLIdY82KvkDdrA32YAbGJD4PsMxx3fFT3TpALchYUYG7CUtQ+i
	hhxMzTELEnEFpz0VSHDKCclhVVj5U1i+jnA/NoRXrSvDfZTHt05eIYI89U7Bp9zD5Mxm+JBLYwfv9
	I0REI5XOzbPW4lVmxLH7MbmwcD4/FVB//hgUxOVv1Fkr5PWzT7c4meNPo/7kqvM5rW0AB/apMywT3
	az5oBezGjrujTzUlxVzGQTbNDTINdXKSwQQEoRCl1bGsF5bIvrGqotsEfxz4aZTbY/krpoZT5vozW
	YbF/FgeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xftgT-00000009rCz-3d9v;
	Tue, 22 Dec 2026 06:49:18 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xftgS-00000009rCt-0rIO
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 06:49:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A8F964462A
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 06:49:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FC701F00AC4
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 06:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797922155;
	bh=iUAI+qeMStiAlegE+w5FTrHTdFJWEbDP1APmK4+pKCg=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=PnT5F6KWzm0A8evNdznZqxvjYltAMEhVNbuXoB1yhRMowTJKViMsSYxM0fxkNCBM+
	 qD6hpcKQMA7iO9ho+Qw4pEcJLvR7YTy1Ygyzrd1mZgDjT/Pj0/ueUQxJPLhuYT+IwH
	 /DtGS7u2Z6RmVzM04Qkgn/6dmVTj0calNzfmGGG+a18O5EXBtdHtCMwyA68+tOAecW
	 OZdLRQrYiSxmwBSyuEIIffc0fhHmEmsF88vYMNn9SvM22970FYnPw+Y21W6U1DHfj4
	 MGCIlrMEMUUUL3SEvlaD80Na2zXJtXgErAgZKjJ3DfvV1BSSWhrQoMNVABSgnK6Ipi
	 CzmqEwiS40/6A==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c565597922so302718e87.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 22:49:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEslhskgL1VkZmbqR88a/hYaC/hpHrieOfhlYbOuZhFWs3LatTR4oYNlihX5GPbTNFbpcnXTe1w+1Dck8SdUjxC@lists.infradead.org
X-Gm-Message-State: AB4q+uEIKXV/UcvETlWQwsSoavG8qIxeo8pH04Hya8yoT3laOA8fRAa+
	aNwGuy1fAGYXdQdstAsAADcJ8UkpGH9JlOCu5sEFcHcjikgXtHMm5s+ZsT3w+U5oUr/bmdNf3+/
	79odqlXJYCL6r+eWgr/2y12yzu6b9D9s=
X-Received: by 2002:a05:6512:4017:b0:5c5:6d79:7a6 with SMTP id
 2adb3069b0e04-5c5a3cfdcf3mr242218e87.35.1797922153852; Mon, 21 Dec 2026
 22:49:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220222937.3460442-1-alastair@d-silva.org>
 <20261220222937.3460442-4-alastair@d-silva.org> <ayjgGTXc-0aznhDa@monoceros>
In-Reply-To: <ayjgGTXc-0aznhDa@monoceros>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Tue, 22 Dec 2026 14:49:00 +0800
X-Gmail-Original-Message-ID: <CAGb2v64pxzWX9Rt1HY=9=g35c1H6z8q3o1YD+L3SHcrWoGpYGQ@mail.gmail.com>
X-Gm-Features: Aa3M54rhHT4x862QejXeAOXXX3-cDDz21B2N8ZuwN6DQ1sRSWUmdC4tI6NiOSc0
Message-ID: <CAGb2v64pxzWX9Rt1HY=9=g35c1H6z8q3o1YD+L3SHcrWoGpYGQ@mail.gmail.com>
Subject: Re: [PATCH 3/4] pmdomain: sunxi: Add Allwinner A733 MSI-Lite power
 domain driver
To: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: "Alastair D'Silva" <alastair@d-silva.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Stephen Boyd <sboyd@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Junhui Liu <junhui.liu@pigmoral.tech>, 
	Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev, 
	linux-clk@vger.kernel.org, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: wens@kernel.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 4:20=E2=80=AFPM Uwe Kleine-K=C3=B6nig
<u.kleine-koenig@baylibre.com> wrote:
>
> Hello,
>
> On Mon, Dec 21, 2026 at 09:29:36AM +1100, Alastair D'Silva wrote:
> > +#include <linux/mod_devicetable.h>
> > +[...]
> > +#include <linux/platform_device.h>
>
> Please don't include <linux/mod_devicetable.h> as that introduces many
> definitions (and thus build dependencies) that you don't need in this
> driver. <linux/platform_device.h> already provides of_device_id, so you
> can just drop <linux/mod_devicetable.h>.
>
> > [...]
> > +static const struct of_device_id sun60i_msi_lite_of_match[] =3D {
> > +     { .compatible =3D "allwinner,sun60i-a733-msi-lite" },
> > +     {}
>
> Most of these structs use { } instead of {}.
>
> > +};
> > +
> > +static struct platform_driver sun60i_msi_lite_driver =3D {
> > +     .probe =3D sun60i_msi_lite_probe,
> > +     .driver =3D {
> > +             .name =3D "sun60i-msi-lite",
> > +             .of_match_table =3D sun60i_msi_lite_of_match,
> > +             /* Power domains cannot be removed if in use. */
>
> Is that something that the subsystem should enforce without every driver
> having to set this flag? Is this a good enough excuse not to have a
> .remove() callback?

I imagine many of the critical subsystems could have this set by default.
clk, pinctrl, reset, pmdomain, regulators, anything that hands out a
reference to a critical resource.


ChenYu

> > +             .suppress_bind_attrs =3D true,
> > +     },
> > +};
> > +builtin_platform_driver(sun60i_msi_lite_driver);

