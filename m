Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC39606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 23:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KBR80AzH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkmBBC/o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0uiTnwm8B1nkluo+nHVNzD4nC3pRTfwRJl/zxPuvM/Q=; b=KBR80AzHZpg7xy
	CkanffWIBYajIHBeJxvvevYmemrJ5/Buo3e8aZJkSSdjPYQooqzRszZYnqwnCx5VJRHXBA+Fj+Vpq
	U3RL3zX7wYNG1LR7OWaoA/qfCkJwLZ8EKCntyGeEvGjZUm6mXBs1WATrD2MBbrDrRpsU75aTKZv6O
	Gs5oIjzZShCKFUKrqpBoK9ClNBsb0a9uMVsiyeHkHM7tpfnZ6v7j+Bd4A+j14FazRGAoVqBp4LoPv
	j+i9LmKuJTtGmHT7rVQCEt/hXjt29q/byJvC88ljctVyyXIHCpNzZrfpl7yBj82h+Tx1B5CnyjQi3
	rRGd46Nfyk9pcXLynZSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtso-0000000D0cl-0rdZ;
	Wed, 02 Dec 2026 23:37:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtsm-0000000D0cU-2rYg
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 23:37:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1A1E245699
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 23:37:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F230E1F0089C
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 23:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796254624;
	bh=0uiTnwm8B1nkluo+nHVNzD4nC3pRTfwRJl/zxPuvM/Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LkmBBC/or+Wz1zXRScwR0MC8hUuSLPAQVynvFgEWYsYHIhnBYk5yn5iMBHqrOkrQC
	 C0c+EslvAKWPIBbbWFwq3SzVFeX1OgQPe05RNR7MI/ksl7l6lyjTwOHyJ0lipYDLPU
	 r88y5bdBqLwDX/MfyNkrWjAr2Mr7bocIp2swLqmUf8lut3QdHSmEgMuFrR/NHStkad
	 EZ03MuwZUrFz2bviLWohj2Qz+ikmqv/1/JcEtvaw27ZXP/9zPykcMwHx68Ty8wRIkY
	 8rb4E8DOYnThsTddP46JE3n8E3Ur1B8epTzXLmmI8VrYDzQSm25J+zqmjoPskUtQfX
	 ouwxeVCEof+Fw==
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38431138772so18615153eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 15:37:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFPrEA6+wYtl2DuD6Th5jD0NXL3g89qu/EvMzvSsDOIt3j5HD/4eMG72bf1PN2L61CnZjR/9M4FqRYw9oTJHPFw@lists.infradead.org
X-Gm-Message-State: APuU4Z8FW/zyKYSl+F+s8rIEQXg+Mlrl5hOi0O6rQ4Z5JsrGPaUefuB7
	tX8HVi81EiyuU43jBdZwILr+tGxGFVnEduMTLzizMhfNcGtb5kndyx1rkFvW1cUoAcK0ynWSCdF
	pmP2vORz6F0uTH/328ay9rQBXgRotgA==
X-Received: by 2002:a05:7300:6782:b0:387:2e08:8085 with SMTP id
 5a478bee46e88-3872e0883dfmr5705905eec.31.1796254623326; Wed, 02 Dec 2026
 15:37:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261118-mtk-dsi-irq-wait-v2-1-8bda52993c6f@mediatek.com>
In-Reply-To: <20261118-mtk-dsi-irq-wait-v2-1-8bda52993c6f@mediatek.com>
From: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Date: Wed, 2 Dec 2026 23:36:50 +0000
X-Gmail-Original-Message-ID: <CAAOTY__hqW-dynUV06wrAhR5iW8fjmj4B6zCBoftd7qhc6Kaqw@mail.gmail.com>
X-Gm-Features: Aa3M54qHaUVu3rc7VeltDcyEE7jHLbnIvV5hzSbX77b-Or5-hlfKONvqIdpSvTQ
Message-ID: <CAAOTY__hqW-dynUV06wrAhR5iW8fjmj4B6zCBoftd7qhc6Kaqw@mail.gmail.com>
Subject: Re: [PATCH v2] drm/mediatek: dsi: Don't let a signal cut the IRQ wait short
To: zi-hao.huang@mediatek.com
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	shaoming chen <shaoming.chen@mediatek.com>, dri-devel@lists.freedesktop.org, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, CK Hu <ck.hu@mediatek.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Zi-Hao Huang via B4 Relay
<devnull+zi-hao.huang.mediatek.com@kernel.org> =E6=96=BC 2026=E5=B9=B411=E6=
=9C=8818=E6=97=A5=E9=80=B1=E4=B8=89
=E4=B8=8A=E5=8D=889:33=E5=AF=AB=E9=81=93=EF=BC=9A
>
> From: Zi-Hao Huang <zi-hao.huang@mediatek.com>
>
> mtk_dsi_wait_for_irq_done() waits for the DSI IRQ with
> wait_event_interruptible_timeout(). If it returns early, for example
> with -ERESTARTSYS when a signal is pending, both callers still treat the
> command as done, because they only handle a return value of 0 as a
> failure.
>
> On an MT8196 board this led to a hard lockup during shutdown. The wait
> returned before the IRQ arrived, the panel disable sequence went on and
> restarted video mode, and the late CMD_DONE interrupt was then handled
> by mtk_dsi_irq(). The handler writes RACK and loops until DSI_BUSY
> clears, but DSI_BUSY stays set while video mode is running, so the CPU
> never leaves the handler until the watchdog fires. Forcing the wait to
> return early reproduces the lockup every time, and it no longer
> happens once the wait cannot return early.
>
> The wait synchronises the driver with the hardware, and it is bounded by
> its timeout. Use wait_event_timeout() so that it only ends on the IRQ or
> the timeout.
>
> wake_up_interruptible() cannot wake a task in uninterruptible sleep, so
> switch mtk_dsi_irq() to wake_up(). Without it every wait would last
> until its timeout.

Applied to mediatek-drm-fixes [1], thanks.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux.git/=
log/?h=3Dmediatek-drm-fixes

Regards,
Chun-Kuang.

>
> Fixes: dd5080a54df8 ("drm/mediatek: add dsi interrupt control")
> Signed-off-by: Zi-Hao Huang <zi-hao.huang@mediatek.com>
> Reviewed-by: CK Hu <ck.hu@mediatek.com>
> ---
> Changes in v2:
> - Drop the remark that the wait is not made on behalf of userspace, since
>   a userspace backlight change can reach it (CK)
> - Collect Reviewed-by
> - Link to v1: https://lore.kernel.org/r/20261118-mtk-dsi-irq-wait-v1-1-20=
5f25fac8b2@mediatek.com
> ---

