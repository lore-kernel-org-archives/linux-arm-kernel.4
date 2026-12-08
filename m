Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7988B606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3ysXvMHG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ms8ratas
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ett1gxjVRB8QU0/31St587xIw9zQ6invp8exTSJT8NM=; b=3ysXvMHGBhf6az
	D+WBC1btq8XJPGphepDn7okyDsizi/p3Sc3uL1Ay04vVU2AjdTZIzaeQbfrKpOwJjba5/8bOBNaa0
	gV0VZvHtCr+cE7AOooODi6ncqlkZ+rhiC5uri1PUuJjIaBIhSe+lFhNH7uqrITGHztx0g+wJ/ywro
	yEn64S1rmskqTBCcecpD2d2qccGno/twMDQJxn22YsavLkf01RJgrWOXY4cowRBcLQy6Bagntkoy+
	tBtw0AjAyzqGMYu23H/s58tFBAyS7ELpBGH8w3o6ivQWCaj+NUZRDJmtLUuBnxiNEaC7+prrMUcVu
	CejpRauWz5Z+DRXlvWDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazeR-00000009w1H-11YO;
	Tue, 08 Dec 2026 18:10:55 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazeG-00000009vvB-2lDv
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:10:53 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so109705e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 10:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753442; x=1797358242; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ett1gxjVRB8QU0/31St587xIw9zQ6invp8exTSJT8NM=;
        b=Ms8ratasqBbndsxr2zhZ28fbgrXpM9bNj2/TN22LkxBDMOA8P+XvkCcf8wt8rhqOnu
         bvj5F0w8gJicqh6gXwwBUNIA1xOuZcvY4w8cEvMUr/JC6nfnTRwQHNIQ0i1Rpq+pgJXx
         iX1ttNfdISPTJOLB5CUKeg12HjyBjrg9Lw1Mker42671iv83nwf4wDPWJ/8ykSiSdzcD
         v0wsBaqD1ifJiKgWeDqJd8vmFX9guMdv6JDxBMfD5FovRsk2S5tgQVzSQKzVsgbvTW9u
         xf6nD3vgNA8YN5yL3el9EmtIuoXzMugj4ILR3gVPF9DtGer6800W7FKujvDX3WWX6MGn
         uZ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753442; x=1797358242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ett1gxjVRB8QU0/31St587xIw9zQ6invp8exTSJT8NM=;
        b=r4vnNTHLOa9hwaPaUNHmZ9U56rRvcBkYXMlPiEx6XRZ/d3Rqgt6zlBULUYTgLbdKgh
         zeM8k088pbyhf5wjCuYJFDTMJ/pbVzLHcDL2HIIvjOSMr7r1jbYfdIZIZcIudflosKzg
         2wt92l4YVRYMUCX9/RwKFBeqLxXBVCicyQQItEkO/egbpJWc5NsJ0h6CXjjMb+dpMRZ7
         gbMRh7RKjNN7g/WXH8Ya9snIrgYBuqk9lJyvthizllYhtP27QV0hTDSmdJInKit/jws3
         cHc3uEzw0qe5AgfnI2hr7fsdsmwx8fyl4OBs6EzzokrsIv21pPCgqe1g5ha8qIyOp9FZ
         87Cg==
X-Forwarded-Encrypted: i=1; AL+hErGS6ra8ORP6SZ7N6p6Vs3xAHN8eN8JyC6SgwpVDkIBTxoSPddngCN1noPw1p6z0MElwx0APOXka1BMJwxmtaM6N@lists.infradead.org
X-Gm-Message-State: APuU4Z/xfxCQVwXBS4/4x0xXd4tBCMWi+9GYQCP8UEIJdTQxced0Ikt4
	U9042f5JRMpT5HRHqq5ziW0MhGIzcJMzA7W9NDaZ8tJV2H+H6bdCSdJT
X-Gm-Gg: AZFdTZc6nI2JSPSlhbrUftqKNVIAJ0Svt8HRD39e7J9hVtKLtBMvEsGN7SDXgsjRjKZ
	JpYTCnGTbBX4xC2lWHsE1Ln7zPBJtKbL1MWeIC1SX5o0YN+3Xo3W8NtdKoDg6xnOLbUhLp8oxZa
	Ph73sy0wTa2BZGj708Y1R33tj7EXCKI8i9lTP6MEG4txL05fW1owT0Vf0K1Z/T1Z35/ARtLARGt
	ULgPxOCwtFkeJX6q2mlYZUgG3KT098scQ/yLAOja1uDn3V98XoBOuGaA5Jz3W7NTV4C64rCacAY
	oHy8+s9kDhA4NH0gEXYG7Fi2gig45QXr4qZu8K3Ak0uI/BEgHJZh4XmGDvMYZplzH3D5Ax4TyxO
	lep3fU4ZtdAr3/qhuUviytPWhq8lBBsbXT6Om/Es+AuMY5ZkK+Zh0ioKFnpgN5AdxwQP7LO8ZHt
	xxYl/mNBUzOpCqP5FKUKHlTIm+EcT3VZfECKLBwK4FbLGItuuRcYBLt2EarojfJ8I6RdPc4zNZS
	oK/jEP3ua25tDUDChT83b60ZaNWxrtN2qA0kio94rfzS6q5eg3D0/Ok1GgcgudNB5FOoGMg5TfD
	IEaeqlIPsxcutxjiNc/jcSnXutwQgX4m9ai+GNjnAXgSB/Ph1gNRsOjG
X-Received: by 2002:a05:600c:3114:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bc0ed2dfffmr3249465e9.24.1796753441633;
        Tue, 08 Dec 2026 10:10:41 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:41 -0800 (PST)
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
Subject: [PATCH v4 2/4] i2c: imx: wait for a DMA transfer in one helper
Date: Tue,  8 Dec 2026 19:10:34 +0100
Message-ID: <20261208181036.1795541-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208181036.1795541-1-mehmet.fide@gmail.com>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_101046_631921_8703BE1B 
X-CRM114-Status: GOOD (  14.71  )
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

Reviewed-by: Frank Li <Frank.Li@nxp.com>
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


