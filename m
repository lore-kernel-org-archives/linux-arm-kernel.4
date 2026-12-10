Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA33606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 22:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bu6/z+YR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XdmQu/rm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+AAK2oWnVnx/V7YB+t4on5L74clIOvXSbcxnOpWA2+c=; b=bu6/z+YR0LEEXW
	/usBRZbbqnBJTvECqrtfulLIjhuqeH4YU/bAAvBuUAUZ24dgaZP1uBsm70KOcMkZJ4j/2nHe1FxLq
	BEXzHG+3LBjd9VZgudjqj2NbwhLw1HlsXlLs/lOGCimt5IE30UqESLczTOYTCPjHs8sRFmnOsX6VN
	71S7/2sh4D9x0z09phWx/vnYrmMEdZzUwUIjfmiocPYhhLnAyTOPMiQr91lBIAuJ0OH7Jd5PLs0q+
	+kuxPANjUU5u5njUqUXyssO9NsQGCMqfKBxll9xkzF8JSNpMseHj6yxt5pNXZDwPClX3/gAOh5T4v
	yJ9iVV5Uww7l8s+4weCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbmo5-0000000GnJy-0Gd2;
	Thu, 10 Dec 2026 22:40:09 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbmo3-0000000GnJn-2fu4
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 22:40:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5D76744114
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 22:40:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 404D81F00A04
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 22:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796942407;
	bh=+AAK2oWnVnx/V7YB+t4on5L74clIOvXSbcxnOpWA2+c=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XdmQu/rm9V8yZOaJJt5odNO9nifXd0Cj0qPRrfHJnQgrNxOvD/Z9RoFpUQmfB9e6z
	 R7rWYulhe3ZQuyqPxDIxVYZb5j7GGfUcN2UexPJeROZzxC2YDgW3qfAvIQWmXFMDUR
	 XxFpGk/y94O9uRFFWD+Ip3BMKKQv9kDD4aoOQqtqixronHoId11w71r9ty0ZF+bHhD
	 gBVQAMZGWR1WjgC6FwVFaoQgy+9Pyssfy+VehICtmrNRMlIXmL1KB9K2n7ijCy9TGD
	 rM3ilHadH2KX5TkcNomLvbA2pX2Vcy5CvYd+xn8dRuoLNHykE5lCvpyv7Hm7aukQAu
	 K2B1/+Zoisq8g==
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so3744201fa.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:40:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGKsc00NiSQkzysiOQL8iGrkzsRghYK6Ndd8c/Pe12mVTnGGsZB0Z1vZtnbIehrSZXHYgQjBMAL5fIk0Qfhn7HS@lists.infradead.org
X-Gm-Message-State: AB4q+uEtpTH/wRgcDWEa/e9L7qoWpz+fJQWnfyMCl0eFGC8IjpFx7RyJ
	pAoTuqrWKUcMoW57QYcDOMFFu3Odx4sdnVhVQrZIT682OCWlwfZ7z9cWWJ1+uoPtgn5eeQv3g2N
	FBS6wyzGqdvrZrXjS0WUoAmBeMO9Bspg=
X-Received: by 2002:a05:6512:2244:b0:5c0:a4e:5ceb with SMTP id
 2adb3069b0e04-5c50555cd08mr156342e87.42.1796942406066; Thu, 10 Dec 2026
 14:40:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
In-Reply-To: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 23:39:52 +0100
X-Gmail-Original-Message-ID: <CAD++jLnSZZhL29_L7_yEeUgkDn4h7GzDcKCMmoUxYq8cAyneyw@mail.gmail.com>
X-Gm-Features: Aa3M54p9JiF5RvC6mfuj5R5o3X8fWmFhfBxuLNaDYAPg7mRuaaYNo5cAf0Zo5Xg
Message-ID: <CAD++jLnSZZhL29_L7_yEeUgkDn4h7GzDcKCMmoUxYq8cAyneyw@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] gpio: Unify the GPIO controller node check
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Lee Jones <lee@kernel.org>, 
	linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Bartosz Golaszewski <brgl@kernel.org>, Jacky Huang <ychuang3@nuvoton.com>, 
	Shan-Chun Hung <schung@nuvoton.com>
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

On Tue, Dec 8, 2026 at 7:44=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:

> There are handful of drivers perform the same check in different variatio=
ns
> over and over with a potential to make subtle mistakes. Unify the check b=
y
> providing a new helper and convert a few users as an example.
>
> Changelog v2:
> - fixed typo in a new helper (LKP)
> - fixed OF node cleanup in gpiolib-shared
> - collected Linus' tag
> - based on previous patch against gpiolib-shared
> https://lore.kernel.org/r/20261208171828.403210-1-andriy.shevchenko@linux=
.intel.com

The series:

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

