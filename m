Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC54606A6BF
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 11:52:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jYqsuYqd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+3lNdZp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fG84wS4rrNAhI6dltlBaFVdsQx7HALiqq7oTKYMZgfA=; b=jYqsuYqdyX0m3nAz0TPoFWh5oE
	Ct2NJROrlQF6R7muBO2mttBNLnaEPWT1kixfcyEJV6k2OTTB8L6AMbcEN8pI+K+5sJKXlJCfgns85
	NIrocnGXoLJI0d26it01Bl5SiByuR0qlidtGCcTDoUHZQANH2PvlRw4XEFmgA9KjQKl0A/7Lngjrv
	1+YUES0YRGXeGhmx2+u6v4vok4H+YaIvdED826wK52IIub1WbUTsq96u9zrAW/umhjVkeMDQJc3bX
	RO1jm/p2ECYDSz1H0O6T415mYAgEQWFpiCRCVkRNZz0VWEIQFYtAlWwRwTg7Fpqpl4r/phFcwre9e
	uk4B1cRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdR4Y-0000000AMml-3T7X;
	Tue, 15 Dec 2026 11:51:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdR4X-0000000AMmN-1zl3
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 11:51:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E67E643F07
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 11:51:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAD511F01565
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 11:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335516;
	bh=fG84wS4rrNAhI6dltlBaFVdsQx7HALiqq7oTKYMZgfA=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=b+3lNdZpgs8wR09N5EOnpATpf0EK4dfdVXsOUhQIa0vRo3mF7N0F4wEhFLb2paDDg
	 4oZGWXz878c/JGjH3qzQoIjmc6faBF+6KfH06TOt2RWBYncpwfepSLkL7DpGQSD4Oe
	 47zSNW+/IBstFwpYK8I+vPclNOzozzqCYQ+7eVw+rBZksRonxIn0Ktgfc+hlF3NYL0
	 vTGEV9ehcUkz5gd1T2u0F3ekzgbyLBDEcad5mN4IEVdvVHl08H6v3zAO9QJHV9Nsn7
	 9bw+TSq58TP9Rj8Ik+ISk0TL/MvpzN4IMRJiTXrYLaNBl34AgeXIAQjBixrpDE2+MZ
	 wsb9Kz9jwKafw==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so410278e87.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 03:51:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGe+ktt0OiegmdIqZ6/PiMxWvne3UNSOiG2Pd2VMGQ03giYAP6wTEC1BIZ4zlMHP0KwG0PV8Fb4fjURbB2anwZ1@lists.infradead.org
X-Gm-Message-State: AB4q+uF8eYY5j9bOX6gK76h2ohHKINnKYs4YYbUOp52Ig01D06XVlymQ
	9UWlg9Z+PfbVNi+LpqR6QPVqtqLgbHBGd6BLKE4Pyq9+u32aKc5s6POejnI/D5vXNo9J8NCZldJ
	R4w3mhHEOjY12mNZzL0jkMcOA1bRMi0A=
X-Received: by 2002:a05:6512:3d94:b0:5be:5222:5611 with SMTP id
 2adb3069b0e04-5c5189659bfmr2510018e87.39.1797335515273; Tue, 15 Dec 2026
 03:51:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
 <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com> <oYWO2mrqSriK2pQE3wW81Q@sntech.de>
In-Reply-To: <oYWO2mrqSriK2pQE3wW81Q@sntech.de>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Tue, 15 Dec 2026 19:51:43 +0800
X-Gmail-Original-Message-ID: <CAGb2v67tA2BOD6JaUXXHLFq9ENYKuVGbsSaa45ox5RKEhCsp8w@mail.gmail.com>
X-Gm-Features: Aa3M54psUsmJWBVsI66DLz0Ddcxhaz3iLPui1IXIlQ0z_uIyjDpC6F7sqs7zNjc
Message-ID: <CAGb2v67tA2BOD6JaUXXHLFq9ENYKuVGbsSaa45ox5RKEhCsp8w@mail.gmail.com>
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK 5B/5B+/5T
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>
Cc: Freimut Diener <f.diener@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 7:47=E2=80=AFPM Heiko St=C3=BCbner <heiko@sntech.de=
> wrote:
>
> Am Dienstag, 15. Dezember 2026, 12:23:12 Mitteleurop=C3=A4ische Normalzei=
t schrieb Chen-Yu Tsai:
> > On Tue, Dec 15, 2026 at 7:17=E2=80=AFPM Freimut Diener <f.diener@pengut=
ronix.de> wrote:
> > >
> > > Remove the DMA properties inherited from the SoC device tree
> > > to avoid unnecessary DMA setup for the designated serial console.
> > >
> > > UART2 is routed to the debug UART pins on the GPIO header of
> > > these boards and selected as the serial console via the
> > > stdout-path property in the chosen node.
> > >
> > > The 8250 driver deliberately disables DMA for kernel console
> > > ports, resulting in the following warning during boot on the
> > > ROCK 5T:
> > >
> > >   dw-apb-uart feb50000.serial: forbid DMA for kernel console
> >
> > You are pushing the operating system's decision into the device tree.
> > Doesn't seem right.
>
> Yeah, the description is about a kernel-issue that is not hardware
> related.
>
> Also it seems nobody has reported that UART/DMA/flow-control issue  [0]
> for the RK3588, so it seems they also fixed that nowadays?

There's also a crazy ton of 8250 patches on the list. I'm sure if it
hasn't been fixed yet, it will be.

> Heiko
>
> [0] https://lore.kernel.org/linux-arm-kernel/CAMdYzYpXtMocCtCpZLU_xuWmOp2=
Ja_v0Aj0e6YFNRA-yV7u14g@mail.gmail.com/
>
>

