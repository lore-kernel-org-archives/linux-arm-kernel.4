Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F47606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 08:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NXgmYp/s;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZNb7WWpo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2/ELkKAR+M15ZvKa0WRgp2xklXWe34QCoCt3T5EzfQw=; b=NXgmYp/sSjU0K3d5rZvgqc/7vd
	sBo1YYahX2Ou5XjPai7C404IeFUgsvZKu1fS9Qg7JkPM3tYsMSDB2BPOlBQzG1tB7AyRKDud/Sflk
	OzVvD9MzZSKde2cWstsvBmLYXWC27PLnv3wMvMFwPbgkKHOGfPbpQFE2RKJlwiaQ/dy0Q1PuOAXQ1
	MAqVf4MMQI394AhFP3RGYYKcOS8toGPrUUQ1SP7yl0Qw3HmF8hLeNa2GvORXueIEheen8sRFABAtH
	8MdSYDX3+5xsBML+qm1MyzRMukIPjEGI0BBlY+AkCs65wV3rWCRaYosatCz82cWlwvk/6M63CTUBg
	EO7G0RyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNgh-00000009sVe-3tso;
	Tue, 15 Dec 2026 08:15:07 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNgf-00000009sTZ-0XAK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 08:15:06 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 944D71A1ABE;
	Tue, 15 Dec 2026 08:15:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 62EA060080;
	Tue, 15 Dec 2026 08:15:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 00839103C1C48;
	Tue, 15 Dec 2026 09:14:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797322500; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=2/ELkKAR+M15ZvKa0WRgp2xklXWe34QCoCt3T5EzfQw=;
	b=ZNb7WWpo+65FIU34ijijbVrelydjOtsLkWMig2ih/GkERpVkzKSTDjwytWFaLbQD/kI2/W
	gHFgOmm9/YU0Iudjj1MKHfQOrJGibcO2eGKvJEEJXSfjI+AqmdDx3IwZrfVzm3rT8SlBfv
	1rx62WNzR8HPwG+zqkwhmnBQC6/I8k4B/leoy5nPAyjSI+FV+qtCnLetSRo4kgdY4uf7un
	HRj6VIGgvW+Bsgee4kdTA9a7P0WYSzft8E7IlKUlmzuxuYzJk5SfB3hZwTPlGoQEs0MTGi
	Aa35TF8COIaid3t8ndtNo4dHfhFyj6vYuZs5XDkrM5+6A4A/baGEDJIpMFOIFA==
Date: Tue, 15 Dec 2026 09:14:58 +0100
From: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
To: Rosen Penev <rosenp@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, 
	Gregory Clement <gregory.clement@bootlin.com>, Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
	Linus Walleij <linusw@kernel.org>, Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH 2/2] pinctrl: armada-xp: restore the MPP configuration in
 the noirq phase
Message-ID: <ayD2KmkPmgGOM_R-@windsurf>
References: <20261214230321.327865-1-rosenp@gmail.com>
 <20261214230321.327865-3-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214230321.327865-3-rosenp@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_001505_329076_F52C4E8F 
X-CRM114-Status: GOOD (  11.99  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 03:03:21PM -0800, Rosen Penev wrote:
> The MPP registers are restored by the legacy platform .resume callback,
> which runs in dpm_resume().  By then dpm_resume_noirq() has already
> called resume_device_irqs(), which unmasks the GPIO interrupts, and the
> drivers with noirq callbacks have restored their state, all with the
> pins still muxed as the reset or the bootloader left them.
> 
> Move the save and restore to noirq callbacks through dev_pm_ops, as
> commit f4f1b0746912 ("pinctrl: armada-37xx: change suspend/resume time")
> did for Armada 37xx.  The pin controller is added before the GPIO
> controllers, so in the noirq phase it resumes before them and suspends
> after them.

Change sounds good, but "The pin controller is added before the GPIO
controllers" is a bit vague. Added to what? Are you talking about
order of registration/probing, and the fact that by luck pinctrl is at
18000 and gpios are at 18100, 18140, 18180?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com

