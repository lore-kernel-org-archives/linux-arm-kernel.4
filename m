Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F13606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 14:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GY66KnuP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sowm/dlL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YnaViQfKvTUPGgu1b7J8H+LHsgOGBEJQMG+RwkF7WGo=; b=GY66KnuPtwecLc
	sllc4NfQ9F22DV2gJNp+vSeRuZaIdeC4RL5R2eZv26OMSt2wexr9az6OBAKrYMmaSgr8ZtLvTRKOH
	g8pkJ4wIQyRLCHMP/G37BPywgLvMW4aVAByDjaz0lzAgUMD9X1oEM8s5TDfBNHf9WE08iz21TE5eq
	Sb9RZ/FoHpIl3OEdfc1+sfcknYb3sVtJgwhZVL2QkM1cqhNdxirot07IJMnLPsMQ850iI09rb+dGh
	/xtezawLXTc2B9AqsJBRZVT7shDM+LxvU9nq+/y9mGyS8kQwYbyDqlcJRtQzW8kLHVqrTvtR97dyz
	3b1ZQ5gSiFjZdwEVjFyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfeli-00000008KJe-1P6r;
	Mon, 21 Dec 2026 14:53:42 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfelf-00000008KHY-05dO
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 14:53:40 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so5332881a12.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 06:53:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797864817; cv=none;
        d=google.com; s=arc-20260327;
        b=JihPTpyguexJfhqCS0RsnfgVrx/r24KTsAB6o35+dL6EaoKK+dKvI6nXNQnBt8sK1S
         77Hlwhfm+WnS7JdZyAt2BaxRfs8OYd0yL2iiFhgOxsSzbJ3AR/KB7CF6T59YWOmoP9mk
         3+MRR/nC7Hr3nAOXvBlv5z6A4hAS8ZGbES3tMF0nUWlgkZpO6IRACr7QovJ8c0tvCPwO
         G6aOSB1gUn1NS6wmbj/r/8+w8bVSstj2rfBiXkoz7ulZkp5/MlimD5ivUucFRepj8yp0
         wkift+yddRBN7FhRMHIn4PqvBOR5Wuruo0PGhYXtiwCIrKbagEunG7rYlb/9cYLcVq+W
         C+Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YnaViQfKvTUPGgu1b7J8H+LHsgOGBEJQMG+RwkF7WGo=;
        fh=IebiaMYu2w1wahoMcmsHKT+rSZ8npkg6j2u4zhiLc14=;
        b=mMyw9zSRwkj32SiWHncIMbwSvOrx58DTOPD2Mi5YR0xMw/2LcVm1raFTGFtiqBQ2A5
         RLvt3gEeBkJP2dIIW11yFX2KMRGR2WJ2yJ0oyFyYIFarrSGrr69LGbwc+k9CHSS8M7YF
         ScsClxo5YdCrFfg/L+z21M3bVP7uhtUFaxHsYEcu6u9X/YaTXaYLRd9YbGKMYGKKVbBq
         xOHXJLazRaiGdEUKH+etk91CLg3cZ9hpzKbGVmCgoliaySMrChkMFTAuFQKp51PYVALM
         CgxY+3YbisxBj3UogPKIPJ5GCWk/Z2PcaAn4yY81t0zPTUM2MkSpbeYc7MKXy98u/HP0
         71bw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864817; x=1798469617; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YnaViQfKvTUPGgu1b7J8H+LHsgOGBEJQMG+RwkF7WGo=;
        b=sowm/dlLPcCNtpUBGOt9Z0WpGI5HK3dbprhNvWPQMEEh7FUM0LqEdxHeQV01Ppgvu3
         Gx/bsJbJsybanUJdbB66aeY46FKZRu7MQiUXMicsSl5Ag5MJA9BGQKAVahNfr+nURezw
         ntR4SuurCVFLYNb3aDHD8ogPEyp/RX/r31+gW49LSNe9o6Y3xYpMfxfODGWrBGUxbWSI
         hj+MDfu6Io2enneZH6N1nY6Y8OemYV+RZSQaLbuqRu3b7mQ8CnUKhCw5rZusEXyvxCYP
         w02tfThJy9mCnVKjVoJ8y9fuHvScBR269hhnsfNtxYcSq/T2Ym1mpDqOSQvJsQq1U+Lc
         gRKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864817; x=1798469617;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YnaViQfKvTUPGgu1b7J8H+LHsgOGBEJQMG+RwkF7WGo=;
        b=wbSaQxD4hb3adI4+bebwaW/6q2PqZADFUJwxnuZ1bnesVYSJbpXJU6fHctK5Rkub2y
         EYMpufLVy9L++SzbK2zgPZxRsajN13bfA+G0ND/XVX/P4jkDqQWrPzVhDhpn07lOHjXU
         56CB3Gwl4NxWuolYX84TZDjriFyLBvoshgZbOBJlpwjxNrGixX8cusK3W0VUcoZa2vcW
         aMfsxvFJmzebGsYAqhZhh8yhDB4m9HKaa9aX+Jk7GT+l1i6Q2k3Bcma/vVYt73LKyq83
         vx15CDF3qb1cPtkqqD/3n7oubMIMjk5OHgreHZzPs8HvvFG84hqiP6uuR/XgnVdd7mmT
         wcMw==
X-Forwarded-Encrypted: i=1; AL+hErErZXvxjFLih5hxS/a2vpxj3zPfNSGzC0/HffcQcSO0wgsCqCr7DVI/X13SCTQjTJN4bQkmjv/XQ00jsU90aXxp@lists.infradead.org
X-Gm-Message-State: AB4q+uEkMXvWLo4YH+WXWIlwWZArholws8BawAHgmGhktn1naLcDgMAZ
	2XHP4KfQvqPk6F1Op8zxeQ8pLNow8iCNaMdA0mn6zeg2ViDJny+WXqjUf5df5dAIBsHLHQFdGc5
	/c/0CZee3a5pgcRASOZ80OCYc2nl9If4=
X-Gm-Gg: AZFdTZfFpFenAz39ESYp4eRTBM/leCG30fDz5qHhtM46cSg5avz/o/n8FUXS4wUyttv
	D/XTKYlqGuXCZp+xweN288ChvwqauyiwMxTVwp1WcqYlchHrWbxfQbPF/IR0NV7TFjKTjQeqd9r
	/Zv1pv10vzzIj3vWJfqgPM5NfrrVHoDA5ietbPNjG/jlqyLxAKroODi3O6CK4yuAxB5vKGzADZE
	LZ8g0PAs37G8U8HtUhG8+KH5rcs0x6EkSWG0Dx6xtNaGOO90z0Lq+UgmEfiPhk+jSC9//MxH/KO
	BWqAB23feTJftaCcRHU3eqsG+I1nL4LZPeXGr8WbEMdvfrABShtMvTJHJRL4rUgkJEEbK7RW4WP
	iXkVMGOYoxO8MRQuHbnvXoSIO4rEya6H3uk0hLd12f+51KmMNCkP4Cqtwi5k0LUU6/Ltv0hTTLj
	9NcThHEYp24Yvct+81sw==
X-Received: by 2002:a05:6402:c6d3:10b0:6c1:e2d9:c7ab with SMTP id
 4fb4d7f45d1cf-6ce63da7738mr2432462a12.30.1797864816439; Mon, 21 Dec 2026
 06:53:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212082629.81478-1-jerrysteve1101@gmail.com>
 <20261212082629.81478-4-jerrysteve1101@gmail.com> <960cf106-46b5-46a0-9be2-92dbdaff4bcf@lunn.ch>
In-Reply-To: <960cf106-46b5-46a0-9be2-92dbdaff4bcf@lunn.ch>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Mon, 21 Dec 2026 22:53:24 +0800
X-Gm-Features: Aa3M54rnhZyXCXEvi3JhKI-lx1TGdGSHGBJX0-AgvbCn9Ock6OHXh-LqbpI3Wrs
Message-ID: <CADOC9A9wTGoLkue+Tzrk7GPQdaat9Vfgt7dvENq8-gUGViqDww@mail.gmail.com>
Subject: Re: [PATCH v5 3/3] arm64: dts: rockchip: rk3328: Add Meibeike
 BeikeYun P1
To: Andrew Lunn <andrew@lunn.ch>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_065339_087632_D3142010 
X-CRM114-Status: UNSURE (   8.54  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

Andrew Lunn <andrew@lunn.ch> =E4=BA=8E2026=E5=B9=B412=E6=9C=8820=E6=97=A5=
=E5=91=A8=E6=97=A5 01:48=E5=86=99=E9=81=93=EF=BC=9A
>
> > +&gmac2io {
> > +     assigned-clocks =3D <&cru SCLK_MAC2IO>, <&cru SCLK_MAC2IO_EXT>;
> > +     assigned-clock-parents =3D <&gmac_clkin>, <&gmac_clkin>;
> > +     clock_in_out =3D "input";
> > +     phy-handle =3D <&rtl8211f>;
> > +     phy-supply =3D <&vccio_3v3>;
> > +     /* TX and RX delays are applied by the MAC, see tx_delay/rx_delay=
. */
> > +     phy-mode =3D "rgmii";
>
> https://elixir.bootlin.com/linux/v6.15/source/Documentation/devicetree/bi=
ndings/net/ethernet-controller.yaml#L287
>
>
> > +     pinctrl-names =3D "default";
> > +     pinctrl-0 =3D <&rgmiim1_pins>;
> > +     tx_delay =3D <0x26>;
> > +     rx_delay =3D <0x11>;
>
> Try removing these two properties and use rgmii-id.

I will fix this in v6.

>
>         Andrew

Regards,
Jun

