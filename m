Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B4C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 00:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sRfO0e0N;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BMpXGSQt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ehlOdow96dshwl0GqVvmAgiD/r1fvoVqLB4L+7oNFMU=; b=sRfO0e0NC99xb/4l6d/GM6GPWu
	QbbYsZ6DXaahikdIfkcFPw2w2HZYf5opla4NuusPKoRSuh6sQrm+0ESqCvR3HnPpNC0YGjyyiXQ5x
	ii/QRH5++J5HuZ8H7XP2m6pAmJLKaTJ+2EhOk0E0fW9s5nh30H101w78S3XhKqtvhTTUCfDtjfkzh
	jxrDxjGj7mp0UYJiCXsijYfqZ93lcTlQHNcqSZYA/8dVx8sRVqJaqFbtD2Gte9hEaXakRCJuf3XSo
	S4pJ1LqC5BqkzYRLv+S85/4gukjEGrEBQ6Tmq/gNDtGSp25GLkwV+1bZ2jF7826y43x3vpyozy5NB
	wzgmyYnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLBP-00000003Cnv-3PnR;
	Tue, 29 Dec 2026 00:35:19 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLBI-00000003Ckd-2mlf
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 00:35:14 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id BD7C71A1C8B;
	Tue, 29 Dec 2026 00:35:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8C037608A6;
	Tue, 29 Dec 2026 00:35:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7DDC311550051;
	Tue, 29 Dec 2026 01:35:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798504508; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=ehlOdow96dshwl0GqVvmAgiD/r1fvoVqLB4L+7oNFMU=;
	b=BMpXGSQtext/xqMZUY+fpwc8QlE96C8rJc7VDo56Wy2EQT2/cORxHwZtF/sz7rWMSKWh/G
	hgw0nIHxRvlYja1cbzPkaugNgCWGngfbEL5Rss7dc+mYNbJpfg3On1K33j2ZP78OA3JLxa
	HKrafGrEYhhDs/JTZGF8ZZAcYqU7UwO0/XHpScTvkx5YJh2R3pOpbPMdMMSehYEbhUr9U9
	E0FT51k3w6EFZisBowhs0c+KdEgH4XBrFWWFRYKJj4ks/DvxnZHpjdQzvwZQlvggw3LfHF
	gFeUpkgaotzv/FireDIgLhRwXHwaia7T5HN11JnjHG+jclA9fY4RlJMSCjhAHQ==
Date: Tue, 29 Dec 2026 01:35:07 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>, Cong Nguyen <congnt264@gmail.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, linux-rtc@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: mxc_v2: fix wake IRQ leak on probe failure and
 remove()
Message-ID: <179850444196.2685085.157272606703961288.b4-ty@b4>
References: <20260918155429.2549137-1-congnt264@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260918155429.2549137-1-congnt264@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_163512_846266_02F59991 
X-CRM114-Status: UNSURE (   8.63  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Sep 2026 22:54:29 +0700, Cong Nguyen wrote:
> dev_pm_set_wake_irq() in probe has no matching dev_pm_clear_wake_irq()
> anywhere -- not on later probe-failure paths, not in remove(). Switch
> to devm_pm_set_wake_irq(), which registers the clear automatically on
> every exit path.

Applied, thanks!

[1/1] rtc: mxc_v2: fix wake IRQ leak on probe failure and remove()
      https://git.kernel.org/abelloni/c/e3966c2aab5a

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

