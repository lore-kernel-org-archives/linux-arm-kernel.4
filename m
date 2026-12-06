Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E233F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 21:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dPrypoHe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fS2BMr3n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QMkd2Btx4ue+A2cNPgAtBxDSxsKrI5IxxfdWSw+fpAM=; b=dPrypoHeec3Xzy
	xG2D6lYBCblcXh8Fw3amtyqUfWJVJbHbnqqX1tbkMzsqBXKAW5Hszy73nKLlY4D8YiyWd43XAigKD
	43tDvLBrYttBMgiYBG68NoAZfmklpLhYRd3ZK84Gnv+CSOZuHgfSXnfuQXgDfMU/AiYK8tbHWE7PK
	oWAD2AKDft2mANiY51VLLV87PdBO2MX7DQhEllvJisiJN7reF82xt1mHfy5xZmAf/+nWxPCyn1jjl
	6T9xE/9lcBCd+H+HWTavtTPfMyWAz6qdsXJhlq+35WEN8BYP2bHVknGV+cGjLunQK/FWafm7AMadF
	ARbZuyiI35KdLpkiAAoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJO0-000000043co-3ECZ;
	Sun, 06 Dec 2026 21:03:08 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJNz-000000043ci-38Ur
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 21:03:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1005560DF1
	for <linux-arm-kernel@lists.infradead.org>; Sun,  6 Dec 2026 21:03:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB7821F00A10
	for <linux-arm-kernel@lists.infradead.org>; Sun,  6 Dec 2026 21:03:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796590985;
	bh=QMkd2Btx4ue+A2cNPgAtBxDSxsKrI5IxxfdWSw+fpAM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fS2BMr3n+42Ky/Gr/soUH9AEhBR2Qc7C3LBMsmffcnJ+g0xnRMgpK+SnWLw4yIqLO
	 Ftz6NLgZWPdYh/S+7w/sVjvuresUgMi/IrNMveJKy4OOhA4B7NHc/O4yNlW89sJ7yh
	 bH5S7cAU5O0pDGDD/fEGnK0sQjFNdSvKdg82Uhuf26+7Fqnq/c+Ux6pd+x1SsWeqUN
	 2ir7iGL6XKtytbldS4kxLe+CAdecTFMvnDFunN9o93Z0MwjFVO2FpkRV0paCjb94VK
	 1Q5ocT9htsPm7ETSXIn5XO22/SniHtM9bl0xAwQ/DYEzmCRO2X6DXbiW1w4ARwiL2+
	 BakuHhXekofvg==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so310376e87.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 13:03:05 -0800 (PST)
X-Gm-Message-State: AB4q+uGdchRDrrbHLlAEtJZsv1B0mBW58tK/t4yl1SuR9E8ei13S+ZQg
	Ei3iPVqGB7hZs+AEvhSNhEuRE/l56raVsXkn0+eKAGIz/6Fhb8L5GvTKoP7MgEqgA7RupnecQmr
	FTnyu/hu7HFJck7uPz8Msb79IjEyJgA0=
X-Received: by 2002:a05:6512:3e1c:b0:5c3:5bd9:4b70 with SMTP id
 2adb3069b0e04-5c3861a0274mr2008002e87.62.1796590984553; Sun, 06 Dec 2026
 13:03:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206193528.136838-1-wafgo01@gmail.com> <20261206193528.136838-2-wafgo01@gmail.com>
In-Reply-To: <20261206193528.136838-2-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 6 Dec 2026 22:02:52 +0100
X-Gmail-Original-Message-ID: <CAD++jLmh_8hYnM+3xvJ4_4ee-Ga8SkuT9S7OYb5tHvEE_R2fkw@mail.gmail.com>
X-Gm-Features: Aa3M54r-PENbrp4vfo-VmUiM4UJbZETRNLviTDwEy4MYcVCi-px_5utThD4MJes
Message-ID: <CAD++jLmh_8hYnM+3xvJ4_4ee-Ga8SkuT9S7OYb5tHvEE_R2fkw@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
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

On Sun, Dec 6, 2026 at 8:35=E2=80=AFPM Wadim Mueller <wafgo01@gmail.com> wr=
ote:

> BCM47622 has the same timer/watchdog block as BCM4908 but a larger
> register window (0x100 instead of 0x4c), so it cannot fall back to
> brcm,bcm4908-twd.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>

Looks reasonable to me!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

