Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2659606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EO3hRvOy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XIAt1sRP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q0oLC0no+Wf4Zu/esKgEa6baZR/WHhuoMpdsb91oHMI=; b=EO3hRvOyeTRHHSd27mrcqbJO2u
	aOnrClbcVBbDlMAhvZywPcNadzwqLSmTuUOdCcuZANqIfX7V+chZItNGVfAxCxIxArtHJLVPMX1Zo
	c9godZV120Bvwo0pdZhhZQKQPMcy9pVIbbHLG4wiQCzNQO7C/DV8i1+JxiRUBrtmf1NFOHzysEiyF
	qREOp+6cniEhZS399Z7FUCByU9DpQiNbiPtB6nTgUhQljtZiBHb8/mE4Tqe8A5eIsZAX4GIOZD2rJ
	3Lxd4n5PQbRgYkVtnesWxX5WTp0jYQEA+c8IJcNQUrTC3zQBZ2iSVWbwRJyOVHFFTpnUcZw+NCvGo
	ZEL3cMcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLga-0000000CsqP-2a1D;
	Wed, 09 Dec 2026 17:42:36 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLgX-0000000Cspb-42xs
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 17:42:35 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso14855955e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 09:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796838151; x=1797442951; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q0oLC0no+Wf4Zu/esKgEa6baZR/WHhuoMpdsb91oHMI=;
        b=XIAt1sRPdgpVtNEWHM9NHMUBV/FsWYI4pq9+w89DrB1eo41FAjfDvxjfK/S3MmtmLZ
         NYMnEh4POtXDD6VPyUWWG9jkvYqNHbldR441pZeOmpwfnSAKTCeZnRpZtHPQsfi9nISm
         gsBd2K99e0mAFkSzVh3AviUt9KK0IvUaZeklyLPwWBpvIOUEzC6S6GRjjHLQVTZ2xpeT
         oyoGc5VMajj88amUeOLilxDdDBXSbOGlrXDBE/g0rP83g1D3VgDa2noiKwO4oquxjehP
         fDlFxhO1ASa7uDad8YRUOkboIYRAKJHTtNEA65TYgL1WPFAQcb8VUdm7VflKHdNWSBCi
         HX6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838151; x=1797442951;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q0oLC0no+Wf4Zu/esKgEa6baZR/WHhuoMpdsb91oHMI=;
        b=y6LliYJ2MQUKQJ1u+TjATEKIG80Yt50PFtW9aJxM1rwTM6ynSjktevVxeavJS2WifY
         +bpxZJaj0j6nQ0MjxcErH4eN3kxIpXFHHw4uwQK46MxeI7vU0AuUEf6wK5PkgMjRV5xp
         qgwTWE2L/gPOMqvjMJh2SoyGk58hGZFwFRJtkudlBIbna8xFa77M662bHPva4OjTkBEO
         I+8bh0mHY44qOJh7HTVDnQQILQOf1Qkt2MyFaMzXwPML1adiVgttCsn6dAcdC+VngOQz
         K0e+5r+kKOZWtBFNsP56lTrRvCIBcMkQf8egT/dCZhEl0vLAGUzh02K3KwxnHp43dqw8
         Jp4w==
X-Forwarded-Encrypted: i=1; AL+hErFnip2zdmTY9php7iAS0fMnJrBopckvdRhEsposARyeDkBPlGTvM7VQbVf36LDe9m75cSMfI05oXPVVyimxL1CS@lists.infradead.org
X-Gm-Message-State: APuU4Z+E0wVYELP6FzZgwGYBjOiiAl2Gqz2OMqRe8Gy86hOx8beklrw4
	UOthvfbY7nrtFmvMJeMwSjR8E3WZQQe+isn43M+E/cGcLk1dZRSLxoIW
X-Gm-Gg: AZFdTZfc2LS2w2N/RXqnpkm13TZ68o1dpckhZqPuRuOz0tWn45dY7dzqWy1LFQ1JMhH
	vPGzmu7UwkW3RUEzyYoe6RG6qwohG9ANF63kYyGkTsVcjeRX53NF+nXWRO2Or36M6yaMUjKGXnv
	9x7sn6FOQFc8D24vzeJcHZIh2PMu2YbSb8VtYe6K5dR/PNet4fz/i6rCpUiYCQL3ZIHStypt4lw
	yGM4TTVQRAGFYNHyNEiA1vew06zLZV4yMZabagT/5A+wgDthr5Oq3yGf7OYaBGvZcBKY6S9oWSb
	nHkdyHeLjVif6sF2mXNGP/iSQpualBF9Yj2YeKh/TNNvppBxO+Y9RCU82Vcpl740Di0ytr0todk
	V265QdYT3jnBTAMdDD41OSdYXZXF6yVBvp0CAPwba9rA699JY3V4ZMkATcd7RqhVVqzP75SxjqX
	OrEM/x3A3d1EWp0sqT9Bv/FDw08lMxf234VmTTqJAts3I8QOyiPtiqOmzyjMNN4pFhQMQ3RWm4P
	NppQdcrZXo+TCE0vLuCQdKsJByR9nTCO3W5y+vkWb4KqyAlNGuCGqlQHmUlfrD8Xxc6QeHiDnX/
	q1Qt1YdvAd3xNolsisWMVM4Yo8qLgHsfLLocqIu80q5/Oz+eOsHBGjTLmqdtjQONCYXo6RdmwzU
	/GsEC3P6cIMIVzOh0Srl+pfOPv1XVep/tHyGcOwI1FKVxVij1ttWI4V619DtBFdL4D9aMaAJem0
	fdo4hbx/hCfpo6HSZ0qxju8A03q3cA1c9j47/e1EPEn0iGX4f5I5LhsnOxS/To/DUm/5jIC8OIy
	xZlhtfCeFIDg2orhyMFJ1hCuYbGs4gqpLN9DbRAUHnb+T9nuiOIdrPcZP+1vyV32w==
X-Received: by 2002:a05:600c:870c:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bc19d9d881mr3728735e9.14.1796838151055;
        Wed, 09 Dec 2026 09:42:31 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02e58esm2413235e9.14.2026.12.09.09.42.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:42:30 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: wens@kernel.org
Cc: Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Cristian Filipescu <filipescu.cristian@gmail.com>,
 =?UTF-8?B?T25kxZllag==?= Jirman <megi@xff.cz>,
 =?UTF-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>,
 Jagan Teki <jagan@edgeble.ai>
Subject: Re: [PATCH 3/9] arm64: dts: allwinner: h6: orangepi: Fix VCC-PG supply in
 common dtsi
Date: Wed, 09 Dec 2026 18:42:29 +0100
Message-ID: <2mk0OT7mQT2pOBzj9kgIkg@gmail.com>
In-Reply-To: <CAGb2v66rp4fdPK4JYL=LLbnouf8UdBrrsR6wFoz-zb+baxpTTA@mail.gmail.com>
References: <20261204171319.745792-1-wens@kernel.org> <2ZP4UpZsRt-e3Z_Y_3EjxA@gmail.com>
 <CAGb2v66rp4fdPK4JYL=LLbnouf8UdBrrsR6wFoz-zb+baxpTTA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_094234_047213_6EDAA9E8 
X-CRM114-Status: GOOD (  25.62  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dne sreda, 9. december 2026 ob 17:41:10 Srednjeevropski standardni =C4=8Das=
 je Chen-Yu Tsai napisal(a):
> On Thu, Dec 10, 2026 at 12:30=E2=80=AFAM Jernej =C5=A0krabec
> <jernej.skrabec@gmail.com> wrote:
> >
> > Dne petek, 4. december 2026 ob 18:12:53 Srednjeevropski standardni =C4=
=8Das je Chen-Yu Tsai napisal(a):
> > > According to the schematics, the Orange Pi One Plus, Lite 2, and 3 LTS
> > > all power VCC-PG (alongside VCC-PM) from AXP805 BLDO3 (1.8 V) rather
> > > than ALDO1 (3.3 V), while the Orange Pi 3 overrides it to its own 1.8=
 V
> > > vcc-wifi-io regulator.
> > >
> > > Point pio vcc-pg-supply in sun50i-h6-orangepi.dtsi to BLDO3 so Lite 2
> > > and One Plus configure Port G for the correct 1.8 V bias, and drop the
> > > now redundant override from sun50i-h6-orangepi-3-lts.dts.
> > >
> > > Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> > > Orange Pi 3 and 3 LTS DTBs are identical, and One Plus and Lite 2 only
> > > change pio vcc-pg-supply from aldo1 to bldo3.
> > >
> > > This patch and commit message were drafted by Antigravity (AI coding
> > > assistant) based on the board schematics and user direction.
> >
> > AI attribution should be only in cover letter.
>=20
> I'm getting slightly confused by the rules. generated-content.rst states:
>=20
>     if a tool was used to find a problem addressed by
>     a change, that should be noted in the changelog.
>=20
> And changelog in this file and submitting-patches.rst seems to refer to
> the commit message body, not the footer after "---".

According to https://lwn.net/Articles/1099594/ I understand that
it should be mostly in cover letter.

However you decides, RB tag stands.

Best regards,
Jernej

>=20
>=20
> ChenYu
>=20
> > >
> > > Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
> >
> > Patch is correct otherwise:
> > Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>
> >
> > Best regards,
> > Jernej
> >
> > > ---
> > >  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts | 4 ----
> > >  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi      | 2 +-
> > >  2 files changed, 1 insertion(+), 5 deletions(-)
> > >
> > > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.d=
ts b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > > index 06d872a78ee5..4c500ccc34ba 100644
> > > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> > > @@ -125,10 +125,6 @@ &mmc2 {
> > >       status =3D "okay";
> > >  };
> > >
> > > -&pio {
> > > -     vcc-pg-supply =3D <&reg_bldo3>;
> > > -};
> > > -
> > >  &r_pio {
> > >       led_green_pin: led-green-pin {
> > >               pins =3D "PL7";
> > > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/=
arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > > index a6e9731b4e2b..0fe3e417f134 100644
> > > --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > > +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> > > @@ -116,7 +116,7 @@ &ohci3 {
> > >  &pio {
> > >       vcc-pc-supply =3D <&reg_bldo2>;
> > >       vcc-pd-supply =3D <&reg_cldo1>;
> > > -     vcc-pg-supply =3D <&reg_aldo1>;
> > > +     vcc-pg-supply =3D <&reg_bldo3>;
> > >  };
> > >
> > >  &r_i2c {
> > >
> >
> >
> >
> >
> >
>=20





