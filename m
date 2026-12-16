Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E2B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PzFUN5Sn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqeMg48n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SCCd7PX2+zW6ngJd45TjAlg4f9Jui2tbX0QhJm2uEfY=; b=PzFUN5SnPETODm+rvTDo+FcXg7
	9arfd7Bt+/Vu8ghtYNVawxOjmEa5uPxSi0mkzbZy/+N/cBRtqyuxJIz5jEI1wiPV1iTugKej7LMhq
	+8rX+n7bse9Jdc+7/k7mMb4koUSKaLbMnOSkNaEqfDNmpRqiOONXMs/cBG2blWzFJwKsGXyhVFBaQ
	/MOXcslJ3Og1bzOoS9cPF3VE1N7xxB0yGjclbXUWYGfWL5rtvcChkQlAoi4JcWLaa1oTY80lyrVuA
	ui5T/KS/7KtRC93PquWgxM91HzWJVcMaMOg0FGUcukrotiLcPUMWZIALQUHvAiK6cEFRcI2m1acCH
	Ja847EmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkEQ-0000000CwDZ-2nDU;
	Wed, 16 Dec 2026 08:19:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkEP-0000000CwD9-1ZAX
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:19:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 65095624F7
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:19:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E2691F01569
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409164;
	bh=SCCd7PX2+zW6ngJd45TjAlg4f9Jui2tbX0QhJm2uEfY=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=MqeMg48npLClWpHHOp0ULhBmXJgvnbBP4Nz0hcIrwhv4po9POd6vUDiNC/wFx9PMX
	 8bpuvK1mV2ryETLHrF05CEHRX0e0GoVDp7elV8mC6QKJV/ehqkej+jus/1xU0URaCX
	 x3dE8TQka2aMcU9UJPF/w6aWcDZyg1sRhI76TQ2xZZRwz90pJcduITxjDk4NwLMuPJ
	 gPVHOkMrOl1sqGMSnkCmrRB/2RtljjGUaA4D2PEe3vYgjxL0JeS6VkF4Qa1nSF8qvH
	 ar7mLSGwaDj+mkO4ldUCVGeoRc2zHs96XpaPPcKyU26ziQaztzHs3D+XGT5vTZzl9y
	 aGAus44Fw2jkQ==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b0323f5ac2so17425621fa.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:19:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGm3StnWm9cn1rvrgJi527fc5XImVT2Bua0c7/35sJXHBcRZ94/95EJlDghVdJaGKCAd1UHOVz8NUXoRvYueg6o@lists.infradead.org
X-Gm-Message-State: AB4q+uG2XNRhYbKQutmBMDicA8EL9Yj1cbo4scbGPLR6Snz751Dkea/0
	N6+ALDrPd0M4y2eiZ5qgapcI7PKgmrpGSJYqr01evUP9zAkV410eLt1Y3Wy7OFwPmNbLsUrJGb7
	cjwjqAimaZ+gQLe8ulwZF4ukk3I+2u+4=
X-Received: by 2002:a2e:bd06:0:b0:3b0:2b43:9671 with SMTP id
 38308e7fff4ca-3ba0d4082a6mr2968611fa.12.1797409162319; Wed, 16 Dec 2026
 00:19:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
 <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
 <oYWO2mrqSriK2pQE3wW81Q@sntech.de> <87a4m5tzwy.fsf@pengutronix.de>
In-Reply-To: <87a4m5tzwy.fsf@pengutronix.de>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Wed, 16 Dec 2026 16:19:10 +0800
X-Gmail-Original-Message-ID: <CAGb2v66+T8uqk4x_JX9v_cV7Q0zcz3FFpEy4-ezwB80Tc1QSGQ@mail.gmail.com>
X-Gm-Features: Aa3M54ovIAnqvac52ToxJnfxIkzQUv2RI2ra-M3_kUqdO7MT9YIgS8W4_X6C2js
Message-ID: <CAGb2v66+T8uqk4x_JX9v_cV7Q0zcz3FFpEy4-ezwB80Tc1QSGQ@mail.gmail.com>
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK 5B/5B+/5T
To: Freimut Diener <f.diener@pengutronix.de>
Cc: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 4:04=E2=80=AFPM Freimut Diener <f.diener@pengutroni=
x.de> wrote:
>
> On Di, Dez 15, 2026 at 12:47:43 +0100, Heiko St=C3=BCbner wrote:
> > Am Dienstag, 15. Dezember 2026, 12:23:12 Mitteleurop=C3=A4ische Normalz=
eit schrieb Chen-Yu Tsai:
> >> On Tue, Dec 15, 2026 at 7:17=E2=80=AFPM Freimut Diener <f.diener@pengu=
tronix.de> wrote:
> >> >
> >> > Remove the DMA properties inherited from the SoC device tree
> >> > to avoid unnecessary DMA setup for the designated serial console.
> >> >
> >> > UART2 is routed to the debug UART pins on the GPIO header of
> >> > these boards and selected as the serial console via the
> >> > stdout-path property in the chosen node.
> >> >
> >> > The 8250 driver deliberately disables DMA for kernel console
> >> > ports, resulting in the following warning during boot on the
> >> > ROCK 5T:
> >> >
> >> >   dw-apb-uart feb50000.serial: forbid DMA for kernel console
> >>
> >> You are pushing the operating system's decision into the device tree.
> >> Doesn't seem right.
> >
> > Yeah, the description is about a kernel-issue that is not hardware
> > related.
>
> Thanks for the feedback.
>
> If serial8250_do_startup() is the appropriate place to decide against
> using DMA for console ports, this seems to be expected driver behaviour
> and not an indication of a problem or misconfiguration.
>
> Would it make sense to demote the console message to info level while
> retaining the warning for DMA channel acquisition failures?
>
> This would still inform the user of the deliberate decision to
> disable DMA without emitting a warning on a correctly configured
> system.

I would go further and also demote the DMA channel failure message to
info level. There are platforms with dw-abp-uart that should have DMA
but don't have it wired up due to reasons (*cough* RK3399). It doesn't
impact actual usage so it shouldn't alarm the user.


ChenYu

