Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D28AA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eVbBeY8X;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMZzIVvL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r3Eth4TNpFdIYksBoQ5/IEsA9fAuyqGqLbdxCEW1M+8=; b=eVbBeY8XBCO468
	x2KRtddR2cdYJ/3MdHGowgvsWaDYdRiHT9gH2P95goso3x/NPoFOg0nZAeS9tJ6L4kTLyE08n8hB8
	tDKkLwm63kUw0vqD96JNYs6uTiOnnHzrtL0ccRMqvsoSOd43Ozi5kCagEdAKzq005arDTO8W7gBEr
	W15tZOdAKaejU8h3wLmGZbfyV4tT/NDp9OTPc2zRR2DcZhH0/EaIMtXjCEKFeBPtfIGgagkRJFNcm
	5C+w3Rmt/6DhBSUxPJnEj7xoI6FDDYsSEPT0ypiOLMLC3wsSzcLPoqInN15bCmAYXH7KN0IKSU4ik
	asVopvYLSmfUdSiHvZOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlNj-0000000D9tZ-3wFV;
	Wed, 16 Dec 2026 09:33:07 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlNi-0000000D9t1-34im
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:33:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D39C36246C
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 09:33:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C65B1F00936
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 09:33:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413585;
	bh=r3Eth4TNpFdIYksBoQ5/IEsA9fAuyqGqLbdxCEW1M+8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PMZzIVvLLX30m8j82AICIjowGGVSdKgeQUCQj9mHPmmEn2YiYc7j3aPlE6eQ7+UK3
	 LLHUVcC0amU2CvfUtp5J2FZpqPMOXEAYeZqrfk0hK9PRIckj4t4Vs8nl/XurA9hlOh
	 WR0voJCXGX7ZHPtCDOmaWu6/g1nNVp3RITphM510epP1UiCtdlJFxRIxw7/Yj2sJeA
	 nwb8E58om8XFu6B99i2p+1XX7tGi6/7F4BK6noX6rDTUnehwYIg8ArllqkyD2YzhJQ
	 5+txCQnsnBNVGgxKX5MzZEUEpKoD431ZRaeFer2xlZ6lCBrxY3m/k99wEN2OdeXRk7
	 qEhwZ76uetWaQ==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b471f641e1so19896351fa.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:33:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGVU20bCNs8KXMNgrBX1SFMwtqqeGfHXlKWBEFt0rCBKcKUTK2CluMzCBEwtbnq+MlTu8/EkDsQKbeTNzBHWd09@lists.infradead.org
X-Gm-Message-State: AB4q+uEHS5hxH0Cc3eBNyYmu620js/rsc/f9e24+l7OkDX+EYOHC7091
	TA7utSNCsSqQ7RONIWjusfo/LqEExvvYvU8zCMvFZN8t6yzol6WA/pITj5Brpma8mLiHjNDlYJI
	3azIFxS/JVdYNcacrLkkDb6YnoZDzhm0=
X-Received: by 2002:a05:6512:ba4:b0:5bf:cf80:aa76 with SMTP id
 2adb3069b0e04-5c54db59c76mr502008e87.0.1797413584382; Wed, 16 Dec 2026
 01:33:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216020641.12973-1-rosenp@gmail.com>
In-Reply-To: <20261216020641.12973-1-rosenp@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 10:32:51 +0100
X-Gmail-Original-Message-ID: <CAD++jLmEsFYZLYgyR0ibMv+oD=5AUUokrOVRscBtqFu6ZqUucQ@mail.gmail.com>
X-Gm-Features: Aa3M54rXS4HJD99_8K6lE8bPfLvipEWOEIz-ZtIjX8097jvQgjVgFgp6IK_oiFc
Message-ID: <CAD++jLmEsFYZLYgyR0ibMv+oD=5AUUokrOVRscBtqFu6ZqUucQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] pinctrl: armada-xp: fix and move MPP suspend/resume
To: Rosen Penev <rosenp@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Gregory Clement <gregory.clement@bootlin.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 3:06=E2=80=AFAM Rosen Penev <rosenp@gmail.com> wrot=
e:

> Patch 1 fixes the soc info lookup in the Armada XP MPP suspend/resume
> callbacks. They read the driver data, which is the struct mvebu_pinctrl,
> not the soc info. On the usual 32-bit split this makes nregs negative,
> so the MPP registers have never been saved or restored.
>
> Patch 2 moves the callbacks to the noirq phase, as was done for Armada
> 37xx. Today the pins are still muxed as reset left them when
> resume_device_irqs() unmasks the GPIO interrupts. This came up in
> review of a gpio-mvebu patch that moves its line configuration restore
> to the noirq phase [1].

Looking good and Sashikos ramblings are on the low so patches applied!

Thanks for fixing this Rosen.

Yours,
Linus Walleij

