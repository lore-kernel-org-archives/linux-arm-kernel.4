Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F3E606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 21:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o06I9nDn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6s21QUr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ntBuL0UZN1YJr6hWOsL/hTlZA73v2mbM7oRxVFaXeuE=; b=o06I9nDnKfkiix
	qXqRgkyEIbsQRcQrbZS1FMz7VfjFvSzbaHqzHfterX52Hd1IPiP23OOBbtxGa6zbwlIhDXI1Eer8E
	Oq75yFW5wi02Wvqr0WJ4QB4P4nJskk3g9Jnl0o2h+6pupBwG6+sUQR15+50Alfp/5Q1EnBtkC1FyA
	pyN9YiVvlR9FgpTS8Xl5p0s4Y5bbztTSYlr2O5Aqb3ragj14vNrGFUNIayr1uzsiEidqbpbdR/MlH
	UzzfTU2MGFaQiekmcWYg7POVkgVKjm+YGv0Y0W2DERJzUEbXzmXN+LCDXGMdYmJ8HaTESY8qLuD6m
	gMrEI4WSkyly9qwbATEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblhn-0000000GgyN-3RLB;
	Thu, 10 Dec 2026 21:29:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblhm-0000000GgyC-2eo9
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 21:29:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 03309410BB
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 21:29:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4C181F00A1A
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 21:29:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938173;
	bh=ntBuL0UZN1YJr6hWOsL/hTlZA73v2mbM7oRxVFaXeuE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Z6s21QUrx0vECYWl5kX/kgH2fQvV82Hi7qT6r8J+VUWZWmmZ/dGNdT8drVIMZj3uY
	 n372Ye0WYuUi/kZZW4PZdBXdDSF1O7IWwm2VKV1gUoMEtXAEOcCfvWOfkNCM3NskGH
	 qWJg85geU40TVJIlWxtXK2g1Vxhi0WaYEV8ZHfXUyC4ioilQXKBYoGDQ8FcZsl2Ti9
	 ZcjG4JAB61TybnaD26WM5q8pnC7LieFaXDk+OyztycN6/MCnJ1uPINkwMCbRAJnSrL
	 ZoDGk54FK0M68yh/hRlGJIGP9KxaS6OMKn2jwW1D4nkfB9/TnhDFTmKcL6hEdkkg2C
	 GQ0TDy7U8Jvsw==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39f9b64c2so179397e87.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:29:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErERanPUNn8JdesoVAyDB+c6rscbR7XEQXBZppbTwd9TcuKEuY5wjC3J+kdCiSfS8wlb4fq0/BujB6ly06sfkwa1@lists.infradead.org
X-Gm-Message-State: AB4q+uFxRCH108bv9fEQ3RLHCqwu5q4izgvOkAyHyOdSbO1nCMYkSnrZ
	5hlTw+JjiGhPk8+Dmnq0XaklE6gLmQrFqOGkzmW1Kfi59xh9wSktSt05elKk9d5T7MFcF06ULQ7
	HbRpO41JHIMIjgy1GTG1KBJRTWfJx8uA=
X-Received: by 2002:a05:6512:b93:b0:5c3:35f8:f7a3 with SMTP id
 2adb3069b0e04-5c506b3d4fcmr2049e87.3.1796938172645; Thu, 10 Dec 2026 13:29:32
 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206214944.225180-1-enelsonmoore@gmail.com>
In-Reply-To: <20261206214944.225180-1-enelsonmoore@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:29:20 +0100
X-Gmail-Original-Message-ID: <CAD++jL=5ORycZ967cc2x8Ji4cav-31qJ5y0kq=ezA-7Gv9Eptw@mail.gmail.com>
X-Gm-Features: Aa3M54olhHvwhILxDGiGLHBJwvqdlvSCytFfx80h1X74WXogOd-pfIRHH2zo5X8
Message-ID: <CAD++jL=5ORycZ967cc2x8Ji4cav-31qJ5y0kq=ezA-7Gv9Eptw@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: replace remaining GPLv2 license headers with SPDX-License-Identifier
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: Kees Cook <kees+treewide@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-arm-kernel@axis.com, 
	linux-omap@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
	Gregory Clement <gregory.clement@bootlin.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Jesper Nilsson <jesper.nilsson@axis.com>, 
	Lars Persson <lars.persson@axis.com>, Vladimir Zapolskiy <vz@mleia.com>, Tony Lindgren <tony@atomide.com>, 
	Haojian Zhuang <haojian.zhuang@linaro.org>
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 6, 2026 at 10:49=E2=80=AFPM Ethan Nelson-Moore
<enelsonmoore@gmail.com> wrote:

> A few remaining pinctrl drivers contain GPLv2 boilerplate text in
> their header comments. Replace this text with SPDX-License-Identifier
> comments.
>
> These changes were largely scripted.
>
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

Patch applied, thanks Ethan!

Yours,
Linus Walleij

