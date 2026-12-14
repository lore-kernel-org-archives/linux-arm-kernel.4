Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55570606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uKQ1HXpi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtMJbGHL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oIRO5YWhFNXf/Iif2Yp/RmT636FkpiJ353LO5mSZJfg=; b=uKQ1HXpiOfRlbk
	gT6NKFsQ12pNzvXhnQyORp1rL8GHIAV5jcAVHycUHAzzQ9+p6NliOwGgGSsWaahycgK3oG6ypaLuJ
	Hulk7aXrYzcchFzYFIKp3CrpgdUYwEiS7wmA+olJBhrm7V1l1DAROvhpoykZ69BIQVKLBbHmomurD
	r0ZaAA+uP+JuhGxZ2TdCGt6LSUJds3+tFqTKhhfrni7A75yxV9MitDyfyqZCZs26i+kAcFRUoszSy
	JJK7c30zZeVam4c3jS/Fn3GewMTLEiGKt02sM/odMpbEplGH9fManmCbxD2Wyam1/24LofkorAqr3
	RTRIT2id7LP+W1SAfoOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCtk-00000008tlf-19gN;
	Mon, 14 Dec 2026 20:43:52 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCti-00000008tkR-01J1
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:43:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B2117445CC
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 20:43:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 892351F0156F
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 20:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281029;
	bh=oIRO5YWhFNXf/Iif2Yp/RmT636FkpiJ353LO5mSZJfg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YtMJbGHLDAfv0XRgtSwYAd3whzL2bvLQ2Tx8qlXGsegdUHlGoSpf4oufeNQjZTOw2
	 KqyT8fJFn0LZEn9+NyKCcEx4TuqyUV7ry1rdsyu+/IiF/QfOxNAH2PydKhupemBJrh
	 pwjZYWQupDualPb4Zjyu5WNAdpVMV1gpargDqLvNCijl4G1u6zb+tj1xp2KRSRGfs4
	 l1rQ674NpuNXXD6ieqPehouRW/U9Tfuyk2GmXzP1f+EC1DPpjVu16T+Fhsotu7feav
	 ym6daf42HB5jTBeSCIxgX1SwUx94YON+z1v4rYjFpDDRjy2qgwGYixeuuZYqHT+aS1
	 R6wci+aYF0djw==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso559511fa.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 12:43:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE9G/LdzrsEBQa8XlyYvL1aLNF/evsp0VFHTbpfxouq8VzpjmGadqCalI1E9jvAShmdPigySqVEg/+ARIqyR5qZ@lists.infradead.org
X-Gm-Message-State: AB4q+uEEFwhFfa3DAT024ddNTnNLin8q0Ln1ArM5dmVq2EIshBhtqeOT
	muav3VCu4zGGN51r7UIlBtVWBGyvWvchLR8cngRtE2nATara3e4bYooTaDtAJBjzl7eaV9Pa8wg
	TJpO/fuWh6JHdxyULfsCw9yUNcONMSQk=
X-Received: by 2002:a05:6512:1192:b0:5c3:384d:e2c4 with SMTP id
 2adb3069b0e04-5c5189d8f2fmr1989787e87.61.1797281028306; Mon, 14 Dec 2026
 12:43:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213093103.176418-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261213093103.176418-1-shanshanzhang711@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 14 Dec 2026 21:43:35 +0100
X-Gmail-Original-Message-ID: <CAD++jLnGKRRcsR7JRXGT6A0G=BRc9-GTenYv_9AGM345z+3=fw@mail.gmail.com>
X-Gm-Features: Aa3M54qCRp2G05fI0uQCmnLuO35LZbCDbYt5d_AWtFrChGk1opK7kgW5aWeOh9U
Message-ID: <CAD++jLnGKRRcsR7JRXGT6A0G=BRc9-GTenYv_9AGM345z+3=fw@mail.gmail.com>
Subject: Re: [PATCH] gpio: uniphier: Use raw spinlock for register updates
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: brgl@kernel.org, hayashi.kunihiko@socionext.com, mhiramat@kernel.org, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	yamada.masahiro@socionext.com, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, baijiaju1990@gmail.com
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi ShanShan,

thanks for your patch!

On Sun, Dec 13, 2026 at 10:31=E2=80=AFAM ShanShanZhang
<shanshanzhang711@gmail.com> wrote:

> The UniPhier GPIO IRQ chip implements .irq_mask(), .irq_unmask(), and
> .irq_set_type(). These callbacks run with the IRQ descriptor raw spin
> lock held. uniphier_gpio_reg_update() then takes priv->lock with
> spin_lock_irqsave(), which is a sleeping lock on PREEMPT_RT and causes
> an invalid wait context.
>
> Protect register updates with a raw spinlock. The lock only protects
> short MMIO read-modify-write operations, so it is safe in atomic
> context.

Makes sense.

> Fixes: dbe776c2ca54 ("gpio: uniphier: add UniPhier GPIO controller driver=
")
>
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Weird newline?

> @@ -62,12 +62,12 @@ static void uniphier_gpio_reg_update(struct uniphier_=
gpio_priv *priv,
>         unsigned long flags;
>         u32 tmp;
>
> -       spin_lock_irqsave(&priv->lock, flags);
> +       raw_spin_lock_irqsave(&priv->lock, flags);
>         tmp =3D readl(priv->regs + reg);
>         tmp &=3D ~mask;
>         tmp |=3D mask & val;
>         writel(tmp, priv->regs + reg);
> -       spin_unlock_irqrestore(&priv->lock, flags);
> +       raw_spin_unlock_irqrestore(&priv->lock, flags);
>  }

Take this opportunity to convert this to a
guard(raw_spinlock_irqsave)(&priv->lock);
using <linux/cleanup.h>.

Yours,
Linus Walleij

