Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16CAC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 18:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B+hfZ/wM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nfBK/HO/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+5eJNkuxNNUlmXhs+jm1ZkIewPIhJ8V5sXISaHbAerA=; b=B+hfZ/wMhxTQZb
	CldfUCpTJJVh+yTELPYW+W8C6Y94DPKhklvPcpNFU2kUVHjnZy4impU2QBr+Ghp+Bd17dIu0FEAQ4
	sE+dkJkm/9wQ5sN+GLQmWzNM6xf51y0H+5fX/mcq0l31ElTPNPW0ZAce+BSwkntOlTnJYibtlsKAr
	kZLsRPy4hfewZlvK6jLK8DAppr9pp2Eh/pebSPbxt5yrhrN8TXoGEQeqoLA28V8C0Zj7oPct2DMDa
	C7B/GmvtCmjmOMZGUn60gvRkhxOC8WLC5JpqJ9tAyxsejIm0uiwLUGAsqzXgatzPH5Iy+EfGl6nU0
	cVV0tuPzqSt2hvch5dDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXHz-0000000BNHu-03ny;
	Tue, 15 Dec 2026 18:30:15 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXHi-0000000BNAT-2KvZ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 18:30:00 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so8886715e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 10:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359397; x=1797964197; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+5eJNkuxNNUlmXhs+jm1ZkIewPIhJ8V5sXISaHbAerA=;
        b=nfBK/HO//+hMQP4rjbGVN3EDW/Pk7pk0jUkQw0AHsbSPgnpvCYv7Ul1RY98OGZQ+a8
         WaF0dT/1I5ddVLNgQCupAmWW6eCLu6rLyUNoFcmv+z2DMo5eauiKi64dFxRunpMSUYfr
         93YOMPDRRD/LLQU1m/6JHar8eKwpsNrmS2I0oytzEqdC+8s289/9GhXmelaVzOMSSONW
         yFlaEBK2BH4oVEAB326ZZR5TsGt8W3zlviHu4xJYR9PuXqy+7FXgecESuGZRGcj4s+TN
         0r0oeG9sOWeoOewXI9TwcfzFNd3bF2pBvsPH3LgUM9AF8z40e0kTgibgfwZvmAPe+Cf1
         ju+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359397; x=1797964197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+5eJNkuxNNUlmXhs+jm1ZkIewPIhJ8V5sXISaHbAerA=;
        b=W6dXRVx+O8FqFPHn0YQ4AhHAmQp1/6veX/MBM+mchOWQT2oFjCg+YT4OmiycRl9fQx
         IqclUVkbHyFuIZjK5eGzdFsjy2o2HweY47Ev/zlniOXT0v3CJkH9MX/HR5kppNsqaV05
         ukbSfEncBffGIXGiph70Ej+sagZx+9jZ3hoUuwcuacNmfymUDAa3j58f9bmb99klTYnq
         qnfkxNjOQLgZaZp8Q7CTS86bA8MVTxafrbz5PVqssuUP5NTP604wZEEIA2bIrN8IRupn
         Pt5LxKRjdjz9m05byokuTFRef/2dWJqTmr79dBCCyuKX45BR8xW1TOq/fZPvDELAPs1A
         q1nA==
X-Forwarded-Encrypted: i=1; AL+hErGCH2288JLV2M3TILMu2uom62BozzhR5J4XuYlEzwCWLiGQ3knEBFmz2Mkb0tANFrEhCPnXFo/TKDtw/WcCoec2@lists.infradead.org
X-Gm-Message-State: AB4q+uEezCe8MRCHJXAN1uAK1KtXKjKUdVdHVuoj+cGvjmdKIqOyWIta
	kQA/n1pXZpNIRW0AdA4sKg41v8OKj1HgrpynXN+O6ggQTA/WZGL7Ypsf
X-Gm-Gg: AZFdTZccyB/ccV52r2Uk5oXsW0SNxqX2ajD2PaPuF4DlhphOrVvAF0n0derl9L7DSRG
	fc7gH3922tFVHx1FLm2ViqM375r1G7fY0emWii+M1S+Xf2iR46J/XaWR6b37zwt9lJhtUAD6eF3
	+gfA3DsOOk8T0SaKE0+I52whYE1+AoAGN+4g4Pm5ZOdbohsNoheO/pfEHbtGThWljA4ZA/LatoL
	RqAZOoMjI4X1Sf3+QL/cVCXSZCWev+03w1BytiYp8UMW/lvMr+EfI6uTBBTtSUNy5CuJfGUeoOI
	2Wy6Oy59klCMLfPMOxTUhD9xJG5m0PLRRREmtXWejT9DFc+z8R2efnZ50sgZcdw9FdTWvVPAes2
	RjSFzoi2Asu2MQQwdowvz53OpwnawOkDyynbNgSMyqaYk9zoK6tLpBAmHZAntsu7FB+ys78JJuv
	wW0dpZitvOks5Zj5oFkg4AWyI+TihHujNkuu9CaI/rhj0lsF+k0rociEX1rOSxrPIjE2tmjEBAa
	HHLcv38TYAG3z5mITk+eveHmbJFmik3xXw9Sb3vPWWth8EylSzw0sAY9zjysQcec/i/4YmjN7x8
	6fS++2Y1w0p0tH5+JwlNnAWdOFhSBZ/W0kI=
X-Received: by 2002:a05:600c:4e12:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bd92d2f8c9mr1047475e9.19.1797359396456;
        Tue, 15 Dec 2026 10:29:56 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm119337f8f.32.2026.12.15.10.29.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:29:56 -0800 (PST)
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
Subject: [PATCH v5 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Tue, 15 Dec 2026 19:29:52 +0100
Message-ID: <20261215182952.2883404-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215182952.2883404-1-mehmet.fide@gmail.com>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_102959_532373_B11816F4 
X-CRM114-Status: GOOD (  15.23  )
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
driven write fails with -ENXIO. Let the interrupt end the wait on a NACK
while the DMA runs, and check the acknowledge of the last DMA byte
before the final byte is sent.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index ae2ff8689435..aed079f776f3 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -481,6 +481,9 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 	if (!wait_for_completion_timeout(&dma->cmd_complete,
 					 msecs_to_jiffies(DMA_TIMEOUT)))
 		result = -ETIMEDOUT;
+	else if (dma->dma_transfer_dir == DMA_MEM_TO_DEV &&
+		 (i2c_imx->i2csr & I2SR_RXAK))
+		result = -ENXIO;
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
@@ -1116,7 +1119,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
 	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
 }
 
-static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
+static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
+				      unsigned int status, unsigned int ctl)
 {
 	/*
 	 * This state machine handles I2C reception and transmission in non-DMA
@@ -1127,6 +1131,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	switch (i2c_imx->state) {
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV)
+			complete(&i2c_imx->dma->cmd_complete);
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1194,7 +1201,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 		}
 	}
 
-	return i2c_imx_master_isr(i2c_imx, status);
+	return i2c_imx_master_isr(i2c_imx, status, ctl);
 }
 
 static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
@@ -1252,6 +1259,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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


