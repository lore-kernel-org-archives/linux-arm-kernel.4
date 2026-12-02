Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA55606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 17:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sWbjPZgz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xi4VrBZX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=o/YKopx6e8yp4XGT/9kKJxO3M8S+itWVBy46PVg3E6w=; b=sWbjPZgzhLfdvu
	L85mwA0ctYjFkdN1Z8XJDXvgRZvyHPLK8YIR+1LW9HrztcozP+HHIMvFeHYXu1wvtdgGmL5HYiSw0
	4SXBg/1Bg0+WvhsUZkVMKGuemKJF4Pdusf7r4ov/qBbiYyjJxhktUEvaCS7hy/j7FHyCb1NwDJcKp
	k2nkEO9Xr26rIuV9fNED1nd13hZc150EeGh6O0lluLZLs9VYMFD6GnEh6Yng0AokORiyZNymA0/u1
	UPDu7F5WRzQFO3b3eAi8Kgic7H77zTlTOlZyQranEAhMjgxd4Aea9UEk6i5YSbCiJ3uIheNuQMJxc
	78jv56TCgKM+/MjCwsaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmCb-0000000BxKU-0IIJ;
	Wed, 02 Dec 2026 15:25:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmCa-0000000BxJM-0DK1
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:25:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 40EDC62406;
	Wed,  2 Dec 2026 15:24:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05DDA1F00896;
	Wed,  2 Dec 2026 15:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225098;
	bh=o/YKopx6e8yp4XGT/9kKJxO3M8S+itWVBy46PVg3E6w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xi4VrBZXz9mO7ayGIRigdzRzkk+TcRU5o5fwt9+g+VVW0G53JmxGVFcRoPtqHTjN1
	 /QJlOjhDZxMZfpm3vJpah4cPFzlKfCi+/WqXJpJMzNiiwaHyUHc3x2/MmNd5LKKc6R
	 NnUCZFPNzWl577Ck4nMZYSG68XMCmmnMoni+el76FYQXrLsYwREMhES4OBDhXOLAJW
	 /jjDqrXpYlW0KQtnuOnq47C0i9CwYQKQOdJ7OtCtGq0baWMHb/Xw58epgvKGMYHG0N
	 RZ2XkZuOgeHq3kq9uy6kJeX61J0wwDAUaVn5F8KmK/lAA1VF4bHcNttaGw0ceS3IpP
	 PMwBkztjXkBZA==
From: Arnd Bergmann <arnd@kernel.org>
To: Robert Richter <rric@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	=?UTF-8?q?Micha=C5=82=20Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>,
	Paul Cercueil <paul@crapouillou.net>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Tony Huang <tonyhuang.sunplus@gmail.com>,
	Li-hao Kuo <lhjeff911@gmail.com>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Thorsten Blum <blum@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Olivier Louvignes <olivier@mgcrea.io>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Linus Walleij <linusw@kernel.org>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Andrew Gaylard <ag@ffroot.co.za>,
	linux-mmc@vger.kernel.org,
	linux-mips@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 2/2] mmc: convert sg_miter user to SG_MITER_LOCAL
Date: Wed,  2 Dec 2026 16:23:49 +0100
Message-ID: <20261202152437.664948-2-arnd@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202152437.664948-1-arnd@kernel.org>
References: <20261202152437.664948-1-arnd@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arnd Bergmann <arnd@arndb.de>

These mmc drivers all use the sg_miter infrastructure with the default
iterator using kmap(), but they are safe to use kmap_local() instead,
so use that to get us one step closer to removing kmap().

Signed-off-by: Arnd Bergmann <arnd@arndb.de>
---
 drivers/mmc/host/cavium.c      | 3 ++-
 drivers/mmc/host/cb710-mmc.c   | 4 ++--
 drivers/mmc/host/jz4740_mmc.c  | 2 +-
 drivers/mmc/host/mxcmmc.c      | 4 ++--
 drivers/mmc/host/sunplus-mmc.c | 2 +-
 5 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/mmc/host/cavium.c b/drivers/mmc/host/cavium.c
index 37a88f2a0c86..95a45062a674 100644
--- a/drivers/mmc/host/cavium.c
+++ b/drivers/mmc/host/cavium.c
@@ -719,7 +719,8 @@ static void do_write_request(struct cvm_mmc_host *host, struct mmc_request *mrq)
 	u64 dat = 0;
 
 	/* Copy data to the xmit buffer before issuing the command. */
-	sg_miter_start(smi, mrq->data->sg, mrq->data->sg_len, SG_MITER_FROM_SG);
+	sg_miter_start(smi, mrq->data->sg, mrq->data->sg_len,
+		       SG_MITER_LOCAL | SG_MITER_FROM_SG);
 
 	/* Auto inc from offset zero, dbuf zero */
 	writeq(0x10000ull, host->base + MIO_EMM_BUF_IDX(host));
diff --git a/drivers/mmc/host/cb710-mmc.c b/drivers/mmc/host/cb710-mmc.c
index 31daec787495..1e6d567c1edd 100644
--- a/drivers/mmc/host/cb710-mmc.c
+++ b/drivers/mmc/host/cb710-mmc.c
@@ -274,7 +274,7 @@ static int cb710_mmc_receive(struct cb710_slot *slot, struct mmc_data *data)
 	if (unlikely(data->blksz & 15 && (data->blocks != 1 || data->blksz != 8)))
 		return -EINVAL;
 
-	sg_miter_start(&miter, data->sg, data->sg_len, SG_MITER_TO_SG);
+	sg_miter_start(&miter, data->sg, data->sg_len, SG_MITER_LOCAL | SG_MITER_TO_SG);
 
 	cb710_modify_port_8(slot, CB710_MMC_CONFIG2_PORT,
 		15, CB710_MMC_C2_READ_PIO_SIZE_MASK);
@@ -318,7 +318,7 @@ static int cb710_mmc_send(struct cb710_slot *slot, struct mmc_data *data)
 	if (unlikely(data->blocks > 1 && data->blksz & 15))
 		return -EINVAL;
 
-	sg_miter_start(&miter, data->sg, data->sg_len, SG_MITER_FROM_SG);
+	sg_miter_start(&miter, data->sg, data->sg_len, SG_MITER_LOCAL | SG_MITER_FROM_SG);
 
 	cb710_modify_port_8(slot, CB710_MMC_CONFIG2_PORT,
 		0, CB710_MMC_C2_READ_PIO_SIZE_MASK);
diff --git a/drivers/mmc/host/jz4740_mmc.c b/drivers/mmc/host/jz4740_mmc.c
index 49bc72f82708..b2eaefaf5c79 100644
--- a/drivers/mmc/host/jz4740_mmc.c
+++ b/drivers/mmc/host/jz4740_mmc.c
@@ -750,7 +750,7 @@ static void jz_mmc_prepare_data_transfer(struct jz4740_mmc_host *host)
 	else
 		direction = SG_MITER_FROM_SG;
 
-	sg_miter_start(&host->miter, data->sg, data->sg_len, direction);
+	sg_miter_start(&host->miter, data->sg, data->sg_len, SG_MITER_LOCAL | direction);
 }
 
 
diff --git a/drivers/mmc/host/mxcmmc.c b/drivers/mmc/host/mxcmmc.c
index 16d3b91fd472..4487e3a8e9cc 100644
--- a/drivers/mmc/host/mxcmmc.c
+++ b/drivers/mmc/host/mxcmmc.c
@@ -270,7 +270,7 @@ static void mxcmci_swap_buffers(struct mmc_data *data)
 	u32 *buf;
 
 	sg_miter_start(&sgm, data->sg, data->sg_len,
-		       SG_MITER_TO_SG | SG_MITER_FROM_SG);
+		       SG_MITER_LOCAL | SG_MITER_TO_SG | SG_MITER_FROM_SG);
 
 	while (sg_miter_next(&sgm)) {
 		buf = sgm.addr;
@@ -597,7 +597,7 @@ static int mxcmci_transfer_data(struct mxcmci_host *host)
 
 	host->data = data;
 	host->datasize = 0;
-	sg_miter_start(&sgm, data->sg, data->sg_len,
+	sg_miter_start(&sgm, data->sg, data->sg_len, SG_MITER_LOCAL |
 		       (data->flags & MMC_DATA_READ) ? SG_MITER_TO_SG : SG_MITER_FROM_SG);
 
 	if (data->flags & MMC_DATA_READ) {
diff --git a/drivers/mmc/host/sunplus-mmc.c b/drivers/mmc/host/sunplus-mmc.c
index e947c84eef94..088e4294a53e 100644
--- a/drivers/mmc/host/sunplus-mmc.c
+++ b/drivers/mmc/host/sunplus-mmc.c
@@ -639,7 +639,7 @@ static void spmmc_xfer_data_pio(struct spmmc_host *host, struct mmc_data *data)
 		flags |= SG_MITER_FROM_SG;
 	else
 		flags |= SG_MITER_TO_SG;
-	sg_miter_start(&sg_miter, data->sg, data->sg_len, flags);
+	sg_miter_start(&sg_miter, data->sg, data->sg_len, SG_MITER_LOCAL | flags);
 	while (data_left > 0) {
 		consumed = 0;
 		if (!sg_miter_next(&sg_miter))
-- 
2.53.0


