Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB3D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 00:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dBeNAPs7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bm1UFng4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qFxtXmJP3re2jszJ7vsvkeVsQI+/r44n9TnTSqWsmPs=; b=dBeNAPs7DzJhIp
	Xsdq5B4MZzNcRvEHEZJVULMJG6eA0pcyeHgu//wmXIG5o8x1EeGynYhEXees9G9FcXXXam2uNIhAn
	uPA6I5/6yMpYNZ79RAQPPKGowbpsJb3iFbXufTi6NSd+e2/EDT29wFI9OvNr/30mF0A9T2z9F3UVd
	uGNrjyvlRxi+1wvBGos1gqc/RNBuVUcNs6twGPAWJ3WTOQGdEKJvO0V9Mv+l6qBInqAp11q0rPXCd
	4CtDqYJgX2bCo8ZWNpD8htgHhwUHIzN7dxgcklxAcx/YA/Fkcyg9Kulq/8tY/IamlX2hSPkSOn/7u
	o5ItYzJMwl10Mfi998zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBEI-00000002Ggp-3BET;
	Sat, 12 Dec 2026 00:44:51 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBED-00000002Gdp-1ru5
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 00:44:46 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bc309cb7afso4873455e9.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 16:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797036283; x=1797641083; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qFxtXmJP3re2jszJ7vsvkeVsQI+/r44n9TnTSqWsmPs=;
        b=Bm1UFng4yQZX+KMKm4DIcdVxnBtRFPEHo7eP9E6McozqZ2SCg1f9iXFFm7crGzkXl3
         RjnxAKp0gAd6aXn1Mr4llxX0vRA1awTRrZheM1iB1ClVTxCabaWO2TG6DB8iuchMYe0m
         2X86oHWo9uVgB6qrQNTJtroDz9+rZGSEY1Lyt6DeG7MqZDU8ac4GD1rDPDYYcXWfW53K
         y5ayz6+FbYSavvoEOw3Mu9s8jEfq374aS6NsoYY+OkY+qMEJeJmNyOv6uz6anQHqIxI7
         A6xqpBjRa9Yqr502lq7gFta+matoxy1i9iCFtamh7YuRk8gN4E56KCl1s2PPQV7X7Raj
         7ioA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036283; x=1797641083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qFxtXmJP3re2jszJ7vsvkeVsQI+/r44n9TnTSqWsmPs=;
        b=P01OKumBlHi1roEBaeLuwjEGB27jaTRyuhuHj6jBtUYkomhVO1Nafrej+qUVEp6/HR
         z5EAOSENSJChUrbAlrKAMAQKDwQw5kTLMjckzSt+vnbWelRXf6gXfUyeql3xHRaOBzgK
         lyF/+mEAxsGdyDAh97C3cx2w0g/AARdbbuu5LJq+7633Fr7fQIWwnQmupsL4td6qcgLI
         OR+5/GakTG0fXer001+tHq75Txrf93iERnFBYxI2Oadmt2yGZTOhGCPDLDj7O0jAgxI6
         +gGo2369mOJVr2ycLS7iXVMbcf3C2+f9YF16ByKoxQa+veRAo4SaYC2IBUVfkwk7nH71
         4f2A==
X-Forwarded-Encrypted: i=1; AL+hErFZjeP7KR1c6mB04LDPhc580o96oJtjMyue8wNjkXuqUM410/h8n6FvBllln2kQTVGUgAznunypQPxPnJHdpN3f@lists.infradead.org
X-Gm-Message-State: APuU4Z/uoQYy475vvyWmfmF6SKYYRFllf1GGdzrXEOaIzTVDuvOScwrw
	PRzqQHTih3thx1mjkc74wUH/dNNrLzQR/1cSJHlR1XEUBO560RNqm4Q=
X-Gm-Gg: AZFdTZdFB63Taa0cXI2hSxEp4Ac8TSxbMqvJofR77n4mOw5Wagrk0Qlcn79rbHjkLwZ
	i/YZ5shXOcu1EpdBY7ZQhkDa2pahjGNu5vPw7NHISrbQSLjRkV7/nVXoyLM4daVkfr7kkAPLCYP
	KUjDZ6x7hPJryOeg8XlRHBkYV0nCOn1DkYp65a4ckPdMC0w/XbF062a1Eeg2lIpD5U0HR2PgQip
	PEuuNc7/VBQOQHWIRJT7DnxMzJD06WNQ2q/Ruf7GkQINH8qlOyqSK38k7K0x5YDEpqIA7OxUp0R
	hVoPT5j41/8ZmJQLeuc20Ou8F2odOEQUb9W472JvMRHfsc429tIe5n5pvVrXKG0F3cvFtoevrO8
	AL8I9fUAP7NZ/0p8EEH7nbgOV9eXjscXxgUvS+Ug8Q1hJVSKQQvfcYbx1K6NJa20MBEncXKhcmZ
	5T6uEgQpJiEVeIbN7bqpQg1B3rj+jS2eQIfT5PCrmsiJXo0/3lk4vMaDyQRpD4nzuNy6jV5P90U
	5lGNiLOHcV/47IKhktZMHzAyYWC4QH0AERntV584g6JwHonEouLkuHzoDra0y9TnNPdt8JRGgY0
	Kd6ScMtQBUtluyt8ZFMnmbZnKPABEsDSY4tcUVEkm4H9q21dcMxbYmM2mKEadW8mXZzm/9orb3y
	J55QZyMQU/JMzVDqZ
X-Received: by 2002:a05:600c:468a:b0:4bc:2553:87af with SMTP id 5b1f17b1804b1-4bc34d7e6cbmr401885e9.33.1797036283493;
        Fri, 11 Dec 2026 16:44:43 -0800 (PST)
Received: from gm-5411 ([193.207.133.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm9159988f8f.28.2026.12.11.16.44.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:44:43 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Qii Wang <qii.wang@mediatek.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Eddie Huang <eddie.huang@mediatek.com>,
	Wolfram Sang <wsa@kernel.org>,
	Liguo Zhang <liguo.zhang@mediatek.com>,
	Xudong Chen <xudong.chen@mediatek.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Jun Gao <jun.gao@mediatek.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 3/4] i2c: mediatek: reset hardware before unmapping and freeing DMA buffers
Date: Sat, 12 Dec 2026 01:44:15 +0100
Message-ID: <20261212004418.25588-4-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
References: <20261212004418.25588-1-gianfranco.mariotti94@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_164445_527600_4B316801 
X-CRM114-Status: GOOD (  14.80  )
X-Spam-Score: -1.9 (-)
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In mtk_i2c_do_transfer(), dma_unmap_single() and
i2c_put_dma_safe_msg_buf() are called before checking for transfer
timeouts or ACK errors and before mtk_i2c_init_hw() resets the I2C and
APDMA engines. On a stalled or NACKed transfer, the live APDMA engine
remains pointed at an unmapped and kfree()'d bounce buffer until
mtk_i2c_init_hw() runs; in addition, passing xferred = true
unconditionally overwrites caller read buffers on failed transfers.

Check for timeout and ACK errors and reset the hardware via
mtk_i2c_init_hw() before unmapping DMA and releasing the bounce buffers,
and pass !ret for the xferred argument of i2c_put_dma_safe_msg_buf().

Fixes: ce38815d39ea ("I2C: mediatek: Add driver for MediaTek I2C controller")
Fixes: fc66b39fe36a ("i2c: mediatek: Use DMA safe buffers for i2c transactions")
Cc: stable@vger.kernel.org
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/i2c/busses/i2c-mt65xx.c | 41 +++++++++++++++++----------------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/drivers/i2c/busses/i2c-mt65xx.c b/drivers/i2c/busses/i2c-mt65xx.c
index 45d0d7156d6e9..c276a862c12cb 100644
--- a/drivers/i2c/busses/i2c-mt65xx.c
+++ b/drivers/i2c/busses/i2c-mt65xx.c
@@ -1007,6 +1007,7 @@ static int mtk_i2c_do_transfer(struct mtk_i2c *i2c, struct i2c_msg *msgs,
 	u8 *dma_wr_buf = NULL;
 	dma_addr_t rpaddr = 0;
 	dma_addr_t wpaddr = 0;
+	unsigned long time_left;
 	int ret;
 
 	i2c->irq_stat = 0;
@@ -1194,47 +1195,47 @@ static int mtk_i2c_do_transfer(struct mtk_i2c *i2c, struct i2c_msg *msgs,
 	}
 	mtk_i2c_writew(i2c, start_reg, OFFSET_START);
 
-	ret = wait_for_completion_timeout(&i2c->msg_complete,
-					  i2c->adap.timeout);
+	time_left = wait_for_completion_timeout(&i2c->msg_complete,
+						i2c->adap.timeout);
 
 	/* Clear interrupt mask */
 	mtk_i2c_writew(i2c, ~(restart_flag | I2C_HS_NACKERR | I2C_ACKERR |
 			    I2C_ARB_LOST | I2C_TRANSAC_COMP), OFFSET_INTR_MASK);
 
+	if (time_left == 0) {
+		dev_dbg(i2c->dev, "addr: %x, transfer timeout\n", msgs->addr);
+		i2c_dump_register(i2c);
+		mtk_i2c_init_hw(i2c);
+		ret = -ETIMEDOUT;
+	} else if (i2c->irq_stat & (I2C_HS_NACKERR | I2C_ACKERR)) {
+		dev_dbg(i2c->dev, "addr: %x, transfer ACK error\n", msgs->addr);
+		mtk_i2c_init_hw(i2c);
+		ret = -ENXIO;
+	} else {
+		ret = 0;
+	}
+
 	if (i2c->op == I2C_MASTER_WR) {
 		dma_unmap_single(i2c->dev, wpaddr,
 				 msgs->len, DMA_TO_DEVICE);
 
-		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, true);
+		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, !ret);
 	} else if (i2c->op == I2C_MASTER_RD) {
 		dma_unmap_single(i2c->dev, rpaddr,
 				 msgs->len, DMA_FROM_DEVICE);
 
-		i2c_put_dma_safe_msg_buf(dma_rd_buf, msgs, true);
+		i2c_put_dma_safe_msg_buf(dma_rd_buf, msgs, !ret);
 	} else {
 		dma_unmap_single(i2c->dev, wpaddr, msgs->len,
 				 DMA_TO_DEVICE);
 		dma_unmap_single(i2c->dev, rpaddr, (msgs + 1)->len,
 				 DMA_FROM_DEVICE);
 
-		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, true);
-		i2c_put_dma_safe_msg_buf(dma_rd_buf, (msgs + 1), true);
+		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, !ret);
+		i2c_put_dma_safe_msg_buf(dma_rd_buf, (msgs + 1), !ret);
 	}
 
-	if (ret == 0) {
-		dev_dbg(i2c->dev, "addr: %x, transfer timeout\n", msgs->addr);
-		i2c_dump_register(i2c);
-		mtk_i2c_init_hw(i2c);
-		return -ETIMEDOUT;
-	}
-
-	if (i2c->irq_stat & (I2C_HS_NACKERR | I2C_ACKERR)) {
-		dev_dbg(i2c->dev, "addr: %x, transfer ACK error\n", msgs->addr);
-		mtk_i2c_init_hw(i2c);
-		return -ENXIO;
-	}
-
-	return 0;
+	return ret;
 }
 
 static int mtk_i2c_transfer(struct i2c_adapter *adap,
-- 
2.25.1


