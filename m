Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F064606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 22:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QEjiuYKU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwZL7X3u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JZmAEneFigMmBj4tPYWxYcIz6RpUbNruR99Y7tfpKq8=; b=QEjiuYKU15nx7i
	CPhqhLVpeIH4F6xmlHu4BaHtrErhNEqJyK7TEApF/TiwkB79yc/vRP6B4/41v/BOOR+Fl19EaGebe
	Yk5G3zgIX+236P26tT6ayomPJa7+F1qKNt0JG9CkVNsFpIG/rvTYb5GzlfBQuvN1/d/oxIpYE3+W7
	q8FvzeeEJiYBuQlDdxQlWX2dVAiaGOgB57iZ0poe4EMqJr0bm3zG/hGxRzqB7JGOFdDQtsVTN7U2p
	PaimonUNwFdzYjSWvXAGxFb2Mw2M/zPlxND/xtv6WKZexS3YIHBXB1vTHcq0GqXkTfKHKtiH3j9h/
	LNI+FxDPjDyecPOmwTnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbmcM-0000000GmGN-1gkt;
	Thu, 10 Dec 2026 22:28:02 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbmcL-0000000GmG9-2hk7
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 22:28:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7228B61B73
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 22:28:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22FF61F00A14
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 22:28:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941680;
	bh=JZmAEneFigMmBj4tPYWxYcIz6RpUbNruR99Y7tfpKq8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LwZL7X3u2QVOo3RQkPnVhUBT9tf1OFtppJqhu1r7bSIJZeHd9NeSmDipLmuNxR96M
	 9X2cFLcTgAbCPX+8iOhc9l3eQZ/QCCDMIo7QjSdzlbyfnXqIitsrST6HQQRtPaATVJ
	 xnA56NLXm4a5i4QfHNSwCXMZ2fmH+D6RkB8Sp39C+AF08Diq0P9M4SCsZ1mqQtcGKW
	 EzDCn+lGmxOFsexLQAd6hqwaMmpD97m3oVo0l2X/9zLBy2pAyrdCJz4vDq9SdCps+y
	 woRDb7/hAsMwYL5lEi8MMhxR5uQhjXKKEHq5O6Fg4mP9hTvcLZcw4LDH5ugVMvptlF
	 ktyO53RJKfQZg==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c344258d79so1265444e87.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:28:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGJnuKyw6d2CPxtFWTqVyL+IfUl5niCSQJOJLf3+J00xeqEwCHvq720Eo7UOBl5Zpm/9LOuGyMcArJjs9E/mJdu@lists.infradead.org
X-Gm-Message-State: AB4q+uFv/RCD9+HSp1pS0qoDBfABLibBfrArqWjD8IkECJ/6/63xvdxr
	0RnWzbA0QFhm7T7W5OVHwPLUHDWKN/lT+jforTqz1o3CtN8haSDmhrqmS7+PmoiOf0wQMm0VzSC
	pLQsCt98j5CwkPo9eojoPKlyf9HetsfQ=
X-Received: by 2002:a05:6512:108b:b0:5c3:9728:633e with SMTP id
 2adb3069b0e04-5c506d165a5mr23168e87.7.1796941678907; Thu, 10 Dec 2026
 14:27:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209155314.2686390-1-mwalle@kernel.org> <20261209155314.2686390-2-mwalle@kernel.org>
In-Reply-To: <20261209155314.2686390-2-mwalle@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 23:27:45 +0100
X-Gmail-Original-Message-ID: <CAD++jLmKRi4MZn6-MwNXTH1pbjc+rK55NH_n+M36y0aVKcWYrQ@mail.gmail.com>
X-Gm-Features: Aa3M54qwb0tCd1X08eshWt2EhC3pcZSAtSrzRbsgd3HI_W_mUOt0-pHH0Oi7Tb8
Message-ID: <CAD++jLmKRi4MZn6-MwNXTH1pbjc+rK55NH_n+M36y0aVKcWYrQ@mail.gmail.com>
Subject: Re: [PATCH v3 01/14] gpio: regmap: use the correct number for .ngpio_per_reg
To: Michael Walle <mwalle@kernel.org>
Cc: William Breathitt Gray <wbg@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Petar Stepanovic <pstepanovic@axiado.com>, SriNavmani A <srinavmani@axiado.com>, 
	Prasad Bolisetty <pbolisetty@axiado.com>, Tzu-Hao Wei <twei@axiado.com>, 
	Karthikeyan Mitran <kmitran@axiado.com>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Lee Jones <lee@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Long Zhao <longzhao@ambarella.com>, 
	Joseph Telaak <joseph@telaak.dev>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Sashiko <sashiko-bot@kernel.org>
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

On Wed, Dec 9, 2026 at 4:53=E2=80=AFPM Michael Walle <mwalle@kernel.org> wr=
ote:

> Setting .ngpio_per_reg to 0 means that gpio-regmap assumes there is only
> one register. If the number of GPIOs comes from gpiochip_get_ngpios()
> config->ngpio is still 0 and it's taking over the wrong number.
>
> Fix it by using chip->ngpio, which uses either config->ngpio or
> gpiochip_get_ngpios().
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-85577bd9-c441-47ec-b415-cd40acf50=
e01
> Fixes: db305161880a ("gpio: regmap: Allow ngpio to be read from the prope=
rty")
> Signed-off-by: Michael Walle <mwalle@kernel.org>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

