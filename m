Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C36606A687
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 01:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PKkOfUel;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ch/9rfSk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=B5KlmXhpf8kjvUNg9xZBGNRlenEgEhuoAccBJvH7gXg=; b=PKkOfUelj/bnu5NOwNiIn/j3Od
	p4BG8GO5EAPqxGe5oe/4KD+owkXAnYw5Qye+do+NcnsGRwvOm9jmjY16c8D55VehfAYvdq3SjzVTo
	x4BzFXScL1ZyZXpmHsjiz3F1TiPreo29aT2Hm/xVqejaooe0oohXfB4G2jweDkRDNFBm4UKVZT9xX
	TnBVUH7fk5YvXfLf83LKh7K3BS2PBJOoH3my4ejHn6Kjf5m03PlqkydfpNEo/SRPZVvJHEBsIECUl
	BudEsc+3v8Ge4ZS/dBKQ1ZF/d8PeeMHpOMVW8p/+giUdDxIJKhon7WEqLN/NXaJ0wSBJsTwZDw8jm
	rwsBWXFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeMUD-00000000utK-0Ti9;
	Fri, 18 Dec 2026 01:10:17 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeMUC-00000000usV-0U3r
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 01:10:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D843640BB2;
	Fri, 18 Dec 2026 01:10:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4BB91F000DC;
	Fri, 18 Dec 2026 01:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797556215;
	bh=B5KlmXhpf8kjvUNg9xZBGNRlenEgEhuoAccBJvH7gXg=;
	h=From:To:Cc:Subject:Date;
	b=ch/9rfSkJ1+4/QMeF6aMcX8ypffL1srj6veUQpvL5S7LHjIqhsDEib0UOnBVXjcBk
	 56cpsNz82u/kZTQMz8f+8pddepP6PAgx3Maf/uzmN0ZGCJFnd+gD9RcV3EC8/3L79L
	 w3k3cqyO18K1yAmDdjQDK7xw2ypf1ME//zz9WfI1YSBigP4Qf8NrHn8mb/wIJb7nZs
	 S1jRuKlJta/6KKnF1RUZNIWVc02055I9lvTwY7E15kCsLqJBEwjn0TNbRAYc9PSTtd
	 i1v4ixBKxT+eGpS2V6iMzmYqNh3jfMbvmgut7lUp7jWyxjJap2E4so612Tfh4Pu/Z5
	 D51AITCdnfBSQ==
From: Sasha Levin <sashal@kernel.org>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	linux-gpio@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] gpio: imx-scu: mark the chip as sleeping
Date: Thu, 17 Dec 2026 20:10:13 -0500
Message-ID: <20261218011013.1668682-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The get and set callbacks of gpio-imx-scu take a mutex and access the
line through imx_sc_misc_get_control() and imx_sc_misc_set_control().
Those call imx_scu_call_rpc(), which takes the SCU IPC mutex and waits
for the firmware's reply. The chip does not set can_sleep, so
gpiod_cansleep() is false for its lines and consumers may use them in
atomic context.

leds-gpio is one such consumer: for a line that cannot sleep it installs
a non-blocking brightness_set callback, and the LED core calls it from a
timer callback for the timer and heartbeat triggers. An LED on one of
these lines with such a trigger then sleeps in atomic context each time
it toggles. The GPIO aggregator likewise calls the line accessors under
a spinlock with interrupts disabled when none of its lines can sleep,
and the *_atomic attributes of gpio-virtuser call them from hard
interrupt context.

Set can_sleep. leds-gpio then uses a blocking callback run from a work
item, the aggregator uses its mutex and gpio-virtuser refuses the atomic
attributes. The only in-tree user of these lines, the fixed regulator on
the imx8dxl EVK, switches its line through the regulator core with
gpiod_set_value_cansleep() and is not affected.

Found while looking for other instances of a report from slockdep.

Fixes: 0bd459ddf9e4 ("gpio: imx-scu: add imx-scu GPIO driver")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-imx-scu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpio-imx-scu.c b/drivers/gpio/gpio-imx-scu.c
index fee133c6812bf..ec65a21909259 100644
--- a/drivers/gpio/gpio-imx-scu.c
+++ b/drivers/gpio/gpio-imx-scu.c
@@ -101,6 +101,7 @@ static int imx_scu_gpio_probe(struct platform_device *pdev)
 	gc->parent = dev;
 	gc->ngpio = ARRAY_SIZE(scu_rsrc_arr);
 	gc->label = dev_name(dev);
+	gc->can_sleep = true;
 	gc->get = imx_scu_gpio_get;
 	gc->set = imx_scu_gpio_set;
 	gc->get_direction = imx_scu_gpio_get_direction;
-- 
2.53.0


