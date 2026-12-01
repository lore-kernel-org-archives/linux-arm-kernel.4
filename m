Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17E5606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 12:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1rcqb/9o;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iClKKqe1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IkMq+AFvU0vVAaX09iZ+CvyDtf2nMtSbJcLgqILr3co=; b=1rcqb/9o7u6b3K
	Y8FaC/RV32ZqU8Kf9NYd+V4UHwBmPQ/1QqcA56RUoFW30KKxP37HLx4/YHuUu6bBVAL8AGDWLxXeg
	ZIk+dNkRwjEbZigD0ds0X/Cpd+VDSYX05JKGtcvMmvJEkSLFkIFPA3/N4wZAcdUKdShjY+t2iOsa/
	7nFMzV7LksLVtZW3WAVFf/ocyCYtqhoSeuDvdz5GjNwXWPLftvM3MZXs9NffBjpfmJSKdB97uc2mW
	GM5lokYVB1lk46L2ngGMxH5mm4/qBsO9gkp36OpgVgifoP/fSOPJi8+f6P6PanV6ixeOj0ZlDztcf
	KXqWYNVzVT2dA495pbNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYN1O-00000007mMp-2XQR;
	Tue, 01 Dec 2026 12:31:46 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYN1L-00000007mKP-0xIS
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 12:31:46 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f046b0adc0so67759385ad.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 04:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128302; x=1796733102; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IkMq+AFvU0vVAaX09iZ+CvyDtf2nMtSbJcLgqILr3co=;
        b=iClKKqe1aRjUiQ8Hktdm5705RnHYxk0dc/BAq4gcD0hTGb1hG3GC7xYD9YjjvV3vcg
         wZ9rUu7MhSpec47q7SdHtLk6wR7pa3kSpvViW9q7XPYYxcjZcv4f0NSTBVNPx2RXJmVg
         sJpc6jfOMWjJDd/nzm2poYx90Fxo3cMCtvryjnLRPlRM6Bbs+9mTy0YQVh5Dce4ZJbIc
         uQW0OYK5OISvSFQmxyz5aji6Buc8gXpzgcTA5gCPqo4+Qk5U/8nbZ1rGjbBaPGSK5eCK
         rXCZahqAf0mmt7JWw8adGZeG8k7nHOd0SlupnLErCE8FrxhMqjSyypcuYVn2wFmU3Xlx
         JwmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128302; x=1796733102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IkMq+AFvU0vVAaX09iZ+CvyDtf2nMtSbJcLgqILr3co=;
        b=FzGaoq2DSjJF3h96L46s/n7L3d69/SETeG0t8wMJfkEyorUYuOc1wZRoe0QZBPBRzg
         7Ziec5xBo/K7Nay2EWIFfoDDkghPqk9SpFCDsDP9cCg7Gcygj/JQRN2NGo/3xgV6fKws
         CbBr40tzL6JrWWN3DPCRiMZPm4rjQTdoqxykNIo5Qn/FFrDkyNrsOwOPPLI8Tl+Oxpzj
         isIhYafxVnQeeqppcdyvwKqSKbG1Jzxwndf37NauMl81bGvRONnYxTeQaMb/uCgdz4dB
         rAqnymFfhQtnzBLrztDG93p9DBBGWYmPwDdnt56HmrtACjRr1XY6jSt4X1HM8LsLrHov
         bgGg==
X-Forwarded-Encrypted: i=1; AL+hErE7akSxDLT4fP+wdN/v+wO2Z6GidQmEPbsoI3QkQJ21l3rHzCJ7qNua3V79sfG0nIqq3f9sKkJbPoBvsoRRFB9D@lists.infradead.org
X-Gm-Message-State: APuU4Z//z1zJeX2Prf0eeWkXVH0Pc1lmHr0VXUimc+IJI3fGsVFWLS/Z
	bpnonYMor8p65OCggh3dRyLlBmtjzQvYdlv0aBWJ3LQM17yo0+PUi3TP
X-Gm-Gg: AZFdTZc9KSp6ByCPb4dNKtMoWfZZofKvHkF5D838Iurh1a7RX8izCUMJXeiFBnZgD1Q
	lNcQAFyOQXLfRkkutAc13YxVF8zMMg8rKK9FSNcTBk03QtdGdshiO+JNdqeIvwmb78glZdjKi0E
	PN6R0edf+OkIDvhX2gMsDSrHSDMeBfVUst0J2AMYNLXvvc93fkYHVgkXL5i4XFeOhW4xYLi6BP8
	ZYTK8a/Qixz2yP7q9QGVLxiHWC8EL7D0rqdj0tP1awjetbm1ba/JloRwxLCnMRdpGty23zXHosM
	GpmyjS3oTYpGYRjMeqh33TYt2EumxoRB2xncuhcPZ2vr4SO3vm3zjWaPxyRgopDBp8jmtvigJ9E
	U4GUy1LrzvymDpI3JN/8s/ry35EluKDD4C+W721o7SMz0A/oYfJgtGMAWxPWwybjNUEk/DspQEL
	qkLlsP9uPaZBUDHsuy8w9D8soVKlDTZtEb8koWGc0lUxbKCyESG04mAc4ov+sNGDqyr+61pl7YB
	GM/WmRjNnHUavNqbRGAsLJhnzduByrvqyAQfdtvUfuEs09qZsEXv1GXKzXUGhE5x2GSPUp+0N5Z
	lFkZNjVeqc1yBlGkFjAAon70r6VPRXZ0t44gSm3FeF2zS0v2weo=
X-Received: by 2002:a17:903:1a68:b0:2ed:205e:eac6 with SMTP id d9443c01a7336-2f03f16993emr357038065ad.39.1796128302187;
        Tue, 01 Dec 2026 04:31:42 -0800 (PST)
Received: from WIN-EMAETCAKUL0 ([101.94.236.74])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f099a4d875sm141489255ad.37.2026.12.01.04.31.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:31:41 -0800 (PST)
From: ZHENPENG YUAN <yuanzhenpeng210@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] mmc: meson-mx-sdhc: complete failed DMA requests with zero bytes
Date: Tue,  1 Dec 2026 20:31:29 +0800
Message-ID: <20261201123130.814-2-yuanzhenpeng210@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261201123130.814-1-yuanzhenpeng210@gmail.com>
References: <20261201123130.814-1-yuanzhenpeng210@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_043144_411747_218529AF 
X-CRM114-Status: GOOD (  23.12  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The interrupt handler records FIFO and response errors in cmd->error,
while it records data CRC errors and timeouts in data->error. The
threaded handler checks only the latter before it unmaps the request
and accounts the full transfer. A command error can therefore report a
successful transfer length, and a data error can leak the DMA mapping.

Clear bytes_xfered at the start of each attempt. Wait for the controller
to finish or reset it before unmapping every data request. Account the
transfer only if the command and data both succeeded. Propagate a failed
ready poll as well, since the recovery reset aborts the transfer.

Check for an idle controller before programming the next command. Keep a
DMA mapping error local to its request so subsequent attempts can retry.

Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
Link: https://lore.kernel.org/r/sashiko-outbox-192112@kernel.org
Signed-off-by: ZHENPENG YUAN <yuanzhenpeng210@gmail.com>
---

Notes (meson-v2):
    Changes since the RFC:
    - Separate the DMA completion fix so it can be applied independently.
    - Check command errors and idle-poll failures before reporting progress.
    
    Sashiko flagged the command-error case in the RFC. Codex assisted with
    the implementation and changelog for this revision.

 drivers/mmc/host/meson-mx-sdhc-mmc.c | 85 ++++++++++++++++------------
 1 file changed, 50 insertions(+), 35 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index fb49ea71289e..1f8f8f0fbdb6 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -100,9 +100,9 @@ static void meson_mx_sdhc_clear_fifo(struct mmc_host *mmc)
 			 FIELD_GET(MESON_SDHC_STAT_TXFIFO_CNT, stat));
 }
 
-static void meson_mx_sdhc_wait_cmd_ready(struct mmc_host *mmc)
+static int meson_mx_sdhc_wait_cmd_ready(struct meson_mx_sdhc_host *host,
+					struct mmc_command *cmd)
 {
-	struct meson_mx_sdhc_host *host = mmc_priv(mmc);
 	u32 stat, esta;
 	int ret;
 
@@ -111,10 +111,11 @@ static void meson_mx_sdhc_wait_cmd_ready(struct mmc_host *mmc)
 				       MESON_SDHC_WAIT_CMD_READY_SLEEP_US,
 				       MESON_SDHC_WAIT_CMD_READY_TIMEOUT_US);
 	if (ret) {
-		dev_warn(mmc_dev(mmc),
+		dev_warn(mmc_dev(host->mmc),
 			 "Failed to poll for CMD_BUSY while processing CMD%d\n",
-			 host->cmd->opcode);
+			 cmd->opcode);
 		meson_mx_sdhc_reset(host);
+		return ret;
 	}
 
 	ret = regmap_read_poll_timeout(host->regmap, MESON_SDHC_ESTA, esta,
@@ -122,11 +123,13 @@ static void meson_mx_sdhc_wait_cmd_ready(struct mmc_host *mmc)
 				       MESON_SDHC_WAIT_CMD_READY_SLEEP_US,
 				       MESON_SDHC_WAIT_CMD_READY_TIMEOUT_US);
 	if (ret) {
-		dev_warn(mmc_dev(mmc),
+		dev_warn(mmc_dev(host->mmc),
 			 "Failed to poll for ESTA[13:11] while processing CMD%d\n",
-			 host->cmd->opcode);
+			 cmd->opcode);
 		meson_mx_sdhc_reset(host);
 	}
+
+	return ret;
 }
 
 static void meson_mx_sdhc_start_cmd(struct mmc_host *mmc,
@@ -223,8 +226,6 @@ static void meson_mx_sdhc_start_cmd(struct mmc_host *mmc,
 		regmap_write(host->regmap, MESON_SDHC_ADDR,
 			     sg_dma_address(cmd->data->sg));
 
-	meson_mx_sdhc_wait_cmd_ready(mmc);
-
 	if (cmd->data)
 		host->platform->set_pdma(mmc);
 
@@ -382,12 +383,19 @@ static void meson_mx_sdhc_request(struct mmc_host *mmc, struct mmc_request *mrq)
 {
 	struct meson_mx_sdhc_host *host = mmc_priv(mmc);
 	struct mmc_command *cmd = mrq->cmd;
+	int ret = host->error;
 
-	if (!host->error)
-		host->error = meson_mx_sdhc_map_dma(mmc, mrq);
+	if (mrq->data) {
+		mrq->data->error = 0;
+		mrq->data->bytes_xfered = 0;
+	}
 
-	if (host->error) {
-		cmd->error = host->error;
+	if (!ret)
+		ret = meson_mx_sdhc_wait_cmd_ready(host, cmd);
+	if (!ret)
+		ret = meson_mx_sdhc_map_dma(mmc, mrq);
+	if (ret) {
+		cmd->error = ret;
 		mmc_request_done(mmc, mrq);
 		return;
 	}
@@ -572,38 +580,35 @@ static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
 {
 	struct meson_mx_sdhc_host *host = irq_data;
 	struct mmc_command *cmd;
+	struct mmc_data *data;
 	u32 val;
+	int ret;
 
 	cmd = host->cmd;
 	if (WARN_ON(!cmd))
 		return IRQ_HANDLED;
 
-	if (cmd->data && !cmd->data->error) {
-		if (!host->platform->hardware_flush_all_cmds &&
-		    cmd->data->flags & MMC_DATA_READ) {
-			meson_mx_sdhc_wait_cmd_ready(host->mmc);
-
-			/*
-			 * If MESON_SDHC_PDMA_RXFIFO_MANUAL_FLUSH was
-			 * previously 0x1 then it has to be set to 0x3. If it
-			 * was 0x0 before then it has to be set to 0x2. Without
-			 * this reading SD cards sometimes transfers garbage,
-			 * which results in cards not being detected due to:
-			 *   unrecognised SCR structure version <random number>
-			 */
-			val = FIELD_PREP(MESON_SDHC_PDMA_RXFIFO_MANUAL_FLUSH,
-					 2);
-			regmap_update_bits(host->regmap, MESON_SDHC_PDMA, val,
-					   val);
-		}
-
-		dma_unmap_sg(mmc_dev(host->mmc), cmd->data->sg,
-			     cmd->data->sg_len, mmc_get_dma_dir(cmd->data));
+	data = cmd->data;
+	if (data && !cmd->error && !data->error &&
+	    !host->platform->hardware_flush_all_cmds &&
+	    data->flags & MMC_DATA_READ) {
+		ret = meson_mx_sdhc_wait_cmd_ready(host, cmd);
+		if (ret)
+			goto done;
 
-		cmd->data->bytes_xfered = cmd->data->blksz * cmd->data->blocks;
+		/*
+		 * If MESON_SDHC_PDMA_RXFIFO_MANUAL_FLUSH was previously 0x1
+		 * then it has to be set to 0x3. If it was 0x0 before then it
+		 * has to be set to 0x2. Without this reading SD cards sometimes
+		 * transfers garbage, which results in cards not being detected.
+		 */
+		val = FIELD_PREP(MESON_SDHC_PDMA_RXFIFO_MANUAL_FLUSH, 2);
+		regmap_update_bits(host->regmap, MESON_SDHC_PDMA, val, val);
 	}
 
-	meson_mx_sdhc_wait_cmd_ready(host->mmc);
+	ret = meson_mx_sdhc_wait_cmd_ready(host, cmd);
+	if (ret)
+		goto done;
 
 	if (cmd->flags & MMC_RSP_136) {
 		cmd->resp[0] = meson_mx_sdhc_read_response(host, 4);
@@ -625,6 +630,16 @@ static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
 		 */
 		meson_mx_sdhc_clear_fifo(host->mmc);
 
+done:
+	if (ret && !cmd->error)
+		cmd->error = ret;
+	if (data) {
+		dma_unmap_sg(mmc_dev(host->mmc), data->sg, data->sg_len,
+			     mmc_get_dma_dir(data));
+		if (!cmd->error && !data->error)
+			data->bytes_xfered = data->blksz * data->blocks;
+	}
+
 	meson_mx_sdhc_request_done(host);
 
 	return IRQ_HANDLED;
-- 
2.54.0.windows.1


