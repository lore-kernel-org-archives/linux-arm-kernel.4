Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00993606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1r4oVzqu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LYuBVVHC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/sewwnVx9bayrQWuORGchRsICpDsJ14wu2H0AzKRaBw=; b=1r4oVzqujwud9g
	udnYECc6IeE8WkNxAerVNrEg+r2WGPWBZ0cge1kqOXDvxCyyts5aHZxIBlOV8tfivOQ+GAh7kY959
	JRGJCNHqkW2gES3gtUr9YDVcLl9atZzPrsA2bnoIfUqYzg1AzxEMQSbWbmYdf2+if3gaRWnSi3QL4
	nlxAl37SN/9Keb0qSXJIDa8ofsFqPYX/nptIYirsp3CPsHPvKPY8wFMt+z0eOzfpM5d6zCBqwMf0R
	AQm48kngoIUI+v3a5lFCD4Z4Qg4N/oH5JStBXG4fOysTM63Ir3AU4DXlwuuzC7RBTCtS/7kl37Y6d
	1mYwYy6YnsEwcGp+pNsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmkY-0000000DUMX-3kcJ;
	Wed, 16 Dec 2026 11:00:46 +0000
Received: from mail-ej2-x03.google.com ([2a00:1450:4864:34::3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmkT-0000000DUKL-0FuY
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:00:42 +0000
Received: by mail-ej2-x03.google.com with SMTP id a640c23a62f3a-c5655389e78so86464666b.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418839; x=1798023639; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/sewwnVx9bayrQWuORGchRsICpDsJ14wu2H0AzKRaBw=;
        b=LYuBVVHCSngcMM75VUuFjLlspposKtUSobi7JYWR1zP/KVQy659o88jxS5VB3tc5yd
         lFUqxTB6gPBnr2NPvIgYKiobo12ecHgXSxfML/NBT0Ae6XvIWILqBKUslVnTeegDYrTL
         aRBfntmlMCAkBE97y/sny0XPMdyfn8sGNykt8oGM9//c+qlqptoYQVsD+6gy6lpfTnry
         Lazs9cRwDB2g0kMhgWaplO2+ea3VSHuG8Dq44ckTktOYK1dTcI7ZbkrXgKehL3mEPwFK
         O0sZbgZ8OdAm2xpbQtoNxBFQHeq4BQVJImqKVyoUsqWofK+idefsUqlIV1A7O+wNum1Y
         lJYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418839; x=1798023639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/sewwnVx9bayrQWuORGchRsICpDsJ14wu2H0AzKRaBw=;
        b=Xp53hmx6Kz5IDzr+2wAHWy3NyPDaVZsLnf5irmkVpDOjVxkIISb2zPFC9WBkGkVo9W
         +7DBFrjkkWqG3JDwjI5CTA1ebpm47gIN45UkwTIcv0DUYlR4Fu8a/RkY3M0HHckzXLto
         VHqNtSWuoJBnhuetVn8h9Gm6ShDZq9Nk5HnYmbe7nYJ8OiaYDx9FGIUxLCf9TRSIgGOu
         kP8EsOofarGbArN1uXTMLYyJ4fk0ZD9uCWftXgCNT0TquwDMLSvK9UV7g8vIq1wO2L3B
         b4fKhMSkdwGxg2IqkPeiKLvqHLs0UEPFyC/Ee35c4z6+qh5taDQeEpJhr/s4UzMpgm+L
         dbPg==
X-Gm-Message-State: AB4q+uGCEMtq/kW+aUh+eSXeKTwO7LXNqgVwoVtev+yPdF6RXnHL7evE
	oFxPeDMlzzcMcm5XqxO38OGJt9GUID3aQedI0p6l/JZj1I1nDUBI0O7w
X-Gm-Gg: AZFdTZeiaXvZjt9D7wcc7p2JTmjR9oCAGjwDGaW3GDrKF8uw0Zuin0TzgvBkZUfj2Hp
	/mCm0YlRz5pKIrur9UGNO0LzUDQck/Kkr5r1BYv5UppgsPmWsLtMhDmGDF9iAem/eOpuIvFIa2p
	EXyZWED0lKUEUp1TEuv0nUFQvfwjQMpb+BSjx4ArihpxrqsR4MbwKYKDRYFE0Y8oUgX2g++WjCr
	cEksyUR3Of0Gq5Bh53teEekcHhG/SgQJvGFhvEbadTv3h6hN8yrn850w82uaI6Y+US9Kzfj66Gq
	K1r4iirO1DMXZM8Qz2EO/n6vnsQGGqW38l2KdFzzqrIwfKaeGBev6csosgEWBGwOrBH9BwG6B6n
	E1xr20rwCMdGXAk3Cb229CUbmdYOkvdovw2UaGwdngp83evKECdD0y83EPqaKKABXqjN2z0HRcg
	MUkbEArJKc34Fhtc0hG0qfpeNBBNaJqzR+m6HsQuXeIz1tsftIt30+CG5rliwrNggVxFCv3VtM9
	fhawT/2OaFu4uOqS/Vnka2fNYkoH62bp5NPZ8z9pF+C0ONbXjPdGMyv/efnH2BqGHssAnX6s1Lf
	FFzwBdb6BT5qeSM0FJznADRDj9xIL3qhi4ccRz1re+o5oaRgDmbJ7K2qbnhh1RnB9x/0vrfUixY
	+ugrU9B2wFc+WkC3PtSlwbmvC2bAo87k3Zp6NJ5IPUEyVkyjOYUlBoX5nh98dSnCpq7ZZ+PgEpE
	g+
X-Received: by 2002:a17:907:843:b0:c55:5de2:9e3f with SMTP id a640c23a62f3a-c566e443f92mr226460266b.17.1797418838449;
        Wed, 16 Dec 2026 03:00:38 -0800 (PST)
Received: from thi-server.fritz.box (dslb-092-076-092-047.092.076.pools.vodafone-ip.de. [92.76.92.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ec3sm69020966b.73.2026.12.16.03.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:00:37 -0800 (PST)
From: Thilo Zirnstein <thi.zirnstein@gmail.com>
To: michal.simek@amd.com,
	andi.shyti@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thilo Zirnstein <thi.zirnstein@gmail.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Subject: [PATCH v5 1/2] i2c: i2c-xiic: fix clearing of bnb irq
Date: Wed, 16 Dec 2026 12:00:31 +0100
Message-ID: <20261216110032.351321-2-thi.zirnstein@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216110032.351321-1-thi.zirnstein@gmail.com>
References: <20261216110032.351321-1-thi.zirnstein@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_030041_134211_6D8F9C87 
X-CRM114-Status: GOOD (  18.49  )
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

Add a function to clear the bnb bit. It waits until all preconditions
are met before clearing the bit, or times out. The maximum timeout
is set to the minimum I2C start-condition hold time in standard mode,
which is the upper bound for when the bnb bit should become set.

Reviewed-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Signed-off-by: Thilo Zirnstein <thi.zirnstein@gmail.com>
---
 drivers/i2c/busses/i2c-xiic.c | 40 ++++++++++++++++++++++++++++-------
 1 file changed, 32 insertions(+), 8 deletions(-)

diff --git a/drivers/i2c/busses/i2c-xiic.c b/drivers/i2c/busses/i2c-xiic.c
index ab7916745ad3..6f4128e3d1ae 100644
--- a/drivers/i2c/busses/i2c-xiic.c
+++ b/drivers/i2c/busses/i2c-xiic.c
@@ -233,6 +233,8 @@ static const struct timing_regs timing_reg_values[] = {
 #define XIIC_RESET_MASK             0xAUL
 
 #define XIIC_PM_TIMEOUT		1000	/* ms */
+/* timeout waiting for bus busy */
+#define XIIC_BB_TIMEOUT_US	4
 /* timeout waiting for the controller to respond */
 #define XIIC_I2C_TIMEOUT	(msecs_to_jiffies(1000))
 /* timeout waiting for the controller finish transfers */
@@ -394,6 +396,30 @@ static int xiic_wait_tx_empty(struct xiic_i2c *i2c)
 	return 0;
 }
 
+static void xiic_clear_en_bnb(struct xiic_i2c *i2c)
+{
+	u8 sr = 0, isr = 0;
+	int ret;
+
+	isr = xiic_getreg8(i2c, XIIC_IISR_OFFSET);
+	if (!(isr & XIIC_INTR_BNB_MASK)) {
+		xiic_irq_en(i2c, XIIC_INTR_BNB_MASK);
+		return;
+	}
+
+	ret = read_poll_timeout_atomic(xiic_getreg8, sr,
+			sr & XIIC_SR_BUS_BUSY_MASK, 1, XIIC_BB_TIMEOUT_US, 0,
+			i2c, XIIC_SR_REG_OFFSET);
+
+	if (ret) {
+		dev_err(i2c->dev, "Failed to clear bnb\n");
+		return;
+	}
+
+	xiic_setreg8(i2c, XIIC_IISR_OFFSET, XIIC_INTR_BNB_MASK);
+	xiic_irq_en(i2c, XIIC_INTR_BNB_MASK);
+}
+
 /**
  * xiic_setclk - Sets the configured clock rate
  * @i2c: Pointer to the xiic device structure
@@ -883,9 +909,6 @@ static irqreturn_t xiic_process(int irq, void *dev_id)
 	}
 
 	if (pend & XIIC_INTR_BNB_MASK) {
-		/* IIC bus has transitioned to not busy */
-		clr |= XIIC_INTR_BNB_MASK;
-
 		/* The bus is not busy, disable BusNotBusy interrupt */
 		xiic_irq_dis(i2c, XIIC_INTR_BNB_MASK);
 
@@ -1030,7 +1053,7 @@ static void xiic_start_recv(struct xiic_i2c *i2c)
 
 		xiic_setreg16(i2c, XIIC_DTR_REG_OFFSET, val);
 
-		xiic_irq_clr_en(i2c, XIIC_INTR_BNB_MASK);
+		xiic_clear_en_bnb(i2c);
 	} else {
 		/*
 		 * If previous message is Tx, make sure that Tx FIFO is empty
@@ -1097,7 +1120,7 @@ static void xiic_start_recv(struct xiic_i2c *i2c)
 
 	if (i2c->nmsgs == 1)
 		/* very last, enable bus not busy as well */
-		xiic_irq_clr_en(i2c, XIIC_INTR_BNB_MASK);
+		xiic_clear_en_bnb(i2c);
 
 	/* the message is tx:ed */
 	i2c->tx_pos = msg->len;
@@ -1181,11 +1204,11 @@ static void xiic_start_send(struct xiic_i2c *i2c)
 		/* Clear any pending Tx empty, Tx Error and then enable them */
 		xiic_irq_clr_en(i2c, XIIC_INTR_TX_EMPTY_MASK |
 				XIIC_INTR_TX_ERROR_MASK |
-				XIIC_INTR_BNB_MASK |
 				((i2c->nmsgs > 1 || xiic_tx_space(i2c)) ?
 				XIIC_INTR_TX_HALF_MASK : 0));
 
 		xiic_fill_tx_fifo(i2c);
+		xiic_clear_en_bnb(i2c);
 	} else {
 		/*
 		 * If previous message is Tx, make sure that Tx FIFO is empty
@@ -1227,8 +1250,9 @@ static void xiic_start_send(struct xiic_i2c *i2c)
 
 		/* Clear any pending Tx empty, Tx Error and then enable them */
 		xiic_irq_clr_en(i2c, XIIC_INTR_TX_EMPTY_MASK |
-				XIIC_INTR_TX_ERROR_MASK |
-				XIIC_INTR_BNB_MASK);
+				XIIC_INTR_TX_ERROR_MASK);
+
+		xiic_clear_en_bnb(i2c);
 	}
 
 	i2c->prev_msg_tx = true;
-- 
2.43.0


