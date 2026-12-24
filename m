Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D45B8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 15:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HMnBM0iC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=dGEnh7Oa;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+n47Vn5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vrnijfU1rwiA8raB7Fg+fURRHVVXLfgaEPaBRDFBHmA=; b=HMnBM0iCbuuL8v
	gEFXTT/mKuM1TZXIUCLKrsxKDOPBH0kV+dy34E2846SjXraWVFdHZZyOwWEpCZ5fawnj0k+zO+ZqO
	TBkP6dPGqQNJw4O8NpWgJQmnbxCZeDteBXYFbcWeEAgq1n2IL78hYkWy45EfjRTIl3o9itR7tIh24
	/7eGk13nH3Hy+T21VP2+2hWO6owsKOFYsB8qnLwwxwn4Ssxb8i7/V1R0s3gXwX5ckPsgLjIgYEJ4t
	TgE6PQ0VoqTo42Dj6ygc25OxFeVtdLw4gYdeZ63Th9pjOx4K9No4FAWoQKuxXcPqMPOTKk1oQAkyT
	cOluMhDyUJ8WIrGoN8Qg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkrS-0000000FMrW-2klJ;
	Thu, 24 Dec 2026 15:36:10 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkr6-0000000FMi2-1yOm
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 24 Dec 2026 15:35:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=vrnijfU1rwiA8raB7Fg+fURRHVVXLfgaEPaBRDFBHmA=; b=dGEnh7OaYRNBnreImVLzoTZu7k
	onxR2pM7Uqek9QUFLCU4a3w9VqwwQRu98JTCfPPcHE/sZeAKRqssS+8FZZy9EV6ePO3yDkhtBUhQd
	hUcZtNWPQ0TZzsRLfrjOao/gFnIc58SotdMJSF+pVc0BffGnq9BXyOSRzebphIR81NH0naDMDMbwy
	V0f5Sq13lnwpWSAx4mYKrzHCF4pbbx3AGA+liJz3oFMwgIs768FR2D0yQjgco0gy0dK2g8/53nOrY
	dumUwGLxGUXqc/AGO724YebHRmtzEgD01iUD+7/WsIOMagnt7SpLytiIZ5UZhYsegmUron5RLHhhO
	P3tSi+/A==;
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkr1-0000000D2rD-1TlJ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 15:35:47 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4ee4098b973so1805679f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 07:35:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126541; x=1798731341; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vrnijfU1rwiA8raB7Fg+fURRHVVXLfgaEPaBRDFBHmA=;
        b=X+n47Vn5e73gCl6gRVGG3ImtJkvdoqHFO3NfA3bc+26FXZFBza3qfqi4Rc6cQ8L+H6
         THoK9TbePw/I21cKq36aHY+lDjGi6ETWeiPnchkgRtOzYvctj2QqDxIh1PT1G9Ogzk2C
         FdL1K6+42/qVcbY9B1CINnycc9o18u8fZrYtH7AF/7qBZluClUf0ruWN/A26R4BjJANq
         n6de4Um7NsecRBCUodKL0uSJwSu2O1mOCJu5VI03i4bXjMXRm3+kA8lphtqZ578607qO
         fNUbsnP281PMeeuZIkFSaJsfMrJzMu7lWVI3jFBl+Hvqs2gX2cuvj/8qF11GNq3zcXFn
         lAkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126541; x=1798731341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vrnijfU1rwiA8raB7Fg+fURRHVVXLfgaEPaBRDFBHmA=;
        b=QY74ItxyVWFnJ1QLhwo/up9aQLhnlUmTwybE3hZBfx0EYjVCxf66eHFEjqHzm+aeTY
         HhdOKziGSMAI2PYtwCnzEq8kEblhyGVXb/heeBXpiLDKqehYbeasW15CFdDA77WqHthg
         WR6irVldgplxTwdAupca837FDOT4TokQzs5psIkDOkb+rfDy6b4ggiNGGplweecg7xfX
         u86gBTTuFNZJle+uFJQrx/6tfpQzGpIpxMvwrAI4IJ2ScCkM+eVCTbzAY9SYy5nJOqjI
         9cJthUTUqOtjuKltAPn8kKMVktpN+XQBRk7WvXY/lGYClxFvkJkm5vfMWV9yfBLds+dH
         nmVA==
X-Forwarded-Encrypted: i=1; AL+hErF3gkDEhjS19D3d6t1gf7FsLYm22/CrD89AV0IKCPYwCOPMNrbI0Gayq/ztj1+NvTOgrqLraWmCmBM4nCZJigXZ@lists.infradead.org
X-Gm-Message-State: AB4q+uHOg1IroVhbwK7K4w9RD3vI9E0WrEnrKACRlrSghAB2MWvlaTm0
	upYBrj/4fr0xsNTYFuM/BixvOWyMpIggr1CdnULWNp63X0ISwF/FfH4H
X-Gm-Gg: AZFdTZeeeAVSSyVfLn3UuvetZl0Y2K9FyNIbmbsNHbLat9ZyGHRWsgWp4Zs/+MNOPAc
	PRq1nSE2BQn6Vlep33GYPrwTiHOtMWf7COrVF3TROjX8Vw1zYpQRxIjZ8uTdsgQO9TW7q+QZ/Y7
	mxx+M3Ll7X8IsR9Xb7c6hkriGu3dv/2axEGcTtkFdQPzF4aFteDe1xgbXWdiMu2F6R9rD3l7nxS
	4GDuWbGlXNIiRbujHN/2DSktPDSVP9n0pOEVXvX4sn0jG3Tdupo9jhjresAS6/YKMk/V0HaS6rs
	rKhJQuVye5RM8dcfhIfV8vPblQpFTNcvTxSD3IeiuH18XZhe7OatJ3Ty+GF2pzDYubSzUkZKZnh
	oEODX9i6rkrZA+apvY2FwXJ3suouD9m/D9EXlt95x/BPI/JdNTlQuyDvud44dxCqUosQfwoOxVe
	Yqoy1Jx0IBjJhw3Q6D1S8i6fhjcaV+VxljcFlO5fjazZQKCDIBE/k9juTi+IWLw052yBMZ/qzNU
	OR6ms4+pjwdvX0ro3KeKyhW+3bD8DjH+VhVJPMUAPtN6DtkUxWDqSL/3dXn3mM8njJK3NuWU0La
	bdxIQrb8e6jSRcFwL59SGAEiX9qDsNhgGsOXDYX2cmQvxZJMkWmn6DU6
X-Received: by 2002:a05:600c:4ecd:b0:4bd:bb06:c608 with SMTP id 5b1f17b1804b1-4bdcf8b8dfemr161445095e9.27.1798126540847;
        Thu, 24 Dec 2026 07:35:40 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm17846705f8f.41.2026.12.24.07.35.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:35:40 -0800 (PST)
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
Subject: [PATCH v6 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Thu, 24 Dec 2026 16:35:37 +0100
Message-ID: <20261224153537.321345-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261224153537.321345-1-mehmet.fide@gmail.com>
References: <20261224153537.321345-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_153543_846024_2669CA04 
X-CRM114-Status: GOOD (  15.58  )
X-Spam-Score: -0.2 (/)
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
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index f7f7f33d9255..2918851ff8f4 100644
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
+		if (i2c_imx->i2csr & I2SR_RXAK)
+			result = -ENXIO;
+	}
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
@@ -1137,7 +1142,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
 	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
 }
 
-static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
+static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
+				      unsigned int status, unsigned int ctl)
 {
 	/*
 	 * This state machine handles I2C reception and transmission in non-DMA
@@ -1151,6 +1157,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV)
+			complete(&i2c_imx->dma->cmd_complete);
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1217,7 +1226,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 		i2c_imx_slave_finish_op(i2c_imx);
 	}
 
-	return i2c_imx_master_isr(i2c_imx, status);
+	return i2c_imx_master_isr(i2c_imx, status, ctl);
 }
 
 static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
@@ -1275,6 +1284,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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


