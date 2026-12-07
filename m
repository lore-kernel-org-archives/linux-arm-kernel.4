Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD33E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gj8VrA72;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJUkjfFY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yJvREzWTGlPKQz+Z9AfRzZI+9oPa/wgsksEKLBPBmDg=; b=gj8VrA72vgSmmC
	RmDAh3E8TRO8Xpty6UjqmSS+9B26uUuCbzSTeEthyI+MzaYc5vxBTKiLnuSL33xZL/twOaE24UmhY
	EsZC2DGk0GFapwNanE98DLwDHVOiC5Yuw+RyMoT0MJzxJPGfE4CiHCOauNiJ6wNLN+eWwAPhykGl9
	lwJOBz+Me49QgV1UnrxUwKzj93KGRlIA86ZLYlyNloq0VnHimf/gkACQ7AWZUakatGxFiiKZn25rD
	rkNFjo7u3r0tB1nOWxNl33QMoiLV+/HlZkZgRm4nfh36BSdzliPz1TlKCVhKaE0gW6MuNxZoJtcRy
	OEiuLvdia2ACqPTcsOIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacRR-00000006fis-3T0a;
	Mon, 07 Dec 2026 17:23:57 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacRK-00000006fd3-1CDr
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:23:51 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-48dee593f18so3802545f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664228; x=1797269028; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yJvREzWTGlPKQz+Z9AfRzZI+9oPa/wgsksEKLBPBmDg=;
        b=SJUkjfFYcuHEASJDDB7CF31MB6PDszgCwfj9d9Ps0XRLtJV7df0DBAcnG0u6vP2PSb
         vQLdpwLmnudyWWZDZmKBJAg0vwEvRl3XIu/YKHdrpS/+iqjBB2WY4H4N7J/7oDaDXjhn
         FvG2tqrFeCrgw2ucztPuLijWJUv5oOFmOaXf6RYQebN2cPIATNC4y0VakcUPoDao4VFG
         saZ4odexA61kEawRJd1XDeViUPVSDKYZrItPuFMVayDylUNO1QvFg2q4Z7e0CLFq+vYo
         ysaU0fXeKxntbGSAJKnRyhU4jdnwzV9Dj8n10YeL6QadvezAzTU+owcik0i0nbCOWk28
         olnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664228; x=1797269028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yJvREzWTGlPKQz+Z9AfRzZI+9oPa/wgsksEKLBPBmDg=;
        b=h11+YNqVASu/7WVXiHdSTygx3M8vmJy+J3hDgcxNufg3nTrpqbPaSgsEW1Cqf2QMVL
         jtjTISb4yWtd6+owZE4z1RuqQI86sbsx5JIqigR7wOs9qt4HjfFv4ESNAZG4fK2XKogp
         K+6wf2i4fHdG5V8LnXPfz2Jw7e88Qw44TTyWmN4Q6Bm6kzYTVDH5hgG6y+MoYh7uz+tI
         dlk7CCX8TvOFGqCHjEBm6IYUQfxkUlg20CzyMmKiJ1XcLtH3NO3oJZGMC+3y0ToKsNq6
         p8IbuZlZ7PcPOfUsBO9NDy7vG+VF50dYSSfL8wzwLU/z2Io0oZX1dsvs79QQ+vWhkMRO
         A5Dw==
X-Forwarded-Encrypted: i=1; AL+hErH+OmkEVHtvdLzzjRUKsjEDfUlYkmrDjczZYvML5yUFUkAI14M3PuF68jauGH5TjM1gg9zS4mniRQ5/XGLHhnBO@lists.infradead.org
X-Gm-Message-State: AB4q+uEJ21bHsFN2VBeXnba1vSQMVNWdDR6aXTtdyudU/fiDBgFDZpMP
	r8BExHW0Iil1f8OKFJjmBVR5V/wm0gMTGrqx0TfmuTWUp8YGB/uItKLB
X-Gm-Gg: AZFdTZd5K0OOvRXJBwOUiIXXAJgAz2ZyvnuKHUpEqmrkarYk5bS59A8RKxEzhsmzQ53
	viQAPkHx9Ekg1wjrHbLWC5XyOr4KyNttEBhqUhiLAytZmUvGJYpc+H5nfoLIYxzbZsQrV0HXW7A
	js3WnqkQSWtOBTidm1vTLyU6ZnQNhuImscCIx8HSbgoewImMeH5Avyvory2MteaNg8nWqiYpIHC
	EkyfznetaVh6aFuOiY5WT+tMtnXbqYzWzXFxWP40vfWL+fi5fv9JBKqBgu/oYnDftdKo2dp2PTc
	SzdUVUUysrPzi9hkvkIp6QBjw2J9pSazhYZRqdPRY11NXJWsfV5S2lG16CqEQUE8n8vprfXMLpu
	opNbgXVL5RZYKl5fyYEnP1AVbiiVgzrcWMGpooVvX4DE5Zf2VaOt/U8T6Vo/VMpcOOIP069yqNz
	7Wq6sl3t4cpSc5JXLk2JH7Em8+omL5y9bLMegXXGGAlg5FvI0/mzxKMnZlFc0TGRRZBFDye/qV/
	dQxx+DOP/jRUgAqo2rezJ71WiSZ6rxQiL9H5eNnQ9RGHNvQ7wTKekH8+4fRrwM80UAVxBoLHjVI
	AXUZ0YStB7F3W6YMXPC10DZLV/2u+TWBljU=
X-Received: by 2002:a05:6000:98c:b0:4d1:45e4:6e12 with SMTP id ffacd0b85a97d-4d1e291c48emr22273126f8f.3.1796664228167;
        Mon, 07 Dec 2026 09:23:48 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:47 -0800 (PST)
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
Subject: [PATCH v3 2/4] i2c: imx: wait for a DMA transfer in one helper
Date: Mon,  7 Dec 2026 18:23:42 +0100
Message-ID: <20261207172344.3616028-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207172344.3616028-1-mehmet.fide@gmail.com>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_092350_342119_3B59FB85 
X-CRM114-Status: GOOD (  14.79  )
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

The DMA read and the DMA write wait for the completion of their
transfer in the same way and terminate it on a timeout. Move this into
i2c_imx_dma_wait(). No functional change.

Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 37 ++++++++++++++++++++----------------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index f20727ffb5ce..d8b4b1df2fa8 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -474,6 +474,21 @@ static void i2c_imx_dma_callback(void *arg)
 	complete(&dma->cmd_complete);
 }
 
+static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
+{
+	struct imx_i2c_dma *dma = i2c_imx->dma;
+	int result = 0;
+
+	if (!wait_for_completion_timeout(&dma->cmd_complete,
+					 msecs_to_jiffies(DMA_TIMEOUT)))
+		result = -ETIMEDOUT;
+
+	if (result)
+		dmaengine_terminate_sync(dma->chan_using);
+
+	return result;
+}
+
 static int i2c_imx_dma_xfer(struct imx_i2c_struct *i2c_imx,
 					struct i2c_msg *msgs)
 {
@@ -1192,7 +1207,6 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 					struct i2c_msg *msgs)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp = 0;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1217,13 +1231,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 	 * The first byte must be transmitted by the CPU.
 	 */
 	imx_i2c_write_reg(i2c_imx_addr_byte(msgs), i2c_imx, IMX_I2C_I2DR);
-	time_left = wait_for_completion_timeout(
-				&i2c_imx->dma->cmd_complete,
-				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
-		dmaengine_terminate_sync(dma->chan_using);
-		return -ETIMEDOUT;
-	}
+	result = i2c_imx_dma_wait(i2c_imx);
+	if (result)
+		return result;
 
 	/* Waiting for transfer complete. */
 	while (1) {
@@ -1298,7 +1308,6 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 			struct i2c_msg *msgs, bool is_lastmsg)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1321,13 +1330,9 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 	if (result)
 		return result;
 
-	time_left = wait_for_completion_timeout(
-				&i2c_imx->dma->cmd_complete,
-				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
-		dmaengine_terminate_sync(dma->chan_using);
-		return -ETIMEDOUT;
-	}
+	result = i2c_imx_dma_wait(i2c_imx);
+	if (result)
+		return result;
 
 	/* waiting for transfer complete. */
 	while (1) {
-- 
2.56.0


