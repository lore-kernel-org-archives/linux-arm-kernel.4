Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D644F606C074
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nv9gkO4q;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxHdILbJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=syFFlGXI6pMAMOmjJNHo68u3Arun9zzjOkKWXhW8u7I=; b=Nv9gkO4qZxK02r
	By0DUYHqLhyL3rixAJqA1VMNoMOXIDZs/6IV5svr53m023r2vER+X85mb2PkslKbd2IiyPZcqrsXV
	aGsDfyI7nmK2/HmFNoAd3x4YQzPcKo/pbxUwWtnctkt+bgx88ahjVNkGZn/I61MepQ1+UxkqPV0Sm
	LE5TTOgKpbJRfFMROJMxEIGZcYMHOWa23yz1IC4voqoTqvJgh1J2xMQ4m0ErXs86DCgRjzPSmYi0Z
	qNOtN/YWvoniyWkX9VAjRH1rtTYHPf+2t6py+gFRs0dZPhjYjJ/OfABCG0nWiGem6Wk3vh1Cm2mjZ
	rAVAm4g2JRk4ITa+4rjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjzX-0000000CtDb-2D07;
	Wed, 16 Dec 2026 08:04:03 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjzV-0000000CtCh-1qqq
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:04:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DC6B24578C
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:04:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3A321F01D7C
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:04:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408240;
	bh=syFFlGXI6pMAMOmjJNHo68u3Arun9zzjOkKWXhW8u7I=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=oxHdILbJErGK3b6drNxQmwJg4KUjU0hfq3I8WFvst4cZ1xkKjoMgnV0cXUIynmhSU
	 eIuQlJQyDKi0w1YWzK62OlANj82xUIp4e5VzUwOqjmUM5fxi0nloq3XGbSkUKUw0X0
	 e+WutreZJ/o30VhPvmow6S2H7c//ySf7/Ttsfpd7yQ1qTM9ROpOIAZsMPSkuSV0+Pk
	 Z9xhmUh+6869AwOzaW/I+VU5U4mP348Qjb71Mmcz+kP5au7TJJxfc5kpxZa1eDkyeJ
	 3bLw8hwt8Nstsl9KahbFkoRXlJ0AdOOiBEmx1gegNfpHdfOCALVQ4ScsYccCi0Jax1
	 OAMaBFoKx0MaA==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so1072091e87.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:04:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFFAFok3fBs1Ryjgv83FZ4BzPj7Rjqit+d5+QJnekKVIpf2ntlNOhZ9dpODOquxYcME+pXkuYthDfVxc6TU+xxq@lists.infradead.org
X-Gm-Message-State: AB4q+uEtGpEBxWFpC4rrzJTLrk0V1DA+DoE4zo7AIyjdZ8vDkeZXDvSV
	teUTtgZrOmmvDfZn7K6c736yLQKzArYzze/vBuAotsBJDYPZQZV2l30X4n+awlPFQBAPbszuSAI
	ul5ra2Wf6EL15yIAKF8xlOCNmQl63CJo=
X-Received: by 2002:a05:6512:2206:b0:5c3:a346:280a with SMTP id
 2adb3069b0e04-5c54bfe9b3amr576398e87.54.1797408239568; Wed, 16 Dec 2026
 00:03:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212104401.284051-1-maxin.john@gmail.com>
In-Reply-To: <20261212104401.284051-1-maxin.john@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:03:46 +0100
X-Gmail-Original-Message-ID: <CAD++jLnewuPBX+fHiCk6B93NWYeigGzPb=dk1K9Z7ykdCkwXjA@mail.gmail.com>
X-Gm-Features: Aa3M54qkOizOf9dKk-ZFEkZ7by7x8zsoQXMIIb78-Vx8xOUT2509jr1nrZZ2uss
Message-ID: <CAD++jLnewuPBX+fHiCk6B93NWYeigGzPb=dk1K9Z7ykdCkwXjA@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: sunplus: use for_each_hwgpio()
To: "Maxin B. John" <maxin.john@gmail.com>
Cc: Dvorkin Dmitry <dvorkin@tibbo.com>, Wells Lu <wellslutw@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 11:44=E2=80=AFAM Maxin B. John <maxin.john@gmail.co=
m> wrote:

> Replace the hand-rolled loop in sppctl_gpio_dbg_show() with
> for_each_hwgpio(), which handles duplicating and freeing line labels
> across iterations. Drop the now-unused <linux/cleanup.h> include.
>
> This relies on commit 78fe71a32cce ("gpiolib: fix kfree() of an error
> pointer in for_each_hwgpio_in_range()") to avoid freeing an error
> pointer on error paths.
>
> Signed-off-by: Maxin B. John <maxin.john@gmail.com>

Patch applied.

Yours,
Linus Walleij

