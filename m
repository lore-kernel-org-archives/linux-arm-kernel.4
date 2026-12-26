Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84289606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 16:23:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0lXhdwNN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lK+U6Iw4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=; b=0lXhdwNNRtcbBq
	s3ATYFdPAaovUippOUipcghANvdik7BW5Cm50M575dYVDirIgtEQq9aW6Tz3ud6hE/gU/0LeD+/ga
	0cK7Mvl4GbrAVw974tLbQbg8UXdPLHC7oE+ndnaj0uDMrlGv/a8w+tPlheh3uo5VZxQqA7ZdA0Ahi
	sEH1yBI2yiFd2HtzyQ6TwrXOfxLsqAvXTrl0vEhKFIqL7k57VrcfQiC6VJP+uZbNHI/jEGB18k6iY
	5dRZQWSind0O5GeRDQ0dEgnT3sIHNdxDtUh8moRPTCZUpu5IGHqyhuP1tgxHvOyP0Zh4hjWHNM8wx
	CXcvea7vfMV349ljxOIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhUXy-0000000HZvC-1LaT;
	Sat, 26 Dec 2026 16:23:06 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhUXW-0000000HZoE-0Bsn
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 16:22:43 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso28930445e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 08:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798302156; x=1798906956; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
        b=lK+U6Iw4YNLhYa4PSrDCQWGFLgMRlymT4erqQ3urJ3V8Nq3dk/vVmKYpVbjQNNaHYs
         PqggKRYLQGnCKVdryizV2xxunRxIX/Q7E216VSEZaoNiRltk58GybiE7foucoiU61E+S
         fiBoILSWsihwvwM5udJ36Cka5PGoQjjIh3lLRxGgzu2kREAP7mqCTDcj0VHrPGu7Xt1l
         fbpQGlgeXRZ9qRmYr83WLePWD2wMQ1UnkWeDME1LHtaOY0cpCZs4bvOfATWfRxs1+RMS
         gUU/8Bjl0i37ltox9/JU3W7Up7EnDIySmRkn3IJY4YcO2t+fLHDnmTQJ4LJxBadaZt2H
         NKZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798302156; x=1798906956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
        b=uAy8bs9QOURZIl8aB/28Eo2F1omE7FmT/n5CkQbQU1Iu/xbreuY0zVXZ0asdXz7+Z8
         IssyHs7eDYGp/XbByo/zEUVqYPeVFyz99YkufSAy4I1Xscc6fRrAW3YsXse6TESWP45/
         ykVuEAFCfDwslo0r7L87kK7MkydvoYyRQTZpcdJHEWmuIKP9ROvUzrbQV5bTsrTmxX9E
         T9TdTJX1oT6x3w/D6X05iknwdYe13LjbJTFn9+zfbX6qdu/IqAElenW3jkU05P7wcn4l
         FPcEREPqsT8iK8d9qe+26WBJyUFxrST27Mb0fuYxxzK8jV89WXwaweXdO9zT9AalTnaF
         gMSA==
X-Forwarded-Encrypted: i=1; AL+hErGV12FM0dwqXos9gVTOnTN+5v4pvNjo60tGbMHNC+iI3UrBvI6iLhOJow4hNnWCEDXJkp6952u+d7xNKgn5k4Xq@lists.infradead.org
X-Gm-Message-State: AB4q+uE7g1usOfrsuzim4Y2q9mzYhTTQgcKufmdOdB8n+1RLhuigtqx+
	ZMrxycXhuccGUeGoFi45T3Zw1pl4IYGFm74SDII4MspyGPxMUZiK6GMM
X-Gm-Gg: AZFdTZep6P/mwJ7YESA/dLYiDEl849FTbGPSi8reSVbC/60YPICpMpvx1KmVhliDZec
	dPEuz9kKQv3oAJ2qen0RTkr8uo3xleiZhSs2eH2kllsRLBTEUJaI3h2HTQ3TFKJ6h0rvMFbVBsx
	IYg1Ris3eskXeeD2JcBQ1ABhm8undqHQ612qbjOhtnKUvMWg9lkjjxXHbuHDOI1KqDISuIRcRgy
	+uYhVQJyJMnwIKw98CcrmY7h49Izobos7tRznklJW17YC41gboBY6WLBB603Ha75YJClD9GijG7
	uFiBX5vir8KrUIrdhxtsKVaP5IG4quSpREXRKwB6uJ4XqNhkzxpJzMbnBXp1uB2GfF3wG0gRWYv
	jJDpbwhyZ46GeSXt26g1IzpVyhbO9XVh7AJjGZnwU0quxivSRlzmJFxp7L8q/kdECEvuz24AdgR
	YOxAeMoPifo+nNugH71/Q4mVe7XoHWanimDxWNykTpoQlb9WlB3nXHdwr5MO2JG6ACqsMmVXUOR
	TLkG/TRmjqDnu99N+aV1lAfC2qxtyKqxntGHtyHkMqKmCK3/PVnyeuhrqFZvY8rkRi8DDnvE8ow
	a6pXdOsLmVD37pqbrOSNPkyxNJgEj6PYgmoQnPIcEDSkOqaoYJC6jF0few==
X-Received: by 2002:a05:600c:3e19:b0:4bd:b783:56d8 with SMTP id 5b1f17b1804b1-4bdcf8b913bmr234067085e9.26.1798302156199;
        Sat, 26 Dec 2026 08:22:36 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm604486795e9.13.2026.12.26.08.22.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:22:34 -0800 (PST)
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
Subject: [PATCH v8 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Sat, 26 Dec 2026 17:22:30 +0100
Message-ID: <20261226162231.1483233-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261226162231.1483233-1-mehmet.fide@gmail.com>
References: <20261226162231.1483233-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_082238_265684_139C68C9 
X-CRM114-Status: GOOD (  18.24  )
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


