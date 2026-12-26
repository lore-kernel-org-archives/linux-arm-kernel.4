Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73611606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uv5bgbHb;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZT8mHz7F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PpXpBr1o0mUI+Mk4SqXyjYmJV6hPomSaSuhtYAGc5go=; b=Uv5bgbHbIBctsB
	YyRduG5f1n9ZG6yU22kdwchaXCcKlOoldt+Oa3HX0ussIib+6CQPTJEsbbJkJE/gCJ/Fp++c3mr1H
	GvGMBvDZ+THqupGqT7JMM8doH1jOwKnf3T+2Bguk/OEO3sJQKiByn2YaH5lEbH1TC+vbav0eZqLFL
	kE7j0W3fBwmZUmY8W/IYvK4E8z8SV6+GnMkn04HLScBlk0235p7NExeY4y0tRwJXTGzTBYEuGq1uW
	zf7fEqJ7KiMLQyouTjpETmfRj0MgJDJTs92ZGegwGIApax/Uqf68xNQDNhIbVnelCvRaBXKveetKn
	/ssimivHSQgM6SVweQwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN0P-0000000H9lx-1n2N;
	Sat, 26 Dec 2026 08:19:57 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN03-0000000H9Sp-2zNA
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:19:37 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6d9f4089debso764130a12.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273174; x=1798877974; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PpXpBr1o0mUI+Mk4SqXyjYmJV6hPomSaSuhtYAGc5go=;
        b=ZT8mHz7FR37FyneoHa79T4J6F64iJtIUQVjIZpfbmh3GY8cLAqVaPf4SBB+RhJp70Z
         UrN9SN/Vi/Lv5TcSVHCTgYkggIpiruYTej561pbzTy928Iq3r7Q1pyv81p4naj3zjR3O
         vVZPEGWhREd7fEQxCZHabWJxRDxDYOvSNiSFBYIVH3v3Lmvcmm6wq1Ncfvgfn9+pVXIa
         Spy6uPwtcrMzNB+Ow7Bt5VfqGEca8ByLDKTAlaHgtHK1A/yJkWhCog0sOlN2pUbygRCB
         HjTN2VGzH1chgymyNyECAEPp4lRt6KPQPmSdORNgU1oAdyG/qlXQbOrVnAYZjbM33rvW
         ZmJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273174; x=1798877974;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PpXpBr1o0mUI+Mk4SqXyjYmJV6hPomSaSuhtYAGc5go=;
        b=CD+X/n+2zB8e8j5b+jpDgYlDMAYgq9MY00llAmCwUfMVNu9CGGZGwxNN2BqjQ62KMa
         g6O5pWxvs0g4zv1KATP62G8z825b+W9mUD3AJKwogUJU8qd4kdUx/q/lAXpSgHHGHEkx
         Wzi5ODp7mry/MER2rZAFocLUX7UovxLjm4K3a+pcYosvpNR6vq99D/iTOB6vNfJbK8Fy
         /Y4tq4KYsSX4hvNmS1WiywxYIxGYrlSYUIZq7on1znuKgeT/71U7aWo/y/6cp8DnPuH/
         r7Cxmf0/Gg6bqVO2Lqqda5tmDJ0WG2llEk4ebkvOzgM7dOOJWf425v+zeKdYu3W2jdLG
         2+4Q==
X-Forwarded-Encrypted: i=1; AL+hErGkN8dHTLUb7BYDr/plldXiLvboE8RQJQwegdF7HsLL6CX7PVu9QKdqrFwyVev9MsyuapEDMMVlZR0k0GQDtglY@lists.infradead.org
X-Gm-Message-State: AB4q+uGge8UEKjmky5tbK4MEyvhLEHFYkpQdGxt2oYOVhqg6218tjBI9
	n1+lXXWriDSdo54hN/VrrRQG4YAonMg8Vi4T1tVVMyvNRA7SR+NYGUtXQ0LNOgP61aQ=
X-Gm-Gg: AZFdTZfdjqAJfAfcFw7xA3V5r3Enr6r8ltqTb66ibIRW5UBUUDVnrtxb5jUNqJfxIop
	Btc3tv+fiZzrRvr9Nvd08AfZPW0BsRQVRBDCHI6RSKZAjAF3KK5lVIP1NbOWXV5/VM58lQ96SsM
	vwYyHtw+gkcj+QOLZmMQtG6/vgrgcwTvggMfcBNEBw0yHHhBIK4Wv/kywrHnxtxDZ3nsvc2v3zU
	b5mpu1bFqzVCqcBWLzIagDvRxCrDD34NHNGtRmMvS+U40P5uz7DLMWmgBEucn/h2x1Tw70YpVs+
	AGyONcDcViUSapklgihCx+mEDFIuHhEhSRWRNxSZNky8pIWxfn0bI5ZJrSADUXTRWovD7MyoGWD
	UnvaQzC6VGVuEaNWaLW7Jxoz1NPDGQy61E9RGgTrYXSiS7RGB5RsH55q+e5nCyT2MIej0oHetWY
	LHKT75f71POis+gHS2C4frxBlnyLqWnYOIa0O+SMNfk3z5JNFEjJwgmdXN6uDHpdYQa5WLBPSUf
	b3ycXByePhhJfpZsWptsrlaGKu/iAvVGqJFRV2LDWeN6La2f6UuaWJubDBAIbWtxFxO+N9Ad+xf
	DdQxEKfDNDqjkC5BiRCV3U+qUFIxmSY54pQn4bacEekCdDSxEYDIUFImWEuA9bVMuijuzu0QYE4
	vvXqxvVFCmPOde/m766vPr4LpFGU/UAtdtfz/zr+9d5segIbcudRf+lpPu3sb
X-Received: by 2002:a05:6402:2410:b0:6d1:c8a5:cad1 with SMTP id 4fb4d7f45d1cf-6d2ffda14e8mr7304149a12.26.1798273173973;
        Sat, 26 Dec 2026 00:19:33 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:33 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:12 +0000
Subject: [PATCH 14/15] scsi: ufs: dwc-google: enable per-queue MCQ IRQs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-blazer-ufs-v1-14-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
In-Reply-To: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_001936_041377_61C868E1 
X-CRM114-Status: GOOD (  28.54  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable per-queue MCQ completion interrupts on Tensor G5 so completions
are handled per hardware queue on the submitting CPUs instead of
scanning every non-poll queue on the single main UFSHCI interrupt line.

This Synopsys DesignWare UFSHC revision does not support MSI-based ESI.
Instead, Tensor G5 routes 16 dedicated level-high interrupts from MCQ
interrupt aggregation groups 0 through 15 to the GIC. The number of
hardware queues is only known once MCQ is set up, and the blk-mq queue
map only once the SCSI host has been added, which happens before the
core calls vops->config_esi.

Implement vops->config_esi to request one named "mcq-iag<N>" interrupt
per non-poll hardware queue on first entry (after hba->uhq and MCQ DMA
rings are allocated, so devres frees them in reverse order) and set
UFSHCD_QUIRK_MCQ_BROKEN_INTR so the core keeps CQES and IAGES masked on
the main interrupt.

Bind each completion queue to its aggregation group through REG_CQCFG
and ufshcd_mcq_write_mcqiacr() (threshold 1), and on first use steer
each interrupt to the online CPUs blk-mq maps to its queue. If the
device tree supplies fewer interrupts than there are queues, or
requesting them fails, keep using the main interrupt.

Implement vops->mcq_set_irq_state so the core enables the per-queue
interrupts only after ufshcd_mcq_make_queues_operational() and disables
and synchronizes them in ufshcd_hba_stop() and probe teardown. Track
operational state under cq_irq_lock so PM suspend, resume, and shutdown
never re-enable per-queue interrupts while the controller is stopped.

In the per-queue handler, when CQIS is zero and INT_AGGR_STATUS_BIT is
set, reset MCQIACR and poll the completion queue so a level-high
aggregation line cannot stay asserted and no completion arriving between
CQIS read and MCQIACR reset is lost.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/host/ufs-dwc-google.c | 306 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 301 insertions(+), 5 deletions(-)

diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
index f43fb779b6c0..f706427fa373 100644
--- a/drivers/ufs/host/ufs-dwc-google.c
+++ b/drivers/ufs/host/ufs-dwc-google.c
@@ -9,17 +9,23 @@
 #include <linux/array_size.h>
 #include <linux/bitfield.h>
 #include <linux/bits.h>
+#include <linux/blk-mq.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/compiler.h>
+#include <linux/cpumask.h>
 #include <linux/delay.h>
 #include <linux/dev_printk.h>
 #include <linux/device.h>
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/errno.h>
+#include <linux/gfp_types.h>
 #include <linux/gpio/consumer.h>
+#include <linux/interrupt.h>
 #include <linux/io.h>
+#include <linux/kconfig.h>
+#include <linux/lockdep.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/notifier.h>
@@ -29,8 +35,11 @@
 #include <linux/pm_runtime.h>
 #include <linux/regulator/consumer.h>
 #include <linux/reset.h>
+#include <linux/sprintf.h>
 #include <linux/types.h>
 
+#include <scsi/scsi_host.h>
+
 #include <ufs/ufshcd.h>
 #include <ufs/ufshci.h>
 #include <ufs/unipro.h>
@@ -58,12 +67,33 @@
 #define MCQ_CQD_STRIDE			0x8
 #define MCQ_CQIS_STRIDE			0xc
 
+#define UFS_DWC_GOOGLE_MCQIACR_CONFIG	(INT_AGGR_ENABLE | \
+					 INT_AGGR_PARAM_WRITE | \
+					 INT_AGGR_COUNTER_AND_TIMER_RESET | \
+					 INT_AGGR_COUNTER_THLD_VAL(1))
+#define UFS_DWC_GOOGLE_MCQIACR_RESET	(INT_AGGR_ENABLE | \
+					 INT_AGGR_COUNTER_AND_TIMER_RESET)
+
+struct ufs_dwc_google_cq_irq {
+	struct ufs_hba *hba;
+	const char *name;
+	int irq;
+	unsigned int qid;
+};
+
 struct ufs_dwc_google_host {
 	void __iomem *top_mmio;
 	struct gpio_desc *reset;
 	struct clk *aux;
 	struct notifier_block genpd_nb;
+	struct mutex cq_irq_lock;	/* serializes CQ IRQ enable/disable */
+	struct ufs_dwc_google_cq_irq *cq_irqs;
+	unsigned int nr_cq_irqs;
 	bool aux_enabled;
+	bool cq_irqs_probed;
+	bool cq_irqs_affinity_set;
+	bool mcq_active;		/* protected by cq_irq_lock */
+	bool cq_irqs_enabled;		/* protected by cq_irq_lock */
 	bool ah8_paused;		/* protected by hba->ahit_mutex */
 };
 
@@ -127,6 +157,45 @@ static void ufs_dwc_google_disable_aux_action(void *host)
 	ufs_dwc_google_disable_aux(host);
 }
 
+static void ufs_dwc_google_set_cq_irqs(struct ufs_dwc_google_host *host,
+				       bool enable)
+{
+	unsigned int i;
+
+	lockdep_assert_held(&host->cq_irq_lock);
+
+	if (!host->nr_cq_irqs || host->cq_irqs_enabled == enable)
+		return;
+
+	for (i = 0; i < host->nr_cq_irqs; i++) {
+		if (enable)
+			enable_irq(host->cq_irqs[i].irq);
+		else
+			disable_irq(host->cq_irqs[i].irq);
+	}
+
+	host->cq_irqs_enabled = enable;
+}
+
+static void ufs_dwc_google_enable_cq_irqs(struct ufs_dwc_google_host *host,
+					  bool enable)
+{
+	guard(mutex)(&host->cq_irq_lock);
+	if (enable && !host->mcq_active)
+		return;
+
+	ufs_dwc_google_set_cq_irqs(host, enable);
+}
+
+static void ufs_dwc_google_mcq_set_irq_state(struct ufs_hba *hba, bool enable)
+{
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+
+	guard(mutex)(&host->cq_irq_lock);
+	host->mcq_active = enable;
+	ufs_dwc_google_set_cq_irqs(host, enable);
+}
+
 static int ufs_dwc_google_init_mphy(struct device *dev)
 {
 	static const char * const supplies[] = { "vdd-mphy", "vddh-mphy" };
@@ -166,10 +235,19 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 	if (!host)
 		return -ENOMEM;
 
+	ret = devm_mutex_init(dev, &host->cq_irq_lock);
+	if (ret)
+		return ret;
+
 	host->top_mmio = devm_platform_ioremap_resource_byname(pdev, "top");
 	if (IS_ERR(host->top_mmio))
 		return PTR_ERR(host->top_mmio);
 
+	/* The per-queue interrupts are requested once MCQ is set up. */
+	ret = platform_irq_count(pdev);
+	if (ret == -EPROBE_DEFER)
+		return ret;
+
 	host->reset = devm_gpiod_get(dev, "reset", GPIOD_ASIS);
 	if (IS_ERR(host->reset))
 		return dev_err_probe(dev, PTR_ERR(host->reset),
@@ -241,6 +319,7 @@ static void ufs_dwc_google_exit(struct ufs_hba *hba)
 {
 	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
 
+	ufs_dwc_google_enable_cq_irqs(host, false);
 	gpiod_set_value_cansleep(host->reset, 1);
 }
 
@@ -443,6 +522,8 @@ static int ufs_dwc_google_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 	if (ret)
 		return ret;
 
+	ufs_dwc_google_enable_cq_irqs(host, true);
+
 	/*
 	 * If an earlier resume rollback failed to re-enter Hibern8 after
 	 * PRE_CHANGE paused Auto-Hibern8, the link is already active and no
@@ -454,6 +535,125 @@ static int ufs_dwc_google_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 	return 0;
 }
 
+static irqreturn_t ufs_dwc_google_mcq_intr(int irq, void *data)
+{
+	struct ufs_dwc_google_cq_irq *cq_irq = data;
+	struct ufs_hba *hba = cq_irq->hba;
+	unsigned int qid = cq_irq->qid;
+	u32 events;
+
+	events = ufshcd_mcq_read_cqis(hba, qid);
+	if (!events) {
+		if (ufshcd_mcq_read_mcqiacr(hba, qid) & INT_AGGR_STATUS_BIT) {
+			ufshcd_mcq_write_mcqiacr(hba,
+						 UFS_DWC_GOOGLE_MCQIACR_RESET,
+						 qid);
+			ufshcd_mcq_poll_cqe_lock(hba, &hba->uhq[qid]);
+			return IRQ_HANDLED;
+		}
+		return IRQ_NONE;
+	}
+
+	ufshcd_mcq_write_cqis(hba, events, qid);
+	ufshcd_mcq_write_mcqiacr(hba, UFS_DWC_GOOGLE_MCQIACR_RESET, qid);
+
+	if (events & UFSHCD_MCQ_CQIS_TAIL_ENT_PUSH_STS)
+		ufshcd_mcq_poll_cqe_lock(hba, &hba->uhq[qid]);
+
+	return IRQ_HANDLED;
+}
+
+/*
+ * Request one interrupt per non-poll MCQ completion queue using the
+ * "mcq-iag<N>" interrupt names wired to MCQ interrupt aggregation groups
+ * 0..N-1. Keep them disabled until the core calls .mcq_set_irq_state() after
+ * making the queues operational. Without enough interrupts, fall back to the
+ * main interrupt.
+ */
+static void ufs_dwc_google_request_cq_irqs(struct ufs_hba *hba)
+{
+	struct platform_device *pdev = to_platform_device(hba->dev);
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+	struct ufs_dwc_google_cq_irq *cq_irqs;
+	struct device *dev = hba->dev;
+	unsigned int nr_irqs, i;
+	int nr_avail, ret;
+	char *name;
+
+	nr_irqs = hba->nr_hw_queues - hba->nr_queues[HCTX_TYPE_POLL];
+	if (!nr_irqs)
+		return;
+
+	nr_avail = platform_irq_count(pdev) - 1;
+	if (nr_avail <= 0)
+		return;
+
+	if (nr_irqs > FIELD_MAX(CQCFG_IAG_MASK) + 1) {
+		dev_warn(dev, "%u queues exceed %lu MCQ IAGs, using single interrupt\n",
+			 nr_irqs, FIELD_MAX(CQCFG_IAG_MASK) + 1);
+		return;
+	}
+
+	if (nr_avail < nr_irqs) {
+		dev_warn(dev, "%u queues but %d MCQ interrupts, using single interrupt\n",
+			 nr_irqs, nr_avail);
+		return;
+	}
+
+	cq_irqs = devm_kzalloc_objs(dev, *cq_irqs, nr_irqs);
+	if (!cq_irqs)
+		return;
+
+	for (i = 0; i < nr_irqs; i++) {
+		char irq_name[20];
+
+		snprintf(irq_name, sizeof(irq_name), "mcq-iag%u", i);
+		cq_irqs[i].hba = hba;
+		cq_irqs[i].qid = i;
+		cq_irqs[i].irq = platform_get_irq_byname(pdev, irq_name);
+		if (cq_irqs[i].irq < 0) {
+			ret = cq_irqs[i].irq;
+			goto err;
+		}
+
+		name = devm_kasprintf(dev, GFP_KERNEL, "%s-cq%u",
+				      dev_name(dev), i);
+		if (!name) {
+			ret = -ENOMEM;
+			goto err;
+		}
+		cq_irqs[i].name = name;
+
+		ret = devm_request_irq(dev, cq_irqs[i].irq,
+				       ufs_dwc_google_mcq_intr, IRQF_NO_AUTOEN,
+				       name, &cq_irqs[i]);
+		if (ret) {
+			devm_kfree(dev, name);
+			goto err;
+		}
+	}
+
+	host->cq_irqs = cq_irqs;
+	host->nr_cq_irqs = nr_irqs;
+
+	/*
+	 * Completions are signalled on the per-queue interrupts only, so keep
+	 * CQES and IAGES masked on the main interrupt.
+	 */
+	hba->quirks |= UFSHCD_QUIRK_MCQ_BROKEN_INTR;
+
+	return;
+
+err:
+	while (i--) {
+		devm_free_irq(dev, cq_irqs[i].irq, &cq_irqs[i]);
+		devm_kfree(dev, cq_irqs[i].name);
+	}
+	devm_kfree(dev, cq_irqs);
+	dev_warn(dev, "failed to request MCQ interrupts (%d), using single interrupt\n",
+		 ret);
+}
+
 static int ufs_dwc_google_mcq_config_resource(struct ufs_hba *hba)
 {
 	hba->mcq_base = hba->mmio_base + ufshcd_mcq_queue_cfg_addr(hba);
@@ -485,6 +685,90 @@ static int ufs_dwc_google_op_runtime_config(struct ufs_hba *hba)
 	return 0;
 }
 
+/*
+ * Steer each per-queue interrupt to the CPUs that blk-mq maps to its hardware
+ * queue, so that completions are handled on the submitting CPUs.
+ */
+static void ufs_dwc_google_set_cq_irq_affinity(struct ufs_hba *hba)
+{
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+	struct blk_mq_tag_set *tag_set = &hba->host->tag_set;
+	const struct blk_mq_queue_map *map;
+	unsigned int i, type, cpu;
+	cpumask_var_t mask;
+	int ret;
+
+	if (!IS_ENABLED(CONFIG_SMP))
+		return;
+
+	if (!zalloc_cpumask_var(&mask, GFP_KERNEL))
+		return;
+
+	for (i = 0; i < host->nr_cq_irqs; i++) {
+		cpumask_clear(mask);
+		for (type = 0; type < tag_set->nr_maps; type++) {
+			map = &tag_set->map[type];
+			if (type == HCTX_TYPE_POLL || !map->nr_queues)
+				continue;
+
+			for_each_possible_cpu(cpu)
+				if (map->mq_map[cpu] == i)
+					cpumask_set_cpu(cpu, mask);
+		}
+
+		cpumask_and(mask, mask, cpu_online_mask);
+		if (cpumask_empty(mask))
+			continue;
+
+		ret = irq_set_affinity(host->cq_irqs[i].irq, mask);
+		if (ret)
+			dev_warn(hba->dev, "failed to set CQ%u IRQ affinity (%d)\n",
+				 i, ret);
+	}
+
+	free_cpumask_var(mask);
+}
+
+static int ufs_dwc_google_config_esi(struct ufs_hba *hba)
+{
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+	unsigned int i;
+
+	/*
+	 * Request the per-queue IRQs here rather than in mcq_config_resource()
+	 * so devres frees them before hba->uhq and MCQ DMA memory, and so an
+	 * SDB fallback never leaves unused IRQs registered.
+	 */
+	if (!host->cq_irqs_probed) {
+		ufs_dwc_google_request_cq_irqs(hba);
+		host->cq_irqs_probed = true;
+	}
+
+	if (!host->nr_cq_irqs)
+		return -EOPNOTSUPP;
+
+	ufs_dwc_google_mcq_set_irq_state(hba, false);
+
+	for (i = 0; i < host->nr_cq_irqs; i++) {
+		u32 events = ufshcd_mcq_read_cqis(hba, i);
+
+		if (events)
+			ufshcd_mcq_write_cqis(hba, events, i);
+
+		ufsmcq_writel(hba, CQCFG_IAGVLD | FIELD_PREP(CQCFG_IAG_MASK, i),
+			      ufshcd_mcq_cfg_offset(REG_CQCFG, i));
+		ufshcd_mcq_write_mcqiacr(hba, UFS_DWC_GOOGLE_MCQIACR_CONFIG, i);
+	}
+
+	/* The blk-mq queue map is known now. This also runs after host reset. */
+	if (!host->cq_irqs_affinity_set) {
+		ufs_dwc_google_set_cq_irq_affinity(hba);
+		host->cq_irqs_affinity_set = true;
+	}
+
+	return 0;
+}
+
 static const struct ufs_hba_variant_ops ufs_dwc_google_hba_vops = {
 	.name			= "ufs-dwc-google",
 	.init			= ufs_dwc_google_init,
@@ -499,6 +783,8 @@ static const struct ufs_hba_variant_ops ufs_dwc_google_hba_vops = {
 	.device_reset		= ufs_dwc_google_device_reset,
 	.mcq_config_resource	= ufs_dwc_google_mcq_config_resource,
 	.op_runtime_config	= ufs_dwc_google_op_runtime_config,
+	.config_esi		= ufs_dwc_google_config_esi,
+	.mcq_set_irq_state	= ufs_dwc_google_mcq_set_irq_state,
 };
 
 static int ufs_dwc_google_probe(struct platform_device *pdev)
@@ -513,8 +799,10 @@ static void ufs_dwc_google_shutdown(struct platform_device *pdev)
 
 	host = ufshcd_get_variant(hba);
 
-	if (ufshcd_is_link_off(hba) && !hba->is_irq_enabled)
+	if (ufshcd_is_link_off(hba) && !hba->is_irq_enabled) {
+		ufs_dwc_google_enable_cq_irqs(host, false);
 		ufs_dwc_google_disable_aux(host);
+	}
 }
 
 static int ufs_dwc_google_pm_suspend(struct device *dev,
@@ -525,10 +813,13 @@ static int ufs_dwc_google_pm_suspend(struct device *dev,
 	int ret;
 
 	host = ufshcd_get_variant(hba);
+	ufs_dwc_google_enable_cq_irqs(host, false);
 
 	ret = suspend_fn(dev);
-	if (ret)
+	if (ret) {
+		ufs_dwc_google_enable_cq_irqs(host, true);
 		return ret;
+	}
 
 	if (!ufshcd_is_link_active(hba))
 		ufs_dwc_google_disable_aux(host);
@@ -550,10 +841,15 @@ static int ufs_dwc_google_pm_resume(struct device *dev,
 		return ret;
 
 	ret = resume_fn(dev);
-	if (ret && !ufshcd_is_link_active(hba))
-		ufs_dwc_google_disable_aux(host);
+	if (ret) {
+		if (!ufshcd_is_link_active(hba))
+			ufs_dwc_google_disable_aux(host);
+		return ret;
+	}
+
+	ufs_dwc_google_enable_cq_irqs(host, true);
 
-	return ret;
+	return 0;
 }
 
 static int ufs_dwc_google_system_suspend(struct device *dev)

-- 
2.98.0.rc2.307.g244b56dba8-goog


