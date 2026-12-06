Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD8E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 21:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hUmSh+cT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XrZZg3Zg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BghqLpNW4nWZZvxYDZOYxmlY+KZxmGWp5w1wnSh2MMw=; b=hUmSh+cT2Ugfyg
	WKd1xmHnFmAduc0aHz5nIz4D46S5e54qLeukttYC7RqJJygEOs9C59BjWtGpOHAt5gA1yDzPHRIJK
	42HfQ8mBA3GuItR49GnU+aVrXXITuwVabsvZY1A5DeCSXDc9tUpHY8EGuzSn6yJh80nmT7h6owzIb
	fexyzKKnBTAHXu1UqE/JzU+RmkARtU9EbF0J2TBUpxnhoW/tAD6IIzixbYSHrdTFoQw6XdzLqnz0Q
	/qm6KB3gN9zKoKo1FBFI+WWeaYZov7S6IcHZ5q/luhkfswQvMzNtpjMA+J3NfJn+ClxfXHO1JJeOO
	pGKnrZ6ZtdU0yMLEUNPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJTF-00000004478-0lGF;
	Sun, 06 Dec 2026 21:08:33 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJTE-0000000446o-2uy7
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 21:08:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E359344DF6
	for <linux-arm-kernel@lists.infradead.org>; Sun,  6 Dec 2026 21:08:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 897C61F00A22
	for <linux-arm-kernel@lists.infradead.org>; Sun,  6 Dec 2026 21:08:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796591311;
	bh=BghqLpNW4nWZZvxYDZOYxmlY+KZxmGWp5w1wnSh2MMw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XrZZg3Zghk+wk032ovGtnBu2wLB1s9z+u7LDzs0HzKuXPgS92mpadRImjWnANMaoi
	 gaGfVHuI4W1rQG8+n2y5IhgyDu73yjNWlgz+ck9vXYIyA4Cn+qDYSO43uNcGVXJkY0
	 JsRb0eOJuSRgAuyE9CocBtgQVe1YBg+gFo0idV9EDSKj2PXY10Kvg0KCYcvn+kS56B
	 vxYQ/eEh1IdnIw8kPH67Rar997OSN3T3Eqwhlf4vWXY5Pmj8M03E5gmTv5INc6a07c
	 OOWec1UHR7c4VWBewmZqnfNPsndd/aOwBy+sGktR4WwmC0KfEwRRcUmHFcsQUd1W24
	 DxQGu4bGnnH5g==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c1479a959aso2171058e87.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 13:08:31 -0800 (PST)
X-Gm-Message-State: AB4q+uG5uVaM5naYoxBjJ16qIjFTzXoSTASwgBcGcQewwK/py+YD1egK
	jbOJ9lRBwEq1CsLgRqZbwJkb1OeOux3/Ybt8I9WsUnCjWAmJAuxDxnrqvemRDOV/sFWpCZRomsw
	tuh3GPez6ycK4qqcH/xZQICOpsoXsdEk=
X-Received: by 2002:a05:6512:3e1c:b0:5c3:99ae:a5b5 with SMTP id
 2adb3069b0e04-5c399aea81dmr564390e87.17.1796591310328; Sun, 06 Dec 2026
 13:08:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206193528.136838-1-wafgo01@gmail.com> <20261206193528.136838-3-wafgo01@gmail.com>
In-Reply-To: <20261206193528.136838-3-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 6 Dec 2026 22:08:18 +0100
X-Gmail-Original-Message-ID: <CAD++jL=SyhddG5aX7J9JmtZsT4VNBGP7tcHYgTEzhAqpwfxxuQ@mail.gmail.com>
X-Gm-Features: Aa3M54ryIqhp8JvwdfQte17KVaYPOh4e8mTfprbDoNj7nQX3yc2tjqEaZXaNjVg
Message-ID: <CAD++jL=SyhddG5aX7J9JmtZsT4VNBGP7tcHYgTEzhAqpwfxxuQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] ARM: dts: broadcom: bcm47622: Add TWD, reboot and MDIO
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
	Russell King <linux@armlinux.org.uk>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org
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
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Wadim,

thanks for your patch!

On Sun, Dec 6, 2026 at 8:35=E2=80=AFPM Wadim Mueller <wafgo01@gmail.com> wr=
ote:

> Add timer/watchdog block, reboot via its soft reset bit and the MDIO
> controller.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
(...)
> +               twd: timer-mfd@400 {
> +                       compatible =3D "brcm,bcm47622-twd", "simple-mfd",=
 "syscon";
> +                       reg =3D <0x400 0x100>;
> +                       ranges =3D <0x0 0x400 0x100>;
> +                       #address-cells =3D <1>;
> +                       #size-cells =3D <1>;
> +
> +                       watchdog@80 {
> +                               compatible =3D "brcm,bcm6345-wdt";
> +                               reg =3D <0x80 0xc>;
> +                       };
> +
> +                       reboot {
> +                               compatible =3D "syscon-reboot";
> +                               offset =3D <0x8c>;
> +                               mask =3D <0x1>;
> +                               value =3D <0x1>;
> +                               priority =3D <128>;
> +                       };

Skip this reboot hack, use the patch mentioned:
https://lore.kernel.org/linux-watchdog/20261015-genexis-xg6846-watchdog-res=
et-v1-1-9577d65223d5@kernel.org/

Yours,
Linus Walleij

