Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41CB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hD/GxLc/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AKfZLB1x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wOVDWH/r+uaGxWvlzdyzfjITS0/Kfucs5x/J89v/0z8=; b=hD/GxLc/8OM3Fl
	PLxCryuE2BnX7uppNgxfnRdrwqY5FzyUsTw3kOG/S34UfTEHNJVnLwMDpSUjTx749zC9NqaDn3WwY
	FoepwUlEoJzV80S3x2ZoxZQAsNHwWryTdRy4nzQMPFOphhVe2GsAUDqRIzotmuiZEI1uDbC5ua8ZM
	lEk9JKrzMFKprkPAdq48eHlXaeD1GbQd9pDk4tb8f3mrGq1qGY3YZY4o2SY9LwY/dvjnj7pCybXnM
	6PaXNjLjjBh9s1ez82vAWOMtVDQHEtlK6SL/6k2JQa8ySy7rX2JoXcMjZG1IS8ZC6Ch2sm8G6a84x
	pnLElI4IGTHLr2Y8d7dA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbew0-0000000FRwV-3umV;
	Thu, 10 Dec 2026 14:15:48 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbew0-0000000FRw0-1IUk
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:15:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5949F6299A
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:15:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CE5C1F00A10
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:15:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912147;
	bh=wOVDWH/r+uaGxWvlzdyzfjITS0/Kfucs5x/J89v/0z8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AKfZLB1xGmAQcp/Ss/Gj+wbsdkv/MniDANUBVJWiyqo4ENMMJjKh1q0msBov7gFVW
	 5P+1eJK2Srb7eEMKf6LB4xbE0qJ82cvwLG9T+2VaaaLXYEpljqTIgwg+eAaP/j/CBG
	 N4k2QwfXrdhkQLOWW4CfawZipOMrykn57ovtHNablYAYeiRebH6HG7igx/UeCoos45
	 ODO8nEpZezMCDUGOnYw5/503IxyS3RGZovgZ8tL4FDrMVvZdYWGYQNxLNmmPqo88Ih
	 eYp3COQuQN360zlNY+zi83s2clo76+lQeMJJWjp6b8dtrhzYTCUdCtJxS+u2d5GW6v
	 O4h/KaxARGyQA==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b040694fe2so6048321fa.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:15:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEShKqJFx/WC0yoexvK2TqV94lb+28lkpHV9m1jFa7PZQ/tyMIAroT7y6O8CLteHgFpXkJNlZriwHxKX2IsxW3M@lists.infradead.org
X-Gm-Message-State: AB4q+uF4so/KDDBd+SOB5EAbtUfB/bpVJjZlbnmYpI5xPO2rLF4HCwhb
	gF7z1VHiHIfTnLayY7+SQlPS8wGjYQQaImWK/yCoeSv/FlQ2UDW2qhSX2H6aYppqUaAJaGlHqNv
	yd99fT6L8BqoiQhnlvAy3Gu4hRgoH6yo=
X-Received: by 2002:a05:6512:33c8:b0:5c3:ab61:26e6 with SMTP id
 2adb3069b0e04-5c3b4a71951mr1617111e87.7.1796912145847; Thu, 10 Dec 2026
 06:15:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <179634912215.74470.18270513836413876412@163.com>
In-Reply-To: <179634912215.74470.18270513836413876412@163.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:15:33 +0100
X-Gmail-Original-Message-ID: <CAD++jL=NHjXaH5M-7EctUfN9YaaAYb1Q0b3qKKSsvEs3akN2vQ@mail.gmail.com>
X-Gm-Features: Aa3M54o8uewpq7v6D2zeClBprzzkIwE7DsofpwOTIyv44m4hpO55p2scHdPJswc
Message-ID: <CAD++jL=NHjXaH5M-7EctUfN9YaaAYb1Q0b3qKKSsvEs3akN2vQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: meson: require PINCTRL_MESON=y for Meson8/8b
To: Pengpeng Hou <hppiscas@163.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org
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

On Fri, Dec 4, 2026 at 2:52=E2=80=AFAM Pengpeng Hou <hppiscas@163.com> wrot=
e:

> The Meson8 and Meson8b options select built-in driver objects under
> PINCTRL_MESON. If the containing directory is entered for modules,
> selecting these boolean options does not build the intended objects.
>
> Require a built-in Meson core for these two built-in drivers. This does
> not add module support to either one.
>
> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: 9c65441ec823 ("pinctrl/meson: enable building as modules")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Patch applied.

Yours,
Linus Walleij

