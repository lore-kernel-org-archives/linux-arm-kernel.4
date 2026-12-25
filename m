Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B79F606A320
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 10:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=boQIZ9Tf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=su3SnBTL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2L9y+0Z71+ifoADp+kP/dt5hToQAqRjRHky5Ov5gteg=; b=boQIZ9TfiUG+A+
	WypYCH2PInUiRU1omje/fJwFRMkCUkeRp+bRYARbDusR1UX8MuPMp9NajGCbx/Gvnx8dWdXoRLrSr
	abRx3zXewwczz+tCJh0nn8n/nBkFSrpmVHiUPTV26VWQVuisKih3QHADygiQg50EDSHaXDAVwrYlU
	1FOAteXL0lsXkyAlpMAw/S89+R+fHOebNvS2E6fNGLIeHn5fsLnSgVrAE6HLm+VUUVzMSwib7BgpC
	fRo56uhmY+kaqBpRJpWCFJCg4dQLRgwrS4v4WpZeSAhK05yvFW714q9nR5jGL4urOYOr+RoVoR3HU
	K8MWo5knPNGkyoYHxbtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh2k1-0000000GFKf-2phj;
	Fri, 25 Dec 2026 10:41:41 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh2jy-0000000GFJe-3IeD
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 10:41:40 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso31918565e9.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 02:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195297; x=1798800097; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2L9y+0Z71+ifoADp+kP/dt5hToQAqRjRHky5Ov5gteg=;
        b=su3SnBTL9fiUkRK1sHGOvarazytItvuWIcwdvVRgsWXlwD8qCiF/n2KaJCf8Lpxcyk
         3Ih5tr5/+s4LEKrarwg43/Yyln8ds4Pq5uIaWhfs2/8Wa5U0C33Fu42EeBIRK3WopfwI
         lclsUQGTKes+0kKsm3nIgD5xbEdzJbOsV3CgBe6zim7nMdm7gzqdwbMo64MbdlkMucug
         a+Tqw6cFAcgFX05HS47/4K4oQe+Ez9f/MyeyrGnVdSSsXkRzvIiudDgkwERPBMaOG4zy
         UDi612IcK4IFb2n4MwVCX6LDIDIR6CzzlOOGUjvvQsUIWqekI5cv08XWdGL5gdpA1KwI
         cTMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195297; x=1798800097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2L9y+0Z71+ifoADp+kP/dt5hToQAqRjRHky5Ov5gteg=;
        b=2W6nbfjstbhTJGyDlBY9sVGd/xy8+7ZbRavwz+jWyFtr0GC1sZTG9o6IbVcH54ZlGS
         5QqCR17mQYxukX0wLfBqZuQQz4rzTtwcfArZCTNTfE9T/oxAkCrRyI4fZ3/yQN2XjA56
         X5nXI5p/VGbFUacl/GV0c+t385IaxdjpbBfcCKlm5K8Ea44KNJuIy/Y7apKC1eGKEkMX
         6I/eWp2yg7T8O1Fd4ESANVR8olYiWg4dJQzKOHq+PGP0ezaZ0NIEDzrcqa7QQs///pe+
         4JF31sEGdyvooe0OwpKAAQPc1qBlFBPnRA1RQJxK0MhZwJ7NUA1bdix6Ph87JviBwuhi
         9ReQ==
X-Forwarded-Encrypted: i=1; AL+hErEqUXChdRAqosuzfz4yo8hdepf5EHtE4V8nFXu+pMgoO4rr1uqGS1fL0QzYJyRGc7QGdXrezqYqjWqTmzKmmHcU@lists.infradead.org
X-Gm-Message-State: AB4q+uEjkq9ghVn23dhdODHeIzNVqemRFLGct2Ewz62RVHsF+Y+5bGDn
	UxuuQw8SN+VRS8BOmOXNXRPKcAoA3LXdFBSTr7li0tHgi77XFsOlcZZI
X-Gm-Gg: AZFdTZfoHnLs1C8ze0uPuyp5efYql40WYXPNWEhDTx2T249KLTSBfh377BBNdEDebBB
	yXbAnNgRqVKQ+tfP28pz5g2RPxGPP+f2c3c7tGiKQR4WhIj7PDfDkej3XU+o9xH8D7tpecYd70Q
	ckTscafv1ozcU2gYIqai8HJz9cT3/Hk4NgZFmFI7e6RtZG0wwVwbpBwOn68Swuml1bUjhb34Uyy
	O2Qhv5tyS4SwRcj7kfWCHYbv5ORexJzYZtLpUgmer/m3wwb8J1DPBPPeQ4u7Gz/rwXK9BYntSbk
	zGuf/lhKdczfbcKgMjq376ALQ5j9HVchAsjIUVWsDwMUz9kJpzzxMiP/1TLiI3y30u4N83xQ2r5
	4w+6rGrLMXqpIgTtOACppL9X2NW5J6uERLvRzgXtuzdSssbA2ZGACkWcpkHaFE8yNW8VIzMEahP
	GmzSVlKvY2iQ8xZOOPZkt1QsgNiZBsZPhp2ZFv0vVosFeZ/2TPO0OiTwXAQbdtOAo6ATiehqEEt
	gQWLrKgLNc5S+VXW5P2W0TgvKhgH8sCB0eMYzS1jfA+BSADKqtDEcQeNzE5DD/UMe021thSy/0+
	cpGmHZRpvWZpzTaO3wpHA5EX6kc52EysqOYTbNY4eHvh4jFBIo23niMj
X-Received: by 2002:a05:600c:3e87:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bdcf8cfb56mr184125995e9.25.1798195297136;
        Fri, 25 Dec 2026 02:41:37 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm57155215e9.9.2026.12.25.02.41.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:41:36 -0800 (PST)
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
Subject: [PATCH v7 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Fri, 25 Dec 2026 11:41:33 +0100
Message-ID: <20261225104133.1249134-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261225104133.1249134-1-mehmet.fide@gmail.com>
References: <20261225104133.1249134-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_024138_849436_0904E022 
X-CRM114-Status: GOOD (  15.05  )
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
index d0e2b5d2edbf..7c0359a8a087 100644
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
@@ -1135,7 +1140,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
 	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
 }
 
-static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
+static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
+				      unsigned int status, unsigned int ctl)
 {
 	/*
 	 * This state machine handles I2C reception and transmission in non-DMA
@@ -1149,6 +1155,11 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV) {
+			i2c_imx->state = IMX_I2C_STATE_FAILED;
+			complete(&i2c_imx->dma->cmd_complete);
+		}
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1215,7 +1226,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 		i2c_imx_slave_finish_op(i2c_imx);
 	}
 
-	return i2c_imx_master_isr(i2c_imx, status);
+	return i2c_imx_master_isr(i2c_imx, status, ctl);
 }
 
 static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
@@ -1273,6 +1284,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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


