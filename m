Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BA0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fvjnG5Bw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VV+HW/fx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QOhdPZCTP57haJpLBpiAXQwSppjEgy4zzMLzeOGT7wo=; b=fvjnG5BwOxngjE
	9aP/2oZmXtomezq14YEr8v3TxhvRWAQes3v8KAgn5acPyP4zDK1rNWQtCsliBt9U3PWJUCPgKB1jJ
	6OTwkMiSJyxwYlfa1tILpbvLcma6VHtBoeAtropyMaflC2L+XrJm480tzYyU0TLbnen/G+WclEe9N
	bzybkMC/9LevqQ2NpnnznkxGlh+/BlqXrEpqoVZQJVV6AbAKcuQTU27ov9xm1+4B2EF5VvmGhyYjM
	53xBuRYZBDrsA4ZKsfnymvwx2nxmXsaUkyxgmvIHF/zGqoEGF3xHl0uff8yxdGz04HjnJvehqqsKF
	l4Og7SFruzbc0dueipyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjxq-0000000CsvQ-45pQ;
	Wed, 16 Dec 2026 08:02:19 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjxp-0000000Csuk-1QMZ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:02:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4C6B960D4D
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:02:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06F441F00936
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:02:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408136;
	bh=QOhdPZCTP57haJpLBpiAXQwSppjEgy4zzMLzeOGT7wo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VV+HW/fxhscP8kWFrm1Z5KfCUPTMeO0lGgjdVvM7f1NtyAAIXf4MmzrAfh2fbqH8S
	 9fESj5J5ZVo+/LoV5epamHtC21Izu0tEd8Zn0rje8F3msCsEU0FtBaOA3k9LAUdQEK
	 QukimiQ18ve+AWF2yhK+U2ME7ANEBJAW57Pz+oj6zuvkCKoyf30ttIY+7MxCGXj5QE
	 haDbvSiAYmrG3wpT/DP0dc3h/yiu4Og6EV3rDiVkTcY+Z32nBlK1zqw0uhX/v7chSq
	 CDaOxYChozuipN3ANyTgsPgMP4qTqlwNmafpQmy9LGFNv1sMcJu4jxXdAixdN6A0nW
	 BXzl9leuxvvpQ==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b4f6cc712fso15360331fa.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:02:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGunTNUXkU8FXGsQMdjHBaxsBiGSoN7XdVno1UJjoBqEPULt6TrOXwurajyFUU8VrH590qUvlfo5Xe1Vkq9H6Ml@lists.infradead.org
X-Gm-Message-State: AB4q+uGeuOjFUbzhsTzR9leNkV/SbJcRnFbWYfui16FGZzH29BDFnRhW
	Pg4mi1WB9YBVM6ZoPGh2YikBsCojETFOSRxy2qI79pzzUiPH8TZeFkoR9DkHyFsyhIYtOYPTAt5
	2aEy7Mzq/jtR2ahGhjzM8zs0emuxJGEA=
X-Received: by 2002:a2e:bc05:0:b0:3ae:854f:d042 with SMTP id
 38308e7fff4ca-3ba076e9b64mr3921631fa.12.1797408129848; Wed, 16 Dec 2026
 00:02:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212054622.22107-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261212054622.22107-1-shanshanzhang711@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:01:56 +0100
X-Gmail-Original-Message-ID: <CAD++jLk2juHnq3SziqwrPVQ7VNsHnDw-VmTMQq0PZ9KGmdoAig@mail.gmail.com>
X-Gm-Features: Aa3M54qMBZopRXboqdTzm9_GZK-7yeReFRBCudSDQoDSMcJvPhMztbkuS6jQXGk
Message-ID: <CAD++jLk2juHnq3SziqwrPVQ7VNsHnDw-VmTMQq0PZ9KGmdoAig@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: microchip-sgpio: Use raw locking for IRQ context
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Steen Hegelund <Steen.Hegelund@microchip.com>, 
	Daniel Machon <daniel.machon@microchip.com>, UNGLinuxDriver@microchip.com, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, linux-rt-devel@lists.linux.dev, 
	Colin Foster <colin.foster@in-advantage.com>, Michael Walle <michael@walle.cc>, baijiaju1990@gmail.com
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

On Sat, Dec 12, 2026 at 6:46=E2=80=AFAM ShanShanZhang
<shanshanzhang711@gmail.com> wrote:

> The SGPIO IRQ chip callbacks run in genirq atomic context, and the
> chained parent handler runs in hardirq context.  sgpio_readl(),
> sgpio_writel() and sgpio_clrsetbits() access the MMIO regmap from those
> paths.
>
> On PREEMPT_RT the default regmap spinlock_t is sleeping, so set
> .use_raw_spinlock to use a raw spinlock instead.  The MMIO bus uses
> fast I/O and the protected sections only perform short register
> accesses.
>
> Also convert priv->lock to a raw spinlock; microchip_sgpio_irq_settype()
> holds it across the IRQ register updates in atomic context.
>
> Fixes: 2afbbab45c26 ("pinctrl: microchip-sgpio: update to support regmap"=
)
> Fixes: 7996c5f5ec7a ("pinctrl: microchip-sgpio: lock RMW access")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

Makes sense, patch applied.

Yours,
Linus Walleij

