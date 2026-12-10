Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E3D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 22:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1OqaAAqv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdnxL245
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4kimT4wBZ2L/cd8YtwrEjwIbNOUOCCSFWNRNPgArtcM=; b=1OqaAAqvK9BI8E
	IKthI1inG3/y+VuwNJkGGOL6ZcO3G2oWCSWd24SwPRCG1oX8+I5cG8NZ2UqdnpuZpGAZWlzFiExlp
	zNYZBak/G6eRigp/U86DbtEzzwZNRYrymni+xKkZbFDqut1cVCoPQh0sXgXeWs5vxFjx+obLutX6a
	O0GC+Ejx5Y2hrQv/lhOKACGz7fr8lO+NZwGApZaTF/HQqDYN9BBM/kd9rieNiOtsDyYLrmWFdvaGp
	E9K8BeXufxllFirmSF07QEHmwfFCQQl371f3/hONoT6I/z9qDUyZrlz8DspJJdkOwsCuMlzrdqP/t
	AEXMTquKJZ8AO24DlBKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbn0L-0000000Go5G-36y9;
	Thu, 10 Dec 2026 22:52:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbn0K-0000000Go5A-1TX6
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 22:52:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DB8F045971
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 22:52:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B83921F00A13
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 22:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943167;
	bh=4kimT4wBZ2L/cd8YtwrEjwIbNOUOCCSFWNRNPgArtcM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JdnxL2459eez89g1Bu300uP3mm4KYbaijbI7+BUzA6ooARCF1KhpDFrYawzaJr13+
	 X6MChU/yzDaB9ufD3kqRikNGoW4+BGGd6S+OkPg/3BtslSHiTE7LoxEGyblLK4nQyx
	 SmvFAceCLJVtka8xMNh1/+xOCofZbqDF0ncw2Tk+sHrZhhKizmIvR+zMaZRzRmpsEl
	 2psET3ywPUvZPPYE0skFyFL5AZh2XM1MBjI1moqAlsmPV28l6HM3uWkL/8lhPH7Y8F
	 YyJTFd+i5YdPvhNLjyxaSHMrSL5nvoxib6yNdXP78N0s9pXALx1u6CYpHx6gpqo4ow
	 cktUkOEUyTHPw==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c39f43238fso164344e87.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:52:47 -0800 (PST)
X-Gm-Message-State: AB4q+uF8PCx/SYZyHjvHVMAoZzWKcWxS+qasPUK1GBRUgCEyc6MQ4XGh
	5AC732pT8SR9NOZ45FzXFfNOvnszNvM/CiCYOTpDc7tquy1XAa0dsVLoBGby58X0CpjXqeGEHVU
	xKOAftTeOkZ0LAz5lLZmCMMxyoOaKETA=
X-Received: by 2002:a05:6512:224b:b0:5c3:17b3:3772 with SMTP id
 2adb3069b0e04-5c5055696f7mr144872e87.63.1796943166544; Thu, 10 Dec 2026
 14:52:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209080629.24676-1-wafgo01@gmail.com> <20261209080629.24676-3-wafgo01@gmail.com>
In-Reply-To: <20261209080629.24676-3-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 23:52:34 +0100
X-Gmail-Original-Message-ID: <CAD++jLkM7FfaDj2SMDYO=_Q2DJBTyhjBmpZ3cVnYwTJtSVJgwA@mail.gmail.com>
X-Gm-Features: Aa3M54oqKC2CWJfs4XwuK0FraitRp3nsQ5x7uxDkHAZopd2juwZBwmq8ldEl9Vo
Message-ID: <CAD++jLkM7FfaDj2SMDYO=_Q2DJBTyhjBmpZ3cVnYwTJtSVJgwA@mail.gmail.com>
Subject: Re: [PATCH v3 2/4] ARM: dts: broadcom: bcm47622: Add TWD and MDIO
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Wadim,

thanks for your patch!

On Wed, Dec 9, 2026 at 9:06=E2=80=AFAM Wadim Mueller <wafgo01@gmail.com> wr=
ote:

>         axi@81000000 {
>                 compatible =3D "simple-bus";
>                 #address-cells =3D <1>;
> @@ -126,6 +134,19 @@ bus@ff800000 {
>                 #size-cells =3D <1>;
>                 ranges =3D <0 0xff800000 0x800000>;
>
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
> +               };

Is the watchdog really inside the timer like that?

Other BCMBCA platforms do this:

                watchdog@480 {
                        compatible =3D "brcm,bcm6345-wdt";
                        reg =3D <0x480 0x10>;
                };

There are indeed a timer at 0x400 as well but no-one
bothered to register it yet.

The Broadcom people should confirm whether the watchdog
and timer are really related or separate units, because if this
is better all other device trees should look like this as well.

Yours,
Linus Walleij

