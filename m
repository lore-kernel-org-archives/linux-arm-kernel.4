Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 435AD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 23:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IczgNh7Z;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cRBnRApD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5ay8f3jcny4VBQNuEebSZIi8FOnDUb4YAsdFI2tElWs=; b=IczgNh7Zt2IIkC
	9NlRipMsSv0sxiuLBkZ0QA1+a0vAaavES6M3bLq5LZqJg4jg+jDC8GwnkRjlsEVASIQHgAytfSCHZ
	rbNyFmiDhgQCFcV1OpWOGbTq6JvBwkZQ8ehlxsaqUv17Wj3TTXPgxuuTJTrRP1DQp1B9oF9w9U0Ow
	6uI0DXOMMtQd+vWJbtDn2GkD2h+7j0JX+N1HqaPBTDJGQsrxwYGnjJUYujh+34FlpgEJJR7zZWQ2X
	L6Z7te249E5dsTLLSVcTwDcxD87FZXRr5Ned514Q2LDRlQygernerhL7iDy/KibJrm1nhwplG7MC9
	Ot0CvNB3SqfqiaYD5b2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ7H-00000006tJ1-0EUA;
	Sun, 20 Dec 2026 23:14:59 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ5g-00000006sT0-2Pr2
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 23:13:22 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so465697f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 15:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808398; x=1798413198; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ay8f3jcny4VBQNuEebSZIi8FOnDUb4YAsdFI2tElWs=;
        b=cRBnRApD9fFy0pmEZqnXswgVcyTBTR5SlgTenVyRzR7pIaJ1XnbMnNXLRRcOwk49J+
         +Depr9OyvqDB+99u8UcILnyfkLIAlir14qMlpfs9fdooWYpLWcl48RyOSV6SC/oypkOl
         jzCWpIpE8ofQptQqsVhLo0QStix18pgWsLl7vPPWV57Q/jmOeikVlrlJhq3KHVjv6sZ5
         YLuA169pWFta4vM3lSJFtdHMx+QQCKjKrgtXfJX6xlr6zLVy20QAyI5TYPcPsY2QRTjX
         ZGZEqu6jLhNYVvFdtI8QT5bfShfIoPJKHaJwga6ccl5r85IiBucPFYXnDoWbV7ffCAhV
         wdYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808398; x=1798413198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ay8f3jcny4VBQNuEebSZIi8FOnDUb4YAsdFI2tElWs=;
        b=vAZ/9BKMkZ1CHNNCEvk0UCTwuECzBQ3S7Wsl8cR8mV7feksDK2zpjFZolnYgpaiAuD
         jQ9/HwGdZ0NtO2R/bzurQb1MFnFLlJ9BlWMlx7MVttwNRayFzcDFrb8MrTkQiCjj3oIx
         52BhkQD7F1aEfMT9AaYzeutLY0HJeh5RuEZ1/z6QbbfHI21sHIdLa620XKE0JpezCBcy
         BRzW/R7XaNUmKnD4hv2eTzHCzFnubptIhCavs1MNevUtaLTxojeuu3su7xCHn7pu/n03
         4svpsaoLRepnl/EWCgaqInE7eD9L1O6YPuDzFVALNLye+SGwHR/RHSNC3jaMZN6D7XId
         7XTA==
X-Forwarded-Encrypted: i=1; AL+hErFWwXFK0XECQa9RHJhgu9PJCbhf0JAcG6zLsbLEaye1M+nJuZZmxitC89KlvWoETvxgTzkMowxALsg4EPi2Uc8V@lists.infradead.org
X-Gm-Message-State: AB4q+uGGEtRRXlkqNuUxP93oR6V26jZPXzXXpS2vF4LO8+K2LcpjQ1vb
	lWXT2xlKw1LBPACq7c4hVNIpnqlyrtGUFwKBgDncuZEa84q9ERBzOkCy
X-Gm-Gg: AZFdTZeWG/bvsCBr7CcVz7luInRHS7jmB212ykuCKfLiyOKFJRQHUPgElAd3Z8+Mnse
	uPEHt586Lc0a2J0XhttxuQ9sz4OQUqw75zB71Osx4caPw+kIL9G+Sfv8xxrDSViJz+ziuykhMJr
	1ife0CNw6jBao3r1slfepL6U8AWMwCE0PPygIfi9NathTqbT4bXjr1HLKRS7oPN5ZrUJqTP39tw
	Uxpdi2IkcNoXcUrvwz5hLbXZ7OE+us+t/qtiah50OyA/4Ixy/8FLTtY0CArkSl/JO3bzS55nmEs
	bsUgHLfDp0va813BNrXVgyjOITa2XE4+uTceA88EqmeQkZem3oN7p42XbGCkHBLXLDmj53MR4ZH
	b9gGtFdnlECa3fuaXxqyIgrj8tpDzFn27B/HVuMaPyUKJRe5p5G9hQz1W83Hjz6T7FqhBAoiCQd
	iHy4P4tzReTs8s7293cADZMYdFPq3F3JEpmb85V3XXZk3PI7KNF1F/llRNKo5MkCoa7LWcYPkur
	TSb3t/CU4lDFry12eMxb8apCfpuim3v2uFWGrhiLg+QU3yo2zWv/0c4qSU6Vn/oaue4pLl+xaOP
	zHwLsvAZYBPfHYbyIYX4AeXihPs862+HmwQC+wDey3buq7xCBLls5LgsxlC1xbRi6U556uVq8j+
	m8goBqyfP4FkgvcKprHMe6EH3
X-Received: by 2002:a05:6000:228a:b0:4eb:79c2:7d8c with SMTP id ffacd0b85a97d-4eef68e2481mr8586834f8f.22.1797808398544;
        Sun, 20 Dec 2026 15:13:18 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:18 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v9 10/13] accel: rocket: Count the RK3568 command stream in single entries
Date: Mon, 21 Dec 2026 00:13:05 +0100
Message-Id: <20261220231308.40951-11-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_151320_659156_BE1B0607 
X-CRM114-Status: GOOD (  20.67  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PC_REGISTER_AMOUNTS tells the PC how much of the command stream to
fetch. On RK3588 and RK3576 it counts in pairs of 64-bit register
commands, hence the (n + 1) / 2 - 1. The RK3568 counts single entries:
the vendor driver has pc_data_amount_scale = 1 for rk356x and 2 for
every other SoC.

With the pair count the PC on RK3568 fetches only the first half of a
task. A convolution then never reaches its CMAC, DPU and RDMA setup or
the final op_en, so the CNA never fetches weights and the job times
out.

Make the scale part of the per-SoC data, 1 on RK3568 and 2 on RK3588,
which keeps the existing SoCs unchanged, and use it for the regcmd_count
sanity check as well: the PC_DATA_AMOUNT field holds
(regcmd_count + scale - 1) / scale - 1, so on RK3568 (scale 1) the
count is limited to 16 bits rather than 17.

Tested on a Radxa ROCK 3B (RK3568) and a TaishanPi 1M (RK3566): with
the single-entry count a convolution completes with output matching
the CPU reference within 1 LSB (MobileNetV1 int8, 99.2% exact);
with the pair count it times out with no weight read.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.h |  3 +++
 drivers/accel/rocket/rocket_drv.c  |  2 ++
 drivers/accel/rocket/rocket_job.c  | 22 +++++++++++++++-------
 3 files changed, 20 insertions(+), 7 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 6ab62b08d..c0ac7afc6 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -18,10 +18,13 @@ struct rocket_vm;
  * struct rocket_soc_data - per-SoC configuration data
  * @num_cores: Number of NPU cores in this SoC.
  * @dma_bits: Physical address width reachable by the NPU's AXI master.
+ * @pc_data_amount_scale: Number of 64-bit register commands per PC_DATA_AMOUNT
+ *                       unit: 2 on RK3588/RK3576, 1 on RK3568.
  */
 struct rocket_soc_data {
 	unsigned int num_cores;
 	unsigned int dma_bits;
+	unsigned int pc_data_amount_scale;
 };
 
 #define rocket_pc_readl(core, reg) \
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 39c5f43d8..64efd74a5 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -287,11 +287,13 @@ static void rocket_remove(struct platform_device *pdev)
 static const struct rocket_soc_data rk3568_soc_data = {
 	.num_cores = 1,
 	.dma_bits = 32,
+	.pc_data_amount_scale = 1,
 };
 
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
+	.pc_data_amount_scale = 2,
 };
 
 static const struct of_device_id dt_match[] = {
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 83b74aff2..851166af4 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -24,10 +24,13 @@
 #define JOB_TIMEOUT_MS 500
 
 /*
- * The PC unit fetches two 64-bit register commands per pc_data_amount unit,
- * and the field holds (regcmd_count + 1) / 2 - 1.
+ * The PC unit fetches pc_data_amount_scale 64-bit register commands per
+ * PC_DATA_AMOUNT unit, and the field holds
+ * (regcmd_count + scale - 1) / scale - 1, so regcmd_count may be at most
+ * (PC_DATA_AMOUNT field size) * scale.
  */
-#define ROCKET_MAX_REGCMDS	((PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT__MASK + 1) * 2U)
+#define ROCKET_MAX_REGCMDS(scale) \
+	((PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT__MASK + 1) * (scale))
 
 /* Bits 3:0 of PC_BASE_ADDRESS hold the mode selection bit and reserved bits */
 #define ROCKET_REGCMD_ALIGN	16
@@ -73,6 +76,8 @@ rocket_copy_tasks(struct drm_device *dev,
 		  struct drm_rocket_job *job,
 		  struct rocket_job *rjob)
 {
+	const struct rocket_soc_data *soc_data = to_rocket_device(dev)->soc_data;
+	unsigned int max_regcmds;
 	int ret = 0;
 
 	if (job->task_struct_size < sizeof(struct drm_rocket_task))
@@ -106,9 +111,10 @@ rocket_copy_tasks(struct drm_device *dev,
 			goto fail;
 		}
 
-		if (task.regcmd_count > ROCKET_MAX_REGCMDS) {
+		max_regcmds = ROCKET_MAX_REGCMDS(soc_data->pc_data_amount_scale);
+		if (task.regcmd_count > max_regcmds) {
 			drm_dbg(dev, "regcmd_count field in drm_rocket_task should be <= %u.\n",
-				ROCKET_MAX_REGCMDS);
+				max_regcmds);
 			ret = -EINVAL;
 			goto fail;
 		}
@@ -135,7 +141,7 @@ rocket_copy_tasks(struct drm_device *dev,
 static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *job)
 {
 	struct rocket_task *task;
-	unsigned int extra_bit;
+	unsigned int extra_bit, scale;
 
 	/* Don't queue the job if a reset is in progress */
 	if (atomic_read(&core->reset.pending))
@@ -161,8 +167,10 @@ static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *jo
 					    extra_bit);
 
 	rocket_pc_writel(core, BASE_ADDRESS, task->regcmd);
+	scale = core->soc_data->pc_data_amount_scale;
 	rocket_pc_writel(core, REGISTER_AMOUNTS,
-			 PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT((task->regcmd_count + 1) / 2 - 1));
+			 PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT((task->regcmd_count + scale - 1) /
+							    scale - 1));
 
 	rocket_pc_writel(core, INTERRUPT_MASK, PC_INTERRUPT_MASK_DPU_0 | PC_INTERRUPT_MASK_DPU_1);
 	rocket_pc_writel(core, INTERRUPT_CLEAR, PC_INTERRUPT_CLEAR_DPU_0 | PC_INTERRUPT_CLEAR_DPU_1);
-- 
2.39.5


