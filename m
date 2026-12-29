Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BCD606A689
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 00:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qZ0SeS6o;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Loy/RpFx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=o+bT8i2dH2PlZYja3iWpw29zXI8A/c/R9zLVLOQSPx8=; b=qZ0SeS6oy2OnWEHQhdYlfr6foL
	BFyk03yVAQN/TXyRwcTpwbJ31ILKwqfTWurHb+yDM+AQjxwRZTksk744dvyz72ATq7DZIKAdpcLc+
	A0jGSqNKam4bhCMNA8s1aP5i8auhIhKLMQuUah1OrVeGKR8KLQ7qXI1mL6EFEBCpv3tT72Wm7SD9f
	5rZ7ppEHMgW0qeKn/9iIWWaGB2DAuKs/b491CGBCxU1yMEKYeatgwkPcIshxckEe+0iiLwE8rE4s0
	jggTTg4/+8pPtDCkDL2BXrAgDVxkHoxeSmdCuPNOrjAJIJar4XZfizCyaFo3fH2H+7PrUnLgqndcX
	dq1+1ygQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLBc-00000003Csq-3uLh;
	Tue, 29 Dec 2026 00:35:32 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLBX-00000003CqO-3gHl
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 00:35:31 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 390304E41B14;
	Tue, 29 Dec 2026 00:35:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0D174608A6;
	Tue, 29 Dec 2026 00:35:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D55821155006C;
	Tue, 29 Dec 2026 01:35:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798504520; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=o+bT8i2dH2PlZYja3iWpw29zXI8A/c/R9zLVLOQSPx8=;
	b=Loy/RpFxUYgY747l5gbQStnviwM3JkY2/BnX8R6GgbjIwzEJkzDNF1DZKhq+er9oWSOzMN
	acUSNLEsgi6Q6k1WrkJlvHqIWDMn/cmE3qgbgImztkMAxhKY0ZP7BNiDeSicG12jxjkfoj
	vbDA8UMgjvcWpsr1D4FECVKRv7Z2LEX8+vzd2K+NvKRLLhrrRknUNG4vDEq/HDId3fjL7i
	0KieGbaGSvBKKoKCm6sl6oHlqdy8/qLNLbPCRJt4N1hIy+s9aupnpcS1UC7uFl3GOelcxH
	dgljE/sUcTlutzxiAxid8H383w/lTNnL/hr7Kq/BtpW40AplgFb9e8dVGDVmrg==
Date: Tue, 29 Dec 2026 01:35:19 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>, Cong Nguyen <congnt264@gmail.com>
Cc: Shan-Chun Hung <schung@nuvoton.com>,
	linux-arm-kernel@lists.infradead.org, linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] rtc: ma35d1: fix unchecked IRQ error and
 IRQ-before-rtcdev ordering
Message-ID: <179850444197.2685085.14567019180617824438.b4-ty@b4>
References: <20260925072345.2632042-1-congnt264@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260925072345.2632042-1-congnt264@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_163528_055069_27F9ACFD 
X-CRM114-Status: UNSURE (   8.72  )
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

On Fri, 25 Sep 2026 14:23:45 +0700, Cong Nguyen wrote:
> platform_get_irq()'s return goes straight into devm_request_irq()'s
> unsigned int param unchecked -- a negative -EPROBE_DEFER becomes a
> huge positive number, so probe fails outright instead of deferring.
> 
> The IRQ is also requested before rtc->rtcdev is allocated. devm
> teardown is LIFO, so unbind or a later probe failure frees rtcdev
> before the IRQ, and an alarm firing in that window has
> ma35d1_rtc_interrupt() touch freed memory.
> 
> [...]

Applied, thanks!

[1/1] rtc: ma35d1: fix unchecked IRQ error and IRQ-before-rtcdev ordering
      https://git.kernel.org/abelloni/c/d611906e4941

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

