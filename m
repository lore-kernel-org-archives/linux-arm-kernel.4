Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55980606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ntMGYRmR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/LEK/yt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YU72xEIEczb8OUYUpdjYIYvGD+weQfFkqki1rllE+qY=; b=ntMGYRmR3KTfGS
	wg7nGsziPHRmY7HD1Z8RtYXM+FXXUtZur0Saqka3pbqEDSHLaQ9TNNxvJhiKNsMojYsj1oYldGFyY
	j8nUzku/J8uegtH5A88ryvnakrn/erzGg4RUVLL2gEoeIAaBzPUSXvU5VUBn5Rb+sSR8uSZz+ah5P
	4nbBd5nVCscLNmy1+4Y4t9jV7ThEHVbJAMUm0P/aoNGDT8KMlv1VXIaA3m3KfBysIyY3YfMz/Viw0
	SZIVyy9JvKJ87IXSM/3yNr1HkmfnTAV1bdJre8DVLs0xUYerOUbqpMYdT2cQXhNoHipyw4f3G80iv
	Ya7AZtN3my0QxhKsiLWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazfC-00000009wLp-2eMu;
	Tue, 08 Dec 2026 18:11:42 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazeK-00000009vvQ-0lV3
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:10:54 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso38585e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 10:10:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753444; x=1797358244; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YU72xEIEczb8OUYUpdjYIYvGD+weQfFkqki1rllE+qY=;
        b=p/LEK/yt2llqJqPqITzyle3miX+4qWYPu49MxUeRrxooCkwPwGmFLPibhizs95RziN
         SFeGrq5b6htheV9CPdTXwnlOfkcF7MFzWX4uN/rBlYOtN6+GM5YGGHtzU0jyBGMwR9hC
         bF31uxPZpvdCDnhH+W54IPaZ5s/4cf0ADDkvHKF+edTfIIuTWGU8mNoZPPw5Z+BxiX8V
         eK7Ho3skC4iqdcnKZXeMFD2fO29N029ae7hZsMOc3pqePkaGSXqcWQD5zMqNiJ6tbIEL
         459lXGV/lTy+49e8a/OCPRpeGgvKtegz27f6GM51sIz2me9Cqz/qJilPS445jpdQbm/l
         xoEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753444; x=1797358244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YU72xEIEczb8OUYUpdjYIYvGD+weQfFkqki1rllE+qY=;
        b=V6Re/aWrIeTZd8PweaKk0MWgffwXye308skaBxWYU88LOedAHHvl7CRkGb3oO9TduQ
         CLHMfF0LsSNTPdyFpE2oHZyryYuzHGllZsydS9V9JaJ8fPUTBpIX4LkIm4ujFVRp8Kz7
         lWICOj9kj/pmXFRQ7dNAC53dIS1rm3ELPAcncxbZnihyU6F52k7YMkkT6j2sLg8qMBJ4
         mGYFBHY5vfprnzDS3KUQhyPeeld7WPDIQRXfPJ2bH/+CRiPtgUV91DOsk1acJPM8mX9N
         fo/DDlrGrdxXz3jP781lPRt1h6jeGfxwUN25mKrcKIWfvHZ5YiTHSE9cAy6PVZx62y2+
         rRVQ==
X-Forwarded-Encrypted: i=1; AL+hErE6pYiURp9sh4C2k641mQsyqn/KDBcCNYl2rq+EtF2n//RMfid1RnTSrehx29nVZF49Sl+6BQE0sfCqR46RoUZO@lists.infradead.org
X-Gm-Message-State: APuU4Z+3O7oxrdCFOCdvuaVnf99nx+Yjle61EGdKInvAzanZLEXvyPrC
	RnvmkAV0veMKdZf645QiN02IBko44hD9AVGbXNyFUqjn5BlYmB3oGS/g
X-Gm-Gg: AZFdTZewNjPd3SkIGKKaPpnDPaasxOJFzMBe4SI+ouLGSCHrc+4xPoHJgsF4a7ovqTf
	fNXcHLJn7unHny+QLW5JPsKdN7YUIUes4m8+OpuAQP71WjxhyOzjeLWTGZm9+a9UPTflOLb4FbQ
	3oGBGUU8zq263oNRluJg6pGi+Ar/vNRvrdzrilbxNWBHU3B9g3ywVp9JZUFyospLKTzgNFfEGFf
	mQyOMgFqzZbh/gK7ezFZZQIUIfpLTXAFaPhHZUMSFHJRcCXWMAXe0dmm3Cwk9zTCuY0y3pWea5j
	uO8WuogDeLSNhuE8vFzIH1Fja6PaiUqcSfggUlMaDpHl9C8ia4KqCf27rgR/apr9IEK3jSYsVUg
	9ysTliBy602tzsOOhceGm+qyIpqkri2+KJ733R7TmpD/64b6pSxVEzPw/RdaR7FVwL/wr7jK1s8
	8QjFI5ZcqNmmkvJryxhO0XZ76gZ5BkgakXLUS0LK8bMxlz+MYERRGMtCFw5h94/bfWuj2s75wlV
	1lFTS9hZRO/pQ4o6k7KZxfKx6cWnYaMSv4+DlcAEFRrTdy0Fiqyns3F2x4DhRNUMO9L0vwlHoSy
	aoR5r9fc/4lzfuWuqPOYrfX7IA+1flbrSqk7
X-Received: by 2002:a05:600c:630f:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bc0ed114femr3090635e9.14.1796753444349;
        Tue, 08 Dec 2026 10:10:44 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:43 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v4 4/4] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Tue,  8 Dec 2026 19:10:36 +0100
Message-ID: <20261208181036.1795541-5-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208181036.1795541-1-mehmet.fide@gmail.com>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_101048_367085_70C79DB3 
X-CRM114-Status: GOOD (  15.02  )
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
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..59aa9240eee5 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -480,6 +480,9 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 	if (!wait_for_completion_timeout(&dma->cmd_complete,
 					 msecs_to_jiffies(DMA_TIMEOUT)))
 		result = -ETIMEDOUT;
+	else if (dma->dma_transfer_dir == DMA_MEM_TO_DEV &&
+		 (i2c_imx->i2csr & I2SR_RXAK))
+		result = -ENXIO;
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
@@ -1112,7 +1115,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
 	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
 }
 
-static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
+static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
+				      unsigned int status, unsigned int ctl)
 {
 	/*
 	 * This state machine handles I2C reception and transmission in non-DMA
@@ -1123,6 +1127,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	switch (i2c_imx->state) {
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV)
+			complete(&i2c_imx->dma->cmd_complete);
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1190,7 +1197,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 		}
 	}
 
-	return i2c_imx_master_isr(i2c_imx, status);
+	return i2c_imx_master_isr(i2c_imx, status, ctl);
 }
 
 static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
@@ -1248,6 +1255,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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


