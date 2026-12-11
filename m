Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE63606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 04:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Iim2i03i;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=X8UQyjdb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2Qbfw7HRLTlCYaXrqwyM5qB0Yrw9eQHJElJo8GscdXM=; b=Iim2i03ieiwDUdH5N8F6eYX9Nq
	LGpUYZYmMryG2WBMR4eyvNe9h8T/HjSe8FZMn/RLuRWghZ/Rscp6y3hy/WPVbDrG6wLXQ9WjDY7Ty
	vJMHVBejRXWqgizOd68//W3Jyy9Xa6qUPOmr8Gea2TCJasF/2JiIAXcxP6enMiH6bWcHfd3bxr2hO
	UUmo3dhCLV7v7zmsTUEyNF4JGYqdQoeuqB+jajZBGB/1xo+aed8Hw5RwO/i63CYZEavvuHkX8yUuc
	1+We6l8O81GrN/HqTNnZQPW6u8AcSU6HG4N4ZEVnBKkSJHVEOCmK/bGGjio+H0RVBT3Rdrbt4Nr9i
	O4pd6AgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbs6c-0000000HFe0-46me;
	Fri, 11 Dec 2026 04:19:38 +0000
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbs6Z-0000000HFd6-2Y8N
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 04:19:37 +0000
Received: by mail-pg1-x52c.google.com with SMTP id 41be03b00d2f7-ce16b3e3f93so292863a12.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 20:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796962774; x=1797567574; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2Qbfw7HRLTlCYaXrqwyM5qB0Yrw9eQHJElJo8GscdXM=;
        b=X8UQyjdb6kyHMoHaT/J7fgmaF55d3cb86oAHUqtIt0B351sGBx2h8hgeaze0c4AI8p
         ESBoYmbBp9Ay6o+hrnOeUsrA9GsNQR/93BbF23yEfzWMhljyAFqujhOQyLeCVaTpEWa2
         I+T710SIq3SkM4RdVHaP4yTCK8ZXqQSFzeggE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796962774; x=1797567574;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2Qbfw7HRLTlCYaXrqwyM5qB0Yrw9eQHJElJo8GscdXM=;
        b=tKfRcgsP6rW706h6VN0XMlLNoZKjTuXeLka1qvbuu2554T+a3EYKPhW2+EC3I1GeR/
         q+eDyFLUfPhwYGTekqXIbluHMIKHr2+BnTBIeq/6d/+RR0GIenrfTnPaNHeseRHQDw8K
         rnnk4xxqu/Ms0f4PBma5+s8saqDr5dcqppujELxLY3Xqbxq2aPAzQEX0Mz5s80jZwST4
         Lw8Q7TxtQJKimYLmZPKEfrJkbZiWo+mXru+mH2RUj8fejST53JpSjOQPcZdH231TDr0U
         Ohu1/ll8u7MFNM7nwH4vUr2G4swDBPSHNRZHKXs6DBqcwtiS8bU2Ir+CvBqghfLIKZbA
         glqQ==
X-Forwarded-Encrypted: i=1; AL+hErFSf/f6jUquAjrHavIWf5nmU011vl3Zie56kOiVMuLP2xWVMNlRKhYzZOW0X11T+ciFClmE2VYPQvamHfkUx2sL@lists.infradead.org
X-Gm-Message-State: APuU4Z8Dm01K8ap7OE5KPNaZY03XdINuKui3MNlqlra7Z+KijXWaWslY
	HiEJYWTqxkUCH4BAAIwfW3vEncB0oIo7TqlZxGN31mqDpcpzpAdOkj72aBeJjoqwJg==
X-Gm-Gg: AZFdTZf1/+TbH5tQY6KeP9FpbtK/tJ3UA4D/6qhruGrVfuYvOY2mS6MugpOzUvJEb6p
	bv8qvluqLOYPlQIsL0gIVi9Pp1407CqBHS/YCdJXcDL3/ygqLvUytQINF8ks8F10kOd9TBlsUcK
	rVW0iUr59HOx5nR962PtAPZP4VkTPUYrqRMdz8C8IUfsFf3DpItqUFwDJCLNRSNBOjwWAgCJM2q
	Yp0CKFx//8rNnlY/KjFcBLeJtRdtRNjX9fBpnBE34TqSpGe9KlMPNglungcAq2iP/fhHyLX4h8s
	8xNmiWp9ALqBGJ1Z/fs1jzt3t5/DiWglvYKNGL2ZvcRddc0l+/KUbqN+4YdBnQd1D2L0C7Cr1w0
	T+0TqoOSrv4taSiuyMy84cyw+/kph5wALwV8Mfsujn7AWW2vtDu6cyqLXLYThWVPGdnFvlMm6IP
	Hg9kXkr+A8hYc+t0Gbka/dwAoHmteSJ/C5hTG1N1Qr+V57sebHNSX1ct0vK1AlZo92ZesHrCs/C
	rTmF6giz1Q2N6cWFEwt19vHHs4U6D+0Ky36Z+AwTx14q+wqu+sSNh8f3yXCEBjpZaJlaR232hyS
	yW/jaGGNKTRQPm98w4r4tKVZ5zKiNJrcN/KVfo+DeMqI4zFUOssfIGzuyBrNFopJ8lDDUKgd11p
	bGyw5lLcl8qKexcTs7y8hng==
X-Received: by 2002:a05:6a20:4306:b0:3fa:63d2:4aa6 with SMTP id adf61e73a8af0-41f3218a021mr1450463637.36.1796962774130;
        Thu, 10 Dec 2026 20:19:34 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (123.142.199.104.bc.googleusercontent.com. [104.199.142.123])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c871d3sm579141a12.19.2026.12.10.20.19.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:19:33 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Date: Fri, 11 Dec 2026 12:19:17 +0800
Subject: [PATCH] spi: mt65xx: Use per-CPU dev_pm_qos instead of global
 cpu_latency_qos
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-spi-mt65xx-per-cpu-qos-v1-1-5f075d6ff1ae@chromium.org>
X-B4-Tracking: v=1; b=H4sIAMR5G2sC/yXMQQqDMBBA0avIrB0wwWrxKsVFEsc6BTXNRAmId
 2+0y7f4/wChwCTQFQcE2ll4XTJUWYCbzPIm5CEbdKUbpasn2hrFM86xeaSEngI6v+F3FXS6Vsa
 asR0sQe59oJHT/X71f8tmP+TiNYTz/AFkXjMgfQAAAA==
X-Change-ID: 20261208-b4-spi-mt65xx-per-cpu-qos-c241abaf7dbe
To: Mark Brown <broonie@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Leilk Liu <leilk.liu@mediatek.com>, linux-spi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Fei Shao <fshao@chromium.org>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_201935_686965_FF19F28D 
X-CRM114-Status: GOOD (  18.01  )
X-Spam-Score: -2.9 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 632556d5799a ("spi: mt65xx: add PM QoS support") toggles a global
cpu_latency_qos request around every SPI message. Each limit change
triggers wake_up_all_idle_cpus(), sending reschedule IPIs to every idle
CPU twice per message. Under periodic SPI traffic, this keeps other CPUs
out of deeper idle states and wastes power.

Switch to per-CPU DEV_PM_QOS_RESUME_LATENCY requests and update only the
CPU(s) handling the SPI controller IRQ. Updating a per-CPU request
constrains idle-state selection without waking other idle CPUs. Save the
constrained cpumask per transfer so the same CPUs are cleared even if
IRQ affinity changes mid-transfer.

Also clear the constraint on exit from mtk_spi_mem_exec_op(), which
calls mtk_spi_hw_init() without running mtk_spi_unprepare_message().

Fixes: 632556d5799a ("spi: mt65xx: add PM QoS support")
Signed-off-by: Fei Shao <fshao@chromium.org>
---
 drivers/spi/spi-mt65xx.c | 118 +++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 109 insertions(+), 9 deletions(-)

diff --git a/drivers/spi/spi-mt65xx.c b/drivers/spi/spi-mt65xx.c
index 850b3f8a9a0b..9a80363f8194 100644
--- a/drivers/spi/spi-mt65xx.c
+++ b/drivers/spi/spi-mt65xx.c
@@ -5,11 +5,14 @@
  */
 
 #include <linux/clk.h>
+#include <linux/cpu.h>
+#include <linux/cpumask.h>
 #include <linux/device.h>
 #include <linux/err.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/ioport.h>
+#include <linux/irq.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/gpio/consumer.h>
@@ -112,6 +115,8 @@
 #define DMA_ADDR_EXT_BITS		(36)
 #define DMA_ADDR_DEF_BITS		(32)
 
+#define MTK_SPI_CPU_LATENCY_US		500
+
 /**
  * struct mtk_spi_compatible - device data structure
  * @need_pad_sel:	Enable pad (pins) selection in SPI controller
@@ -148,7 +153,9 @@ struct mtk_spi_compatible {
  * @tx_sgl_len:		Size of TX DMA transfer
  * @rx_sgl_len:		Size of RX DMA transfer
  * @dev_comp:		Device data structure
- * @qos_request:	QoS request
+ * @irq:		SPI controller IRQ number
+ * @cpu_qos_req:	Resume latency requests, one per possible CPU
+ * @qos_cpumask:	CPUs with an active resume latency constraint
  * @spi_clk_hz:		Current SPI clock in Hz
  * @spimem_done:	SPI-MEM operation completion
  * @use_spimem:		Enables SPI-MEM
@@ -168,7 +175,9 @@ struct mtk_spi {
 	struct scatterlist *tx_sgl, *rx_sgl;
 	u32 tx_sgl_len, rx_sgl_len;
 	const struct mtk_spi_compatible *dev_comp;
-	struct pm_qos_request qos_request;
+	int irq;
+	struct dev_pm_qos_request *cpu_qos_req;
+	cpumask_var_t qos_cpumask;
 	u32 spi_clk_hz;
 	struct completion spimem_done;
 	bool use_spimem;
@@ -362,6 +371,93 @@ static int mtk_spi_set_hw_cs_timing(struct spi_device *spi)
 	return 0;
 }
 
+/*
+ * Constrain only the SPI IRQ target CPU(s) via per-CPU dev_pm_qos; global
+ * cpu_latency_qos wakes all idle CPUs on every update.
+ */
+static void mtk_spi_update_cpu_latency(struct mtk_spi *mdata, s32 latency_us)
+{
+	int cpu;
+
+	for_each_cpu(cpu, mdata->qos_cpumask) {
+		struct dev_pm_qos_request *req = &mdata->cpu_qos_req[cpu];
+
+		if (dev_pm_qos_request_active(req))
+			dev_pm_qos_update_request(req, latency_us);
+	}
+}
+
+static void mtk_spi_set_cpu_latency(struct mtk_spi *mdata)
+{
+	const struct cpumask *mask;
+
+	mask = irq_get_effective_affinity_mask(mdata->irq);
+	if (!mask || cpumask_empty(mask))
+		mask = irq_get_affinity_mask(mdata->irq);
+	if (!mask || cpumask_empty(mask))
+		mask = cpu_possible_mask;
+
+	/*
+	 * Snapshot the target CPUs so clearing releases the same set even if
+	 * IRQ affinity changes mid-transfer.
+	 */
+	cpumask_and(mdata->qos_cpumask, mask, cpu_possible_mask);
+	mtk_spi_update_cpu_latency(mdata, MTK_SPI_CPU_LATENCY_US);
+}
+
+static void mtk_spi_clear_cpu_latency(struct mtk_spi *mdata)
+{
+	mtk_spi_update_cpu_latency(mdata, PM_QOS_RESUME_LATENCY_NO_CONSTRAINT);
+	cpumask_clear(mdata->qos_cpumask);
+}
+
+static void mtk_spi_remove_cpu_latency(void *data)
+{
+	struct mtk_spi *mdata = data;
+	int cpu;
+
+	for_each_possible_cpu(cpu) {
+		struct dev_pm_qos_request *req = &mdata->cpu_qos_req[cpu];
+
+		if (dev_pm_qos_request_active(req))
+			dev_pm_qos_remove_request(req);
+	}
+
+	free_cpumask_var(mdata->qos_cpumask);
+}
+
+static int mtk_spi_add_cpu_latency(struct device *dev, struct mtk_spi *mdata)
+{
+	int cpu, ret;
+
+	mdata->cpu_qos_req = devm_kzalloc_objs(dev, *mdata->cpu_qos_req,
+					       nr_cpu_ids);
+	if (!mdata->cpu_qos_req)
+		return -ENOMEM;
+
+	if (!zalloc_cpumask_var(&mdata->qos_cpumask, GFP_KERNEL))
+		return -ENOMEM;
+
+	ret = devm_add_action_or_reset(dev, mtk_spi_remove_cpu_latency, mdata);
+	if (ret)
+		return ret;
+
+	for_each_possible_cpu(cpu) {
+		struct device *cpu_dev = get_cpu_device(cpu);
+
+		if (!cpu_dev)
+			continue;
+
+		ret = dev_pm_qos_add_request(cpu_dev, &mdata->cpu_qos_req[cpu],
+					     DEV_PM_QOS_RESUME_LATENCY,
+					     PM_QOS_RESUME_LATENCY_NO_CONSTRAINT);
+		if (ret < 0)
+			return ret;
+	}
+
+	return 0;
+}
+
 static int mtk_spi_hw_init(struct spi_controller *host,
 			   struct spi_device *spi)
 {
@@ -370,7 +466,6 @@ static int mtk_spi_hw_init(struct spi_controller *host,
 	struct mtk_chip_config *chip_config = spi->controller_data;
 	struct mtk_spi *mdata = spi_controller_get_devdata(host);
 
-	cpu_latency_qos_update_request(&mdata->qos_request, 500);
 	cpha = spi->mode & SPI_CPHA ? 1 : 0;
 	cpol = spi->mode & SPI_CPOL ? 1 : 0;
 
@@ -465,6 +560,7 @@ static int mtk_spi_hw_init(struct spi_controller *host,
 
 	/* set hw cs timing */
 	mtk_spi_set_hw_cs_timing(spi);
+	mtk_spi_set_cpu_latency(mdata);
 	return 0;
 }
 
@@ -479,7 +575,7 @@ static int mtk_spi_unprepare_message(struct spi_controller *host,
 {
 	struct mtk_spi *mdata = spi_controller_get_devdata(host);
 
-	cpu_latency_qos_update_request(&mdata->qos_request, PM_QOS_DEFAULT_VALUE);
+	mtk_spi_clear_cpu_latency(mdata);
 	return 0;
 }
 
@@ -1066,8 +1162,8 @@ static int mtk_spi_mem_exec_op(struct spi_mem *mem,
 
 	tx_tmp_buf = kzalloc(tx_size, GFP_KERNEL | GFP_DMA);
 	if (!tx_tmp_buf) {
-		mdata->use_spimem = false;
-		return -ENOMEM;
+		ret = -ENOMEM;
+		goto err_exit;
 	}
 
 	tx_tmp_buf[0] = op->cmd.opcode;
@@ -1157,6 +1253,7 @@ static int mtk_spi_mem_exec_op(struct spi_mem *mem,
 			 tx_size, DMA_TO_DEVICE);
 err_exit:
 	kfree(tx_tmp_buf);
+	mtk_spi_clear_cpu_latency(mdata);
 	mdata->use_spimem = false;
 
 	return ret;
@@ -1244,6 +1341,7 @@ static int mtk_spi_probe(struct platform_device *pdev)
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;
+	mdata->irq = irq;
 
 	if (!dev->dma_mask)
 		dev->dma_mask = &dev->coherent_dma_mask;
@@ -1320,13 +1418,16 @@ static int mtk_spi_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to register irq\n");
 
-	cpu_latency_qos_add_request(&mdata->qos_request, PM_QOS_DEFAULT_VALUE);
+	ret = mtk_spi_add_cpu_latency(dev, mdata);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to add CPU latency requests\n");
+
 	pm_runtime_enable(dev);
 
 	ret = spi_register_controller(host);
 	if (ret) {
 		pm_runtime_disable(dev);
-		cpu_latency_qos_remove_request(&mdata->qos_request);
 		return dev_err_probe(dev, ret, "failed to register host\n");
 	}
 
@@ -1341,7 +1442,6 @@ static void mtk_spi_remove(struct platform_device *pdev)
 
 	spi_unregister_controller(host);
 
-	cpu_latency_qos_remove_request(&mdata->qos_request);
 	if (mdata->use_spimem && !completion_done(&mdata->spimem_done))
 		complete(&mdata->spimem_done);
 

---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261208-b4-spi-mt65xx-per-cpu-qos-c241abaf7dbe


