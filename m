Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F1CB606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 00:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sDx4e1WW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CX9J7x8O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:References:In-Reply-To:From:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=svWi2YgcAtSQYUa53Rds06rliik7YEQ9ephFUUc4X2g=; b=sDx4e1WW1waSBX
	k7r4lZagVWnXRUWtLYzX40ylbjy0A4qO892OnQTs+rKCRuLqvLqnyogAVubqFuHVj+qnMFBHPzVT6
	n3/XdOi3SKgpBw3t/SuSNviCEVFccDpHNgFaNF0cGF6tQfFQic3QFS6H/nd8ZmLifC91dtuqtJu/A
	ookr+rwH34XELi9CvtSxbyIydfuwjyeS9qKc/JWkXA119Iv+StPdi2kHBPE9c13tsnK6aM3/VXzFy
	euI9apQGz1K/flxr/CtC694ykqPk4qGrB18vWnOnmCvsd6Dq2Bni9AB16TnSHWCMNKzcUfcxgX9MN
	gQFz2lglzIGkn4ztIe6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf4hW-00000005Sq0-2VTm;
	Sun, 20 Dec 2026 00:22:58 +0000
Received: from mail-qv1-xf36.google.com ([2607:f8b0:4864:20::f36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf4hR-00000005Sp0-0HQM
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 00:22:57 +0000
Received: by mail-qv1-xf36.google.com with SMTP id 6a1803df08f44-9213922de73so43723146d6.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 16:22:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797726171; cv=none;
        d=google.com; s=arc-20260327;
        b=ZZNPbZs5TPUN41Xbus3M2YzJ4JkdM+MQiv/AxCcWIvx+tAFskkUEgMYs9AzWNAjOrA
         rYmsK52E9wUZXrIGgiEMkYIiPJ6FzeffYeUjdKDSMFvuUkQOGnhxBjFyq9cO184BeZgn
         OKIz4YpqRit813s5D4Mur/+dIYoV0J8YvzXmDjhfshroEztRPtwep/IWBG+vQ/oSooiY
         N4KCZi4C6+eRjJCZGwTWB4zgbIkrI+0O4UMLYDJ+FLjE9XeFxXcMe/TcWYHW4FmwDqrb
         4oeMwVy30U/Jp8yNzPcieasXhuBE4rlemzoEW4CuABArR21STt+K7HMKb64rdR7c+A8t
         ZNUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=svWi2YgcAtSQYUa53Rds06rliik7YEQ9ephFUUc4X2g=;
        fh=lxeRxQfLJjXEP9bo268JlD/dWdrEDafAjafrjhZ0tYI=;
        b=n6v2OxTibcQndSwdKSHsrRnBbr+gGjmC96Z/+8DbHd2vu6/aC5sA/BgrrDjEtjxYLK
         g/vNxU5GMKTb+BQ16kgCnrkdBl/G82zhih8Qu7qRD5z92QoVENnZB+T/lGb84EDhrwb7
         OzZmcjQMleyc0gsrbxnGT5+TDNexJ1QY6Go3I8TvtQnbK9LrxyHJ50b2xRGmIw4+05KU
         IXo1e3/WZLoFU4DEBIhpTRN+CfBq49O/mRMO8LHST+cO0LQI/PrpAqS2PfcwUpte8eCI
         XOfEU56C5osV3yzkZy7MSyeAcU1wJ+dOtVPgS1yV/tS2971BsFoRg7oTfp5FDioIJLTe
         8tiw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797726171; x=1798330971; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=svWi2YgcAtSQYUa53Rds06rliik7YEQ9ephFUUc4X2g=;
        b=CX9J7x8Ob7gHkM74+3gDcz1HvESYLv6UWAtS7OEIHqE003+4XcMM8lwOzTZAjHAs7D
         XvlAwiB3k6P2bZzaqmbpdBgMr3ifkP9HWq02Pr24w9zHPRlvMIHAxPLkugkoAb4UwRWW
         xlvjf74dVhAtXYWkIObbYO6LQGhuJvHsTR9UN7bVnw0a6hVGLGDcqWqj4v2GLWH0h2rZ
         OCIFqk5s9X3NzOo6c/7sqliMIbU0Hsblo22Nx3kVqC0vKILNR4fpfeRmyUPYTYnwrty7
         N+wqgoAWngGOnO+YE+kNwn1cNZxSwVY/F4hBCKWGx41NeXrqvSyyGG2KjmR1+wjkE+pu
         5R+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797726171; x=1798330971;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=svWi2YgcAtSQYUa53Rds06rliik7YEQ9ephFUUc4X2g=;
        b=v/hHMOASK0iK+CoGX5ZFdl/ziASYupHz9RBzfzR07hgkqmCA1TPlaSrnNS3XKQ5efk
         DV7dyBqZzYSr+CXozi7R4xjrHqBXR3EK4B0JOS5Y1FyEYUN4Yx8wi0h3ZdW6mLIwsdAv
         ZiiBc1kkDJmfRJQ2p7aO5ftRptrMuMfb3DjbR9a0S5UBtsXT2JmDMDmEi2mFKbpD9Fz6
         6xt8EfjZ1AmQeNPwd0WRcUuEMjdQJ9PiNAYB1J1SpuEgfLwwwKprz/1Tt/Vr6yjaxad+
         OXTQNdA7DCwgobz7zXLNu0ei9utOShI8AulqTfAgvyLi7YT2mMJVs8rxbwalnxDQVX03
         wakQ==
X-Forwarded-Encrypted: i=1; AL+hErFtGTjR3Izq34YcpwXYLV276oU9SZ1CLa6VlbuNNuEWrW+eIg+dTYfaO9dD7PNvmUPZoGXW6QICj3w9PmCouokK@lists.infradead.org
X-Gm-Message-State: AB4q+uFZaDdSpTRr/+9Xk31sMwabrYTvgdO8wIYlUgXCAG2W3kYgMkz6
	Wle/DT+jhYg9DGTbxIazaQcwk6obmVubwfbnqfBdgK64NSF8kcGvTPOLtAyQNGh8Cv9kINjR/mO
	Ma+YbiBDNaqBOp9Yytg6Ky2+TUdmyhFpYvBTqeAY=
X-Gm-Gg: AZFdTZeakxGMSU+JSFQAnI7EB5GO/ZEObz0YVjINwcQDTpWmI3waX21UPfY+a2IORlJ
	P1EIJgO8/FEliDczmbUY61LcSwlXBbRyScDqlBTe52PNeOtATIuu+7bCUdnfuWIOqjJzkumz2qB
	n6dbA7MSC0BPRoir4JFaU1LruHLVd8a5ZEihreKsVpVT9hdjUO+evD0nzAimYAoVAz9H5tlANkx
	oKC7EZX9JH8dQxjKdCZmB719oKm/G/vuN0mqwbs+Ed72fk+x3E6OHQ9nT2DT/cSJsSPnFmuTeUp
	CKBsUxQgM1fYRjbjHo3tebTQOZiVXQxmq/PB2l0vxzJWAD5C0RcDXxZsJd1UTEXkLdy6eaKT4CE
	QuZVt3CqUl7+K1ycwh/FMvxELH2e9sSiIr+807kkPd1Ar97qquAIjBNVr
X-Received: by 2002:a05:6214:3bc3:b0:921:1632:1f8f with SMTP id
 6a1803df08f44-92471d7d8afmr55842736d6.51.1797726171062; Sat, 19 Dec 2026
 16:22:51 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 19 Dec 2026 19:22:50 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: yaozhonguwl@gmail.com
In-Reply-To: <sashiko-outbox-274462@kernel.org>
References: <20261217041427.926-1-yaozhonguwl@gmail.com> <20261217041427.926-4-yaozhonguwl@gmail.com>
 <sashiko-outbox-274462@kernel.org>
Date: Sat, 19 Dec 2026 19:22:50 -0500
X-Gm-Features: Aa3M54o1ckAMM4IAKRSf0UqRxZYIfkEYYyAxi7GS8n2jQx01jh9YuYFaAEwEfbs
Message-ID: <CAMMoWhd7styOyN4_tMQSZ-gBK7SgDMdNauAwyUZYUgwMJFCq_Q@mail.gmail.com>
Subject: Re: [PATCH v7 3/3] arm64: dts: rockchip: fix power-off on Firefly-RK3399
To: mfd@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	lee@kernel.org, heiko@sntech.de, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_162253_121987_634C14B3 
X-CRM114-Status: GOOD (  19.72  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for pointing this out. Please hold off on applying 3/3 while
I check the GPIO assignments.

In the v3 discussion I kept GPIO1_B5 with the backlight because I
didn't have a schematic showing that the assignment was wrong.
I've now checked the Firefly-RK3399 rev. 1.0 schematic [1].

Sheet 14 labels GPIO1_B5 as PWR_HOLD. It feeds PWR_EN through R78
and D3 on sheet 15, and PWR_EN goes to the RK808 VDC input on
sheet 17. BL_EN is GPIO1_A1. GPIO1_D0 is CPU_DET and goes to the
MCU on sheet 16.

In earlier tests with pwm-backlight unbound, B5 was an input
reading low. That doesn't cover firmware leaving it driven high.
The v7 power-off test didn't record B5 at shutdown either.

I'm considering moving the backlight enable to GPIO1_A1 and
listing GPIO1_D0 followed by GPIO1_B5 in power-hold-gpios, in the
order used by the BSP. This would give B5 a single owner. I still
need to check the board revision and test the change on hardware.

[1] https://github.com/armbian/armbian.github.io/blob/main/board-schematics=
/firefly-rk3399.pdf

Thanks,
Yaozhong



On Thu, 17 Dec 2026 04:24:55 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: rockchip: rk3399-firefly omits GPIO1_B5 from
>   power-hold-gpios
> --
>
> commit d6369a92e4eed0341f070f78c36258f8f01cfe21
> Author: Yaozhong Li <yaozhonguwl@gmail.com>
>
> arm64: dts: rockchip: fix power-off on Firefly-RK3399
>
> This commit adds power-hold-gpios (GPIO1_D0) and power-hold-delay-ms to
> the RK808 PMIC node in the Firefly-RK3399 devicetree so the hold pin is
> released before shutdown.
>
> > diff --git a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts b/arch/arm=
64/boot/dts/rockchip/rk3399-firefly.dts
> > index 3d22ae64b234f..4de9adad9c784 100644
> > --- a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
> > +++ b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
> > @@ -343,6 +343,8 @@ rk808: pmic@1b {
> >  		pinctrl-names =3D "default";
> >  		pinctrl-0 =3D <&pmic_int_l>;
> >  		system-power-controller;
> > +		power-hold-gpios =3D <&gpio1 RK_PD0 GPIO_ACTIVE_HIGH>;
> > +		power-hold-delay-ms =3D <200>;
> >  		wakeup-source;
> >
> >  		vcc1-supply =3D <&vcc_sys>;
>
> [Severity: Medium]
> Can omitting GPIO1_B5 from power-hold-gpios still leave poweroff broken
> when pwm-backlight is not bound?
>
> In arm64 defconfig, CONFIG_MFD_RK8XX_I2C is built-in while
> CONFIG_BACKLIGHT_PWM is a module.  When pwm-backlight is not loaded,
> nothing deasserts GPIO1_B5 and rk808_power_off_prepare() only releases
> GPIOs in power-hold-gpios.
>
> If firmware or the bootloader leaves GPIO1_B5 high, poweroff will still
> reboot the board instead of keeping it off.
>
> Sharing GPIO1_B5 between power-hold-gpios and backlight enable-gpios
> would defer or fail rk808 probing (CONFIG_GPIO_SHARED_PROXY is modular)
> and conflict with backlight toggling, so checking the schematic to see
> if GPIO1_B5 belongs in power-hold-gpios instead may be needed.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217041427.92=
6-1-yaozhonguwl@gmail.com?part=3D3

