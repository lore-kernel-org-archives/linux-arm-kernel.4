Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B19606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 22:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sa7+uHK9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DL2SVyTf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DPu5dZoT+n6bXnWJZkJ0VhBns9n0cOi7hUPhlA5ZT8Y=; b=sa7+uHK9xjCTMl
	BT4UvRf4z61KpUXOAIemk6kZtRmOZm127SZmuKFjPbHywOdJRVHZZrd4GoCP4dk1O3ueg8h01+WuR
	dpk33h6Pt9mT7PkIRqc59HXVgLR9EF8CzH58ybOSvSmT5GEgw9Dwe9ceprJK/vS966Pay0SIAIp1v
	cDLNutjk6E8XYt49fMPi2UmOiqFMKLMQwEp6Up8hXD4CUYasDc62EpA6RotG1HvhD6oQwfmwmyoEv
	Bd7YAeWJpIdUCD38ubxTo9Yi7LH+2048ultiyDcplOOC9lTiyx3f5GrmQlmN4EqTiTLk9TFd5quFw
	A83HwqQhdMG9UlwBmzNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbmdg-0000000GmXp-3oSH;
	Thu, 10 Dec 2026 22:29:24 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbmdf-0000000GmX9-0zoK
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 22:29:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ACBC361E0E
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 22:29:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6411F1F00A13
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 22:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941762;
	bh=DPu5dZoT+n6bXnWJZkJ0VhBns9n0cOi7hUPhlA5ZT8Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DL2SVyTf6cKjUU+yMn6Ddu3lrD6o78G+6Vgb2TCl2xL+mJtfoIIP94ucWNU5yhenZ
	 AUikV8ygVBZwkwLD6k1I7fS5wSdYkdK4I7uZ6I8QbZptKXtEAMZ3ey+QwijTMKNOtf
	 XeamKUmg6F1Gk2DmCeaVzEbn11CM1SgmGk+zGst9qIX5GT/5aB8ITHcebk74uIUCRm
	 /i3qgTNw2tUm1Pmaiw2kMMS8iiNrojfnMZi+9SyiIaAd3WU1wkqER0lWjbqb3zYqNh
	 kpFUC0ZapZyD4SAjWB/ZfmY958Zw3HCCKpG0P1xXeIW4L8jKSaosXkpYARPr2/VwjH
	 zhX5qGN/4BBfg==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso3466791fa.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:29:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEWoeEblq1UgOOiQJxYa/X9jIrw4ICjoSmN5PU8foGEEsORa8WHRoNnxvuvD4rOxDFAF5PGAaF+mU8+fwwGPZkX@lists.infradead.org
X-Gm-Message-State: AB4q+uE/Zz8R9RMbbWCBPtGsxbt+uIRAO04tTDB74L8BxVWC93STbf+t
	fdrPEzLizM209zLiwKgBzMRV6qAReQCFNSzn/Ynzi+gX/7RXfQBU4nQAPaMQgomOpXRDwmPKbMG
	QIa8GV91CrjUf1LjP87pMycJSv0Yeif0=
X-Received: by 2002:ac2:4f03:0:b0:5c3:9848:26b0 with SMTP id
 2adb3069b0e04-5c50552450dmr151990e87.34.1796941761191; Thu, 10 Dec 2026
 14:29:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209155314.2686390-1-mwalle@kernel.org> <20261209155314.2686390-3-mwalle@kernel.org>
In-Reply-To: <20261209155314.2686390-3-mwalle@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 23:29:09 +0100
X-Gmail-Original-Message-ID: <CAD++jLnR-yw2tE5k7-vt=nVdcGEu0LOg1V77PVWZF5V8mEMECA@mail.gmail.com>
X-Gm-Features: Aa3M54rsOKdHaEm3E6Lcw-C6DTh6VpKMsy2VxPNKMvcjGcajxJS9kTH5wHSx96k
Message-ID: <CAD++jLnR-yw2tE5k7-vt=nVdcGEu0LOg1V77PVWZF5V8mEMECA@mail.gmail.com>
Subject: Re: [PATCH v3 02/14] gpio: regmap: remove gpiochip before tearing
 down irqchip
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 4:53=E2=80=AFPM Michael Walle <mwalle@kernel.org> wr=
ote:

> From: Long Zhao <longzhao@ambarella.com>
>
> gpiochip_remove() calls acpi_gpiochip_free_interrupts() and
> gpiod_free_irqs(). Both still need the irq domain.
> regmap_del_irq_chip() removes that domain, so remove the
> gpiochip first.
>
> Fixes: 553b75d4bfe9 ("gpio: regmap: Allow to allocate regmap-irq device")
> Signed-off-by: Long Zhao <longzhao@ambarella.com>
> Signed-off-by: Michael Walle <mwalle@kernel.org>
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

There might be something to Sashiko's comment but I believe
you can judge that yourself, from my PoV it looks good.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

