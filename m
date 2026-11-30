Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CF4606A337
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 22:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dRVPoqGX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gs2QH8Xq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9tDjbMb/bfdjcwJjMZFbNsBNxygkSMe4hLF66c5leBI=; b=dRVPoqGX/3dVyk
	80IHZtbAZfguASB3zkW7aevk9E+zZlS+eNp1Hqgfl/J7YuxviwB85imAUA8MQoakOWeiynz0wXM9Z
	xcjBwRuVWiGTIhoSpILsoTKNMm1uuKq6xVcvsQLBeitmRpdMCzzM3vZ+X2b/JovdYGlHXEwndRFNc
	UwBwLM+w4S99gZS0SZNvaWk58sUGkulTNRxwMsuJmHP7xxCh2BezysL+9GZ5Y1OVnl0xzrHg9818v
	FNfzvZ9MBJOMLlPVLAYwCtWLUB8RDgigOEhnikxSAOVJO12Ww771IEiTgd0dng4muTrwUPJwWL7mK
	YErDMxStPhG776RKveTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9S7-00000005wgR-21kk;
	Mon, 30 Nov 2026 22:02:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9S6-00000005wgK-2Yy3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 22:02:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D4E3461172
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 22:02:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 559361F00929
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 22:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796076145;
	bh=9tDjbMb/bfdjcwJjMZFbNsBNxygkSMe4hLF66c5leBI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gs2QH8XqTD0TZwm1IHqj4un6OyZ0bSsMbsBsvvaisNtl9akntJiUFyHYyAzXvCtGZ
	 PhZR0CMf2FRVHDLrYxLGnI52UfPSdrxTWJ1z2zXaDWm3abKPZlwjKKbbCQ/SB71RlO
	 RvuO3MMkE/Jemi9TbJ083RCK2RAgbOSEo1fKLtJbVxdt8IWqE1mqmArfkeczJkBZFd
	 DWIeqFVYQtUl7Gn9hI1uvZDoNij6R8QRIQwKPRX7sVPiufoC8CthioqcEEgGl2cyiN
	 YpQFNErkg95gYdxLpZpxtip6dESd3ENGS/bQjrAH/5xTJ4WDoMMMH+Kcc66xB22+RE
	 XzYzvDSXAbJ4Q==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c102ad8420so5745837e87.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 14:02:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFHvJw/yr4v159hGKWRbT+e59IeImnfXsmkNkoo/Y29qonqx7heDHyR/5hvvxRt6Btqp+zpzJNbDreu5pAZRqiQ@lists.infradead.org
X-Gm-Message-State: APuU4Z8v6r1vpAL5d46igoPorwZXk2ze8tpwHjuO7QORm/Mf0y7LhGkB
	a8SGmh6qFp1tkQBlHP52voqITcYFieRSl1dV8zqI1TzaC4hak9kQfnkOHrFV8PSv1bqOGc0o93m
	O7pQYaQGXiKUYzmzKS9IoXDF/Vgxwq5A=
X-Received: by 2002:a05:6512:23a4:b0:5c1:ac31:b0fb with SMTP id
 2adb3069b0e04-5c1bc686702mr10210834e87.2.1796076144108; Mon, 30 Nov 2026
 14:02:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123-clegoffic-pinctrl-scmi-gpio-v3-0-d61f039be008@baylibre.com>
 <CAD++jL=GRrzWy9p43FqK4WXDiTVpP_0n8sxj698csiCaA6mJ+g@mail.gmail.com> <20261126-maroon-bettong-of-energy-455a9b@sudeepholla>
In-Reply-To: <20261126-maroon-bettong-of-energy-455a9b@sudeepholla>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 23:02:12 +0100
X-Gmail-Original-Message-ID: <CAD++jLmprmY66-AcAXHEn5_6i4ah_LCqRQ16NiznE5pfFhrFng@mail.gmail.com>
X-Gm-Features: Aa3M54q2MrUWK7oMlkGfpUBBo04gro8ddGDx1DXvyC8mH-NPEthnLSsvcbwK8XI
Message-ID: <CAD++jLmprmY66-AcAXHEn5_6i4ah_LCqRQ16NiznE5pfFhrFng@mail.gmail.com>
Subject: Re: [PATCH v3 00/10] pinctrl: scmi: fixes and GPIO function support
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
	Cristian Marussi <cristian.marussi@arm.com>, Peng Fan <peng.fan@nxp.com>, 
	Oleksii Moisieiev <oleksii_moisieiev@epam.com>, Andy Shevchenko <andy@kernel.org>, 
	Dhruva Gole <d-gole@ti.com>, Bartosz Golaszewski <brgl@kernel.org>, arm-scmi@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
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

On Thu, Nov 26, 2026 at 3:03=E2=80=AFPM Sudeep Holla <sudeep.holla@kernel.o=
rg> wrote:
> On Wed, Nov 25, 2026 at 07:52:31PM +0100, Linus Walleij wrote:
> > Hi Cl=C3=A9ment,
> >
> > On Mon, Nov 23, 2026 at 4:21=E2=80=AFPM Cl=C3=A9ment Le Goffic
> > <clegoffic@baylibre.com> wrote:
> >
> >
> > > Cl=C3=A9ment Le Goffic (10):
> > >       pinctrl: scmi: report an off setting as not set
> > >       pinctrl: scmi: refuse an inexact drive strength in milliamperes
> >
> > I applied these two as fixes, waiting for someone else to pick
> > the firmware patches (or ACK them).
> >
>
> I have moved the all Arm generic firmware drivers under drivers/firmware/=
arm
> (as you can see in -next). I can pick up 3,4 and 9. If 10 is the only
> dependent change:
>
> 1. Can it wait for v7.6 ?
>    or
> 2. Would be prefer to have a branch with the code moved shared as baselin=
e ?
>    (so that you can take all the changes together for v7.5)

(2) is easiest, we usually call it an immutable branch.
If you make a branch based on v7.4-rc1 and apply these patches
on it, then merge it into your firmware branch for-next/soc and offer that
immutable branch to me so I can pull it in too, that'd be great.

This way both our trees have all the prerequisite patches with
exactly the same commit IDs.

Yours,
Linus Walleij

