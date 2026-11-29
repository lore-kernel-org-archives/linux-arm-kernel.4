Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC6B606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 08:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HpsdpunK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6ah0Igo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OCL2T3vW37ERH1KgwXp70I0Mwn9X4RVZVmhjWiMwW2M=; b=HpsdpunK7DZagZ
	xqMTpYIE/P70chVOQLxZP1HgJil9CVggx/JHr3p3WIgJvXwqwCb/YYJW7C5Wq0YQ9OcUObhnBcy+g
	6NuiaSZEeKlA1v/M/0ON8QIHLJegANl2+t9vjPKq7rywapHDejVQmTOtF1AKXzMItWo9jW6+gn1vE
	k5UydtoPmmL7WnXj+0vSZ6lc5i2TZvJ8cW5IWQXbGUApEih+LAnhTLkgeu/gN5i9v4zCfGwJBfUOQ
	BSXhQ3hZfhvU+hJNJ16RqtcvLiFGvW+wbNrm4QIDMK66fGgb6Gv66VLROJ07GBbg6Roltm8QCuPGg
	7WvXHRIZY1Af0NBOrDjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZqy-00000001gRz-3zI2;
	Sun, 29 Nov 2026 08:01:44 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZqy-00000001gRr-0l13
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 08:01:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 869AF444AE;
	Sun, 29 Nov 2026 08:01:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 486FB1F00896;
	Sun, 29 Nov 2026 08:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795939303;
	bh=OCL2T3vW37ERH1KgwXp70I0Mwn9X4RVZVmhjWiMwW2M=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=D6ah0IgoqWSuR8VA+EM60a71P3E37MZAc+62FWvDvTfAzLFWepWA1/ZWGyU6kwzUo
	 0FV9GkE+DZL4j6De3z7hAPn1PbJ898N0KCrlRKOgvuVyDw2Cv9ljoWEPwP9+h3rFh9
	 oMeSmMwuuoY9of6Rww9ajAHOlGr3pQtSGL28q6Sg46uU3u/w+i+HzDdXS3DvF2eJbR
	 6HxJXD3HgJX9lQz3dTdDyLg4mcFL0kJk98xwP14MDkB2qyvCMSLiE81X6O7cb7Vcp+
	 BEmV/d09Q+uyM/U8vGwn46oEwojbIbtSi5gUoD6FUhPit5IFR0s6Yh5Gsc0juud5sW
	 kcAQNQjVodmuQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH] pinctrl: samsung: keep bus clock enabled
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Linus Walleij <linusw@kernel.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
 stable@vger.kernel.org
In-Reply-To: <20261123-samsung-pinctrl-busclk-v1-1-6732c10a7f48@linaro.org>
References: <20261123-samsung-pinctrl-busclk-v1-1-6732c10a7f48@linaro.org>
Date: Sun, 29 Nov 2026 09:01:39 +0100
Message-Id: <179593929932.20644.11152172716314554034.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-23 15:59 +0000, André Draszik wrote:
> With CONFIG_PROVE_RAW_LOCK_NESTING=y, lockdep reports:
> 
>     [ BUG: Invalid wait context ]
>     irq/130-1-0025/196 is trying to lock:
>     (enable_lock){....}-{3:3}, at: clk_enable_lock+0x68/0x110
>     other info that might help us debug this:
>     context-{5:5}
>     locks held by irq/130-1-0025/196: 1, on CPU#0:
>      #0: (&irq_desc_lock_class){-.-.}-{2:2}, at: irq_finalize_oneshot
>     Call trace:
>      _raw_spin_lock_irqsave+0x60/0x98
>      clk_enable_lock+0x68/0x110
>      clk_disable+0x34/0x68
>      exynos_irq_unmask+0xd8/0x1c0
>      unmask_threaded_irq+0x58/0x80
>      irq_finalize_oneshot.part.0+0x98/0x108
>      irq_thread_fn+0x68/0xc0
>      irq_thread+0xd0/0x1e0
>      kthread+0x118/0x138
>      ret_from_fork+0x10/0x20
> 
> The driver enables the optional bus clock ("pclk") around each register
> access using clk_enable() and clk_disable(). Both acquire the clock
> framework's enable_lock, which is a spinlock_t. On PREEMPT_RT,
> spinlock_t turns into a sleeping lock and must not be acquired in hard
> interrupt context or while holding a raw_spinlock_t. Most register
> accesses happen in such contexts:

This does not apply on my pinctrl-next, probably because concurrent
work through treewide change for devm. Please rebase and resend.

> 
> * The IRQ core invokes the irq_chip callbacks .irq_mask(),
>   .irq_unmask(), .irq_ack() and .irq_set_type() with the raw_spinlock_t
>   irq_desc::lock held.
> * exynos_irq_demux_eint16_31() is a chained interrupt handler and runs
>   in hard interrupt context.
> * The gpio_chip callbacks don't sleep, so GPIO consumers may call them
>   in hard interrupt context or with a raw_spinlock_t held.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

