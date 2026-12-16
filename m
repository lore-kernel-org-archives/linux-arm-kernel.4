Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1BF606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jQpm862V;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXreyoJY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CKZIdvHCH46PyEa6kiiKd3T6WHoYE+3SXcDazw0WHak=; b=jQpm862VP43t1M
	HA1OtoZSf8Vn9BIeNs3V7sc0jOQH26NdvFCwG49P7x0UalRZCmhaPRSC2SfFj7gijOCssqnIXUTpZ
	61m4lBRtr6H2ottnuBqLFBOopYWoGRw1TE5k+MGhj5FbNGBf5ap0i/Ny/pWgLrO682ehAGQ7TVyvg
	RNYandPWAa89X0y3TyJtvKyzOxw9zIuu9j69qOd98eibAh99RuYiRj+QWdv4tH6mrbiF+xO2PHQQ2
	B8g9eRqzo8p5P1XQXzzbk7xNmibLXgdoGwQzwF+GFpKaCJCN5hn/V+QIE1Ym2JOuQcT4ZJS9inYA/
	a73dTZ0D0ccUmYzM/tQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlCz-0000000D7Bq-1oSY;
	Wed, 16 Dec 2026 09:22:01 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlCy-0000000D7Bf-0dxk
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:22:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4A6CF61FBA
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 09:21:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 047501F0156C
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 09:21:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412919;
	bh=CKZIdvHCH46PyEa6kiiKd3T6WHoYE+3SXcDazw0WHak=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hXreyoJYeeeFtur/UObLVIgu0FpFcBWnCJ3FmDj26IBI2CKt5zQQDzsOusKc9zyZd
	 A80bXQxH0WliaPM6DfUkmwfmJyMhOQDRoGe4SbubEO/60LpSR76lpwRerxxDjWIvmw
	 DjpbVH+o4TS+v6+tlJCpCmW/ZZ23O3ygEwpEkVR94S6rSvVJHwjvnjcFVz9fGLCQpc
	 bsvpr8RrmU4WuH57U1UonaMsvljxvOdKZwUoIpq8/QUc3QEf5mr96IMXLaXzppkqOM
	 +u8GMQfm+zPCNkLnIrMu3ilVNrfABSeO6k6A7Sond3XAKMy5dl4ToEukWjdvhwfBEL
	 kiy0spGSkktuw==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b02426c82cso17426301fa.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:21:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEZFEmP59BOzH0hBuXiivdVdnY59weIOQtTJRZ3MbxmPzVC3irT/bo2GbH4vFm9+UZ5VJIBHWAqNRkmo7kv8564@lists.infradead.org
X-Gm-Message-State: AB4q+uEGQo1tgF2pCoTa5WsHfSC58I4bd6aMhO8u5Tx2r5NKfBO6uVWb
	IbEah6LmjABeiBLfBQvth1wX/HNzJHjY0RsZZ6wKq7M9SF/f3VjOrSLpLUTKUuaKnlwDqQ4hFWF
	lezIe9bR8BOs5gKVbkao57UfUwAzGXHY=
X-Received: by 2002:a05:6512:a35c:b0:5c1:c192:906 with SMTP id
 2adb3069b0e04-5c54bc9a9e6mr439491e87.4.1797412917735; Wed, 16 Dec 2026
 01:21:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAD++jLnGKRRcsR7JRXGT6A0G=BRc9-GTenYv_9AGM345z+3=fw@mail.gmail.com>
 <20261216064457.101474-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261216064457.101474-1-shanshanzhang711@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 10:21:45 +0100
X-Gmail-Original-Message-ID: <CAD++jLmGoMbj-ULZe+pxzn2+=JycqR=8HMNz3+KMcjeW2p+HiA@mail.gmail.com>
X-Gm-Features: Aa3M54rEiowMVzbKIRTdtkMcuJ58t912Nl_I-8TM_VmWu7yXPMSMWmo64Wf7Cv4
Message-ID: <CAD++jLmGoMbj-ULZe+pxzn2+=JycqR=8HMNz3+KMcjeW2p+HiA@mail.gmail.com>
Subject: Re: [PATCH v2] gpio: uniphier: Use raw spinlock for register updates
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Kunihiko Hayashi <hayashi.kunihiko@socionext.com>, 
	Masami Hiramatsu <mhiramat@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masahiro Yamada <yamada.masahiro@socionext.com>, 
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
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

On Wed, Dec 16, 2026 at 7:45=E2=80=AFAM ShanShanZhang
<shanshanzhang711@gmail.com> wrote:

> The UniPhier GPIO IRQ chip implements .irq_mask(), .irq_unmask(), and
> .irq_set_type(). These callbacks run with the IRQ descriptor raw spin
> lock held. uniphier_gpio_reg_update() then takes priv->lock with
> spin_lock_irqsave(), which is a sleeping lock on PREEMPT_RT and causes
> an invalid wait context.
>
> Protect register updates with a raw spinlock. The lock only protects
> short MMIO read-modify-write operations, so it is safe in atomic
> context. Use the scoped guard helper to keep the lock and unlock paired.
>
> This was found by static analysis; no runtime trace is available.
>
> Fixes: dbe776c2ca54 ("gpio: uniphier: add UniPhier GPIO controller driver=
")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

