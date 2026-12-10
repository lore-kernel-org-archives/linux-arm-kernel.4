Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9CF606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uIJ8vus5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMOYccq5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wZvpj7E7Xrp1elINjY4aa3+1NdUg8/UaccqVxBC6e78=; b=uIJ8vus5SAL0Sy
	+z7ivvSSXSt2W8WyvnaXWXpvywSex5/j4XEQcY4tm8E9RADFcYA7QtiQPVuND7bp6SJTT8/4xRqLT
	1YIysuqjsJnBccgVaQ4B4F2jxHo8ddsnyjrvic41+kARorqQwim71EKVZwlrlIYv0TKWLi8KB5zjo
	XVeOiJ3w9jBLUkV31cYu5H2SjLjbMs/wz39Omc87TyE2Day47S1wwsWlg/jwTWQEJfsFsuw6FcAYk
	qNLvy36h3EyLLmrfaJZ3h5n/jEtu+cVdLpBtKDIzWURX6GY0WBB6OL4QBJKsRCNz0pZsbWtYyuiJ3
	pRiAHU7a3E7bTIfTztGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeR6-0000000FHIo-2cuc;
	Thu, 10 Dec 2026 13:43:52 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeR5-0000000FHHy-3bXT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:43:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0FF2562836
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:43:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B78421F00A07
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:43:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910230;
	bh=wZvpj7E7Xrp1elINjY4aa3+1NdUg8/UaccqVxBC6e78=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=RMOYccq5Rrx6tkbr9/5XALeJWkM5xH/zF/XXyfWi0ZNtBwMFYdM9sS8CirkO2SwLW
	 RL+gy5D5vZBjtuuzDNJGDEei0T2Ga/guovSmjZNw6kbMPlLK85da4RNCTs1Xuk6j5L
	 BRf2FqDzS/2YfErw9qE7KI+FgROPhcODfva1JLQtjINxp8aWn17Q2V4Pxzj6ouyFGV
	 0qoFZnfY6W1YAry+IC+On4IqAGOZR4vkyX92UytlqMy8vojc4NHsq2kWH4LSgKI4zf
	 QAnzYJWvVLEpS20VVA0P/CSMv2h/N3FI+LE6vAt7rh5ZmICtkhOxutroJ6vvj0g4Hs
	 3r3TmzMdIOsCQ==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c39f43238fso1402627e87.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 05:43:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGLpHVR3QvNOR5Hq2S4G0e7MjCepTFXAN4G9H91/2jwz/EdDvy1tHMY+SDhY/RJElJC4Kn4r8moS8rTpYjVq6mY@lists.infradead.org
X-Gm-Message-State: AB4q+uGsi2eRLosXalueblEaXrwbxcEPnajrUSrOhNOPM6Wh+IlvhYy1
	1KpppnMpB+hVuPm6YwgiQq1t4nAKQjNRhCFYJmwtf0r+uQETyG9Q8jjNP2D0Lwm1Kse4j8q1hl3
	PIGsHIAa15Tc1E5Z1ldqogHVtTyGVjyE=
X-Received: by 2002:a05:6512:3502:b0:5c1:56a1:9549 with SMTP id
 2adb3069b0e04-5c3b4b2c956mr1429767e87.11.1796910229537; Thu, 10 Dec 2026
 05:43:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202125248.183009-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261202125248.183009-1-202300460064@mail.sdu.edu.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:43:37 +0100
X-Gmail-Original-Message-ID: <CAD++jLkA--MpevVHd_Va6DDDVukEWABawMDKs0rdterd47dHAQ@mail.gmail.com>
X-Gm-Features: Aa3M54o1lPmJcp1czGKDfntWAyyU8uD74a-qZnEwou-RyGWuv8kqIgMgjexvDvA
Message-ID: <CAD++jLkA--MpevVHd_Va6DDDVukEWABawMDKs0rdterd47dHAQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: at91-pio4: Fix potential stale IRQ data on probe failure
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: ludovic.desroches@microchip.com, nicolas.ferre@microchip.com, 
	alexandre.belloni@bootlin.com, claudiu.beznea@tuxon.dev, 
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 1:52=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:

> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> Probe installs chained handlers and IRQ mappings before GPIO and pinctrl
> registration can fail. Error cleanup releases the controller while
> leaving those handlers and per-IRQ chip data referencing it.
>
> Install the handlers only after successful initialization, and dispose
> of created mappings before removing the domain on failure.
>
> Fixes: 776180848b57 ("pinctrl: introduce driver for Atmel PIO4 controller=
")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Looks all right so patch applied!

Yours,
Linus Walleij

