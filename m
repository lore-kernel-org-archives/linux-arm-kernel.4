Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E05606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gqq4G/C0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slct7fg5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LRPY/24vyKCTgq/5ectGYNBjYtZbfqOKtnd4X6Bnb+o=; b=gqq4G/C0jLK2Wq
	tCRg0F1LTCWdtQkE0Q2CaBhvIxVjaLFGnw+HLa5cSqf3Rxkdu3BbMIl/eqW21Qx9lqHldIePMPV45
	O0qFRxvMLDklDv5JzSVrnTXgKgarC94VYlCDt5nM48hp2wVvS0QIn/IU5Nal9woZEJ7eSxZI8xUNJ
	pM6sSlebyGNvlw8FNdODqF2zVD/aF3jQiNGcYTGcbYBm9I9/qVusOjhlmV7SdIjEiQ8OqXAplhVKq
	42Po/xUrxLGQQd1ATuJx7FyyvSRu7J8g20KvOU+FKeJ7QTpMEsEj4gVvpCiLbkeH/omR9ik0vU9ns
	QSV28SSBvu37JsqsFMZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJ0J-0000000CLNX-320b;
	Wed, 09 Dec 2026 14:50:48 +0000
Received: from mail-qk1-x72e.google.com ([2607:f8b0:4864:20::72e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJ0G-0000000CLMX-3r8F
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:50:46 +0000
Received: by mail-qk1-x72e.google.com with SMTP id af79cd13be357-94a440c3a02so106747185a.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 06:50:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796827843; cv=none;
        d=google.com; s=arc-20260327;
        b=dObdA8kA5TD2g77NRRnJUJO5qsPivqDTVGNiZbt+tP6OqrvB0telAGrRylkX3Ur0Rk
         URHWf6mtVFtigcZ1K2p2ZKbYu79RBRb4JzFegoZShC9/dFCFsqy3mlNRicSLWgQciFwP
         qgKXIfgufK0F972/cLP5hN+4HAZ24NavPlca/9H7IZIw4/QOkauU64fbgaMHjxH7GjVh
         mFogcx0ATB4jocnGqKIhW1tg7LnT+itehibcFT5hoAgeld08SyOyi9QwLXhSbGI5a4Ly
         R4ZO2rnYkKzjjPLpbFY87WBjgW12YCBMn001SGafMaRZD9AzIwSJ7u3gokny+KQUp07D
         U9hQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LRPY/24vyKCTgq/5ectGYNBjYtZbfqOKtnd4X6Bnb+o=;
        fh=hqlJndKMBfC9RWomoCTP5l5/uRYnkJbA7Cwf219YEAk=;
        b=kUlVQetK9aNQ6BKLGEeFJV9h8l4lbBXbzxZJm6WKWrPHnspGyg5pxoMKZo8FV3kKIm
         sop0YX8JyrNvSt7brPCIekU6Mj095TActHqm4XiOrntcjSEWLQWwfEJJxBCU/guf20x/
         4QzG4T2DuijCKBIr9tncZFZ/n+HC12BPmGKgu/HAj8o4ZFxe09Lh3r1FxwRoUqwddH08
         l7B4p9WM5iqGIy5Uw6dfigtmkIGqUweK4HnzJtZRF4E3ZPI0hgdsnQZzN5q0zmRzWDrq
         fIe7bgbPA6Cg79tcIYObuEoWCkSxNkhcqjFPruNYUq6Rt/ahwNrC/LX2K2CVXxYix0My
         WDoA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827843; x=1797432643; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LRPY/24vyKCTgq/5ectGYNBjYtZbfqOKtnd4X6Bnb+o=;
        b=slct7fg5IwW6rtvoy1Mte26I4IyAU30D565Y/Qk+UF9NGkkToV8P2NvkpkxPd+/XpZ
         U8RuLn6V5/ZrWdysfcZqhDe/1LjEP/hp1CWBcz5IuXTk53rR3wO1bZXMOYy4SPFty3XZ
         MUHVJ+9KC7PERHYtZwx08EPYjAuhEabBFMzDe40YE6bWjCWpFkB9RLs6YU68GX+Pw8Yk
         0DZwmZXYQhL3Q9IL9v8lc/VPIEyYgXGBHphftZvNhlIbQx3cCM8czqJVKzwzLdG2cWlo
         34OO0zvczWbxQk7ByoqJXVx4ZJ3WVgM/QOb5Kw2Ucgwidvk8ensXfIrkophYcE3tbwHE
         ODkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827843; x=1797432643;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LRPY/24vyKCTgq/5ectGYNBjYtZbfqOKtnd4X6Bnb+o=;
        b=lQwn65jJ+kLpqgzIjZEl0Gy7U5SDOhSebrJsK0SUhvyl1aYlR6/3J3HCejRCgnX6UJ
         hhkhpJ2hvmg/2uxN4ifnyORzxPEWPjIn+FI+WKDaz0ciAW70GnMDC+VCuXRRZrZdAj6Y
         9Abmv5GqnPhmTkaoqBUvdCZMvfdIKJlSkyxvZINIYxHdWS5CaWqUw2ZFLjEJwP6i8OQz
         phmX3KW1AAfzWUUHV7p8xHOETpVpXfMI1RznKAraLnwJ+/no74u551XPEAQCh+AZAzG/
         rHtJTc+3s6bkHQp/rBw8UTIGqjrOOBhZbsmlV1TCoBplPBTZ/MvmWH/V2n7YHy6VhX5I
         ElBg==
X-Forwarded-Encrypted: i=1; AL+hErGNOvjFUMIk7pomzLGycMcCsyFVWz4A1HJAjD+fkTBDQ8J2uyxddQlXdSzZnYFR781D5Z5BjHVnKuseAfWek+eQ@lists.infradead.org
X-Gm-Message-State: APuU4Z/hOlUtwyKCE8kgG8Y+O2E3Wm4OlCo32Iv9EG6kwTqGt2BDKlBi
	NPHGMPFAq5kdPfiuUGyrMBxRFgMwgoId6xBikFvDk4KsdlBGXVWA4iBJ2PmDWd9DQdHLVxJ/xPN
	IJS6rBguzmrqehWAnYg9fwPKKyq9C6SI=
X-Gm-Gg: AZFdTZcrIyStmi+SuMlkHRi0RT0rvZWfSfKFxoUIZ3iVTF9UGJAtwKGGJMg09T/3p1M
	eQ8le6YARTPO+RMFlQ0ou17cWFtd1xMPxZjqNQhH8ahf5K1d9n17R82vIv8lsoAWi66wHM2wun4
	Rj2JxNpSlalRzBy5Tk9/XH8uMQhwXT5yrnnIlB+0vNnhHmLR5YBqskqxiHvbPAsNUyuqYIRt+TC
	ii6lrSCMLJaMbmw0mVeHxwbXYcpOBRovHdiKGAG2YJ3+o6H5002iwAjrZgXhb1eg5H/0yLzKzST
	on2XwGnSQhcYlP+/2guLblg7SYHwuDZg+Q9JdlYliBs3X2b1MERhUh3k/ZBGISpjdWia0UZrRwb
	mplZ4z17KyfDxb5IYpdjFzX1jJhHwfO+ogg8XSzl4cVXC/Pp74t20MtKkIIoFtWA62YlNIQ==
X-Received: by 2002:a05:620a:4153:b0:93f:1936:b229 with SMTP id
 af79cd13be357-94ac2eb6aa3mr513412185a.77.1796827842959; Wed, 09 Dec 2026
 06:50:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com>
 <20261207-dw-hdmi-qp-bridge_attach-v3-1-088dda295def@gmail.com> <pog4hyl6QQitKUftOCKfUw@sntech.de>
In-Reply-To: <pog4hyl6QQitKUftOCKfUw@sntech.de>
From: Alexey Charkov <alchark@gmail.com>
Date: Wed, 9 Dec 2026 18:50:31 +0400
X-Gm-Features: Aa3M54oVXTs8xxolDKVFHZC2z53PUO7qrFEWJpNq7GJOoIEtcp5LuNsuTVWQtyc
Message-ID: <CABjd4YzgB20ZVu_XcYd=sYgx37nYCUb_68ucZFmd0AvnfL69Bg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Viktor Oreshkin <imselfish@stek29.rocks>, joachim.eastwood@gmail.com, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_065044_968749_CBD2661B 
X-CRM114-Status: GOOD (  20.84  )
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

On Wed, Dec 9, 2026 at 6:36=E2=80=AFPM Heiko St=C3=BCbner <heiko@sntech.de>=
 wrote:
>
> Am Montag, 7. Dezember 2026, 22:57:15 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Joachim Eastwood via B4 Relay:
> > From: Joachim Eastwood <joachim.eastwood@gmail.com>
> >
> > Fix HDMI EDID reading by enabling pull-ups on DDC SCL and SDA pins. Wit=
h
> > pull-ups enabled reading EDID works fine on two tested TVs. Exactly why
> > this is necessary for this board is not known. But there must be some
> > kinda design flaw.
> >
> > Fixes: b53864811b35 ("arm64: dts: rockchip: Add H96 Max V58 TV Box base=
d on RK3588 SoC")
> > Suggested-by: Viktor Oreshkin <imselfish@stek29.rocks>
> > Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> > ---
> >  arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 8 ++++++++
> >  1 file changed, 8 insertions(+)
> >
> > diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch=
/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > index e869f7ecf93ce..8833d04480da5 100644
> > --- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > +++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > @@ -348,6 +348,14 @@ hdmi {
> >               hdmi0_tx_on_h: hdmi0-tx-on-h {
> >                       rockchip,pins =3D <4 RK_PB1 RK_FUNC_GPIO &pcfg_pu=
ll_none>;
> >               };
> > +
> > +             hdmim0_tx0_scl: hdmim0-tx0-scl {
> > +                     rockchip,pins =3D <4 RK_PB7 5 &pcfg_pull_up_drv_l=
evel_5>;
> > +             };
> > +
> > +             hdmim0_tx0_sda: hdmim0-tx0-sda {
> > +                     rockchip,pins =3D <4 RK_PC0 5 &pcfg_pull_up_drv_l=
evel_1>;
> > +             };
>
> hmm, not sure if that won't cause problems down the road. With this chang=
e,
> the board has two definitions here and in rk3588-base-pinctrl.dtsi .
>
> And if for whatever reason the node-name in the pinctrl.dtsi changes, all
> hell breaks looks ;-) .
>
> So I'd think the pinctrl override should do it via
>
> &hdmim0_tx0_scl {
>         rockchip,pins =3D <4 RK_PB7 5 &pcfg_pull_up_drv_level_5>;
> };
>
> &hdmim0_tx0_sda {
>         rockchip,pins =3D <4 RK_PC0 5 &pcfg_pull_up_drv_level_1>;
> };
>
> to prevent any such conflicts.

I'm also wondering if the drive strength overrides are warranted. Too
strong drive on an I2C bus once caused extra ringing and spurious
edges for me on a different RK board, which is pretty hard to catch
without a scope, specs and lots of patience.

Best regards,
Alexey

