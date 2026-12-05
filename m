Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF2B606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 10:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OgL4nNxR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iy9kcJPP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=olegy/fCLvSzrmguKF5YRgoxpbY/gbAocgqC1cxe6Ow=; b=OgL4nNxR7XbRbcrqJiUxhmJvWT
	49rEOh+BNZTF7C+zYCfh6qjyiBulk1339+77UdGj/qZiwH4vOI9f/ZtDvaiP+w3moerAY2zBCwWER
	5BWnIt/MJ4MyZ795Gh3iMhcpvkr6ZVLk06DhrNmRerwTAo3UnPqaHAKGPPhfZe1T55Kub2lH5mA2L
	hRw/IRDXNlqNaW1eX1I+XLpPbWueuQvPB0qXxjR0VsDOMS2yLPEsYF2nrqG83b0mP2ggvZsFHm7HO
	6I9Avovs4jhoyzkH/jTUTFSFJBkgE/Xt6qLEUs6+pvIm5P2PNPfiQHRErcZpBoSMCpMNDdwjGchKE
	xtb1MNIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZnUa-00000002Kzd-3KZz;
	Sat, 05 Dec 2026 10:59:48 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZnUZ-00000002KzX-1B3n
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 10:59:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D3EA84392B
	for <linux-arm-kernel@lists.infradead.org>; Sat,  5 Dec 2026 10:59:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8B791F0092B
	for <linux-arm-kernel@lists.infradead.org>; Sat,  5 Dec 2026 10:59:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796468386;
	bh=olegy/fCLvSzrmguKF5YRgoxpbY/gbAocgqC1cxe6Ow=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=Iy9kcJPPgMYZMzH4tq6V7IbwbBImifDUjzEavHzTbps5CQcw4+zqCiirXMYDNHFFT
	 xdwJ6MxALeQjF3Ufdv+uI1z6o/+yjmzIdV1UKnUZZb6qre0v7bgsA3awcoealGLVW2
	 luNXLTBZsjI+NJwi+EDuasXexwwo783BtZI0Yc+yELTaVY4tloC/qpvXW5OozprcIt
	 pfmc7xuRmebFtIKYJ1WiOKIZYp3sljAt9eQaA/b+bypIg6dlHx+4/flGcjCETzsWQu
	 h0K0iTWzwx8xiWPJjONPLUMf59oG6QB+AMtwf4fMLMSTDei0fK3099pJu1AqpMpSaT
	 tTKZ2WhinFkGg==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3ace304021eso17830321fa.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 02:59:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH3vS4Cfdb8SueFsKUW1xDy9BZlSh6g6tGstGpwVfh5jd0CRPg747v1P7q+SdMXnWync3w8JsrDNCvUO/fxDKj+@lists.infradead.org
X-Gm-Message-State: AB4q+uHouHA1Bca3agymprskfaBTVAHsyNtakW1n5PV8JTVGjsG8rVwu
	oG5o9n9O9axlXZSjmEqOxEOAk+SFkEtq16FnrGx1WHFeiUsxg+y6nIu3JsxWjWEvEG8o0AwTfsU
	fUfvXsT/0nb3sLKAX0AzDTqf/K3gxnpg=
X-Received: by 2002:a2e:beab:0:b0:3ad:f2f4:3fb8 with SMTP id
 38308e7fff4ca-3b004481afbmr13638111fa.21.1796468384587; Sat, 05 Dec 2026
 02:59:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204171319.745792-1-wens@kernel.org> <20261204171319.745792-7-wens@kernel.org>
 <20261205115406.57dfeddd@ryzen.lan>
In-Reply-To: <20261205115406.57dfeddd@ryzen.lan>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sat, 5 Dec 2026 19:59:30 +0900
X-Gmail-Original-Message-ID: <CAGb2v673eqSqMVxTCnvXZJZCQMab6bMU4ZcvvZcXJqAc+MHrJw@mail.gmail.com>
X-Gm-Features: Aa3M54qrnmoBmkTnjkmduHUBreSm1muiq0BpKE-mMXxgk-TZI6uPkydL4xFqgws
Message-ID: <CAGb2v673eqSqMVxTCnvXZJZCQMab6bMU4ZcvvZcXJqAc+MHrJw@mail.gmail.com>
Subject: Re: [PATCH 6/9] arm64: dts: allwinner: h6: orangepi: Add cpu-supply
 to all CPU cores
To: Andre Przywara <andre.przywara@arm.com>
Cc: Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Cristian Filipescu <filipescu.cristian@gmail.com>, =?UTF-8?Q?Ond=C5=99ej_Jirman?= <megi@xff.cz>, 
	=?UTF-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>, 
	Jagan Teki <jagan@edgeble.ai>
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 5, 2026 at 7:54=E2=80=AFPM Andre Przywara <andre.przywara@arm.c=
om> wrote:
>
> On Sat,  5 Dec 2026 01:12:56 +0800
> Chen-Yu Tsai <wens@kernel.org> wrote:
>
> Hi,
>
> > All four Cortex-A53 cores on the Allwinner H6 share the same VDD-CPU
> > supply (AXP805 DCDCA+DCDCB). Add cpu-supply to cpu1 through cpu3 in
> > sun50i-h6-orangepi.dtsi so every core describes its power supply.
> >
> > Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> > all four DTBs only add cpu-supply referencing dcdca on cpu1-cpu3.
> >
> > This patch and commit message were drafted by Antigravity (AI coding
> > assistant) based on the board schematics and user direction.
> >
> > Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
>
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
>
> Btw: what was the story with just describing CPU0? I guess the kernel
> figured that there is only one voltage and power domain for all cores,
> but were we just lazy when just specifying the regulator for core0? Or
> was there more to it?

I think we were just being lazy, since all cores are tied together,
and the cpufreq driver knows about it.

But someone (I don't remember who or on which platform) mentioned that
if one boots with core0 disabled (masking it out using the cmdline option)
or disables core0 (can't remember which), then cpufreq gets confused.


ChenYu

> Cheers,
> Andre
>
>
> > ---
> >  .../arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi | 12 ++++++++++++
> >  1 file changed, 12 insertions(+)
> >
> > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/ar=
ch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > index fbf881ccaadc..f77a6c496a75 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > @@ -74,6 +74,18 @@ &cpu0 {
> >       cpu-supply =3D <&reg_dcdca>;
> >  };
> >
> > +&cpu1 {
> > +     cpu-supply =3D <&reg_dcdca>;
> > +};
> > +
> > +&cpu2 {
> > +     cpu-supply =3D <&reg_dcdca>;
> > +};
> > +
> > +&cpu3 {
> > +     cpu-supply =3D <&reg_dcdca>;
> > +};
> > +
> >  &de {
> >       status =3D "okay";
> >  };
>

