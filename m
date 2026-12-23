Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC5F9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pW8IWR2r;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JC2na5WU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NejvJ69xHO8njqPW5BWGLSLmB4KK2KPRItTmuGFn/R8=; b=pW8IWR2rV2f4w6
	89/MfMpOHNLAM9TNuY8m+TtUMQWp16MqaioMCVRFtjkFcRKgezowVlsREdpNnEcwZEi6aiSUep2Y8
	pPpcLUgih4W1pK92a0S7yyz7Uj4RMIENYypGpF4jni/4SZiKzYSuZtHVoaGctl5LJBKcUN6P33dYU
	vJp6M4TZnquUeVvuqkS/ZKcwyFDPuV3ni2rygy9w25c+2Oq+KtlCUl+m5zyKzNqxPte/q5qNocCbC
	Fc/GvCvQXUUa7CUXi5hjvL237N+yodlvo0Hp2R1VhsvxXqHY5ArTbufaPV0cGD6wuihlkgGz0XbFx
	gstl/HzdY/q2Vq6aaOSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCx5-0000000C3qp-1Zbw;
	Wed, 23 Dec 2026 03:23:43 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCwx-0000000C3nK-3Sei
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:23:37 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso841548f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996214; x=1798601014; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NejvJ69xHO8njqPW5BWGLSLmB4KK2KPRItTmuGFn/R8=;
        b=JC2na5WUxX6v1z9URm7Cc2GGKvVZhcd4epfWQNdwYUw2cy9oC0Q0TtkSuWeWuBqqyF
         uOVTGIBy4qyGc93lgZqI/87AB40CRmh8ZhK/sQ5YV4bAwgMR9ES3LDJ7rkaHqyPqE3dQ
         CZUEDpJ8ipl2yu+WyxC8uxcwU8cm0edqJAVm2yWXoaSRKFeHhxVPSUybPzHkgsIRRDAY
         YzOviQd2tp59FXsgHXTmWQKHEucXrv06p/RiJWNQ9AN/pskbShetfZaVDyQjHmkPWoQo
         2m51obvprSatUbxoXsnjnJytngI/rqmU6A36zghu/eiIm1xdYU0QOjcmHpz/PPWyaf+L
         9A2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996214; x=1798601014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NejvJ69xHO8njqPW5BWGLSLmB4KK2KPRItTmuGFn/R8=;
        b=WMIrTvXrhy8yXCDscM6vVKlYEdajt/F9a+QjfmN9Gn3CcBRufnuDLytUKxNBhBJxzj
         VQhhow02nCLiNaedrJdkrCOUXJ9ryDf7O0AIUa+tgWPf/r64gJmT7QrkQJ/dB+/hb+Pg
         mJf6pmMufqaOPKD2rtmxP3DLHqG9zZ4XI0b4nXoZu5f/jpIUPVSlFCjG0K54Za1eeWKk
         J8GqYN3xssw2G8jaf5hlQHBmwOaa9T16Bw7G7DPUiRmXCRHmALsvDPECZsFq72Mw+XYE
         sFE4pQIQsuUBucnswDzT0BmPM9sYVO3GiA3A3bIeb1H65IvXW8EsARO97DogBUMls85B
         LzCQ==
X-Forwarded-Encrypted: i=1; AL+hErFgLw8K1ReqREF1mrYIuLoQWjIuDBMjpSg7wY9rfg3/nb4Pw8vBeAJ1XIdbeFdU1ohCvMjiTDUOZK2ZP0ZHcrZf@lists.infradead.org
X-Gm-Message-State: AB4q+uHYlQ7FGEljd7qrmc2jMS1xVVazZyuZPZQX38YQbHV7KT0lyuEs
	ycTDObYapm9MVBybf+rs0PrwLiNHiLd579isdRSHXDd7lDi5L/sVg0qc
X-Gm-Gg: AZFdTZfVsuYXjlECDMg6hUSHXuFmGFWngxBeyeBZbf17lz5HAl9j87VP1Syqn/V5ZTg
	u4qgt+KXkNoS9cGE08DyYT8ghnAtAFCIHuFA9Ew1y1M348jQuPoq7tSfESAciSo09W4G4PQmJnZ
	++QLQVPuppuTxBCHi85Y7ZIbcPDcQnnY+whMA1a4JEN5p3bJCoQr/hFSfPweahxyYBzKM6t0pqi
	ThDV/glVCjdD6dqowXFDEHSaMMn8PD3h0wdpuehDYwaThRMC/rtbp87mbsK4kUY04RLo3lNUUau
	5wsI/Fzx2xVH/41ODD8ney1s28ksKt7kVjTV98yP9HJLMWG9cXZtGgFB2x+RmYSN+UF+5jaE68P
	nqgzolNtk5ADRK0yyDx/hohHyTvKwoufQpuEwD6ypw5o6IIdQjeAH9AcLdP0TiCyMIrAguu03IN
	Uc6BA/uG4EHLhAC6Rc0fmiHNJcfblCtNWw0JFqsnyTiKtqfkPoomF6HyCnkx7+aUEnSqtHtC00m
	lPooEdN/JKES49pj/4+YzEyPcCJrHXdixJ18SC09S33WsqHKKG1Ca/LVpSi8s8mq6n3bEau/rwR
	MsupxWe8KOREWiHGCxnFsleu+ThGxMchkzIk2/v9MyPbhAnARER1fAEN7LBP
X-Received: by 2002:a05:6000:2903:b0:4ef:f233:bfaf with SMTP id ffacd0b85a97d-4effe7bda26mr6954622f8f.30.1797996213825;
        Tue, 22 Dec 2026 19:23:33 -0800 (PST)
Received: from shan-YTG-XXX.. ([191.40.27.22])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm1330037f8f.11.2026.12.22.19.23.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:23:33 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: ulfh@kernel.org
Cc: neil.armstrong@linaro.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	carlo@endlessm.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com,
	ShanShanZhang <shanshanzhang711@gmail.com>
Subject: [PATCH v3 1/2] mmc: meson-mx-sdio: Serialize IRQ and timeout completion
Date: Wed, 23 Dec 2026 11:23:06 +0800
Message-ID: <c108230bb8cab6b57146a66059f93e3d60230f3f.1797996154.git.shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797996154.git.shanshanzhang711@gmail.com>
References: <cover.1797996154.git.shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_192335_903462_225DA883 
X-CRM114-Status: GOOD (  22.31  )
X-Spam-Score: 1.5 (+)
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

The IRQ thread reads host->cmd before calling timer_delete_sync().
If the timeout callback is already running, it can complete the
request and clear host->cmd while the thread waits. The thread
then continues processing a command whose request has completed.

The driver also arms the timer after dropping irq_lock. A fast
IRQ can complete the command before its timer has been armed,
leaving the timer armed after completion.

Have the primary IRQ handler and the timeout callback take and
clear host->cmd under irq_lock, so only one can process the
command. The primary handler passes the command it takes to the
IRQ thread. If the IRQ took the command, the timeout callback
returns without disabling the command interrupt.

Arm the timer after writing SEND and before releasing irq_lock.
In the IRQ thread, call timer_delete_sync() after releasing
irq_lock so a running timeout callback can finish.

Fixes: ed80a13bb4c4 ("mmc: meson-mx-sdio: Add a driver for the Amlogic Meson8 and Meson8b SoCs")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mmc/host/meson-mx-sdio.c | 94 ++++++++++++++++----------------
 1 file changed, 48 insertions(+), 46 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdio.c b/drivers/mmc/host/meson-mx-sdio.c
index bef5e843f449..1ee0d28db100 100644
--- a/drivers/mmc/host/meson-mx-sdio.c
+++ b/drivers/mmc/host/meson-mx-sdio.c
@@ -119,6 +119,7 @@ struct meson_mx_mmc_host {
 
 	struct mmc_request		*mrq;
 	struct mmc_command		*cmd;
+	struct mmc_command		*irq_cmd;
 	int				error;
 };
 
@@ -148,8 +149,6 @@ static void meson_mx_mmc_start_cmd(struct mmc_host *mmc,
 	unsigned long irqflags, timeout;
 	u32 send = 0, ext = 0;
 
-	host->cmd = cmd;
-
 	if (cmd->busy_timeout)
 		timeout = msecs_to_jiffies(cmd->busy_timeout);
 	else
@@ -202,6 +201,7 @@ static void meson_mx_mmc_start_cmd(struct mmc_host *mmc,
 			   (0x40 | cmd->opcode));
 
 	spin_lock_irqsave(&host->irq_lock, irqflags);
+	host->cmd = cmd;
 
 	regmap_update_bits(host->regmap, MESON_MX_SDIO_MULT,
 			   MESON_MX_SDIO_MULT_PORT_SEL_MASK | BIT(31),
@@ -219,23 +219,22 @@ static void meson_mx_mmc_start_cmd(struct mmc_host *mmc,
 	regmap_write(host->regmap, MESON_MX_SDIO_ARGU, cmd->arg);
 	regmap_write(host->regmap, MESON_MX_SDIO_EXT, ext);
 	regmap_write(host->regmap, MESON_MX_SDIO_SEND, send);
+	mod_timer(&host->cmd_timeout, jiffies + timeout);
 
 	spin_unlock_irqrestore(&host->irq_lock, irqflags);
-
-	mod_timer(&host->cmd_timeout, jiffies + timeout);
 }
 
-static void meson_mx_mmc_request_done(struct meson_mx_mmc_host *host)
+static void meson_mx_mmc_request_done(struct meson_mx_mmc_host *host,
+				      struct mmc_command *cmd)
 {
 	struct mmc_request *mrq;
 
 	mrq = host->mrq;
 
-	if (host->cmd->error)
+	if (cmd->error)
 		meson_mx_mmc_soft_reset(host);
 
 	host->mrq = NULL;
-	host->cmd = NULL;
 
 	mmc_request_done(host->mmc, mrq);
 }
@@ -371,19 +370,20 @@ static void meson_mx_mmc_read_response(struct mmc_host *mmc,
 	}
 }
 
-static irqreturn_t meson_mx_mmc_process_cmd_irq(struct meson_mx_mmc_host *host,
-						u32 irqs, u32 send)
+/* Claim the command for either IRQ processing or timeout handling. */
+static struct mmc_command *meson_mx_mmc_take_cmd(struct meson_mx_mmc_host *host)
 {
 	struct mmc_command *cmd = host->cmd;
 
-	/*
-	 * NOTE: even though it shouldn't happen we sometimes get command
-	 * interrupts twice (at least this is what it looks like). Ideally
-	 * we find out why this happens and warn here as soon as it occurs.
-	 */
-	if (!cmd)
-		return IRQ_HANDLED;
+	lockdep_assert_held(&host->irq_lock);
+	host->cmd = NULL;
+
+	return cmd;
+}
 
+static void meson_mx_mmc_process_cmd_irq(struct meson_mx_mmc_host *host,
+					 struct mmc_command *cmd, u32 irqs, u32 send)
+{
 	cmd->error = 0;
 	meson_mx_mmc_read_response(host->mmc, cmd);
 
@@ -396,40 +396,46 @@ static irqreturn_t meson_mx_mmc_process_cmd_irq(struct meson_mx_mmc_host *host,
 		      (send & MESON_MX_SDIO_SEND_RESP_WITHOUT_CRC7)))
 			cmd->error = -EILSEQ;
 	}
-
-	return IRQ_WAKE_THREAD;
 }
 
 static irqreturn_t meson_mx_mmc_irq(int irq, void *data)
 {
-	struct meson_mx_mmc_host *host = (void *) data;
+	struct meson_mx_mmc_host *host = data;
+	struct mmc_command *cmd = NULL;
 	u32 irqs, send;
-	irqreturn_t ret;
 
 	spin_lock(&host->irq_lock);
 
 	regmap_read(host->regmap, MESON_MX_SDIO_IRQS, &irqs);
 	regmap_read(host->regmap, MESON_MX_SDIO_SEND, &send);
 
-	if (irqs & MESON_MX_SDIO_IRQS_CMD_INT)
-		ret = meson_mx_mmc_process_cmd_irq(host, irqs, send);
-	else
-		ret = IRQ_HANDLED;
+	if (irqs & MESON_MX_SDIO_IRQS_CMD_INT) {
+		cmd = meson_mx_mmc_take_cmd(host);
+		if (cmd) {
+			meson_mx_mmc_process_cmd_irq(host, cmd, irqs, send);
+			host->irq_cmd = cmd;
+		}
+	}
 
-	/* finally ACK all pending interrupts */
+	/* ACK pending interrupts even for a duplicate command interrupt. */
 	regmap_write(host->regmap, MESON_MX_SDIO_IRQS, irqs);
-
 	spin_unlock(&host->irq_lock);
 
-	return ret;
+	return cmd ? IRQ_WAKE_THREAD : IRQ_HANDLED;
 }
 
-static irqreturn_t meson_mx_mmc_irq_thread(int irq, void *irq_data)
+static irqreturn_t meson_mx_mmc_irq_thread(int irq, void *data)
 {
-	struct meson_mx_mmc_host *host = (void *) irq_data;
-	struct mmc_command *cmd = host->cmd, *next_cmd;
+	struct meson_mx_mmc_host *host = data;
+	struct mmc_command *cmd, *next_cmd;
+	unsigned long flags;
 
-	if (WARN_ON(!cmd))
+	spin_lock_irqsave(&host->irq_lock, flags);
+	cmd = host->irq_cmd;
+	host->irq_cmd = NULL;
+	spin_unlock_irqrestore(&host->irq_lock, flags);
+
+	if (!cmd)
 		return IRQ_HANDLED;
 
 	timer_delete_sync(&host->cmd_timeout);
@@ -445,7 +451,7 @@ static irqreturn_t meson_mx_mmc_irq_thread(int irq, void *irq_data)
 	if (next_cmd)
 		meson_mx_mmc_start_cmd(host->mmc, next_cmd);
 	else
-		meson_mx_mmc_request_done(host);
+		meson_mx_mmc_request_done(host, cmd);
 
 	return IRQ_HANDLED;
 }
@@ -454,34 +460,30 @@ static void meson_mx_mmc_timeout(struct timer_list *t)
 {
 	struct meson_mx_mmc_host *host = timer_container_of(host, t,
 							    cmd_timeout);
+	struct mmc_command *cmd;
 	unsigned long irqflags;
 	u32 irqs, argu;
 
 	spin_lock_irqsave(&host->irq_lock, irqflags);
+	cmd = meson_mx_mmc_take_cmd(host);
+	if (!cmd) {
+		spin_unlock_irqrestore(&host->irq_lock, irqflags);
+		return;
+	}
 
-	/* disable the CMD interrupt */
 	regmap_clear_bits(host->regmap, MESON_MX_SDIO_IRQC,
 			  MESON_MX_SDIO_IRQC_ARC_CMD_INT_EN);
-
-	spin_unlock_irqrestore(&host->irq_lock, irqflags);
-
-	/*
-	 * skip the timeout handling if the interrupt handler already processed
-	 * the command.
-	 */
-	if (!host->cmd)
-		return;
-
 	regmap_read(host->regmap, MESON_MX_SDIO_IRQS, &irqs);
 	regmap_read(host->regmap, MESON_MX_SDIO_ARGU, &argu);
+	spin_unlock_irqrestore(&host->irq_lock, irqflags);
 
 	dev_dbg(mmc_dev(host->mmc),
 		"Timeout on CMD%u (IRQS = 0x%08x, ARGU = 0x%08x)\n",
-		host->cmd->opcode, irqs, argu);
+		cmd->opcode, irqs, argu);
 
-	host->cmd->error = -ETIMEDOUT;
+	cmd->error = -ETIMEDOUT;
 
-	meson_mx_mmc_request_done(host);
+	meson_mx_mmc_request_done(host, cmd);
 }
 
 static struct mmc_host_ops meson_mx_mmc_ops = {
-- 
2.43.0


