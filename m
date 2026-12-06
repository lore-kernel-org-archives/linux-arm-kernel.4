Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E61606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 02:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZjraWAxk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMw9iO45
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mW197A1TSKgMxQvevl47kSXLdX6MCkYAz6rUa05ZGVY=; b=ZjraWAxkf6hb3R3WELE4t5bv0s
	eavwiX/nSgII9d7/4dfgRAbKQsVTNw5nPoLMTt3Ak0VdtOAeUD0q0f+9oClSK3goSShliQHhrMqBn
	0jfWnppSy0MTNzjzxEJJY2EbEvN4EPqA8EUjPa1m0JPRrMYHU4Gom6hlUyd5xlfiOKG1aTcBxUpQO
	QXKsi6fC3a5G3G7KxNjADi268jzRJOkiI3RZshuOlzQh98LN/qGycLSek+6tHD9Asf4Lq0XfFWjoz
	sJrDU0pVAfr8VjKGe5H2vBBiDgKss2YtQ73q21KqIfjcaX05RjN70ofx9PjTPVB6fu4y9or6sSVca
	3uYqvVSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2OC-000000039PK-34fk;
	Sun, 06 Dec 2026 02:54:12 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2OB-000000039PC-1eBF
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 02:54:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 69F9B60E6B
	for <linux-arm-kernel@lists.infradead.org>; Sun,  6 Dec 2026 02:54:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22D271F00A13
	for <linux-arm-kernel@lists.infradead.org>; Sun,  6 Dec 2026 02:54:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796525650;
	bh=mW197A1TSKgMxQvevl47kSXLdX6MCkYAz6rUa05ZGVY=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To;
	b=PMw9iO45IjIzuFA/buMBqWh4nUqNBuxryEMYQgZAUXgbelnN0M5hRVvbaH6NM8QJ9
	 0XAc4e5/4iz2RLH8M8lp6Y0d0/EnAi1azNMFEe6PoTjgL3hCSQg29RI7TtURWCd1QN
	 RCx8DTJtfbx1fWBWlFWibJJijvRQZ7K0rCnzKxc7oEmw3To5ErFwljdLtaEePgOe/q
	 5/QOAthTjNK0KnupBU4ptdaMgVZInrkW9ObmSeg1h0cISIMo0/M45x/kcbSkNnWQ6E
	 JXCbIqDu8oBfdCzWGYPORGKikx4y0+ayFnF8Oei/pMbmDlX9aktnMq7JivWqF3brS2
	 /gqwKbAeEBhCA==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3afea669a82so19111581fa.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 18:54:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErERtUi1G4rWXsgRnp/Yvjkhr/TKvITA1nOfYYZab23WA+0GgG/ZzY3QNDIVL5+NzWFFoUAy8ZLmyDgZ94qK1hbV@lists.infradead.org
X-Gm-Message-State: AB4q+uG5x3xlTrSKn6xb4ZUKbBOAfpoJ+0pOd5HNrnff3NeW9116QonG
	4oZDPHBt9AskoA/CC3khkOD4305tr3ZitSYNneNtD05AzIQ119fb0LwqWqRuk9Tyh9+UtGzurqs
	Xgy450bsb9fu9WBQHNwggxg3OAJ33SxI=
X-Received: by 2002:a05:651c:2105:b0:3ac:45df:83d0 with SMTP id
 38308e7fff4ca-3b00406093cmr15641951fa.2.1796525648517; Sat, 05 Dec 2026
 18:54:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204171319.745792-1-wens@kernel.org> <20261204171319.745792-8-wens@kernel.org>
 <20261205120946.6c6c953e@ryzen.lan> <dilqs5wma2ep6p6nplqupy7y67gkvw2m33dkjgwmdhlhhoaexk@j7qnzumexm3d>
In-Reply-To: <dilqs5wma2ep6p6nplqupy7y67gkvw2m33dkjgwmdhlhhoaexk@j7qnzumexm3d>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sun, 6 Dec 2026 11:53:55 +0900
X-Gmail-Original-Message-ID: <CAGb2v65YcKheodEeAL_Hz3w9Tbu7WrLQWKP3gFdokY3dYgL=cA@mail.gmail.com>
X-Gm-Features: Aa3M54rtXA81u1Hp-6WfKULiPYhQ33U_w7cp2p_x4zc0EhthRUKyJdBP8f788xA
Message-ID: <CAGb2v65YcKheodEeAL_Hz3w9Tbu7WrLQWKP3gFdokY3dYgL=cA@mail.gmail.com>
Subject: Re: [PATCH 7/9] arm64: dts: allwinner: h6: orangepi: Drop unused usb0_id_det-gpios
To: =?UTF-8?Q?Ond=C5=99ej_Jirman?= <megi@xff.cz>, 
	Andre Przywara <andre.przywara@arm.com>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Cristian Filipescu <filipescu.cristian@gmail.com>, =?UTF-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>, 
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

On Sat, Dec 5, 2026 at 8:55=E2=80=AFPM Ond=C5=99ej Jirman <megi@xff.cz> wro=
te:
>
> On Sat, Dec 05, 2026 at 12:09:46PM +0100, Andre Przywara wrote:
> > On Sat,  5 Dec 2026 01:12:57 +0800
> > Chen-Yu Tsai <wens@kernel.org> wrote:
> >
> > > All Orange Pi H6 boards force usb2otg to host-only mode because USB0
> > > VBUS is hardwired to 5 V. In host mode, phy-sun4i-usb never reads
> > > usb0_id_det-gpios, and because H6 Port C has no interrupt support,
> > > specifying PC6 or PC15 only forces unnecessary periodic polling (in
> > > addition to conflicting with eMMC on PC6 for boards with eMMC).
> > >
> > > Drop usb0_id_det-gpios from sun50i-h6-orangepi.dtsi and remove the
> > > board-specific override and deletion from Orange Pi 3 and 3 LTS.
> >
> > Shame that the 5V supply line is hardwired to the micro-B(!) port,
> > but that's from the era of micro-USB power supplies. And we indeed
> > declare the port as host-only already, so ID-det GPIO is pointless.
>
> You can use/power Orange Pi 3 from microUSB port and use it in
> otg/peripheral mode. ID-det is not pointless. It's how I do recovery with=
out
> network. ;)
>
> I have adbd running on the OTG USB port, and this would break it. I patch
> dr_mode via fdtput during install. Having to patch usb0_id_det-gpios back=
 in
> would be way more annoying, since it's not just a string.
>
> Anyway, just saying that there's nothing inherently unsupported about
> having otg enabled instead on orange pi 3. Just don't connect anything
> else to the board.

OK. Let me rework the phy driver instead to not do needless polls.

> It'd make more sense to just enable dr_mode =3D "otg" instead. Maybe with
> a comment. In any case, connecting power supply while having board powere=
d
> from microUSB is risky regardless of dr_mode value.

I'm curious how gadget mode works though, given there is no vbus detection
to trigger the gadget to start.


ChenYu

> Thanks,
>         o.
>
> > > Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> > > 3 LTS DTB is identical, and One Plus, Lite 2, and Orange Pi 3 only dr=
op
> > > usb0_id_det-gpios from usb2phy.
> > >
> > > This patch and commit message were drafted by Antigravity (AI coding
> > > assistant) based on the board schematics and user direction.
> > >
> > > Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
> >
> > Reviewed-by: Andre Przywara <andre.przywara@arm.com>
> >
> > Thanks,
> > Andre
> >
> > > ---
> > >  .../boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts      | 4 ----
> > >  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts   | 4 ----
> > >  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi    | 9 ++++++-=
--
> > >  3 files changed, 6 insertions(+), 11 deletions(-)
> > >
> > > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.d=
ts b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > > index 0d1a899a7446..a571fb1adf89 100644
> > > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > > @@ -109,10 +109,6 @@ &mmc2 {
> > >     status =3D "okay";
> > >  };
> > >
> > > -&usb2phy {
> > > -   /delete-property/ usb0_id_det-gpios;
> > > -};
> > > -
> > >  &usb3phy {
> > >     status =3D "okay";
> > >  };
> > > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts b=
/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> > > index 1b2181ce603d..27bba0455093 100644
> > > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> > > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> > > @@ -106,10 +106,6 @@ bluetooth {
> > >     };
> > >  };
> > >
> > > -&usb2phy {
> > > -   usb0_id_det-gpios =3D <&pio 2 15 GPIO_ACTIVE_HIGH>; /* PC15 */
> > > -};
> > > -
> > >  &usb3phy {
> > >     status =3D "okay";
> > >  };
> > > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/=
arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > > index f77a6c496a75..7e97d72a7bfa 100644
> > > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > > @@ -286,8 +286,7 @@ &uart0 {
> > >
> > >  &usb2otg {
> > >     /*
> > > -    * OrangePi Lite 2 and One Plus, where this DT is used, don't
> > > -    * have a controllable VBUS even though they do have an ID pin.
> > > +    * OrangePi H6 boards don't have a controllable VBUS on USB0.
> > >      * Using it as anything but a USB host is unsafe.
> > >      */
> > >     dr_mode =3D "host";
> > > @@ -295,7 +294,11 @@ &usb2otg {
> > >  };
> > >
> > >  &usb2phy {
> > > -   usb0_id_det-gpios =3D <&pio 2 6 GPIO_ACTIVE_HIGH>; /* PC6 */
> > > +   /*
> > > +    * USB0 ID detect (PC6 on One Plus and Lite 2, PC15 on Orange Pi =
3;
> > > +    * absent on 3 LTS) is not assigned because usb2otg is forced to
> > > +    * host-only mode and Port C has no IRQ support (causing polling)=
.
> > > +    */
> > >     usb0_vbus-supply =3D <&reg_vcc5v>;
> > >     usb3_vbus-supply =3D <&reg_vcc5v>;
> > >     status =3D "okay";
> >

