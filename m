Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE099606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=acLLqPzD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ARgmXYmN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VGGQLbqPD0LGCLgIM45Iy864FOvQJoPpfIskUDJq/IQ=; b=acLLqPzDWu7zvY5wYfG+RslMe/
	xprT3TZteNl2vmCNRXwXKxn71JAkNBRFp5GlehwXXNOLGVPdA3PlwEIRkDyUy5OEpy+snJtdohk1r
	GooOPAvoH68jAoVUZh/n3vgOvaB5A22e56PAHfxMpe+gONfo5z/mYLPSiV6UaqwxklEfaloNsENVZ
	JUX95MWdgBOf45X3Pnfql9wQuVYT/t0oLos0Jn97CGtVOX8Ngo/d4fNgeXq9pxkCbwuMHZHgOgZzx
	s/ker+dHpNO2Zk8io9CpHhAdBcDLoDd7do56JUhuPFgopZM3IYLiAhirNYY8f+lID5ph66e1p0b+A
	d70bEXHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdld7-0000000DC5l-3STr;
	Wed, 16 Dec 2026 09:49:01 +0000
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdld4-0000000DC4K-1NU8
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:49:00 +0000
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso947081a91.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414537; x=1798019337; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGGQLbqPD0LGCLgIM45Iy864FOvQJoPpfIskUDJq/IQ=;
        b=ARgmXYmN7gqRuCvwBGfBwoC/a18LH2wWna7n8+rmF1umgFfnHmWzuVUAhUO2+gpUZE
         1YtHn4PZnETImf1CkaNj4X8dpqw43E3L4c9/6o8IdAgmKwlnIZum7WPdOv6MiivaRSnR
         loCEPEs1+1JJO4ODJ8SRxGHAWIThqWg+BPnGhV4M7hhHIVq/ip511EYvnamRacstjELg
         LG2SFgVbE6NixLJY/lcFwv9QiPxrQjca3bqiO9TdN1EaRPZErPg7PSim3GvIV5ZDOnOK
         s3AQWgq74t6nhIUt3VHbkCExQuITCNNIXq0xsHcFbQNpVuXbR3SVHyUYfiT4gG0msr/9
         DDZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414537; x=1798019337;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGGQLbqPD0LGCLgIM45Iy864FOvQJoPpfIskUDJq/IQ=;
        b=QgEohVfoUU2fTZdoNO+ju1nS0UbZ9HbfMS6H2LdYbvYZVwdQ+K1hs0vXsxpez7qUpp
         bM9zYoD0dTmj9Zj1tavu2bslglk7xE5T04SC7cDA6cZ/ZGHJkvQMdQyHXUXwRELMqH8N
         l++7RuxXLS4nLk4WEd7oyX3atB7aR9ogGOPn9LuZXsZFUsD6UULZ8qxMNYkZf8Rq1I5c
         oQnets2wjsARjFh/v+gOBF6WaOHi5/VU9Tk23N2t/Pli/ZSi0bS2mU80wb+tlPC6zrkA
         gLK6y4zOQKcOrMDoDQBVBDhp7+W3J0G1Inue4rlTpKssQf334w602NYZ8FdLH63AWrLl
         zqiA==
X-Forwarded-Encrypted: i=1; AL+hErFY5UU5cOg5qJFYXg0lYA1hGm/LU9WQmegOq9bxr5GnA6ILflzxgFtg5AHKRg7g6jvMlmfiWWPfK1ScJLLaGnJ4@lists.infradead.org
X-Gm-Message-State: AB4q+uGs2ypymgk8moAeIk9ssHa2NsuMIHw0kgNFWkHHdyi6tzawn10e
	z/wVLbyHEwgqhWIFbj2mHkTVCVANdu8Zu/UZQMhDsIlWe/M/DTv6a9F6
X-Gm-Gg: AZFdTZdFRm5FfU1QPxICKR76pdFwrl58dGZsEy7iAUOG6ORRsp3PQA+323HoqoqXJB1
	wBZfomq6I1+uKAog1eM1saowye18LtgwIunwKno2EbG9z4MWWuYKRCOXu27COgL5hr9FVhVHDCV
	XG4D8LHitXfmKba8qH1qv3DvLaO5ZYGN3DzWAISkJ7QRoXmhIw/I+Y7d4qerbyk9j4HbzLlucTK
	Z3u53/OWEqVNyNLJXlFwmqNLw+/jCoPVEiaGKf/CjwRmq8CTJeXE0ALeyR3uUw3oQvhVNmtaex6
	rTvTXvt8Cu52xQYIzn3TB2CLmEGt9vPSJRd0wxBq89XqTZCJLepK18082YdIJcickJGWrYOGjNH
	qKSwGt+ZcJJOpaqa/Z78iHOq9X9ic2zwSVc7ErA3AvB88BXAoF5m0N06DyWx1kFuQm4fYXHE6rq
	5+dtJPomdeyzBNQ4ojQjvMUtMaerASoa3K+c75T6+XkjdnEB2nf7uucu1QAgdvWKFRDn9MuIVf5
	ciiRwkY0ZA5/2vLeEccM+wGXb/3WcK+YFjMyUKo5tZ4hdvofcsLykVenMse+2/hYTkBBmeRTNkP
	i3YbX3rdqGw1NF8Y+43tdgT64w8TOwvHivdum6fgspaSJz9TnusXAexCG9BUitU=
X-Received: by 2002:a17:90b:580b:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b94ca43d6bmr1359909a91.58.1797414537379;
        Wed, 16 Dec 2026 01:48:57 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38b2sm43059105ad.10.2026.12.16.01.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:48:56 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Xin Yin <yinxin_1989@aliyun.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v3] mmc: meson-mx-sdhc: Move IRQ handling to threaded handler
Date: Wed, 16 Dec 2026 17:48:40 +0800
Message-ID: <20261216094840.149097-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_014858_373533_FDA4762E 
X-CRM114-Status: GOOD (  16.82  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

meson_mx_sdhc_irq() is registered as the primary IRQ handler and reads
ICTL and ISTA through the regmap before waking the threaded handler.
On PREEMPT_RT a threaded IRQ handler runs in a kworker with sleeping
allowed, but the primary handler runs in hardirq context, where the
regmap access takes the regmap spinlock_t, which is a sleeping lock on
PREEMPT_RT and causes an invalid wait context.

The handler only checks status bits and wakes the IRQ thread, so it can
run entirely in the threaded handler.  Register the IRQ with a NULL
primary handler so all IRQ handling, including the regmap accesses,
runs in the threaded handler where sleeping is allowed.

Drop the raw-spinlock regmap configuration introduced earlier: with all
regmap accesses in the threaded handler the generic sleeping regmap
lock is safe, as requested by Martin Blumenstingl.

This was found by static analysis; no runtime trace is available and no
Meson SDHC hardware was available for runtime testing.  The
meson-mx-sdhc-mmc object was built with COMPILE_TEST=y and
CONFIG_PREEMPT_RT=y under W=1 without warnings, and checkpatch.pl
--strict is clean.

Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Merge the primary IRQ handler into the threaded handler and request
  the IRQ with a NULL primary handler (Sebastian Andrzej Siewior).

Changes in v3:
- Drop .use_raw_spinlock from the regmap config: with a NULL primary
  handler all regmap accesses run in the threaded handler, so the
  generic sleeping regmap lock is safe (Martin Blumenstingl).

Link: https://lore.kernel.org/all/20261210070207.367475-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com/

 drivers/mmc/host/meson-mx-sdhc-mmc.c | 31 ++++++++++------------------
 1 file changed, 11 insertions(+), 20 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index fb49ea71289e..aef00aec1d16 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -534,11 +534,11 @@ static u32 meson_mx_sdhc_read_response(struct meson_mx_sdhc_host *host, u8 idx)
 	return val;
 }
 
-static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
+static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
 {
-	struct meson_mx_sdhc_host *host = data;
-	struct mmc_command *cmd = host->cmd;
-	u32 ictl, ista;
+	struct meson_mx_sdhc_host *host = irq_data;
+	struct mmc_command *cmd;
+	u32 ictl, ista, val;
 
 	regmap_read(host->regmap, MESON_SDHC_ICTL, &ictl);
 	regmap_read(host->regmap, MESON_SDHC_ISTA, &ista);
@@ -546,6 +546,10 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 	if (!(ictl & ista))
 		return IRQ_NONE;
 
+	cmd = host->cmd;
+	if (WARN_ON(!cmd))
+		return IRQ_HANDLED;
+
 	if (ista & MESON_SDHC_ISTA_RXFIFO_FULL ||
 	    ista & MESON_SDHC_ISTA_TXFIFO_EMPTY)
 		cmd->error = -EIO;
@@ -565,19 +569,6 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 		dev_dbg(mmc_dev(host->mmc), "CMD%d error, ISTA: 0x%08x\n",
 			cmd->opcode, ista);
 
-	return IRQ_WAKE_THREAD;
-}
-
-static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
-{
-	struct meson_mx_sdhc_host *host = irq_data;
-	struct mmc_command *cmd;
-	u32 val;
-
-	cmd = host->cmd;
-	if (WARN_ON(!cmd))
-		return IRQ_HANDLED;
-
 	if (cmd->data && !cmd->data->error) {
 		if (!host->platform->hardware_flush_all_cmds &&
 		    cmd->data->flags & MMC_DATA_READ) {
@@ -833,9 +824,9 @@ static int meson_mx_sdhc_probe(struct platform_device *pdev)
 		goto err_disable_pclk;
 	}
 
-	ret = devm_request_threaded_irq(dev, irq, meson_mx_sdhc_irq,
-					meson_mx_sdhc_irq_thread, IRQF_ONESHOT,
-					NULL, host);
+	ret = devm_request_threaded_irq(dev, irq, NULL,
+					meson_mx_sdhc_irq_thread,
+					IRQF_ONESHOT, NULL, host);
 	if (ret)
 		goto err_disable_pclk;
 
-- 
2.43.0


