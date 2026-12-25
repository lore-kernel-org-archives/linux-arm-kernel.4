Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E96E606A323
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 10:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rmwpZ5wb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k5KskZMm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8+93aNCcyuF/qa+LcNTXFEtOp3ok7J0bziZ87ZDW5XQ=; b=rmwpZ5wbRYMiiy
	JZiLk54+meEqL8/5Il3mB1ivstkesg5VsWEedvkc3YY7+/gekTRmfl5bmNd8eAdaCHQ/KiqPSbCoI
	M0O/RezBvkLbTHs/RP0kUmIzFnIFgrhgS2Afw6MQSHcHcILyCjHH6gEEB6NpLH7+7ks+1Yaxg9Nyl
	lgvfZDpGNncyce585jr11wbZoHfoLdF4CAioA8b0SZeuAGDCz9a2OFWuIg5WGXgcWWmaQoeFbWPHo
	P7X2TWkOIj+KcnxDBo+G4Zuzdz3Fnn/zD5JVyE4yF44MU3AkTdRMkr5eR+jvQYBhFx+wqinlMM5eX
	0K0UkMApAWkYVGkTCGRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh2k1-0000000GFKb-2NAr;
	Fri, 25 Dec 2026 10:41:41 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh2jy-0000000GFJL-0O24
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 10:41:39 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso317718f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 02:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195296; x=1798800096; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8+93aNCcyuF/qa+LcNTXFEtOp3ok7J0bziZ87ZDW5XQ=;
        b=k5KskZMmauDU+VG2nRg3BWxDB1pUuz+impeH9QgNDn2ne9ATCNxeBga/J9Q2v+O3iR
         viRi2i+idP+g3ahe74F4UM8jL5g34X2f8Zny15uFmcS06WpnbC1jslehGkJPVifsYfWP
         WY66dxjyADUJ+jGt4kKh4loE6lMuKFz1ckzLQBNfQPmZVvoZmHA03/ZBlnl/RxidGIia
         jimhKkWXFlv89QXMGFdxDGzb6Hv5Qw6k3YKYihhf7BFW1GYBoLxzhVufHrdaTLnmpN6g
         omBALMGp8W80Y+DNJa0+UDTFnHpYhAxNoitaxGyt+n7r2e5fIMi3F4Eamhsl9iGKba6N
         axWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195296; x=1798800096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8+93aNCcyuF/qa+LcNTXFEtOp3ok7J0bziZ87ZDW5XQ=;
        b=ziYHKw3l/bAHg7ZE9k9TBHc71l0ndikpXeO/VZmK1o3gybZE5/BN/4DH6ocZJahy6i
         kNSntPrceaO1DHH6VTquP91PtXCU5h2/tMNNsQdNsHBq/eK+xb9i8GMSSqzMvbjZ+Gmj
         XbkXsXGTCvqSV8AZ//nA7cIN0OYJ8GkRX4dbt6++WfKDpKCXMkFnD1VkECM3sCo7gmyl
         FROUGH1FgfaJPnTbLDtX/Pqipg/xIFYKAmp7mHPFPORDOFdartC+Vl5vqg9GyTHs2+Rn
         rf4RydnRoYqAiUQ2FWUcCasPGZplXQpiTdL1vFucwyMB3bhY6XBIRDoEKXRa0yFv2Prt
         S4GA==
X-Forwarded-Encrypted: i=1; AL+hErHpJbXVfat/0eCuxpBSGyOMAR7F7+ibxxMpXbfCqgzzA/eybu0N2PQ7iPWMPHhG4xZDTw4NB4/NnyazeszffdRV@lists.infradead.org
X-Gm-Message-State: AB4q+uG9gwxS5im/e3f/R6mPO6e6OcXQ83fhO6xvp076wqra4+QF+jtT
	zuWFZPMoaT395iJnY+rneSwKR3geoIA2NqSXT97ptBjmgpb2kcjvbe5C
X-Gm-Gg: AZFdTZcrYtSTXWnyFBX3g+E913Ox4Yej6zNoYH+iyJKd4PUAdJfjaxSDT83BlF8AqlQ
	HDe4Ir0cPgGgdBzgqES+D8eGo/Naszj89McO7jBrjkzkat4PLHe4XTTCgeheRm9ReHrWghVw16z
	6wpr1E6YqUEV7svNL+9ShUp8ByaNWlhUikUBtxycMRikRPGWibROp2vzgK1GYCothn7+7JKX9Mh
	Qo9++NFnakxhKr1JgB7T0HDlwZfrHsyuTP5n52tfUTHQ2RiL+Rp2SHGr/AuUbLkLaE8Nw58RLFG
	/1Se4Z4d3TDUqvSzGVaAhxpXQ8w/asB+xnWkdIfWgZDW/Kkxy6eZ/sicEOiOVugwgHvrmHc3mrH
	Cq3xUO9sbdXM+pTHIC34M23hkdgxKw/kWDQxCLr2wcpXvr0ZZ27Ad8KVWVKHLHI1oOEZfGktFdN
	nyO4ab7KZSeTgVloyH2E/lvGv6rSmt8Arpt9PzHpx2QjkHh3RXBPOtmq59QcQhq3b5mgawpu2ZN
	N7MwX6o2B2K9nuH82B80G6mtdGjkosD/eGpPwfjy/ke90TM06U0LnIrs93wwH5C+wLmpWm3Au1x
	+/JDLt9T+P7ccTYIYhvfeTKYI4VKixYI3lwokwWCYyr2nPPdeZQwtCfk
X-Received: by 2002:a05:600d:82e3:b0:4bd:d38b:41fa with SMTP id 5b1f17b1804b1-4bdd38b463dmr181174425e9.24.1798195296148;
        Fri, 25 Dec 2026 02:41:36 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm57155215e9.9.2026.12.25.02.41.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:41:35 -0800 (PST)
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
Subject: [PATCH v7 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Fri, 25 Dec 2026 11:41:32 +0100
Message-ID: <20261225104133.1249134-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261225104133.1249134-1-mehmet.fide@gmail.com>
References: <20261225104133.1249134-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_024138_160236_89B488FC 
X-CRM114-Status: GOOD (  18.00  )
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

End a transfer under the handler's lock, with the interrupt cleared and
the controller marked idle, so that a late handler does nothing.

Fixes: ddee1e5c8c39 ("i2c: imx: do not carry the interrupt status over to the next transfer")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 55 ++++++++++++++++++++++++++----------
 1 file changed, 40 insertions(+), 15 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..d0e2b5d2edbf 100644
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
@@ -737,13 +738,14 @@ static int i2c_imx_start(struct imx_i2c_struct *i2c_imx, bool atomic)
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
 
 	if (!i2c_imx->stopped) {
 		/* Stop I2C transaction */
@@ -755,6 +757,27 @@ static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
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
+		 * finds the pending interrupt of this transfer gone and an
+		 * idle controller. The interrupt stays enabled: a registered
+		 * slave can be addressed as soon as the bus is free. An atomic
+		 * transfer has its interrupt disabled and needs no lock.
+		 */
+		scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
+			i2c_imx_end_xfer(i2c_imx);
+	}
 	if (is_imx1_i2c(i2c_imx)) {
 		/*
 		 * This delay caused by an i.MXL hardware bug.
@@ -1121,6 +1144,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	 * the ISR, SMBus devices may timeout, leading to a bus error.
 	 */
 	switch (i2c_imx->state) {
+	case IMX_I2C_STATE_IDLE:
+		break;
+
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
 		wake_up(&i2c_imx->queue);
@@ -1172,22 +1198,21 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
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


