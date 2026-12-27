Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B9E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 18:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z58/TU9t;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFN4jD2v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=; b=Z58/TU9tvd3UXF
	IyN1f1BA1Dlpj2JWV9cxpBCWs2S8yhED8w5zp9odiKwrh0uoPF7ZcTaC3Fgbb3Sw0dTDjz3/BhwaR
	SflgblxtXnHoQLbUXuN+x00mnhgX/YYZo23yDnZDdv71Htb5VoW7ByllhT3QTWyvA1OZ/nzxsnNfH
	tj4XqtmRtW+kDy0IGRQgAHOqJsr5M0k2tsj2HJJeaaOLoPpefC/5Z65n45j07OKqJTmz3ooFU+4az
	x9dNwy1rdkgAFN1K0BrMN7+22MDgPMwKfOw+C5ZfNeKBM57R1j1X/T5ak3Ufu7sUWWkgo1bFzqR+Q
	+2FEd+Um4K8KNit195/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhsZB-00000001AhY-26DQ;
	Sun, 27 Dec 2026 18:01:57 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhsYy-00000001Ad7-0amV
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 18:01:46 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so2264004f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 10:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394502; x=1798999302; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
        b=UFN4jD2viZC3o8c4Y5+X5ocByP12Xkk2ynx0NtZwE98OBmKcCDld2321UbCM3NeNXX
         u4UaWdFcuUWRbzhhWan2RUNTg4aEgbykERPLrOYJEkU6NvoduCEP9aDu2MXbMBaWb75F
         BIFh7cnUqaOgPcoJhrJqVjlJ/cdesGz8fZMeaEfZ5/kEG5sfCBu9RB67dL1Dn7l4lAdX
         yDCd1RgI7pVMu0O7WhEs+u445FeZAOpFe9iLXi/ZQ6kxm1c1F0TkBuvsky95yEkLRWyH
         t+hT6BVjKqaZrx6mNvOAeETEodr6xoxk0cnXYX41VS4FajEJV/gmPMspvTqXaj4B0J8/
         4d/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394502; x=1798999302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
        b=Tthj+GajKCGwkoIijPFDjVGikLhD+ZPqws+mHZKbLYeRnPbXibwCMWUc5wggRQxu3Y
         iYEl0oOz+w4HoG+J+ZVa8oXl1R7ZslNTdy7ZaHjrOmEvJj73RONn0NvJt8xx93gKWi7h
         xr6vHgEAkTrs4cNbd+OtMth7cNhfp+CiswCySWHk/p/bmunySSu49u9ASf5R/tShfB7m
         RspwfIWJRGamaTiXx8cFAl1cjosr5VHBvda0tyQhI+ULYg+hNHp35IQ5FISHT9eI+76F
         BHEdHPD4oiW95TBxYMWzjrIR6RUHnkqQS/64+tyjLv1N3ues2l2e8lQrpnXXaIcDhDQS
         aD2w==
X-Forwarded-Encrypted: i=1; AL+hErFNX862fRCG8U/wbVv3nahj/5Ronm07/6KshKi1aAYi4Buwy1K0dvrTFr041Pt3ApO0gUHmIQm13pfNgDVcAmDy@lists.infradead.org
X-Gm-Message-State: AB4q+uFNOkkwRBFDuqxq3ji2zoQPW6qtcwRKFAMtYruGv1wdBvN5tGT5
	wsObIQlwjh6sr5hzaEIqcOVfq6AMI3L7q3G6yS+SeRaEXRYQ3+wkjp71
X-Gm-Gg: AZFdTZfkq8T9k61VR+Bm3HDYz1wzXkfjI4MtLrZCVQiqI/YTfl4+GlBn32guDm6rfQL
	OW/CZdaj7fb/Iul42jmLS67cHcFkUVEMj0pp0URlAAf5elnOFZEzka9uj7yDKg4vnu9CsEuj4aW
	Lh0jqpAQFdE7PyX5cRelnCQmvwpy4dExI41Ef6l9km14WQmvd5MVAmoMg/luLob0DNdtC1nUV/H
	qU7O22nN4gJUXlmNeg6KVVgK1uBl+T5jj4BHBkgy1j6wOgOegNGnFVg16OZK1BufMcmaO+0CMf8
	nOs9XbHZtiuROvm4eFDtq32Vs5PVRKuykEBnOCPPuBzYgeYwBsS3zBo0xO8y7DaQ0pTBGXzNWX8
	vfaMC7jVWCPNm1xSli7d3UAuDgGouc0YokHg99IXD6SAKnoggLZG1YUBTECUeRakhNw7Bg2rHv2
	SV9AtkIFWwT/0eRMuu3scPv4pm58nfqkGjR2TIIVgobwkkWs8xhGAy1BAzNEJwPJ+tkCwveG+s/
	J054la0E9m2etEjNU7UYDZZf0FsqbVd8XieQMSHYKhEXipmdAzhXMEcWp0dJ5iwsqWlkkZv4j9v
	mCc95YWiqy626Lg+0dsoofdry4fidcoynNzHe5H/AbEr8JP4mRg3F5v9TNA3Q+0xZ2dz4LYvRFD
	mpw==
X-Received: by 2002:a05:6000:1845:b0:4f1:4df7:5270 with SMTP id ffacd0b85a97d-4f14df752f4mr18695909f8f.32.1798394502087;
        Sun, 27 Dec 2026 10:01:42 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm36512791f8f.13.2026.12.27.10.01.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:01:41 -0800 (PST)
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
Subject: [PATCH v9 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Sun, 27 Dec 2026 19:01:38 +0100
Message-ID: <20261227180139.1786983-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261227180139.1786983-1-mehmet.fide@gmail.com>
References: <20261227180139.1786983-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_100144_209334_5F2D8A2F 
X-CRM114-Status: GOOD (  18.34  )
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

An interrupt handler that runs late, as a thread or on another CPU, can
set i2c_imx->i2csr after the next transfer has cleared it. That transfer
then finds IIF set and returns before its byte is sent.

End a transfer under the handler's lock, with the interrupt disabled and
cleared and the controller marked idle, so that a late handler does
nothing.

Fixes: aa11e38ce6fe ("i2c: iMX/MXC support")
Cc: stable@vger.kernel.org # v6.13+
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 60 ++++++++++++++++++++++++++----------
 1 file changed, 43 insertions(+), 17 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..d541c4e4f7cb 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -225,6 +225,7 @@ struct imx_i2c_dma {
 };
 
 enum imx_i2c_state {
+	IMX_I2C_STATE_IDLE,
 	IMX_I2C_STATE_DONE,
 	IMX_I2C_STATE_FAILED,
 	IMX_I2C_STATE_WRITE,
@@ -262,7 +263,7 @@ struct imx_i2c_struct {
 
 	bool			multi_master;
 
-	/* For checking slave events. */
+	/* For slave events, the interrupt handler and the end of a transfer. */
 	spinlock_t     slave_lock;
 	struct hrtimer slave_timer;
 };
@@ -737,23 +738,46 @@ static int i2c_imx_start(struct imx_i2c_struct *i2c_imx, bool atomic)
 		temp &= ~I2CR_IIEN; /* Disable interrupt */
 
 	temp &= ~I2CR_DMAEN;
+	i2c_imx_clear_irq(i2c_imx, I2SR_IIF);
 	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
 	return result;
 }
 
-static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
+static void i2c_imx_end_xfer(struct imx_i2c_struct *i2c_imx)
 {
-	unsigned int temp = 0;
+	unsigned int temp;
 
+	temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 	if (!i2c_imx->stopped) {
 		/* Stop I2C transaction */
-		temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 		if (!(temp & I2CR_MSTA))
 			i2c_imx->stopped = 1;
 		temp &= ~(I2CR_MSTA | I2CR_MTX);
 		if (i2c_imx->dma)
 			temp &= ~I2CR_DMAEN;
-		imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
+	}
+	temp &= ~I2CR_IIEN;
+	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
+	i2c_imx_clear_irq(i2c_imx, I2SR_IIF);
+	i2c_imx->state = IMX_I2C_STATE_IDLE;
+}
+
+static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
+{
+	unsigned int temp = 0;
+
+	if (atomic) {
+		i2c_imx_end_xfer(i2c_imx);
+	} else {
+		/*
+		 * The interrupt handler runs under this lock: from here on it
+		 * finds the interrupt of this transfer disabled and cleared
+		 * and an idle controller. i2c_imx_slave_init() enables the
+		 * interrupt again for a registered slave. An atomic transfer
+		 * has its interrupt disabled and needs no lock.
+		 */
+		scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
+			i2c_imx_end_xfer(i2c_imx);
 	}
 	if (is_imx1_i2c(i2c_imx)) {
 		/*
@@ -1121,6 +1145,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	 * the ISR, SMBus devices may timeout, leading to a bus error.
 	 */
 	switch (i2c_imx->state) {
+	case IMX_I2C_STATE_IDLE:
+		break;
+
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
 		wake_up(&i2c_imx->queue);
@@ -1172,22 +1199,21 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 	struct imx_i2c_struct *i2c_imx = dev_id;
 	unsigned int ctl, status;
 
-	scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock) {
-		status = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2SR);
-		ctl = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
+	guard(spinlock_irqsave)(&i2c_imx->slave_lock);
 
-		if (!(status & I2SR_IIF))
-			return IRQ_NONE;
+	status = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2SR);
+	ctl = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 
-		i2c_imx_clear_irq(i2c_imx, I2SR_IIF);
+	if (!(status & I2SR_IIF))
+		return IRQ_NONE;
 
-		if (i2c_imx->slave) {
-			if (!(ctl & I2CR_MSTA))
-				return i2c_imx_slave_handle(i2c_imx,
-							    status, ctl);
+	i2c_imx_clear_irq(i2c_imx, I2SR_IIF);
 
-			i2c_imx_slave_finish_op(i2c_imx);
-		}
+	if (i2c_imx->slave) {
+		if (!(ctl & I2CR_MSTA))
+			return i2c_imx_slave_handle(i2c_imx, status, ctl);
+
+		i2c_imx_slave_finish_op(i2c_imx);
 	}
 
 	return i2c_imx_master_isr(i2c_imx, status);
-- 
2.56.0


