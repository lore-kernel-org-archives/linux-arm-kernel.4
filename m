Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B374A606A334
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 21:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lc1dYcMQ;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=F+P1jyuS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mD00K1mjYvcmHDWA8lDiaHybtOuS7qqEB3FzR3byiCE=; b=lc1dYcMQRx4wCB
	O36e0CiyWWdzBxRdcZIJacBfB03x5ojoGSPabfJ1BgABBBaR65VK7trl1fhBVSXsURZxGpIHbIYDs
	Jc40SsjFXmPqOgO/v1rcgIX6omZ7StClaTmwg19/+LZVehv7IElwKyCUaoXcd8lyQFvpoe11pKrka
	OUHaEJ3yyzbp1QREV8qitiROMB6bhw/0ki72Hie6Quk4Rht2SsjGtK2NHrzd9iQmX/CS9yxhFEJIw
	gafP/8eoi9aJ8g9LhqqebbCYPY2iqdC4/iY7t1q4O35iZgfOSxWyfagq7J3Cf6X3LlxH8f/08JT/M
	2gPJzFL3DwZW6AWfxkpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaup-00000001XVb-3tqE;
	Fri, 04 Dec 2026 21:34:03 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaud-00000001XMw-3crR
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 21:33:58 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 4259B4E418A0;
	Fri,  4 Dec 2026 21:33:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 12011603C4;
	Fri,  4 Dec 2026 21:33:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E5E5411EA1870;
	Fri, 04 Dec 2026 22:33:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420029; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=mD00K1mjYvcmHDWA8lDiaHybtOuS7qqEB3FzR3byiCE=;
	b=F+P1jyuSx6BX8OiwXhlKmzTq2f7s0Wwxse8Lu4xsjRQbttv61D30ScS0zFSVR1mbOWU0zC
	1SacYdUJk1hk6eFW89pNX9wKEIW653rjAYR+GdUIw/qCDmhNnuBukq+aKcTA2G0jT01K8/
	m8QmEqnDQ/uj9sAby6tmLsoyFgVoUDcnBxeXxB0/+6EYmuXSmEgnUTyb67rk6y8iEfMbLd
	Mdm7J27teGau0asHOYzM3hNdCCbaGCEkTtBO1/wOOaYrV0CotgFIgacwQKxCYMstOkmR4v
	WOVe9wGmbCv2JeDM42ZZqA0x7SbMizG1fuV8DGksWU907Rn4MWqoDfJHsZj6LQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
In-Reply-To: <20261120-submit-atmel-nand-irq-teardown-v1-v2-1-7460e7c8c163@gmail.com>
References: <20261120-submit-atmel-nand-irq-teardown-v1-v2-1-7460e7c8c163@gmail.com>
Subject: Re: [PATCH v2] mtd: rawnand: atmel: keep the HSMC clock on until
 the NFC IRQ is freed
Message-Id: <179642002749.1379194.9675713372416004917.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_133353_007741_4FD87D01 
X-CRM114-Status: GOOD (  11.09  )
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 20 Nov 2026 09:00:53 -0700, James Hilliard wrote:
> When the Atmel NAND driver is unbound on a system using the legacy DT
> binding, another device on the shared interrupt line can still cause the
> NFC handler to read registers after the HSMC clock has been disabled.
> The remove callback turns off the clock, but devres releases the IRQ
> only after the callback returns.
> 
> Register a clock cleanup action before requesting the IRQ. Devres then
> drains the handler before disabling and releasing the clock, both on
> removal and when probe fails after requesting the IRQ.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: rawnand: atmel: keep the HSMC clock on until the NFC IRQ is freed
      commit: 9ac2b2ea83e06e586341c94bb7f41765db7d623f

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl


