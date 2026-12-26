Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A41E606A320
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 16:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s/Go5vaR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvxdBLq0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sqiy0Eq0tCBi2jOaOGlxYZnj9CklQesW1fy9rKBAwDI=; b=s/Go5vaRb1Sie0
	Er8ccjIHL2Vrulc1IZIsSyhzOh+lOCUs+12eZV8IdWcSdqnsJeylqxtrsLngB0+I8vfF+OAwcQO+T
	lm30RmFIiujj7wbsfPNpMHZqa6hvLvUl/kUxkaAPHv7PsqXKMF1q2ddfwfzy/eNZY9K45hBpBMS7Z
	kaaiG3425npTc+SzUfNPw4ZE4uvup9AnNMcyAidW97aPZcpCyXnKYY119thvLb1wEpFP97moQooTU
	RMI975JGCNJ7pGczDOcLfXw4B2N/wqLVlHPDqHsil6i4PGb4vomTzGVRntJ9XnMJmeOpGSoVAVNS3
	lBw70EJxUk/4NQsPOfVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhUXb-0000000HZpV-2o1T;
	Sat, 26 Dec 2026 16:22:43 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhUXW-0000000HZoG-45r7
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 16:22:41 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso29663945e9.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 08:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798302157; x=1798906957; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sqiy0Eq0tCBi2jOaOGlxYZnj9CklQesW1fy9rKBAwDI=;
        b=bvxdBLq0ffAjDOXDU5aiIUQZ0sPVvt6KXsjBhMzkWtPuTiwgvXhvWofo+JY59EMCCi
         06PUfGhsan8CiKTT8ZYMZbM4fukOGS8xT30UFHvZRgavgOaPT2ukmIV509t6UFcz0I61
         ty4ZqdVVq7KhHNCkNmjlUdXvnRDQ5Bi5xlPmkKo2/C1RsPwtywPLslU4FHa+tvN098gg
         V2zA5UfFtBKtxAQLF1nFtYNjFScSWUelR4YB7dSX3VTJ8zSIVoI37GHKfFdVI7cPek/4
         f1m8/YAzZlhJz3QVwgAOvjEVAZweqgNfhy5nXaPzjTwFWpJpFiumpX/8Ay9VUdXfGj8+
         vMeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798302157; x=1798906957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sqiy0Eq0tCBi2jOaOGlxYZnj9CklQesW1fy9rKBAwDI=;
        b=UJ+9j3g95TZ9Ma5MvhSYRsQaBRv7+waH+W2WW88H5ik7a+x4AODviTGHFIgUHLCgip
         f9+2egPuf9OeuCkej9evLtgsZxUr3AMn8trjxjDcVR0DDrN2u3X4R0tpSK1HJW38As8R
         yY6JegygqK+sA0Azw42+NLQXP2ji7Hrxc0k/tUMZTGcbPyWjRFDuUvXp/zgVSvmOCQ/y
         xplxvsOrTxJ+9ggC1EDR79uxTYgHwNNfYLiCJZk0gisgStJviA8SSM/tV8UoasDmsljY
         MC3fscTW9xhLD7qRwwYdARZRKPBU7MG7sNmZ3Vy21M2LR0in6imWs4zC1CyGQDmqjkrT
         9TlQ==
X-Forwarded-Encrypted: i=1; AL+hErGLl48n0uwQACFOpourl7ji6fylEw3arlgQq+6Piu7UTwCildLXhAaOYjXh+oMaxrjyAakwKOlJMlei9RLIdh/i@lists.infradead.org
X-Gm-Message-State: AB4q+uHLg3FZtE2mbap1NlwyQ9aT/931Mo6pNRoNm4CjQnVo7loocBz8
	J66U6gV/SKkZap5MDg7j9Fw9TJTiDogZnd3hfLAD3+Gq2HUlQ/RLdvEv
X-Gm-Gg: AZFdTZdWBzeOxQKRyiqS4RxIrhVjrHxgW9s8FS6ft5KpkWExQx9Xgav8/dJ0ls0ycSU
	bFmrU9MWHa7XyIxfwNjt6iv7Ht7TNHPjREunuxlB+60o2jmxHf5z4cP0CgPtAsOBN5HX21Lzo/M
	68DutB2jCyo0yvjICLQv32bu0d0eBmao5CVPQFuIpXkVlFM8KnzMYUWYo2uhVLokGGf2fcv1FBY
	cU000uBlniD+ks5IDsLlaC3z1o5XqC0ETi5KG+157qcYWRBCSt/6sI5BOvPN0lIuzo2KIqPuyeF
	+JDGR/s0Zth1mzhM3QvGjO3k5f4V34Xl2qXZGBt1gWgv5wnE/FwfaKWuiSbbGkHlZBHALuoyFoo
	Nlnc0bPkfqFqHVZlodaVVdE7gPGvLdeShczomLVR9PIdWo92h4vwzLD4EvQEPGXXmusaATutm/i
	d/o3iGFnoBA3MIg0HbPB1vQ9e0S8/HijpcujIT2c9RZUPg2qyGHuug+eR1bn4JQW/IM5sYsRCir
	T4AQDB2uMZtsTuyMtDb3FEuXolluWkVOULznIeQBJTIcpOphVVDuY1KWip3weNePv4A3vQfFpKt
	8vlQgtTcOzzsQmi35mkoGWRXE3lPCjgZYmXA6G3pIFMTxtPFhtEaQ5Jp
X-Received: by 2002:a05:600d:82e4:b0:4bd:a1a5:ec5e with SMTP id 5b1f17b1804b1-4bdcf8de21cmr241368705e9.29.1798302157108;
        Sat, 26 Dec 2026 08:22:37 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm604486795e9.13.2026.12.26.08.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:22:36 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v8 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Sat, 26 Dec 2026 17:22:31 +0100
Message-ID: <20261226162231.1483233-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261226162231.1483233-1-mehmet.fide@gmail.com>
References: <20261226162231.1483233-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_082239_131430_93F0F65F 
X-CRM114-Status: GOOD (  15.26  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

A DMA write whose byte is not acknowledged gets no DMA request, so it
waits DMA_TIMEOUT (1 s) and fails with -ETIMEDOUT, where the interrupt
driven write fails with -ENXIO.

End the wait from the interrupt on a NACK while the DMA runs and check
the acknowledge of the last DMA byte before the final byte is sent, so
that the write returns -ENXIO at once.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index d541c4e4f7cb..f20f88ab102a 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -479,8 +479,13 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 	int result = 0;
 
 	if (!wait_for_completion_timeout(&dma->cmd_complete,
-					 msecs_to_jiffies(DMA_TIMEOUT)))
+					 msecs_to_jiffies(DMA_TIMEOUT))) {
 		result = -ETIMEDOUT;
+	} else if (dma->dma_transfer_dir == DMA_MEM_TO_DEV) {
+		guard(spinlock_irqsave)(&i2c_imx->slave_lock);
+		if (i2c_imx->state == IMX_I2C_STATE_FAILED)
+			result = -ENXIO;
+	}
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
@@ -1136,7 +1141,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
 	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
 }
 
-static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
+static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
+				      unsigned int status, unsigned int ctl)
 {
 	/*
 	 * This state machine handles I2C reception and transmission in non-DMA
@@ -1150,6 +1156,11 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV) {
+			i2c_imx->state = IMX_I2C_STATE_FAILED;
+			complete(&i2c_imx->dma->cmd_complete);
+		}
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1216,7 +1227,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 		i2c_imx_slave_finish_op(i2c_imx);
 	}
 
-	return i2c_imx_master_isr(i2c_imx, status);
+	return i2c_imx_master_isr(i2c_imx, status, ctl);
 }
 
 static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
@@ -1274,6 +1285,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 		schedule();
 	}
 
+	if (temp & I2SR_RXAK)
+		return -ENXIO;
+
 	temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 	temp &= ~I2CR_DMAEN;
 	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
-- 
2.56.0


