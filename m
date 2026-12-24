Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5960606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 15:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ITubgDtL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+Gjts68
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gkeZUgFf0wAxibO8XoMA2xsxpLGVY0busSp+AZSayfA=; b=ITubgDtLsPrCUF
	VP30+0K1Xc7WXYbkmjEvcHBknU6EQa3U6Gs97B5TeZsw2ZpouUCT66zHxpb0lVzNkRfFYmKOEQAJc
	/aSdaKzW/fk87iq1SjbjugdFniCUmQAn1sL6myWrkV90qhTdCBOrBUwbpHTS4fhbL8o9zVUZvGiUs
	rIldjL7hbPNI6Q1z7wmVgI3IiO6oUxC64vS4rGjtYdpqsPdH6HflmYm2td0AL5PE2MSgNFN+DWT1w
	WlpNQ0BhorEncLwKBmuUJ20GYBHcesSo03oL38cEt6oDZxNof+GrFbttbSupU9liuw/VuKsgmReXQ
	/9Y0oVLksa1kY4lxYrOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkr4-0000000FMgz-1R6h;
	Thu, 24 Dec 2026 15:35:46 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkqz-0000000FMeq-3HNR
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 15:35:44 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4efb90d8790so1905023f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 07:35:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126540; x=1798731340; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gkeZUgFf0wAxibO8XoMA2xsxpLGVY0busSp+AZSayfA=;
        b=L+Gjts68OaFIYeGnz9mxmkC33CaUv0s32CCJ7DXDFm90EVVQLhyAnoPc8fGPLkxq1o
         Gh0N9LNoO3mfYZJ0xT8RziZOKk6PAxLz7FWS4n9nkHr6ugkApLjB29cofzbwFZ7b/MRU
         wILADkToqJTF02odxvr1M+cwu8/77cP/M2q9V9yFP+8aNspOzSoXZbal4aB+NYMO01zm
         3sby1mtBuxaeSPW8E0AaUsR5ZT9pSD+VIUwgvnUC3zwB9AOl+lxIdpzsd+xjjOu8X7Yq
         m7n3b6GSlDwYkjekQsw0lP1sA5mhZqeZQ9Seq72XQUPV1NICWKuo5wU9sgIIgFHZuQ0+
         BywA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126540; x=1798731340;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gkeZUgFf0wAxibO8XoMA2xsxpLGVY0busSp+AZSayfA=;
        b=qZhrFgVFCqvDsJxbiSUhYAbwCxqbSqQ7ssyhmZr9ikYjeqXLndJMzpvp9lmkpzxzCE
         OkO7WKRYduNKlJSvEJAGwU/3T35qwo2283YWH6OBJa/pOE1cZcA82aRL7TDaB9+zYrze
         iMH9PecqZcaZrLIsEJKEO7lR8Wt7r5ekRiMRxp+167vq1FeAJyC08ynmH3vrHDRr0J3f
         MilP7bBnG9rPPOm7TcqkfPebml4ftCWsL+q5iW13yy8fLGTYOCFrzbfFR5+yvHgXg3eZ
         g3UC9pG2iepKbaJAM1fwmjvC1worQl1fjLEvu0QaNneB2hOQRmkqDagD64YS3XJ4Kzwo
         KjUg==
X-Forwarded-Encrypted: i=1; AL+hErHQ7b4Lophb5JCyXgcXpB7M/bFvaWI8fuhWVceDz+XyqAwlYTZrUo1fR7OQGScshAZPXTk9W/l06go2svn0Yyn4@lists.infradead.org
X-Gm-Message-State: AB4q+uFoz46P0qiZJYoGU4K1zA/+WpzPxBVPNmQ5gIoAI2UVQRDIBSLS
	AYZsixYXvDkt9JKGFVKtcVd2NErB72fBg5NM1VzfMo3IfmZv+r/ew3ZF
X-Gm-Gg: AZFdTZcT9jANf5LD4v70QNuq8mF+2gDvGIwWze6SrtyIWTrj+rbI0hG25uukYzJP1nS
	NQDswuSopvqSvH45/de6rJi3oDyqt2o30AVHii0WPXYCS3QCAqGvB6X9e3XzA65fp4AWmrxj4Gq
	zuHZaLTwMOp30fQnStBBnpm6nj4dEy/FUuObR13PjMdKdci+/X5HDIUvpa5ZAe1CCBz/iLkoQZA
	bS9adM6Dkcr9RESY13rXDfn1RwXLpkfHyRV8MCEXTRMKYD99nchko7XamRrviqumDZdQoW/S6C0
	zF65PqQdVSvSlNWKz7/CQEYdzm5aZYpCj3YUslrh3ViXAp/G64nbfKQndl+ZkecV8lCvTVZiuAq
	AcfSwUN0huh+hjpethFkbH9mZoNEcpqas+RcjnAnqtWOuY2ZDSET3a60tglZ/TF27xs5H7pB6jH
	hBOBWJ4zeaQB9ALP7O1SQrOrsmICjDjUXY7YK7Flf2Sx1xdvkuwU+w3iTrz+CNCtu4n1OuXiC5+
	VmKaGcxdu73sZxFsQ1HoH+SHKeyCIWBa7waq4XN48rXsbDmRYPFdZzxa0NJEl0A7qOXLK2sVZ62
	B1S0p0Vh2H7NzbvYx8a90HZlZ9wIY+2178nYnkvFEOC5XGCrE4GesXsJ
X-Received: by 2002:a5d:6608:0:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4f00dc04037mr13490707f8f.23.1798126539879;
        Thu, 24 Dec 2026 07:35:39 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm17846705f8f.41.2026.12.24.07.35.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:35:39 -0800 (PST)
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
Subject: [PATCH v6 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Thu, 24 Dec 2026 16:35:36 +0100
Message-ID: <20261224153537.321345-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261224153537.321345-1-mehmet.fide@gmail.com>
References: <20261224153537.321345-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_073541_942476_A90D91D7 
X-CRM114-Status: GOOD (  19.22  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

An interrupt handler that runs late, as a thread or on another CPU, can
set i2c_imx->i2csr after the next transfer has cleared it. End a transfer
under the handler's lock, interrupt cleared and controller marked idle.

Fixes: ddee1e5c8c39 ("i2c: imx: do not carry the interrupt status over to the next transfer")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 59 ++++++++++++++++++++++++++----------
 1 file changed, 43 insertions(+), 16 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..f7f7f33d9255 100644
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
+	/* For slave events and for the start and the end of a transfer. */
 	spinlock_t     slave_lock;
 	struct hrtimer slave_timer;
 };
@@ -733,17 +734,21 @@ static int i2c_imx_start(struct imx_i2c_struct *i2c_imx, bool atomic)
 		return result;
 
 	temp |= I2CR_IIEN | I2CR_MTX | I2CR_TXAK;
-	if (atomic)
+	if (atomic) {
 		temp &= ~I2CR_IIEN; /* Disable interrupt */
+	} else {
+		scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
+			i2c_imx->state = IMX_I2C_STATE_DONE;
+	}
 
 	temp &= ~I2CR_DMAEN;
 	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
 	return result;
 }
 
-static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
+static void i2c_imx_end_xfer(struct imx_i2c_struct *i2c_imx)
 {
-	unsigned int temp = 0;
+	unsigned int temp;
 
 	if (!i2c_imx->stopped) {
 		/* Stop I2C transaction */
@@ -755,6 +760,26 @@ static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
 			temp &= ~I2CR_DMAEN;
 		imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
 	}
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
+		 * finds no interrupt of this transfer and an idle controller.
+		 * An atomic transfer has its interrupt disabled and needs no
+		 * lock.
+		 */
+		scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
+			i2c_imx_end_xfer(i2c_imx);
+	}
 	if (is_imx1_i2c(i2c_imx)) {
 		/*
 		 * This delay caused by an i.MXL hardware bug.
@@ -1121,6 +1146,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	 * the ISR, SMBus devices may timeout, leading to a bus error.
 	 */
 	switch (i2c_imx->state) {
+	case IMX_I2C_STATE_IDLE:
+		break;
+
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
 		wake_up(&i2c_imx->queue);
@@ -1172,22 +1200,21 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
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


