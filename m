Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5637B606A329
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OhCM3ZUT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clGkt/0L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+Sq+4zIw3ebDcIY0w9ClntFd0BjvpxhTvaSoIFoBTwU=; b=OhCM3ZUTnVoCKv
	kXAxr082GhmA1xZoaFnOFsrCN6PX4BSEjr6FdNbcWSZR/LAjBVI/SgvBLnzUb7sE4BBIQHO2fMuUh
	zF12CVORj6oCcgnqWly3Wxgf6TU+oG95FmNbr9Zr0f47GUCgroYBKuviNs0pE8ypQ1k4ZvsQSHaB7
	Ce+EDrcBYFlHIWQD27P9Gi72dN3kWljsALJYGwGni0jxDMTha3ku1GqHBtvFqQNgAkdf3TwsTELOe
	9oyF251rWDgFYIPt/02i7zxZaobahrz4ieM/QLi7INRQvQtCAw6A3beX6CkmytJG2M2X1F3Xz337H
	nlRN3M2YMmwkNwCdWG+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkik-0000000D0cY-1euu;
	Wed, 16 Dec 2026 08:50:46 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkij-0000000D0bz-1UER
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:50:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 401E762628
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:50:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E47DB1F01570
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:50:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411043;
	bh=+Sq+4zIw3ebDcIY0w9ClntFd0BjvpxhTvaSoIFoBTwU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=clGkt/0LYd/+I7sGuob23zfS7loEpqkD0XxONOuJNLtpDwxpQ3v1yC5I0sdorhSaw
	 Q2E/9ky6hDo0RwTiYFiobj7pG9QWnLPRUdkxFxQ/Hh9l5Kd6q009o67ICNYiAdu471
	 iwL6Jgk998iostkDE/jrwB9CAjKqTM8KDw08Z4dIw8fNKcbLa2kwGkHoRPD+dd20NH
	 j8scyQR1lOYWgU4qXB049+giMqs+rQihNC9HufuRWeUcGCIg2N99FGTZ+yxNlo8OKT
	 k9+9qA78J9MlSRKc+zRCVFNKAGOweRbS9QI8hYuCNFon8Z8woHLINYMcZnCWoreyj1
	 0gCtBvMiNCwFw==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b03b687cbcso16553131fa.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:50:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFSsZfOxTNVN3+bN4WUcH/D2rb5gL6hv7UthSOIs/slkxpq5MZkUzQAX/0Tc/Upltm6Kzqeze450hXUic7Z7nm6@lists.infradead.org
X-Gm-Message-State: AB4q+uEjX3qYKiKiXWX7gmp77CUSa5qosR+LTo0LqtYCerJcmoA8DSHn
	6XuTnhUrc6op8zXktM3JFg8CEjdKyw4xAfiA2WzNG8vxSs5V/VSZHqC6YfLkeQj6vIzqh/TudMI
	G84874uqROfONyk2kc67NELrYtpLgY/o=
X-Received: by 2002:a05:6512:31c2:b0:5c5:4010:121e with SMTP id
 2adb3069b0e04-5c54dd11fdemr448971e87.19.1797411042662; Wed, 16 Dec 2026
 00:50:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214093925.367529-1-mwalle@kernel.org> <20261214093925.367529-10-mwalle@kernel.org>
In-Reply-To: <20261214093925.367529-10-mwalle@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:50:28 +0100
X-Gmail-Original-Message-ID: <CAD++jLnJ77pPA5b4UXVbcW3_TqC3NksAtnfFjCE=SWUM+mXLSQ@mail.gmail.com>
X-Gm-Features: Aa3M54pzFULTatx44GvzsblRLIZR9fu-hWfToy-vnWPnSEM7N597JLOnSxxNaHw
Message-ID: <CAD++jLnJ77pPA5b4UXVbcW3_TqC3NksAtnfFjCE=SWUM+mXLSQ@mail.gmail.com>
Subject: Re: [PATCH v4 09/14] gpio: idio-16: create the regmap-irq chip from
 the gpio-regmap callback
To: Michael Walle <mwalle@kernel.org>
Cc: William Breathitt Gray <wbg@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Petar Stepanovic <pstepanovic@axiado.com>, SriNavmani A <srinavmani@axiado.com>, 
	Prasad Bolisetty <pbolisetty@axiado.com>, Tzu-Hao Wei <twei@axiado.com>, 
	Karthikeyan Mitran <kmitran@axiado.com>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Lee Jones <lee@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Long Zhao <longzhao@ambarella.com>, 
	Joseph Telaak <joseph@telaak.dev>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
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

On Mon, Dec 14, 2026 at 10:40=E2=80=AFAM Michael Walle <mwalle@kernel.org> =
wrote:

> Use the new gpio_regmap_add_irq_chip_nolock() helper to create the
> regmap-irq domain. Use the _nolock() variant to keep the current
> behavior.
>
> Signed-off-by: Michael Walle <mwalle@kernel.org>
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

