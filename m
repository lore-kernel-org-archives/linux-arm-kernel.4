Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E2F606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 17:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OFtDJ1P0;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Yk7w+IOx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hbau3541JmJOs7xRwGIEBmxBLWv/Pq2XCvBzdGJ9/Zk=; b=OFtDJ1P06XJ9idYMgMLEKi36CJ
	tAGTKQcCjbypONn9EMXm3T8YHGX5+kaHdazYN4yXZhphzREkneKGQtbt7BtN49S+pWMq5dElvq9Bx
	gY6qhA2PN7yn8BUSofQL7sxPSY3q9btyb9tNfyj9U7Y40inASL1U0ErkH0BsVwJXFWHRSyik/K5nX
	68yERikH1VMeaOL2S0ZmYSnPp9ryZyOZWmdVXNWOD+b4Vft233BmCcS9UhqKvbKMqqfc6Hk/LDKlW
	K4/yb+6/y4WUMi5t7lQyQqZabhbmDNvUsjcnpgEosKzsng+XsyeyEX/UEKVPmnoqXNqaZs/Imis3G
	S1ecMubw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xec7E-00000003JNR-03kE;
	Fri, 18 Dec 2026 17:51:36 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xec7A-00000003JMg-1UJv
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 17:51:34 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 273DFC072BE;
	Fri, 18 Dec 2026 17:51:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0E63D6044E;
	Fri, 18 Dec 2026 17:51:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9FCD0103C1006;
	Fri, 18 Dec 2026 18:51:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797616281; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=hbau3541JmJOs7xRwGIEBmxBLWv/Pq2XCvBzdGJ9/Zk=;
	b=Yk7w+IOxIU18XWMe8YlRqk49Ef3IOd2oA2we2TOQIooWekQr1rGjcuf82OG1k3/8xhaXYy
	nuAhuE3SamtmuVKRzHu9JkxjzB8KYe541sf3abjvI3mZyLN82zMbXuk34rxFfioL5w4Hjm
	trdAZ8OtBHfWWODlZwW3mDvMI+O8oqlRixGAWNEB7H/I4k5Vae1eJKoV8uhCwntjHqDCT4
	By/c7Iln+ofS/fDLSaZBrLUzQIxDSwbLmuLp/ZMUbYVFkkF48ph4M1B8NbuJlEVTLofppr
	yP9Mxnkxv7MsY7lO7tld+E4hysIqYeIpS/X5+BQDUm92yOjve6LZ4kupltPExw==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: [PATCH 0/2] gpio: nomadik: support running on PREEMPT_RT kernels
Date: Fri, 18 Dec 2026 18:51:14 +0100
Message-Id: <20261218-rt-gpio-nomadik-v1-0-20f2845369c3@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAJJyJWsC/yXMMQ6DMAxA0atEnrGEPUDFVSqGQExwEQlKoKqEu
 HvTMr7h/xOyJJUMnTkhyVuzxlBAlYFxtsELqisGrrkhpgbTjn7TiCGu1umCPFDbWnYPmQhKtSW
 Z9PM/Pvvb+RheMu6/DVzXF3UvoatzAAAA
X-Change-ID: 20261216-rt-gpio-nomadik-2b177a2d8ef1
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_095132_555651_36384A43 
X-CRM114-Status: UNSURE (   6.75  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

irq_chip callbacks are ran in no-irq context but the spinlocks used are
made sleeping when enabling PREEMPT_RT.
 - Turn nmk_chip->lock into a raw spinlock.
 - Avoid grabbing nmk_gpio_slpm_lock on EyeQ5.

Tested on EyeQ5 with a PREEMPT_RT kernel. If you thought to
yourself "but MIPS doesn't have PREEMPT_RT", a series is incoming.

Note we don't fix the code to allow PREEMPT_RT for Nomadik/U8500
platforms; that would require an in-depth rework wrt nmk_gpio_slpm_lock
which cannot be made raw_spinlock because its critical section calls
clk_enable().

Have a nice day,
Théo

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
Théo Lebrun (2):
      gpio: nomadik: make nmk_chip->lock a raw spinlock
      gpio: nomadik: only take the sleep mode lock if there is a sleep mode

 drivers/gpio/gpio-nomadik.c               | 68 ++++++++++++++++++++-----------
 drivers/pinctrl/nomadik/pinctrl-nomadik.c |  2 -
 include/linux/gpio/gpio-nomadik.h         |  6 ++-
 3 files changed, 48 insertions(+), 28 deletions(-)
---
base-commit: 419c42b3231fbd381b78e5a50ba3d53ee7a56a62
change-id: 20261216-rt-gpio-nomadik-2b177a2d8ef1

Best regards,
--  
Théo Lebrun <theo.lebrun@bootlin.com>


