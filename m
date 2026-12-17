Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD233606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 13:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=umeqmBwN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9C8bRE/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TpTITuVuRRUWleDk3aLZKGuxo5LRrReR1dnlM1XJi5k=; b=umeqmBwN6Tpu61bk+8JBqCfVCG
	JX5T4my/ZUGjofe6Ltfx7xtsXEnaXt/uMxBF5OMzVeVaF6tmaf2yDsSnrc7gbg4tTFyprQK/eetZV
	wEZe1nd5CDeL8VqJiztHLMlytEU6DzKp1buQZOFQ3161p6n8st8F5X6XPbtyxLipQh2SK9t/YWZJa
	1a3vBHF5Fxuaeg1OXZkRk/yMvk8K2PCAewfuPebI7C3nWKGJglevyub3IKdD0auIE/4f21C/15e0B
	C/WBzD+6oyfDoAQnjnw7+vZqCJifg2SfLqA/bi8psQPr5ZCHaqzz0TDV8TWtokOiTvQ7G5Eq2eD4E
	2tUI/HFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB9x-0000000GpU5-2QoF;
	Thu, 17 Dec 2026 13:04:37 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB9u-0000000GpRo-2b9z
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 13:04:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 12AF76259A;
	Thu, 17 Dec 2026 13:04:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EFF21F00936;
	Thu, 17 Dec 2026 13:04:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512673;
	bh=TpTITuVuRRUWleDk3aLZKGuxo5LRrReR1dnlM1XJi5k=;
	h=From:To:Cc:Subject:Date;
	b=S9C8bRE/lF9IKMIoVznklvnrA9RmgxJKWA+LF59O87AA6UbBkLfQj6WgYLOS6/DgF
	 YGdxO4nbk9ZXPbsyTUmcjnOQFbpKTHtdD/JpYfLm2irrV9hbmPREUEwuUBDP9BvkyU
	 REIhE3Xs/UZ3M+c42NQu+8TQ95KTn8cDj5DfLQ/0aM6LDNk+7PIlA6spoxKSw2PTM6
	 tjF64HDLhdYU6OdEtZEcff9EdebeF1Jiq7NoRgSVHmEww4owUzjVOrcMcInABO+aEU
	 l3+t6t0AkPXqWvxzclh0OCYdTi4pyTS1jU5+2RVj/NwYa/YeWD1QRqe5dEcTIfJZcE
	 jvfaUd4fdwkow==
From: Sasha Levin <sashal@kernel.org>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	Yauhen Kharuzhy <jekhor@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-rtc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] rtc: mxc: fix recursive locking of irq_lock in the alarm interrupt
Date: Thu, 17 Dec 2026 08:04:31 -0500
Message-ID: <20261217130431.2742015-1-sashal@kernel.org>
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

The interrupt handler takes rtc->irq_lock and, when the alarm has fired,
calls mxc_rtc_irq_enable() to turn the alarm interrupt off.
mxc_rtc_irq_enable() takes rtc->irq_lock again. This happens on every
alarm interrupt, which also covers the update interrupts the RTC core
emulates with the alarm, so setting a wake alarm or running hwclock is
enough to get there.

On PREEMPT_RT the handler runs in a thread and irq_lock is a sleeping
lock, so the irq thread blocks forever on a lock it holds itself. The
RTC interrupt is never handled again and every later user of irq_lock,
such as a read of /dev/rtc0 or arming an alarm, hangs. On other kernels
the SoCs that use this driver (i.MX27, i.MX31) are uniprocessor, so it
does not hang, but lockdep reports recursive locking, or DEBUG_SPINLOCK
reports spinlock recursion when lockdep is off.

Clear the alarm interrupt enable bit directly in the handler, under the
lock it already holds.

Found with slockdep.

Fixes: c92182ee0b5a ("drivers/rtc/rtc-mxc.c: make alarm work")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/rtc/rtc-mxc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/rtc/rtc-mxc.c b/drivers/rtc/rtc-mxc.c
index f91b0994b715f..c4654678774d9 100644
--- a/drivers/rtc/rtc-mxc.c
+++ b/drivers/rtc/rtc-mxc.c
@@ -200,7 +200,8 @@ static irqreturn_t mxc_rtc_interrupt(int irq, void *dev_id)
 	if (status & RTC_ALM_BIT) {
 		events |= (RTC_AF | RTC_IRQF);
 		/* RTC alarm should be one-shot */
-		mxc_rtc_irq_enable(&pdev->dev, RTC_ALM_BIT, 0);
+		writew(readw(ioaddr + RTC_RTCIENR) & ~RTC_ALM_BIT,
+		       ioaddr + RTC_RTCIENR);
 	}
 
 	if (status & PIT_ALL_ON)
-- 
2.53.0


