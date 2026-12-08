Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F34606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MWAfDKU+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fm0xk9EU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9mNeP+crQl+fIQWeoyR7RMh+cuc3lG3ApuvPX8gc8Hk=; b=MWAfDKU+b20Vwn
	LkKkYqJin9HDAjx+OGVUfK5WT9cJIaXED1IPVZsf9sDe8kMdr2WNowhtt3UJMgdrzxXb+y0WuSi/8
	AHLN/tHwpmZYqzgFOtF25P0mJnpbhM6i00jVHq14PuGV5TFmYzeNHTPjD4+S7TUF0lGzpOSndtmjr
	PG6SuSdvNfBtPDYnRsUkbv5UG4u3SKFAr45SJ5CBKxzeZ5zsl3lWMv/FjG8KFIxpZXjYqk8KogI9J
	bKcju+5vmdmStuiBfiJmedeS59JjWowwVIaMcB9dYPwO68fEUCVigMow1WM1JKZZaTE2rTECv2ynJ
	o1GpVLJLaQRAMl09s59A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay8G-00000009dNK-40aC;
	Tue, 08 Dec 2026 16:33:36 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay8B-00000009dIy-3kze
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:33:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 525C9626C5;
	Tue,  8 Dec 2026 16:33:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C70911F00A04;
	Tue,  8 Dec 2026 16:33:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747611;
	bh=9mNeP+crQl+fIQWeoyR7RMh+cuc3lG3ApuvPX8gc8Hk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fm0xk9EUatVwffwXGLijORWaqznfH2g71ODz7Jzeo7EPNfyqk1IzaZMLmRP06BeYb
	 wGXdE2C3l3gE0uz2LlJUqqAXj2T342XZ4djij3dZGDLQj2UG1FuSuqb2ZJ9ynahklV
	 GRxYZJi1/mUZS5CyFUjHBlIO93G5RXzAeal4svftzyPNePzUBgoDiZgbJp/2d0ZLpB
	 lSayLc58Qw70AWec2GjSo4W1dgX1HZ9flaCTkRz8ru8Ngx3QORaG+b4Afy3LCVeFo/
	 4RXRuyE9H46+EfrnknqvwoJCKO46cInrllAlx0AoDjWCN1cJ+XKTTvQCVvDigKhp0N
	 DhxhlGWaPvLqA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Enrico Zanda <e.zanda1@gmail.com>,
	Cedric Madianga <cedric.madianga@gmail.com>,
	=?UTF-8?q?Cl=C3=A9ment=20Le=20Goffic?= <clement.legoffic@foss.st.com>,
	linux-i2c@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 4/9] i2c: stm32f7: Prevent duplicate execution of stm32f7_i2c_dma_callback()
Date: Tue,  8 Dec 2026 16:31:47 +0000
Message-ID: <20261208163248.1658285-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208163248.1658285-1-lee@kernel.org>
References: <20261208163248.1658285-1-lee@kernel.org>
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

stm32f7_i2c_dma_callback() can be invoked both by the DMA engine upon
transfer completion and directly by the threaded event or error IRQ
handlers on NACK, error, or timeout conditions.  When these race,
dma_unmap_single() and i2c_put_dma_safe_msg_buf() execute twice on the
same buffer, causing double DMA unmap and double free.

Guard stm32f7_i2c_dma_callback() with an atomic dma_cleanup_pending
flag so cleanup runs at most once per prepared DMA transfer, signal
completion with complete_all(), and route threaded IRQ error/timeout
paths through stm32f7_i2c_dma_abort(), which terminates the DMA
channel, runs cleanup if still pending, and waits on dma->dma_complete
so a sibling IRQ thread cannot complete the transfer while another
thread is still unmapping or freeing the buffer.  On a DMA completion
timeout in stm32f7_i2c_isr_event_thread(), also set f7_msg->stop = true
so multi-message transfers terminate cleanly rather than continuing to
the next message and overwriting f7_msg->result.

Fixes: 6aae87fe7f18 ("i2c: stm32f7: unmap DMA mapped buffer")
Closes: https://sashiko.dev/#/bug/linux-ec58601d-83aa-4888-8bad-aa0356a7ae85
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Signal completion with complete_all() and wait with bounded wait_for_completion_timeout(..., HZ) in stm32f7_i2c_dma_abort() to close the dual-IRQ thread race
 - Document setting f7_msg->stop = true on DMA completion timeout in stm32f7_i2c_isr_event_thread()
 - Drop Alain Volmat's v1 Reviewed-by tag following the synchronisation change

 drivers/i2c/busses/i2c-stm32f7.c | 38 +++++++++++++++++++++++++-------
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/drivers/i2c/busses/i2c-stm32f7.c b/drivers/i2c/busses/i2c-stm32f7.c
index 2e1cc6a92b81..a32d44188e02 100644
--- a/drivers/i2c/busses/i2c-stm32f7.c
+++ b/drivers/i2c/busses/i2c-stm32f7.c
@@ -14,6 +14,7 @@
  * This driver is based on i2c-stm32f4.c
  *
  */
+#include <linux/atomic.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/err.h>
@@ -320,6 +321,7 @@ struct stm32f7_i2c_alert {
  * slave)
  * @dma: dma data
  * @use_dma: boolean to know if dma is used in the current transfer
+ * @dma_cleanup_pending: tracks whether a DMA transfer awaits cleanup
  * @regmap: holds SYSCFG phandle for Fast Mode Plus bits
  * @fmp_sreg: register address for setting Fast Mode Plus bits
  * @fmp_creg: register address for clearing Fast Mode Plus bits
@@ -353,6 +355,7 @@ struct stm32f7_i2c_dev {
 	bool master_mode;
 	struct stm32_i2c_dma *dma;
 	bool use_dma;
+	atomic_t dma_cleanup_pending;
 	struct regmap *regmap;
 	u32 fmp_sreg;
 	u32 fmp_creg;
@@ -735,13 +738,23 @@ static void stm32f7_i2c_dma_callback(void *arg)
 	struct stm32_i2c_dma *dma = i2c_dev->dma;
 	struct stm32f7_i2c_msg *f7_msg = &i2c_dev->f7_msg;
 
+	if (!atomic_xchg(&i2c_dev->dma_cleanup_pending, 0))
+		return;
+
 	stm32f7_i2c_disable_dma_req(i2c_dev);
 	dmaengine_terminate_async(dma->chan_using);
 	dma_unmap_single(i2c_dev->dev, dma->dma_buf, dma->dma_len,
 			 dma->dma_data_dir);
 	if (!f7_msg->smbus)
 		i2c_put_dma_safe_msg_buf(f7_msg->buf, i2c_dev->msg, true);
-	complete(&dma->dma_complete);
+	complete_all(&dma->dma_complete);
+}
+
+static void stm32f7_i2c_dma_abort(struct stm32f7_i2c_dev *i2c_dev)
+{
+	dmaengine_terminate_sync(i2c_dev->dma->chan_using);
+	stm32f7_i2c_dma_callback(i2c_dev);
+	wait_for_completion_timeout(&i2c_dev->dma->dma_complete, HZ);
 }
 
 static void stm32f7_i2c_hw_config(struct stm32f7_i2c_dev *i2c_dev)
@@ -928,12 +941,14 @@ static void stm32f7_i2c_xfer_msg(struct stm32f7_i2c_dev *i2c_dev,
 		dma_buf = i2c_get_dma_safe_msg_buf(msg, STM32F7_I2C_DMA_LEN_MIN);
 		if (dma_buf) {
 			f7_msg->buf = dma_buf;
+			atomic_set(&i2c_dev->dma_cleanup_pending, 1);
 			ret = stm32_i2c_prep_dma_xfer(i2c_dev->dev, i2c_dev->dma,
 						      msg->flags & I2C_M_RD,
 						      f7_msg->count, f7_msg->buf,
 						      stm32f7_i2c_dma_callback,
 						      i2c_dev);
 			if (ret) {
+				atomic_set(&i2c_dev->dma_cleanup_pending, 0);
 				dev_warn(i2c_dev->dev, "can't use DMA\n");
 				i2c_put_dma_safe_msg_buf(f7_msg->buf, msg, false);
 				f7_msg->buf = msg->buf;
@@ -1102,15 +1117,18 @@ static int stm32f7_i2c_smbus_xfer_msg(struct stm32f7_i2c_dev *i2c_dev,
 	/* Configure DMA or enable RX/TX interrupt */
 	i2c_dev->use_dma = false;
 	if (i2c_dev->dma && f7_msg->count >= STM32F7_I2C_DMA_LEN_MIN) {
+		atomic_set(&i2c_dev->dma_cleanup_pending, 1);
 		ret = stm32_i2c_prep_dma_xfer(i2c_dev->dev, i2c_dev->dma,
 					      cr2 & STM32F7_I2C_CR2_RD_WRN,
 					      f7_msg->count, f7_msg->buf,
 					      stm32f7_i2c_dma_callback,
 					      i2c_dev);
-		if (!ret)
+		if (!ret) {
 			i2c_dev->use_dma = true;
-		else
+		} else {
+			atomic_set(&i2c_dev->dma_cleanup_pending, 0);
 			dev_warn(i2c_dev->dev, "can't use DMA\n");
+		}
 	}
 
 	if (!i2c_dev->use_dma) {
@@ -1196,16 +1214,19 @@ static void stm32f7_i2c_smbus_rep_start(struct stm32f7_i2c_dev *i2c_dev)
 	if (i2c_dev->dma && f7_msg->count >= STM32F7_I2C_DMA_LEN_MIN &&
 	    f7_msg->size != I2C_SMBUS_BLOCK_DATA &&
 	    f7_msg->size != I2C_SMBUS_BLOCK_PROC_CALL) {
+		atomic_set(&i2c_dev->dma_cleanup_pending, 1);
 		ret = stm32_i2c_prep_dma_xfer(i2c_dev->dev, i2c_dev->dma,
 					      cr2 & STM32F7_I2C_CR2_RD_WRN,
 					      f7_msg->count, f7_msg->buf,
 					      stm32f7_i2c_dma_callback,
 					      i2c_dev);
 
-		if (!ret)
+		if (!ret) {
 			i2c_dev->use_dma = true;
-		else
+		} else {
+			atomic_set(&i2c_dev->dma_cleanup_pending, 0);
 			dev_warn(i2c_dev->dev, "can't use DMA\n");
+		}
 	}
 
 	if (!i2c_dev->use_dma)
@@ -1552,7 +1573,7 @@ static irqreturn_t stm32f7_i2c_handle_isr_errs(struct stm32f7_i2c_dev *i2c_dev,
 
 	/* Disable dma */
 	if (i2c_dev->use_dma)
-		stm32f7_i2c_dma_callback(i2c_dev);
+		stm32f7_i2c_dma_abort(i2c_dev);
 
 	i2c_dev->master_mode = false;
 	complete(&i2c_dev->complete);
@@ -1617,7 +1638,7 @@ static irqreturn_t stm32f7_i2c_isr_event_thread(int irq, void *data)
 			__func__, f7_msg->addr);
 		writel_relaxed(STM32F7_I2C_ICR_NACKCF, base + STM32F7_I2C_ICR);
 		if (i2c_dev->use_dma)
-			stm32f7_i2c_dma_callback(i2c_dev);
+			stm32f7_i2c_dma_abort(i2c_dev);
 		f7_msg->result = -ENXIO;
 	}
 
@@ -1635,8 +1656,9 @@ static irqreturn_t stm32f7_i2c_isr_event_thread(int irq, void *data)
 			ret = wait_for_completion_timeout(&i2c_dev->dma->dma_complete, HZ);
 			if (!ret) {
 				dev_dbg(i2c_dev->dev, "<%s>: Timed out\n", __func__);
-				stm32f7_i2c_dma_callback(i2c_dev);
+				stm32f7_i2c_dma_abort(i2c_dev);
 				f7_msg->result = -ETIMEDOUT;
+				f7_msg->stop = true;
 			}
 		}
 		if (f7_msg->stop) {
-- 
2.56.1.987.g2ec0ab4260-goog


