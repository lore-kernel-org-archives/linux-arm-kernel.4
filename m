Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D022F60A6F5F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1SmymJ3A;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tw/hnkdG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CjU+CJL316zW8OYWqDEEZcKdnXAvNLS7VEKcpDgdg88=; b=1SmymJ3AWNw65xgT9rG+XeukIj
	dkOeCphpbAd8gk1hPUBRfJTHtBhGTy4zAoC4Yycuv08SMIDkZIUwGY9uVc3vV6I3A7zNruWwvGTzj
	zWc4Op2WCbTSLWTLFuhligHodMYiGqKKGDld1ol1Pas9zX+66e9WyJt4ernrvTWivh+vXvnA2QzrQ
	qNTnpsIfu+pBZ4AZaQHwxiZO01ZbgUNUpja4ArEKr7+UuragiODYPcWDlm54m6CbEKsBExdGJXPJ/
	lk8Pcp2c6PsZR2jaVRGl0EuJ4j6ac0ZG3sGPt8TqFUsBeC6NPC4ha0hxMMTJUod19tCtpKWCEBiNS
	yX3gc2Pw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKjT-0000000Cfin-3kFr;
	Wed, 09 Dec 2026 16:41:31 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKjO-0000000CfdV-1lWz
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:41:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8804A62646
	for <linux-arm-kernel@lists.infradead.org>; Wed,  9 Dec 2026 16:41:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B5C71F00AD2
	for <linux-arm-kernel@lists.infradead.org>; Wed,  9 Dec 2026 16:41:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834485;
	bh=CjU+CJL316zW8OYWqDEEZcKdnXAvNLS7VEKcpDgdg88=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=Tw/hnkdGAQ5uMOZvvBThSVJsQ/J+F1i0ssO3ddTMBSC7GiXNiHt6BnUKKmE59nBpm
	 907TqHJ3/Yhosg8KJoH9SiujqBlSAcH9/0NNDLuTm7apQo6x8exh0tYGVypM4/DVr4
	 /RoVV9EqTHoBavlIWyQzdRCBiAZmlqJshFVsYBVSwmHuGd7799BWxMbG1xPzxmE2kZ
	 WeX5XWEEkuoepPOpTvON72T3Skz0Yu7zSOXSkpGHtMKK+IcJ/GL2bmhWbZfW/aBL47
	 PiTc0Oy7xefnrA8Z1/U4fug7xWPOm3iMpg9AkfTwSYrEGD26ZlSNwXMuQ6R7mK0xsO
	 XoBNNF/wA4H+Q==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3adef977ad9so10458791fa.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 08:41:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG/JO3wGWC/Cx0eoDQ5tlZlmDPve9lOEyPAKl3KANG0pGlnMw7RYYiVqCUxY4VhkTc4E9ziyEa0e5NuYLlL+yl9@lists.infradead.org
X-Gm-Message-State: AB4q+uH9IPRDytpu0mawV9gmFQMXE/sc4FLLfJM60PdRP3YKkMYyixA2
	BYsAIfSrQ6gnNEm+sAEbhjeUFTW9b4gOJjxRVkzKzyf6OojBZqp5VspH30R5ub9kBeRI4bjwC7U
	bQvMg9KdMCSkoobynWxxHLKz7rYEIWdM=
X-Received: by 2002:a2e:be8f:0:b0:3af:af3d:51c3 with SMTP id
 38308e7fff4ca-3b04461b91dmr8377781fa.2.1796834483770; Wed, 09 Dec 2026
 08:41:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204171319.745792-1-wens@kernel.org> <20261204171319.745792-4-wens@kernel.org>
 <2ZP4UpZsRt-e3Z_Y_3EjxA@gmail.com>
In-Reply-To: <2ZP4UpZsRt-e3Z_Y_3EjxA@gmail.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 10 Dec 2026 00:41:10 +0800
X-Gmail-Original-Message-ID: <CAGb2v66rp4fdPK4JYL=LLbnouf8UdBrrsR6wFoz-zb+baxpTTA@mail.gmail.com>
X-Gm-Features: Aa3M54pqHrqpNSdwJoDE9FGUn3RuvfhWQ8xn46rVXwQ4sjd-gmIkNZAtMhHYhI4
Message-ID: <CAGb2v66rp4fdPK4JYL=LLbnouf8UdBrrsR6wFoz-zb+baxpTTA@mail.gmail.com>
Subject: Re: [PATCH 3/9] arm64: dts: allwinner: h6: orangepi: Fix VCC-PG
 supply in common dtsi
To: =?UTF-8?Q?Jernej_=C5=A0krabec?= <jernej.skrabec@gmail.com>
Cc: Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev, 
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 12:30=E2=80=AFAM Jernej =C5=A0krabec
<jernej.skrabec@gmail.com> wrote:
>
> Dne petek, 4. december 2026 ob 18:12:53 Srednjeevropski standardni =C4=8D=
as je Chen-Yu Tsai napisal(a):
> > According to the schematics, the Orange Pi One Plus, Lite 2, and 3 LTS
> > all power VCC-PG (alongside VCC-PM) from AXP805 BLDO3 (1.8 V) rather
> > than ALDO1 (3.3 V), while the Orange Pi 3 overrides it to its own 1.8 V
> > vcc-wifi-io regulator.
> >
> > Point pio vcc-pg-supply in sun50i-h6-orangepi.dtsi to BLDO3 so Lite 2
> > and One Plus configure Port G for the correct 1.8 V bias, and drop the
> > now redundant override from sun50i-h6-orangepi-3-lts.dts.
> >
> > Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> > Orange Pi 3 and 3 LTS DTBs are identical, and One Plus and Lite 2 only
> > change pio vcc-pg-supply from aldo1 to bldo3.
> >
> > This patch and commit message were drafted by Antigravity (AI coding
> > assistant) based on the board schematics and user direction.
>
> AI attribution should be only in cover letter.

I'm getting slightly confused by the rules. generated-content.rst states:

    if a tool was used to find a problem addressed by
    a change, that should be noted in the changelog.

And changelog in this file and submitting-patches.rst seems to refer to
the commit message body, not the footer after "---".


ChenYu

> >
> > Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
>
> Patch is correct otherwise:
> Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>
>
> Best regards,
> Jernej
>
> > ---
> >  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts | 4 ----
> >  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi      | 2 +-
> >  2 files changed, 1 insertion(+), 5 deletions(-)
> >
> > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts=
 b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > index 06d872a78ee5..4c500ccc34ba 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > @@ -125,10 +125,6 @@ &mmc2 {
> >       status =3D "okay";
> >  };
> >
> > -&pio {
> > -     vcc-pg-supply =3D <&reg_bldo3>;
> > -};
> > -
> >  &r_pio {
> >       led_green_pin: led-green-pin {
> >               pins =3D "PL7";
> > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/ar=
ch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > index a6e9731b4e2b..0fe3e417f134 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > @@ -116,7 +116,7 @@ &ohci3 {
> >  &pio {
> >       vcc-pc-supply =3D <&reg_bldo2>;
> >       vcc-pd-supply =3D <&reg_cldo1>;
> > -     vcc-pg-supply =3D <&reg_aldo1>;
> > +     vcc-pg-supply =3D <&reg_bldo3>;
> >  };
> >
> >  &r_i2c {
> >
>
>
>
>
>

