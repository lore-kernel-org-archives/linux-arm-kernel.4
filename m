Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA69606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:33:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RI8Fspo0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5NadCYg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4weA8jKVp32KSCs+R7kTIRULXT6VLdAywhi2JtubKzw=; b=RI8Fspo0CxfHiK/vBMaRJ5ZHyb
	03WmvLCFaemo/da0INUFaYkwddeiRh6cqfnUJJwpwwjFwwLB8YbGKz0PW6FlFqMLoA/cOqjFyCJRP
	ADEmzmKsUmzR/h3ueHJ2WwNcTvWiPFCz5ltqROwhArXCG6s6D1k+bF5dMPcuz7eqDyANVVA/KJlrf
	wERYRap/0qi5sacbR49PkIUgZsyH6+XJe1XJCIRmRhtnAf7+3LF67y7+XQKkpcHRrfwj2KsGAw+a4
	JlHVgIwfR7sDeo4qgz1dpP4SyU5xRX0oHebtYSk9jwnUgjuYJRD/gOkx88GG+KdogUQVluhHYxx58
	5Kt7KHLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAfP-0000000Gj3F-47OL;
	Thu, 17 Dec 2026 12:33:04 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAfO-0000000Gj2y-1CbT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:33:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 58C7A62393
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 12:33:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F0AF1F01564
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 12:33:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510781;
	bh=4weA8jKVp32KSCs+R7kTIRULXT6VLdAywhi2JtubKzw=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=O5NadCYgUDSjQFqbiUZndaZp/p5MkTKgKhUoS9JXoVcCS9vm0w1J8nzY1W0h88n/J
	 paPV+obkxv8Tb78LJkxUPfGCzsvtfdA6O1/ikZoV5xRqLoKx1djsW2UyeQqXgC0TE9
	 1TvesIdiJvnCe7g1cCf/pV4YNY4kiAWmc5EecC9WQ5F/omgigeWdm9fmbEAXdHOLgH
	 2Y49Y6RevKvP2jTLk9XF0JmHqqMXKP5CunjJVFKLGvZdMnDfrD9Zd63Mhxj1dG7L54
	 +mEEBefun4R6xBXcWzb5ldPaQo9TCg+FIlHO+0eDk2DLqYGrjxIMHJqh0MGNNmnMrm
	 6YT3uzMeeyXQw==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b4f6cc712fso6355011fa.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:33:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGbOB9t17YEcESm7ZosjJBIHLNVDqrjaiQXDFZ1gxp8exZo4wzs0/xvQET54XV8vGZ9oL7MWV0kfFQOw05Qm57Z@lists.infradead.org
X-Gm-Message-State: AB4q+uEd/XlNB52JXg2Wa9T3UUAB48qt+KL7rMVRIM+F4/QguMKLGBS9
	XOfLQGpuZQxGebRc16o186EhhlmVyUTQ8/SBQtnEd0JQMeZXhcDwb0SC3GBBe0kjlTfet/bf8Wf
	3sxTqOxd075mnrxTeNBUlfB28bz7UX4E=
X-Received: by 2002:a05:651c:1613:b0:3ad:de02:e9a6 with SMTP id
 38308e7fff4ca-3bba5b02571mr4425921fa.16.1797510779529; Thu, 17 Dec 2026
 04:32:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
 <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
 <oYWO2mrqSriK2pQE3wW81Q@sntech.de> <87a4m5tzwy.fsf@pengutronix.de>
 <CAGb2v66+T8uqk4x_JX9v_cV7Q0zcz3FFpEy4-ezwB80Tc1QSGQ@mail.gmail.com> <877bh8t9qe.fsf@pengutronix.de>
In-Reply-To: <877bh8t9qe.fsf@pengutronix.de>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 17 Dec 2026 20:32:44 +0800
X-Gmail-Original-Message-ID: <CAGb2v64D0pmteRMzrZwYkHHHA-5+fY1kSDU__tT=DFTbMzFP4g@mail.gmail.com>
X-Gm-Features: Aa3M54peuw3gO8XWqbUsblUZ0Aq77Ir43ctq6LfP3tx-2MH-Pr7Pt8q4YlueeYY
Message-ID: <CAGb2v64D0pmteRMzrZwYkHHHA-5+fY1kSDU__tT=DFTbMzFP4g@mail.gmail.com>
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK 5B/5B+/5T
To: Freimut Diener <f.diener@pengutronix.de>
Cc: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, 
	Frank Li <Frank.Li@kernel.org>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 7:41=E2=80=AFPM Freimut Diener <f.diener@pengutroni=
x.de> wrote:
>
> On Mi, Dez 16, 2026 at 04:19:10 +0800, Chen-Yu Tsai wrote:
> > On Wed, Dec 16, 2026 at 4:04=E2=80=AFPM Freimut Diener <f.diener@pengut=
ronix.de> wrote:
> >>
> >> Would it make sense to demote the console message to info level while
> >> retaining the warning for DMA channel acquisition failures?
> >>
> >> [...]
> >
> > I would go further and also demote the DMA channel failure message to
> > info level. There are platforms with dw-abp-uart that should have DMA
> > but don't have it wired up due to reasons (*cough* RK3399). It doesn't
> > impact actual usage so it shouldn't alarm the user.
>
> Regarding the second warning, if the RK3399 example refers to the
> PL330 limitations discussed in 2021 [1], I wonder whether a change
> along the lines of my 8250_dw patch could address this case as well.

It is, but I think ordering is the issue. If the UARTs came up and
hogged all the DMA channels, then the sound driver wouldn't probe.

> With a firmware-independent way to check for named DMA mappings via
> a DMAengine API extension, as discussed with Andy [2], we could avoid
> the warning on systems without DMA mappings while retaining it for
> failures to acquire described channels.

(CC-ing DMA engine folks)

Seems like a good idea to me. For many peripherals DMA helps lower CPU
usage, but is otherwise not critical. UART, I2C, SPI are among these.
On the other hand sound drivers almost must have DMA to be practical.


ChenYu

> Would that be a reasonable approach?
>
> [1] https://lore.kernel.org/linux-kernel/2163516.Xs4XyuuM7S@phil/
> [2] https://lore.kernel.org/all/ayEsfsfHKgkOdvaJ@ashevche-desk.local/
>
> Freimut

