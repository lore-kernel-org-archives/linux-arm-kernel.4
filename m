Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BAA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 22:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w4v9NmpI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MG0ibubi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rnlKExP0gqj2vOJzn/jRRv8W1Wqe1lKoekthNzFAh4M=; b=w4v9NmpI8PmK02
	mEIQ/0V8FFwtJK/wAuD2BZqb34nGjRARoDEaVt3+HgN2r+WtCyKvzH5O9EJUIIwE7qvroGjlw6U6W
	8WubLn7AWEGiGkq7j6DuOKQ5kKP4my0ijjSdd5E1Md0YfVjx5eVwPLVbAVoiQ2dz8vF85via+awyN
	W3RBIXABg2Xdk0eH1Kfg5veSq1p/54JAjOmDcwHYtEc0LGoVSRm3yvsenoXCAjwBZSSbkEWrEI2pm
	Ax7QUMNODt3zqCB34ex1JFmU6zht7Tj4J3xRLtbp711oNfnvCL5nBaMhZVEXx3WGMjwXY4r7yWJJ5
	46Q5H0bZRqIqbuKk3fJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWDw-00000009Xy4-2vaU;
	Tue, 01 Dec 2026 22:21:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWDp-00000009XxU-3X75
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 22:21:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F147761B5F
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 22:21:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E8591F00926
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 22:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796163672;
	bh=rnlKExP0gqj2vOJzn/jRRv8W1Wqe1lKoekthNzFAh4M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MG0ibubiP6qHdQ/ZyUYOkQ8VzLKeU9f0pqWlZ3QghTM22SCYdClOXDmN2+65FUixO
	 IgmR8Ny64U3o0F5WMaNGXImL/Bk+htvNE4rxdnTWygKoKQ4FRIVEU4qQ7QUO3XUcic
	 /Esk71oPkc3dViYp0D78p6v02cbWdFnyXsIIriIex1qW1fON7svdlezq1ls4FrPT7p
	 bm7iZEhal5VFaQzOHs0qAjgGfHgPw53etylcR4UQyjWiVK8i+mX8oib6QreG8vUheC
	 yIIh0DQ2IL6jDz4byQBDNdMAyoDIYph076OmFz+5rnDqTuGJdGye7S8bN4X0ePA7df
	 LdUhmQLMN3q2A==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c148d4dbfbso10344972e87.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 14:21:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE13rIJ8NAsKO4TW8PmZznNlP+6E/ibHKPaYJjoJBqdM+WIjSJvweC11k8nc8rB2JKvWk1+eUCScsn0XSBgQr7R@lists.infradead.org
X-Gm-Message-State: APuU4Z84SxZ98ipGIZxXx96aHakBb3VTjK527AeDzjmk5inY5jqRNAll
	x9zlHhAZwKu/rNo708WKJgc8sg6I0wtqP0VqNACzHaApOC3S36niJG1mq7cyRdjoUh8NeSfQ5ga
	WsrxRycJCmGCNZLOVLqjWJHgJrKYoSp8=
X-Received: by 2002:a05:6512:1282:b0:5c3:3e1f:54a4 with SMTP id
 2adb3069b0e04-5c33e1f5582mr6441379e87.27.1796163671412; Tue, 01 Dec 2026
 14:21:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124-b4-initial-upstream-candidate-v1-0-0cb9bde1bd30@arm.com>
 <20261124-b4-initial-upstream-candidate-v1-13-0cb9bde1bd30@arm.com>
 <179559694752.14607.4218343265884065337.b4-reply@b4> <1757ee89-1c08-49d6-9a85-e9b516c889df@arm.com>
 <CAD++jL=3P5C6e8Vrpq5M5OkXawyS8zfxVPzG0=v3KAtte0SnPQ@mail.gmail.com> <20261201221002.GA321099@killaraus.ideasonboard.com>
In-Reply-To: <20261201221002.GA321099@killaraus.ideasonboard.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 23:20:58 +0100
X-Gmail-Original-Message-ID: <CAD++jLmr=NRkjQnzzdZrkg6XWBGAyiUG2FwMntyAgJihermBFA@mail.gmail.com>
X-Gm-Features: Aa3M54rOEzAEVka5Wx7Axey6xpENgv0tjnkQJMl6nadGAJoSmaHdzKeoKGN9dPQ
Message-ID: <CAD++jLmr=NRkjQnzzdZrkg6XWBGAyiUG2FwMntyAgJihermBFA@mail.gmail.com>
Subject: Re: [PATCH 13/24] media: mali-c720: Add Mali-C720 ISP driver
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Anthony McGivern <anthony.mcgivern@arm.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Nayden Kanchev <nayden.kanchev@arm.com>, 
	Konstantin Babin <konstantin.babin@arm.com>, jacopo.mondi@ideasonboard.com, 
	kieran.bingham@ideasonboard.com, dan.scally@ideasonboard.com, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Rob Herring <robh@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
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
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 11:10=E2=80=AFPM Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
> On Tue, Dec 01, 2026 at 07:40:41PM +0100, Linus Walleij wrote:
> > On Thu, Nov 26, 2026 at 4:54=E2=80=AFPM Anthony McGivern wrote:
> >
> > > Although the documentation mainly discusses hotpluggable devices,
> > > our device is not hotpluggable, so this is primarily to handle
> > > the case of an explicit unbind, for example via sysfs. This was
> > > added for completeness, but I would welcome guidance on whether
> > > supporting this case is necessary or whether we should simplify.
> >
> > I think you could simply set .suppress_bind_attrs on the device driver
> > to make the AI review tools stop complaining about this.
> > It's probably best since unbinding is not intended.
>
> I don't think that's a good idea. The next logical step would be to drop
> support for unbinding of all platform devices to work around stupid
> fuzzers and review bots. Unbinding is a useful feature during
> development (and even in production in virtualization use cases).

OK good point, I never used it but I might not be very typical.

Yours,
Linus Walleij

