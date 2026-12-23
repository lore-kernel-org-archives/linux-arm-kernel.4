Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D2F5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 14:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oN0VBI0J;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1LfqiW4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aTYHh6FCD2HglRLMVjzTWxsbSuAhfENuldPaXvOXv7o=; b=oN0VBI0JFQBWv5
	wjfbow+CTxVb5gNp9ngjo7kDlr8gN3rpJk4BP1zqD5MXBjawGsmJlq3s7k7v7AyF4ozJ+2W2w3ua5
	SN7Met+D09o9IykE+iIru05gv/YGEPKHiqtf2SVRrfp7i3e8pos/KIUA7Ggy7bB5zSbd0bL5OBYKU
	ED/PGY1M/6Biju1wSjjRzXqAhFAkWz03AsqY2fXplfunt8v+6G4CIR3iVrZPPedYoUH7ax6CppVdo
	gYfD155wLFy+acuAFNV7Y5ubvz+spbWfHkcnBofJOgz8Dy+hiGPbw81GU1pF+Yyoydz0K2o7ACmYR
	hDQcgpcKCBpQJImEl8WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNhA-0000000Dgiq-1hSL;
	Wed, 23 Dec 2026 14:52:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNh8-0000000DgiE-0F76
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 14:51:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A94B942A26
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 14:51:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DB9A1F000DC
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 14:51:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798037517;
	bh=aTYHh6FCD2HglRLMVjzTWxsbSuAhfENuldPaXvOXv7o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=e1LfqiW4S8MqHR7AKgtRtgm3z8NO8sIH2TKOnpIHc26qdK3xKXX7KF8775eyiaCZW
	 8qtqdDZL3S17lDkItloX+dwHaSH+ITZ3kSAhV5qDkpeG1O9mCQmRZIGcNLvq4wqrly
	 usZGyQ1bM9YgGAPi8CO9ZuPKkV/KwlLVJNyu3tlDlN+mFfhnZpmWQ7CTHttxTBEFav
	 iwJ16UenJRGbYM47QSYUzwrdHQeOsLH6dToBxWqcz1U3VCs14pfu8oH/eeNXQ8w4jn
	 izmcRBKddFEkN3aavywobwsOlSCK/cchCih7cHRjy9xeYpoLds8utMeSVwdNApFopi
	 wfi0vui2eB1Nw==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3bc6a51ef9cso17036171fa.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 06:51:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFAMjFT3C3XpI6SeOa/mdwUi2g/TEPa/Tlgsci80F8Uera3VVFVVetJV1M1/nruA2xMzmhNEK1OK1OsJDrYvTWt@lists.infradead.org
X-Gm-Message-State: AB4q+uEYOkyYSx4KhZAJ96T8xL4CqSzeMCg8wLfOUfr8vbIYkGT5Z/aI
	UkOEGnVdwM+61QP3NcTMFu9HmDoU3Sl15XR5T9AZi9rQBCTxTw7kYSfl4Tpksw38/SYUqtCwbX6
	LXlS75wVy6C/8d+5DaCsUdlMGIWtqN+w=
X-Received: by 2002:a05:651c:981:b0:3ae:bb4:ce29 with SMTP id
 38308e7fff4ca-3c253589925mr15317421fa.6.1798037516356; Wed, 23 Dec 2026
 06:51:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218-rt-gpio-nomadik-v1-0-20f2845369c3@bootlin.com> <20261218-rt-gpio-nomadik-v1-2-20f2845369c3@bootlin.com>
In-Reply-To: <20261218-rt-gpio-nomadik-v1-2-20f2845369c3@bootlin.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 23 Dec 2026 15:51:44 +0100
X-Gmail-Original-Message-ID: <CAD++jL=NMsMoO-fWQ6d1s3FaiJ5mkwJjychtq1tBnQYE-zgXxg@mail.gmail.com>
X-Gm-Features: Aa3M54qfrfkBxL12m8IfZjwpasljts0vYVEpV_MBSYVI0Vlc7CmYXaIFsKk4fWI
Message-ID: <CAD++jL=NMsMoO-fWQ6d1s3FaiJ5mkwJjychtq1tBnQYE-zgXxg@mail.gmail.com>
Subject: Re: [PATCH 2/2] gpio: nomadik: only take the sleep mode lock if there
 is a sleep mode
To: =?UTF-8?B?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 6:51=E2=80=AFPM Th=C3=A9o Lebrun <theo.lebrun@bootl=
in.com> wrote:

> nmk_gpio_slpm_lock is a static spinlock which serialises accesses to
> some registers. Those registers are for sleep mode and wakeup config.
>
> The EyeQ5 platform doesn't have those features but it still grabs the
> spinlock anyway. This causes trouble on PREEMPT_RT kernels which cannot
> have sleeping spinlocks in irq_chip callbacks. The lock in question is
> acquired in nmk_gpio_irq_maskunmask(), which is used by irq_chip
> callbacks irq_mask, irq_unmask, irq_shutdown and irq_startup.
>
> Make the nmk_gpio_slpm_lock spinlock optional by putting its pointer in
> match data for st,nomadik-gpio but not for mobileye,eyeq5-gpio.
>
> Also, nmk_gpio_slpm_lock is moved from pinctrl-nomadik to gpio-nomadik.
> The goal is simpler code: pinctrl-nomadik cannot be compiled if
> gpio-nomadik isn't because PINCTRL_NOMADIK selects GPIO_NOMADIK.
> The reverse is not guaranteed. That way we can drop the #ifdef and only
> define it once.
>
> If Nomadik/U8500 platforms want RT support, this won't be enough.
> It only helps the EyeQ5 platform.
>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

