Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4F1606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZcpHQpxE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LGdgKVzk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xLpSxGAMB/1GpcHb7ZEEUoxiBlZaqFnFjzjTDYvtgWM=; b=ZcpHQpxEVVViDT
	meMqhkFx3gBQXe9GgqgfGO90f54xOvONJbXbTzzE0+YgTZ3g9vB5YS24wUKpczL9P1ahO9FoMuBbo
	nV6uz8R0piQBYqxww5qM6E8nQKLVuxWqMvHELbbPq4aArNtFkLdJZaKc7o8sMf+ft/xTKnyJGT8PD
	NX7mlp5R65pNKVRiDwJXVI10ZSDbjXHP0zFczNAZ364n8Df8jorUNU7j3uLd335Zi5jgcT+4Ah73L
	eOmHBiIwPy4LageHbtwvjIfQPnzf6bcEIuc+Dk4FTyFBKU9VA5IRvFncaz1NZ2jsXFe/I+ULd3MFj
	pgq43U7Rsbe622vHDpeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacRR-00000006fj6-41s4;
	Mon, 07 Dec 2026 17:23:57 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacRN-00000006feq-1JV6
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:23:54 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso3372898f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664230; x=1797269030; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xLpSxGAMB/1GpcHb7ZEEUoxiBlZaqFnFjzjTDYvtgWM=;
        b=LGdgKVzkT/os09JsHP9aLjeWQcRi6hW5ZgY1ucbo2wJ6j4OIxOq+Go3ZkFLGLX32Hr
         D8RCb+RX/OZ5HejlteN/b277s+ADO8GhmMsjgHKpOhg7P60b5+RhPbxqRPsBBI1kv7YB
         +7+PVBe87qgGmATsyiUwFrvgdaHpCDIwiyQEGdLHyxmXZvWcbeyAk4CwN+I8QXo3CMNj
         H1OFmVhLSVAU2ix9G1URcUv7NvHXmTr32Xp/s2NXSHXBsspr5feNf+v9v9COUarMQUhX
         mD+81dZokFQcqq1gGUlXnjPnb6JE/ngyPm9OuBXBgLseIScQcxYTSKR/yaLdRu3eErf5
         mQcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664230; x=1797269030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xLpSxGAMB/1GpcHb7ZEEUoxiBlZaqFnFjzjTDYvtgWM=;
        b=QK+UHFIimzWKIXufLmLqdLOHAcdc7tV3YANQ3RT88atoPmSNHAFPYdrJykni753jQy
         m+NPNT5EG+zIXeMXEBuiCUybUd9SP/qciueaZCW9fN9nsczfhLFKuNhcEcTHszJGl0IB
         W7zzrYfA1wPK87l/Fsyl3M5JLz4FeHPdSwsro8/B9Fkch2NG0m+4gu5ATPtJ1grIBiF2
         n0R3ydCBfnEL9tVQKvIK/CMedQkNkQUSHNS3czsKhu90TZzCvATPM65YwLTNdK6J407S
         BsaXNHnxuS3035ZJXdKmq4I3dLXc3ABRgeEXRYKfv0hu6p640Racw4rZxE8fwwKb+ZgR
         /nag==
X-Forwarded-Encrypted: i=1; AL+hErGmA6Y9ENXpOjqKVdtcATK+VYgmWhLz2F3Jol+iXk8bhDczD9fW23Kq8g9XMbliZnU88ycq8P0/7Vsr/kfvl9iy@lists.infradead.org
X-Gm-Message-State: AB4q+uHi+w6h6HLVUXoFSkRrcdeh/SJ6zKw91DUenuRnj9N23Jb0hiqf
	GW2LPG++ml04siXT44NwDUPAr5jvqAJ2jv6SoorXWuda+woxXsBopRUa
X-Gm-Gg: AZFdTZeGI7fWwkdJM9aMDuP69SXB4UuUe/pZa2FSazOC3zU2cLS43hTVw6/RyjUq52p
	BN3l6iH8vK5Qr/FZBpylHQkkFUI8bUMXNmrAY2XG0q4hyLHezn1Isf7ikHjKAwTSYvlpxHkdpTP
	qsKZUcFSWwSIxg+NQcyeouEwbHqFh/Dxv494t737W18BJvFv5INvRCCKVg63kMg7n4FrJmiTGfF
	Zn/0UTnezr8bXZwR61FBDGISi0dgZwq72/RpFgG1TKGsam2O3bEwZAe3o6FVM+7SuKKbtSgHucM
	FWdpaVVLAihZOaSrxua803GR8CjkJmK7Eeoq3WIJZ/NtHe/f7PqJGRss0pBRlQU7rFt4Q2oh8E8
	ZU5SPugh0ueoOHgGmZRnIRJgX/eM+5KZTYSvDkNwmwwadsykHoavEPS+/ofQSC0CYieAkOJyTfR
	4Gzx81mpp7FRtEORb8U0efUDU4Hm3g2KuoNf/6setLqzMCnMaEhw+UBV5dN1/ehuIY8sXqMtvPi
	M/SzgLw6UXF9YpnuiNBPstgsEjbsZCvebDw8iBrtG6fcPK3dDJyM5yLzIfno4HOKnlg0GV7xTXY
	+EJmKRcHJ77hXtDXSINgTpmZRtuOoMtyIAc=
X-Received: by 2002:a05:6000:4518:b0:4ce:53bf:f78b with SMTP id ffacd0b85a97d-4d1e2a133cbmr14763058f8f.4.1796664230091;
        Mon, 07 Dec 2026 09:23:50 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:49 -0800 (PST)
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
Subject: [PATCH v3 4/4] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Mon,  7 Dec 2026 18:23:44 +0100
Message-ID: <20261207172344.3616028-5-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207172344.3616028-1-mehmet.fide@gmail.com>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_092353_436274_2B39714A 
X-CRM114-Status: GOOD (  13.56  )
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

When a byte of a DMA write is not acknowledged the controller raises its
interrupt and no DMA request, so i2c_imx_dma_write() blocks for
DMA_TIMEOUT (1 s) and returns -ETIMEDOUT, where the interrupt driven
write returns -ENXIO.

Let the interrupt handler end the wait when it sees a missing
acknowledge during a DMA write, and return -ENXIO. The last byte the DMA
writes is still on the bus when its completion arrives: look at its
acknowledge once the byte is out, before the final byte is sent.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..06b082c677a3 100644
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
@@ -1123,6 +1126,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	switch (i2c_imx->state) {
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV)
+			complete(&i2c_imx->dma->cmd_complete);
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1248,6 +1254,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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


