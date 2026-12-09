Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7D7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J6ODba0h;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LPhJKj/u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DoijSsPT3x5OZ3jWCbmnXSYIGt/kh7sewHsvkTCMrt0=; b=J6ODba0hzeDORe
	PYw2ji2/ORuCUHPktPW1XZYpQZdcvWcbv1lOFIBRYJ9R9hefVlfU5stcANGb2rQxQeC24/r78axwn
	2P4R72ZfdFb7lLfUXuSEmpS45vLyR1oJFKsKIVNiOvr/A/ajxRArXmifff6RGCpRaKhTxRtzdsLsF
	zi8fh+qn54umF8r7KQzCDVLfgHG+x75UW1CQFp7NRBD0VkSsSnjYeHfOhKuJ679AYhg/AkSdnAKkT
	FUwA9wF6/VpqdDhEs9zhP6UY1WTOA0YgPE/g3lsrc+UDXlONSxp6OdCxqpLSA1Rs6ogjs/qOdasuM
	UgwvCvAGkqGifnVtgMnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLbd-0000000Cs8w-2zIw;
	Wed, 09 Dec 2026 17:37:29 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLba-0000000Cs83-0wHe
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 17:37:28 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso466555a12.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 09:37:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796837845; cv=none;
        d=google.com; s=arc-20260327;
        b=jkDFpO/+9Z5Zr+KAwk1Yqt86PDJ+LlSXmH3hg0otEqWzddEuiVI5aeSOa6RNktXMuu
         pprDvgIHHZfMFRpTx6xdp3ng4KyXnK+yvVzjt+pwbatwr++Iles7h0uTQMhKpGsJFe0X
         Ul813pjFUZfVDb4PU1UHF+JINhRNu9OjBotBsZKIH85T8qUgLga6DhoXFP3kkh6csYYW
         wqaUwfkv53xPIohtCMvNlWw6ZESX22E+bkz2ICC4hWfk2WOJxFfE/uo3r9ZPcRDyTR8Z
         iP0/prxQ/PmpD6Gb6Nuaj89hZYCfXxF1AQGQQzCbUwXmYKYXhIBOEyD4Wcgz32a3URId
         AZ1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DoijSsPT3x5OZ3jWCbmnXSYIGt/kh7sewHsvkTCMrt0=;
        fh=x3dpQ9ezl0zVf8drXQVZjFyZz7OMvx4F733ZopXFWZE=;
        b=VX0OE98Fif58XDwcbSfhC1OP7FnO7m1+u64EZg5kQHt74RvJRgLa51AORRiHxPTAIq
         xCAe1tL0OgEM+MEe/4YPO2Igf3gAJdeic3QsS4TbbsWeWatUz8OkC6EavWgrek0G6xme
         fcGn7b84IZgW/zqkiA7niBfjt11VGqGJzcUZUqQXEuiqOkosyvNWZkK+aPJk4HFQm1s7
         ZoCQWMD7QZJVL5WVI9kwOuT1L93gUD6mDP9l6u8YgaE5Q1OwXwb8BV+nbkwvkEk9U7A1
         SE29L2MOmTjblVZItdC04V+5TVivnTqjc59Mkmp3H2Irv6uRj7mR5HPshk770sOAHlET
         yh3g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796837845; x=1797442645; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DoijSsPT3x5OZ3jWCbmnXSYIGt/kh7sewHsvkTCMrt0=;
        b=LPhJKj/up6TkYz3TtHCGvzollUJeJMQPDICDFS4nOwJ8U0XlDbnXMBzpOGjaMIE3uE
         hXNkPlxYOE+A6sJQh4bKPDg1sjBrHvwbI1uNTItuO+jAFrfh+56jr1fKZHlCUOGpHn3s
         gAe6dFX0z1F+ovpwv0izl6NettdxdP0h4WYTVAL7dYhk4TpimlgZ10/vyvMJ+pCt8zb6
         kZC8KEMH5WAxJLswiZwnCseica4JTGids04aYYlT6P0/nuU0H3RS8m9IiVrdEV6xVKDf
         ncM/yJCKhcCXZT9eAU+hKXiCxTWQzQUn9qlqIEurjl0GmGcGJ9KHNF4JnGwy/y2NVi8S
         H6QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837845; x=1797442645;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DoijSsPT3x5OZ3jWCbmnXSYIGt/kh7sewHsvkTCMrt0=;
        b=JTopyoV71avtc1hrtqbVlCixvTve1bpkpAI/0euUqzCf2Ctn4ufXdlBJtjRjtpO1iU
         PgKDFwJSp0Ck1BuyYgw7MAzuGGiloSNQAOYmLOWOxiUo3Ywj80nFOFRHp4oRZZJrxr1f
         ESR+cwl45GCS/jADDfPSCRqS6vkc2YsSEpoz5PPGAL1FGpvjhTHTHWoiAr5/28BuDCeG
         WjvJDtFxAPhBvhHT0zp88txc0KA8ZNlAl9711fFlqn7N6QVCvowGrUgOlZBXdHrTFQXO
         CTdX6lkO0AjrBzyv/xIm4NpAFUU3aRICzqEYk/hsn5qsD0LfJXtFEW1CgVewUU/HYrWM
         wbwQ==
X-Forwarded-Encrypted: i=1; AL+hErEpqAM8Fq0/cJbkVuESzHRGE545uOFqhHMyGD8oxtmFaEtb5CMtYDlXqPz+erQciwmNg/EBM0FOeRZGNYgxqSp5@lists.infradead.org
X-Gm-Message-State: APuU4Z+4M2Df59kHK+fTCHHmfcpFHHgAk62Bs/2jlcAXUp7aUpHcAZ0o
	1LzyY3pPQ7nn0DSgIJh/gOskOfhSSiUlr89VCXpDVP1Gg9q6PjwRlpPhZAJwKJdg5vRvyWEyOPs
	HRgIwaztpfInKLuyJkGyoypR+4quEY4vdrt1iC8sSUQ==
X-Gm-Gg: AZFdTZd/Filh50iuSKtn3TKLKu/0YcO+LlQuvQxSsHoBWeuo2ICtPBIhDpzzDfbG3Sk
	kY7/Z9RexqToxvNbHpqb2/5RPibQdD40GgRifqfNPB1omK0PLL16NqYDuuulQ60g7H7ZacchWTB
	HDqUCZoTnYCTDasGZzl72CupOaR7I56//PwPO3RPwu4a4GFr2TSOssQqnkmCL6c1PVJ7lzHKeax
	r27zl3wFFrbisuZ5WFvFq0hd+NcSqqVn/URjZ02OnNTPyUnbjh97p0/OMrVR0ZcLI8CURsmgaSe
	Y6SSYVKEAAiFkM6ZHyeK5xX7YW24upsm55bpamj9WiBzptmHTZ9FED/C7BKYHU+peF1ifkNqlqk
	A0Bw5RbzJ1fLT9NYPzT/mSyJQsF0D+p8kqfMr0GZYkHrXSct02wRnk3nlxNQ/NrH2bhux/4KmJz
	2ufGNoKbEn1o4Ro9gXc3ja9pXPBMxENJfj0jp/ydQZO1+SPlVbADVNKFt1LnZEcDqFivUI7Q23H
	W0S9LNBY/4RgiAjeZQaSMNjb+rbBFKuIgP2XPI=
X-Received: by 2002:a05:6a21:a4c9:b0:3eb:37a7:12a2 with SMTP id
 adf61e73a8af0-41c5aefec32mr3754308637.33.1796837845394; Wed, 09 Dec 2026
 09:37:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com>
 <20261207-dw-hdmi-qp-bridge_attach-v3-1-088dda295def@gmail.com>
 <pog4hyl6QQitKUftOCKfUw@sntech.de> <CABjd4YzgB20ZVu_XcYd=sYgx37nYCUb_68ucZFmd0AvnfL69Bg@mail.gmail.com>
In-Reply-To: <CABjd4YzgB20ZVu_XcYd=sYgx37nYCUb_68ucZFmd0AvnfL69Bg@mail.gmail.com>
From: Joachim Eastwood <joachim.eastwood@gmail.com>
Date: Wed, 9 Dec 2026 18:37:12 +0100
X-Gm-Features: Aa3M54o8dM1owTjEMi1HdhiJSIU5A7PnyBMN6-dDZsZPAeqMTHOC0txFjoJSDHo
Message-ID: <CAPSPb=tzHx2=n-EcrwE_+-B6kYFLe1g05wzVF5G67hgc77oGsA@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58
To: Alexey Charkov <alchark@gmail.com>
Cc: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Viktor Oreshkin <imselfish@stek29.rocks>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_093726_267329_95FB1DE2 
X-CRM114-Status: GOOD (  27.32  )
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

Hi Alexey,

On Wed, 9 Dec 2026 at 15:50, Alexey Charkov <alchark@gmail.com> wrote:
>
> On Wed, Dec 9, 2026 at 6:36=E2=80=AFPM Heiko St=C3=BCbner <heiko@sntech.d=
e> wrote:
> >
> > Am Montag, 7. Dezember 2026, 22:57:15 Mitteleurop=C3=A4ische Normalzeit=
 schrieb Joachim Eastwood via B4 Relay:
> > > From: Joachim Eastwood <joachim.eastwood@gmail.com>
> > >
> > > Fix HDMI EDID reading by enabling pull-ups on DDC SCL and SDA pins. W=
ith
> > > pull-ups enabled reading EDID works fine on two tested TVs. Exactly w=
hy
> > > this is necessary for this board is not known. But there must be some
> > > kinda design flaw.
> > >
> > > Fixes: b53864811b35 ("arm64: dts: rockchip: Add H96 Max V58 TV Box ba=
sed on RK3588 SoC")
> > > Suggested-by: Viktor Oreshkin <imselfish@stek29.rocks>
> > > Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> > > ---
> > >  arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 8 ++++++++
> > >  1 file changed, 8 insertions(+)
> > >
> > > diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/ar=
ch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > > index e869f7ecf93ce..8833d04480da5 100644
> > > --- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > > +++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > > @@ -348,6 +348,14 @@ hdmi {
> > >               hdmi0_tx_on_h: hdmi0-tx-on-h {
> > >                       rockchip,pins =3D <4 RK_PB1 RK_FUNC_GPIO &pcfg_=
pull_none>;
> > >               };
> > > +
> > > +             hdmim0_tx0_scl: hdmim0-tx0-scl {
> > > +                     rockchip,pins =3D <4 RK_PB7 5 &pcfg_pull_up_drv=
_level_5>;
> > > +             };
> > > +
> > > +             hdmim0_tx0_sda: hdmim0-tx0-sda {
> > > +                     rockchip,pins =3D <4 RK_PC0 5 &pcfg_pull_up_drv=
_level_1>;
> > > +             };
> >
> > hmm, not sure if that won't cause problems down the road. With this cha=
nge,
> > the board has two definitions here and in rk3588-base-pinctrl.dtsi .
> >
> > And if for whatever reason the node-name in the pinctrl.dtsi changes, a=
ll
> > hell breaks looks ;-) .
> >
> > So I'd think the pinctrl override should do it via
> >
> > &hdmim0_tx0_scl {
> >         rockchip,pins =3D <4 RK_PB7 5 &pcfg_pull_up_drv_level_5>;
> > };
> >
> > &hdmim0_tx0_sda {
> >         rockchip,pins =3D <4 RK_PC0 5 &pcfg_pull_up_drv_level_1>;
> > };
> >
> > to prevent any such conflicts.
>
> I'm also wondering if the drive strength overrides are warranted. Too
> strong drive on an I2C bus once caused extra ringing and spurious
> edges for me on a different RK board, which is pretty hard to catch
> without a scope, specs and lots of patience.

The drive strength is not changed. All RK3588 boards use drive level
5 and 3 on scl and sda on hdmi0 tx. See commit af9feb0b85f92.

The only change is adding bias pull-up and removing Schmitt trigger
on input (which I will address in the next patch). I doubt adding pull-ups
will cause other problems than a minimal higher power consumption.

Exactly what is wrong with this board is unknown, but I guess they
screwed up the design of the level converter between the SoC and
the HDMI connector. Using a scope to look at the bus would be
interesting, but not sure if I have the time to do so.

best regards,
Joachim Eastwood

