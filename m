Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7706B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 18:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=suCJbgB/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gaoWGMyY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r0qkQvQlALq0/GUCK7Tr964fs0Y4NMkhW80N2p2y+b4=; b=suCJbgB/1LxYg9
	53ysrm2Qfi/eVJerXLQITR70dO/Kvhl8btAAJq1fzst3/vGIDhdk6MkiOP+TMpRW1JULMLY+84bcE
	k2QAWL/Dh1NduPgSQ9r+pbYNN7ml6vHk7buB0/PJy9c010O1q0rZghMLzN3CZfoFzRg7ifxdGibHy
	ABnJN+xwiXEt/51t9v9gEThEahjyeVq7Q5XSYONzMeDfQeW6ETcuTxrvc+3Skf+dzVCimvyeBeumy
	HNKwzys76Mtf80FqGRp29uH/+tL1w5Gwe1IMzIe2QWyjQHMWISWWl4cIyGYou8AXa8LavXxlCLue1
	4JI8aq2tA+3hmRFW37mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhsZB-00000001Aht-2wsQ;
	Sun, 27 Dec 2026 18:01:57 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhsYz-00000001AdL-0I4t
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 18:01:46 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so2856156f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 10:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394503; x=1798999303; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r0qkQvQlALq0/GUCK7Tr964fs0Y4NMkhW80N2p2y+b4=;
        b=gaoWGMyYcEmW2EvPesoBHhtr+pcyihpTjAWZ4uBMyqJb6gaS68m43vtoEKRpkTCFKp
         I3e1mX6iHB19Nbi95BaxJv2dsRYqMa08jeISxav4GGr4x45rQ95IXN3ewyNDykxsAOxV
         K6rmZuGavcY5bZde/ptUvo65Y2D+m3wZXy5Ak5TEYEqRxQ1iruBtdbEQy0n9utWqOe7e
         +icP3YATod9vqknUse07DvWXc+ODH91DcsJ78VxxzWQPwNOScgasknoZDOeDjLPY+TWD
         nqrHg7oMGtRv0K0DOPfshHyIEjHohDuEjzX+Hn2vs3txSkfq64qZcid47Q0/y3f26S47
         4JRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394503; x=1798999303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r0qkQvQlALq0/GUCK7Tr964fs0Y4NMkhW80N2p2y+b4=;
        b=h4aBG3sZgF4Nrm/MZMp63id5VGIeHTFjHNNDvktPfrmHhelxxdD6l4VxZ6TEDzdh2P
         eN0f7lh18QHVGgZg+e23QGbOtOUZqnacfSQ8rqeJ9+YEEY6GDQMqeRHO0UgkEGhZ5lHE
         C80bsu338aiWGFL5Zzky5jTpyeia+nRYWr/uSVJjUhJ5WdnfeNb11EHtxVDqpRizxI01
         JivqBePle+Qa3Wh8UjElR98LlMD9p7vc4klpa4VETpalkA+WmdkNNfWIGAyu2S47VqWZ
         hlpmDf5zYLWewvryOw0uceUbCxUzd0Cm7kmsAJ4sKc1quBhxrxHXFhdXkWIWJfjdpTIl
         OzBg==
X-Forwarded-Encrypted: i=1; AL+hErGDIY44G8KuAGl2aM5QOm5MqWzB2ggqROJEvn0ZT7j4uSb3leeDTdXVaWV24UzFPNagxoPP7vTcOWeAlzEDRzx3@lists.infradead.org
X-Gm-Message-State: AB4q+uGWfuh3MuhYaiOgqZV5RFfqcYgHlv4zRNWdbJcaNeYVtz49djd/
	O187zYx6Y0JXkrrs0W6R4NSEQGi8Pwu+3Fb6g2qmm/v9M7yUD1/0Y2ly
X-Gm-Gg: AZFdTZcgnXA7PAGU+Yv7xXRa8HGgGDyzSgaC7OqhO4cZDwBf9F52NftIlLtWpu2lrst
	vjjEsRVonsRHeI1REWIyPFGw7pLRIeWjPpxA49ZNpV7mTv0wij1uCwPU5IlvDHuorQ0qCKTDc7z
	H1+opD/nujDtAf5CsaKGzh7aSxSY2vC3QesjtbrlVtNCycGauJ/izcgGYfp1swp5WNlk37aiHKQ
	xfl1bnXxW0YF+LfCxg6nfBtcBTE88OOqgJf/7C0aPUEupc3BkQEBDRM59rTkZm+SVRxAAmWVbUK
	GHC9VIclw7IzPzZVI6vLtp2IR7DwHpsOiDBjZ+6fmZ6c8uPqaHvvomzU576Ie9bXIFH3vgHy3lD
	bi4Ik8yV6JbQNQYUC/Kwi2Iyc3H0UBFvfze4mYi2cZw9qtyarzvcg9N/gW8LTtUxRlCj/9YDVDK
	l9/WmuIyN3DwwHFsMutH/yb+/VB70iiPCh4bPrnb3crzzrPf5OODeahpympWPESVjw3KwTF8Goq
	KxupgheHMioDRLRUTTdDEYnmajP6d7TCfT5HxwHK0PeOGGZolIDrLI2ZqRKjk73mYO7KX6PkYE9
	NJCBRWOZ4LG0maAVvdGXfa0t3JHIS65mN5wjH0BlggLmzywBowpGZPA+JtDvH3TCzlgdSxi4NeE
	xCQ==
X-Received: by 2002:a05:600c:4e86:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bdcf8aa528mr302877785e9.17.1798394502987;
        Sun, 27 Dec 2026 10:01:42 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm36512791f8f.13.2026.12.27.10.01.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:01:42 -0800 (PST)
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
Subject: [PATCH v9 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Sun, 27 Dec 2026 19:01:39 +0100
Message-ID: <20261227180139.1786983-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261227180139.1786983-1-mehmet.fide@gmail.com>
References: <20261227180139.1786983-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_100145_163493_FD660C36 
X-CRM114-Status: GOOD (  15.37  )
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
index d541c4e4f7cb..5475ccf7670d 100644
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
@@ -1136,7 +1141,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
 	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
 }
 
-static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
+static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
+				      unsigned int status, unsigned int ctl)
 {
 	/*
 	 * This state machine handles I2C reception and transmission in non-DMA
@@ -1150,6 +1156,11 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
+		    (ctl & I2CR_MTX)) {
+			i2c_imx->state = IMX_I2C_STATE_FAILED;
+			complete(&i2c_imx->dma->cmd_complete);
+		}
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1216,7 +1227,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 		i2c_imx_slave_finish_op(i2c_imx);
 	}
 
-	return i2c_imx_master_isr(i2c_imx, status);
+	return i2c_imx_master_isr(i2c_imx, status, ctl);
 }
 
 static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
@@ -1274,6 +1285,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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


