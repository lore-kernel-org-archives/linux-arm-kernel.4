Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963DF606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jYSrzGdJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pZ/Fl3HW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Hk5xPHp5Z2SCerOUGU3hNhPUlMFd1QCeqgOt9DmPlTg=; b=jYSrzGdJqnRWxI
	jBJg9NculFeffjte/6R/X1XnoLrd9ictykfH/3BDuy+vUL4boCnAcmQPpKjpDL/Qb6CpI6FdNo4hW
	A1ghALsGPc/zHpPOOby6Q0oHvBZ9/wCV5orFyKT0AqPeV5tI+tj3uGDif6b+NFz7oKSCuuzzEbIam
	rwgDTMGXL+WMmm/7Vz6N9FBAoCySYWzCVz+LOzyPxzT73UwXadnkE2oG17X3dG8t/e5I2/Y9Rxm+j
	iUVWJ2wOHlr6Ve0SPSuy+KLp33RuL/7halJ09ktGz+pE4kVgBCmWdzJ/7VVKJI6K1HihsiYIlwwuU
	Un5B11le8MVH3Ncu+wsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmkZ-0000000DUMh-00nv;
	Wed, 16 Dec 2026 11:00:47 +0000
Received: from mail-ed2-x07.google.com ([2a00:1450:4864:33::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmkU-0000000DUKc-0oti
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:00:43 +0000
Received: by mail-ed2-x07.google.com with SMTP id 4fb4d7f45d1cf-6b85f086202so1032226a12.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418840; x=1798023640; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hk5xPHp5Z2SCerOUGU3hNhPUlMFd1QCeqgOt9DmPlTg=;
        b=pZ/Fl3HWIWIgQhiZFCLPBdOlL0tL2sb3wmmmJWd47Eu8d7CvulKHKGPn/LtjEXvh7I
         BlKnA3hWB8wueTmjp0WgvvwqKpJI6ewnwasjfGNmJNjXbenVvHb1Zz8qQPYOU/wAI8jM
         Qgw2zE1smjDZRR5tED1whd8lAhedZYuXrYfV/aHRDkLnzoOJCIB6FVBnKCV1S5xNIv/g
         3vAI4ZRyukboO94eTnmOGZM6c7tXtXz1Z/sekeITDpLu1I7VgR2cp4tuW2aUstyctpmi
         mYMwuvn8IgC4Ji0y88G2+KQ0Mb3iKluseq4OQbmzYfWDJuZGBigebG80CNNUj+Xi74Lx
         CZCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418840; x=1798023640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hk5xPHp5Z2SCerOUGU3hNhPUlMFd1QCeqgOt9DmPlTg=;
        b=Sr4EtxNZ1EOw8BmeWLf5R7YaXbO4FbGE/o6wrUJCdwLjLNB/FeW3/wX8Pxnk0JZiCn
         U4HABTWSZSGepJ3kWBkP+KW/f6IrJDzLCyGFU2deW0IBhVQi+sgeoTTsFthpcYdrrKT/
         wd1ib7RcbAu2g9EmfShHAZ1dPePPzAc4fbLE1WQQx3SKrYv1fToR9Jj/4kpXFeaIJHwc
         KoRyz6r3LC2vjJYgLB2Z4DN1xSL9Fc+pyvwkcGZ00oUPb9Hkb2WQrgKKEyRcK5TmNVKG
         MPNDXNyJWz4AGF/SEhM9ACPx1NHW8fu1PdTPfDFG0OPd5IgX986u7Cu5iG/byraHcIZ7
         2uiw==
X-Gm-Message-State: AB4q+uEE+TlksH9DCbud2caoVQxO+uVXIzj/SwXbjdas21sWXG52RrkI
	PVBhAjX6OU5NZYrtIZ8iqlkD+eFtRDKtnsKWltB+v80Al85AQKJvrT+C
X-Gm-Gg: AZFdTZcUAdSkBX3p+IP51NwxVNar1cU9b2CagURR/RGGpKwEOenqTUuyVFit908hmmY
	zIwsxt4H4QJAaHFHTrUzm35IF6hVlMwyc1iz421P0YE0mPvZuUyaoUUTKxHs3e34hDrFkam15bJ
	xmuzG1CwahNCHSwDvat91EQWWvf7OUOcvk/kwaIHUZpu/ZYDHs8DEe1lrky15OEJGgqIvDCu1cc
	F4perYt2cKLm6N+7MEGYutQZIa2gKN/qJ3T5IICcAxUc8rxQ/BlWC2hcwhJsHlHI3kMp0oyCZ/E
	0Y2hGu8RlyJuvkpB7mUVwwKNxaiHsqsAK/xEZzfqDSCCZYkMjTFoMITBK7iS1JnVkTaKeWgVRrf
	NPK4LIega2vl3ynRVzeW75Ver+oiatRgkVXyr6FBBhJy5Ntbib0y1kXdiLG2TJYyI/XLtOa7Chu
	oTnrlQUKLu9yABhydsE0sbvHbne1XTQMS4x20+c2iIvxozk0le/5wBSccnevtJjGT8hCsZt9VkJ
	9NJNEPiDTBBf4N8GchVs9cWYXPh2ZpH8Q/l7oQxyn30uTswQpmrKo4J0exBNtlZBucWSWeTy3BY
	DD3veW8h41r/AoGIz9jM8rBa2QI5bkYyGVQ+Y6+qeZp4MPbARE4tD4DE3lu93pqmDUOJAb/EFk3
	TasNeQB74/fuGVEX9S9Y1n7ivGG0YJYOXM1J6IX2lIRecHyTOy+/TuE0hX62OY+eZu6wXmseFMr
	5b/eFY4FNkzT0pVkPIF818cA==
X-Received: by 2002:a17:907:661c:b0:c52:7015:5e88 with SMTP id a640c23a62f3a-c5675167f50mr128720166b.33.1797418839945;
        Wed, 16 Dec 2026 03:00:39 -0800 (PST)
Received: from thi-server.fritz.box (dslb-092-076-092-047.092.076.pools.vodafone-ip.de. [92.76.92.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ec3sm69020966b.73.2026.12.16.03.00.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:00:39 -0800 (PST)
From: Thilo Zirnstein <thi.zirnstein@gmail.com>
To: michal.simek@amd.com,
	andi.shyti@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thilo Zirnstein <thi.zirnstein@gmail.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Subject: [PATCH v5 2/2] i2c: i2c-xiic: fix waiting/clearing while atomic
Date: Wed, 16 Dec 2026 12:00:32 +0100
Message-ID: <20261216110032.351321-3-thi.zirnstein@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216110032.351321-1-thi.zirnstein@gmail.com>
References: <20261216110032.351321-1-thi.zirnstein@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_030042_253623_1C483CF5 
X-CRM114-Status: GOOD (  12.96  )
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

Use non jiffies based waiting functions,
if in atomic context.

Reviewed-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Acked-by: Michal Simek <michal.simek@amd.com>
Suggested-by: Andi Shyti <andi.shyti@kernel.org>
Signed-off-by: Thilo Zirnstein <thi.zirnstein@gmail.com>
---
 drivers/i2c/busses/i2c-xiic.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/i2c/busses/i2c-xiic.c b/drivers/i2c/busses/i2c-xiic.c
index 6f4128e3d1ae..58c4ce8900c9 100644
--- a/drivers/i2c/busses/i2c-xiic.c
+++ b/drivers/i2c/busses/i2c-xiic.c
@@ -237,6 +237,8 @@ static const struct timing_regs timing_reg_values[] = {
 #define XIIC_BB_TIMEOUT_US	4
 /* timeout waiting for the controller to respond */
 #define XIIC_I2C_TIMEOUT	(msecs_to_jiffies(1000))
+/* timeout waiting for the controller to respond in micro seconds */
+#define XIIC_I2C_TIMEOUT_US	1000000
 /* timeout waiting for the controller finish transfers */
 #define XIIC_XFER_TIMEOUT	(msecs_to_jiffies(10000))
 /* timeout waiting for the controller finish transfers in micro seconds */
@@ -359,16 +361,28 @@ static inline void xiic_irq_clr_en(struct xiic_i2c *i2c, u32 mask)
 	xiic_irq_en(i2c, mask);
 }
 
+static int xiic_poll_rx_empty(struct xiic_i2c *i2c)
+{
+	if (xiic_getreg8(i2c, XIIC_SR_REG_OFFSET) &
+	    XIIC_SR_RX_FIFO_EMPTY_MASK)
+		return 1;
+
+	xiic_getreg8(i2c, XIIC_DRR_REG_OFFSET);
+	return 0;
+}
+
 static int xiic_clear_rx_fifo(struct xiic_i2c *i2c)
 {
-	u8 sr;
+	int rx_empty;
 	unsigned long timeout;
 
+	if (i2c->atomic)
+		return read_poll_timeout_atomic(xiic_poll_rx_empty,
+				rx_empty, rx_empty, 10, XIIC_I2C_TIMEOUT_US,
+				0, i2c);
+
 	timeout = jiffies + XIIC_I2C_TIMEOUT;
-	for (sr = xiic_getreg8(i2c, XIIC_SR_REG_OFFSET);
-		!(sr & XIIC_SR_RX_FIFO_EMPTY_MASK);
-		sr = xiic_getreg8(i2c, XIIC_SR_REG_OFFSET)) {
-		xiic_getreg8(i2c, XIIC_DRR_REG_OFFSET);
+	while (!xiic_poll_rx_empty(i2c)) {
 		if (time_after(jiffies, timeout)) {
 			dev_err(i2c->dev, "Failed to clear rx fifo\n");
 			return -ETIMEDOUT;
@@ -383,6 +397,12 @@ static int xiic_wait_tx_empty(struct xiic_i2c *i2c)
 	u8 isr;
 	unsigned long timeout;
 
+	if (i2c->atomic)
+		return read_poll_timeout_atomic(xiic_getreg32, isr,
+				isr & XIIC_INTR_TX_EMPTY_MASK, 10,
+				XIIC_I2C_TIMEOUT_US, 0, i2c,
+				XIIC_IISR_OFFSET);
+
 	timeout = jiffies + XIIC_I2C_TIMEOUT;
 	for (isr = xiic_getreg32(i2c, XIIC_IISR_OFFSET);
 		!(isr & XIIC_INTR_TX_EMPTY_MASK);
-- 
2.43.0


