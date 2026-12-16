Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B535F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zk8L4Bgn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SAu/AxRJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4UQUkU2oDQLTifJoufQG9ya43Wyh2RMsqtS8eJUQvWk=; b=zk8L4BgnDTkKGz
	qhJauAQxHGPnbb/dWuWnLXf2EYlPXsvgaFQvMnohRYM31fH4ABzaZBvzC/1Go1TwvDrzeutZW6dzG
	4UKo+9E0V3AbCnmPPUgwJu6fIiynF4Yb/x5nBeIsMF6hGX6K81lxHlkWp8neciS1QYuQ0rC4T1t4h
	xdpgiRtsD534UpiLguohjLIk2etT7sarMvVrQ+hOvUaUGfkSnRp7A+ufHQ1BftkRyw4M7bM4Bl2Q/
	L2phu+plPFnK3tojqXYHM6yFDv8M6Ui3KYo3AA3wAyUEeYRAdrwKsC9KHKV5A8CQC+ruidqAXPbxj
	p09/4aMLxqkKiCUvQcjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7O-0000000CuYZ-45bw;
	Wed, 16 Dec 2026 08:12:10 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk79-0000000Ctwc-39HO
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:11:58 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1284655f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408714; x=1798013514; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UQUkU2oDQLTifJoufQG9ya43Wyh2RMsqtS8eJUQvWk=;
        b=SAu/AxRJ58CA8WJbD85shNf3yDkaoWSS7J4JcfQEQuauCNqcmcvOq9+w6FU8t7Yn1D
         twoMQF3Ca4bocu8d+d0DY/Sx6uyQqyxexj6PwOR/qN8oHFql17Bi4zs2tCn7sGr4Ru2S
         OUPxJgQavKoXPrC8rr3sqAm/SGB2KY3Ept3KuHYw3jVUjqA7J1XaeHwDdi+pn33VddqK
         UqSqc647UEmHGEBRFo9cnLOO+dwgjP835k+otpi2VKpJ3xI4cmc5VOAJckAfvgchlYOn
         sqBRYjF37KSbLqcszlDNvP5Or29kRQNSv2dOsxWvpoMJcK7ULKrKY4k8StfdpFBAEQae
         sEyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408714; x=1798013514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4UQUkU2oDQLTifJoufQG9ya43Wyh2RMsqtS8eJUQvWk=;
        b=gE3daGZOOPNuAtFfc02jkf3dCCWo1jMUQapdscG5Csuo7DIG3mSQvdYRWidpesoQBx
         Jky91X/EcfDooIOiEwnSRq4NeF5wuDPvVhvkPW/xTZ6HNwAEDDjcKjIfLPpfCE3UVHcG
         tIotTQP9AVA78Z9EvNyjhzAeZ8wDT3RXUSLFne5B2O7KqWvhHq4ibfmD7z+W4/I6S+1a
         toXbAb/ZDgfbJIYZyUMQN5LNToTxOzLdLM2CpWRCXtO3lOr5m7ELcV7pLpwubhPP2XLp
         /NLqADxTuTR6zQAOs1QibvzcPSODQh1dpNdSfhfb+S348oG0Z9h5hRG6tBSt7shYB8X2
         ew2Q==
X-Forwarded-Encrypted: i=1; AL+hErGfXtTikHa+JjeAWyrFPHSMnDn9M8V4ApZuk/4rjEBfZ+86FnRJqaRpwWGeA7PDlxTMh3yFLEvU+yu5ToaoDyqI@lists.infradead.org
X-Gm-Message-State: AB4q+uH81/eVbTMnDZleBnKRIQFXQd03vehirKISwf3ZIyarCGIkJqSM
	KjAdZ8Zrdn03G0MiuknqncAeYCbudvF+yuSE4jO0WpOjrYQyI6VzEE5n
X-Gm-Gg: AZFdTZdctdh8djeNsHTV44brCDrSrHynzhf5CXBo8GtGfwL2QQfeK4rYvVUTPbF/e2o
	NbIU16OScc7LZ5gbQH4b0fG81mAsncEZazZHlfRkoUAFCF8DVDd22ErD/Y1nSEGcIBe7wn2rTqp
	RT3nyQjINxY/eR9CKUOtbp1dqqjWk4tY4w8hjsFIbZ3dP6EkClonQiD5m1tOfbXqAv/f1FymFar
	lyb9KzgjFa7HgY0PiOfus2JsyHnrK2pfCHL6Jo+t2LNghdvwhvkQepzAvs15W+CWYdPNoDQ+Qd5
	Hf3exGbyzml6eEtT6IlGMg1Te9XhqDyP74bsYo/Kmt1mVI12m+OhOzHzsmDHPYyW9H8XKopAwph
	/xPbD7DlAqU3TwsIa4QVMuPXTofkKHEfGqM1VDeTdvOH+YGjYpaN5qbZ0+nc2UK3zhrrLUO59+n
	1kLFNZqDBmEN8VgMgS6B7MaBx+H7OVHWsWQVkiAp5/7jym/eLpJ62jmBvWyLiLhlLKO+5RLIlzV
	iHVk9MUwDa0NRzGhNF9QOFMqrqHxMOOe/MAbRTxy5Uz9tTXtnhhmw+YyLw5B1aLdOLj8OCk4hLK
	ax8RZF8INJKlE+BGTciF4xQonYX83c+mUjRsh3ocGq4ec0yeWsCl2c9F/Q/yvv24QDNsAh3kv1E
	BcQZ9zdbfFu3FSyp2EiCV
X-Received: by 2002:a05:6000:2886:b0:4b7:66fb:b098 with SMTP id ffacd0b85a97d-4ea7e41f07fmr2410425f8f.20.1797408713653;
        Wed, 16 Dec 2026 00:11:53 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:53 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 10/13] accel: rocket: Count the RK3568 command stream in single entries
Date: Wed, 16 Dec 2026 09:11:40 +0100
Message-Id: <20261216081143.2332759-12-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001155_957169_F9659CB6 
X-CRM114-Status: GOOD (  20.49  )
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

From: Midgy BALON <midgy971@gmail.com>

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
index f950af2e6..88b6b0ee4 100644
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
index ac38dcde7..d07bc9c37 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -256,11 +256,13 @@ static void rocket_remove(struct platform_device *pdev)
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
index 41c4065c4..464c5768f 100644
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


