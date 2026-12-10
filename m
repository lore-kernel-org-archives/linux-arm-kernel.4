Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E617D606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:33:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wC6WuNh/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBwUXuB6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Yqp8b1/jqEeixdQ2nqxKP3pIciYEcjx+YBJJW7CALeI=; b=wC6WuNh/6CWaTu
	UPsoBq4EXPF8U0QK6xES4HpcTToRCZf+O9w7AXPvyfEMpyvJzVD7jgZ0AKHtrVXnybgtEiHRDvvT7
	2+H5g59dctbRKTy1JFNN0fUAMAnXmQ9zOPcchugR0xvYKixz/FkZU/jPLMBvFczmwbfUSslhh5Kjp
	o10X+VrfTRWVZO5cy41dvyQ8Q5OwJpkb1tMI5wHk64aDWwhzTB5p4F2fqYUUBXzq0MXeiNn6muZjQ
	H/hVzG8jv/tNU9o8D6fS/RWGGDzpijCMoRw7OD34ApG7UapptGqLMUYEFhZO8rhf6nQlO2Zx/ZLoD
	HKT81qG7F9UNEsUWXKkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdKt-0000000F00m-2voU;
	Thu, 10 Dec 2026 12:33:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdKs-0000000F00Z-3jvD
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:33:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6A3B54555F
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:33:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E6691F00A12
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:33:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906002;
	bh=Yqp8b1/jqEeixdQ2nqxKP3pIciYEcjx+YBJJW7CALeI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kBwUXuB6Hnyro5pSXApAyvA41RXBCjRGt2p41CYBKeO4zfHC5xFLCLR2rMt9EGhzr
	 +dFtUbDu7kItRRbm+XkN6BrYKnVjIHL5v+c1lLJTIhR01+gHSX10vwcvobS/1CTcNS
	 FcJMzMhp8bhe4VnoSPgoD93koPQNxESrIh5XnkGWCCuHNjY/Y8CVP0/ToS6CQvwaMz
	 s1Gb03FHUsM5t5p8Kj3zEg+eu9RV76xPaluXsSwSVb/43eq7Bt+pZM3LqxN23ZH9G8
	 grfb9GyIhZNV7GtlNhQcGS9RnCRglok8rPbhJT7prbeeCrMpIakdFFdiD/1UETXDe4
	 7rMwWLErYQVFA==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso454596e87.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:33:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEN0kD8qgRkIjVkC0BmUaHciqQa8PMi6xhPOmU5u10PTqFJmIFhXxyHxVpoyzplZhFE1iA3zUpxqLo+aHOQDDYB@lists.infradead.org
X-Gm-Message-State: AB4q+uEmJHMLo9q/cadi/Bj9j71TMCRZd6cNl5gpjRUSQkxbjd8Hjdf4
	rJmswcG15F6//hWDWfV7Q9ttl1jblyrqggWX0STbr4q4PhahJQDhmIB0N0/qR28LaukoI6eldBB
	WkJIct7sikBIS6AtjPXLJ/0wOp8N6Hho=
X-Received: by 2002:a05:6512:1395:b0:5c1:4793:bf2e with SMTP id
 2adb3069b0e04-5c3b4bc59f5mr1749166e87.44.1796906001097; Thu, 10 Dec 2026
 04:33:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117091944.12082-1-hsyysy@163.com> <20261117231807.264348-1-hsyysy@163.com>
In-Reply-To: <20261117231807.264348-1-hsyysy@163.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:33:08 +0100
X-Gmail-Original-Message-ID: <CAD++jLk1PskJ+ABqqPQ84Hk9LQwLjH0QLSvQeC84vOgEB=ZrYg@mail.gmail.com>
X-Gm-Features: Aa3M54oVVB6nlyuAtb8oRCy1mqUyPLi3wNDHBCNYuKa-MhuxjpNnSh2dNcnYU58
Message-ID: <CAD++jLk1PskJ+ABqqPQ84Hk9LQwLjH0QLSvQeC84vOgEB=ZrYg@mail.gmail.com>
Subject: Re: [PATCH v4] pinctrl: sunxi: request the per-bank supply optionally
To: Yang Siyuan <hsyysy@163.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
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

On Wed, Nov 18, 2026 at 12:18=E2=80=AFAM Yang Siyuan <hsyysy@163.com> wrote=
:

> The per-bank "vcc-pX" supplies are optional in the device tree: the
> binding documents them, but notes that many boards do not describe them.
> sunxi_pmx_request() uses regulator_get() anyway, so the regulator core
> falls back to a dummy regulator and warns for every bank that has no
> supply:
>
>   sun50i-h616-r-pinctrl 7022000.pinctrl: supply vcc-pl not found, using
>   dummy regulator
>
> The H616 R_PIO is such a controller, and its PL0/PL1 pins drive the
> R_I2C bus, so every H616 board hits the warning during boot.
>
> Use of_regulator_get_optional() instead.  A bank supply that is described
> in the device tree is still acquired and enabled, as it powers the
> physical VCC-Px rail, but one that is absent is skipped without a
> warning.
>
> The OF-only lookup matters here: regulator_get_optional() also falls back
> to a global regulator-name lookup, which could bind a regulator that
> merely shares the name with an absent bank supply and is not the supply
> of this bank.
>
> Skip the free path for a bank that never obtained a supply, so the
> refcount is only decremented when it was incremented.
>
> Signed-off-by: Yang Siyuan <hsyysy@163.com>

v4 patch applied.

Yours,
Linus Walleij

