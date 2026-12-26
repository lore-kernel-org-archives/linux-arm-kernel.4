Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C03F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zvu1gUZ9;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SrnVi2Xr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yJvv6nWr8ljWNymLrmFjcp2+4TRm1yCKynez6xKcvbw=; b=Zvu1gUZ9TB5bzt
	SYOdX5mlVXrULI2SufYPCu0vfEYkwdZI2bbj6+flgPTEQsWsw9IUbyKeP1JrqPAvC91hpqQDlmpnt
	+9Pp1JQJVdvRSrAlDEsxLODgoXbVa6KN7rrUYDonrNU9jNGIadpjvii/OKOiaTc1dG+2NZUwsNAy8
	/XZWIydwN+6YVWvFVaH+dJ0xbXkK9fxoLjJxLsZDnpoK4x2TjjI4CuBK9TyT/nilNFTAbOOKrq8aI
	qBxZJQWvvuDugxmAFj3zpoWTU0Ji7+8SPpHESAjC3jGIkovEGcxFRvZS0egFA7QQlm5VqnCzGxMKe
	T8jUkwnTYgNUnoBO1ZAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN0K-0000000H9eU-0bhn;
	Sat, 26 Dec 2026 08:19:52 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMzv-0000000H9L7-2Fsi
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:19:29 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so4734770a12.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273165; x=1798877965; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yJvv6nWr8ljWNymLrmFjcp2+4TRm1yCKynez6xKcvbw=;
        b=SrnVi2Xr5J6sbJT7a0qEFz1tPc6py7fLP8srK4kFLZV8/MHBlxQVQnxs+qP9w05MQM
         yXZROQTpA6RoaaD3dYa5D5/4ZN0wkmXpzRtxuH6rAv2Lp+ED3peIYUnY3eiocRK0DHeI
         vn++MLSh5BRuFQCdvFiTMuPjDTIpRWK4tFZRnTKM/MK5MOmt9v7Z+/VJihkK4jOegheN
         nJmQLTxoLkInF5fAQNl8i9mCXDM1sgtcmUAkNq+avBsBZdK6FamboWKO08qnFOfmyUxS
         N6IzcwyEtyeW4giqh606WF/fFOoqc7ksfnW495J8nFOWKSchPpqIl8SCOJK2Iuuxjy41
         JwOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273165; x=1798877965;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yJvv6nWr8ljWNymLrmFjcp2+4TRm1yCKynez6xKcvbw=;
        b=ZjbhO6pomztWBl49weVW6qf27t4j+UG3kuX45Ih8h97XNtCDSj/DvzXFmzNsj7qdw8
         E3X6FZz/difLIMUE3GK2d5X3PmjpL1xWqntvZryMbFzECcB5VH/iRLkYFaKwzdjooIRi
         IvER6OhkiWLywtc7SpoQq7e5DoHvQUpOh2udwEiaI8KkqSLciQRGZDWlDpAif/E/HvVC
         Gde6jc23XJWNVzJ9IJEUqREC0C9IUin3+Dy4QyZ8xY8Vt2ok+8B4mf7alP/VZithDMYP
         qahOR6PMfzm03TZGZiEl94ET7vrbEXI6uARLdUVhvAVXjSCxCOIxfQKjoRgnhRS2FqL0
         cuvw==
X-Forwarded-Encrypted: i=1; AL+hErFeIZUIkAFZ6J/Wv04fEL9j4IhuXU0fedw4eO36rHcSrxEuR6pCovhRj2BXYAOdTgaEeOXUIboQLCEcmuG3dNbE@lists.infradead.org
X-Gm-Message-State: AB4q+uE2sYY0id4+Kb4SSJd8MDtekgN4BfocjUd4CRkDyAz0ON3SHiKd
	C7rZe1yoetc4SDd5dFPAGMja2E1i+3ONoV+wXNZUUAL4z2HNj7Q4BJT40Gm3GWIa4Zw=
X-Gm-Gg: AZFdTZeLWW7N8HlFuPBHrOeeqr3eYo8rXsCX5EAs5tpdc9Fo1gwkmsw8u217C0aQSma
	/GL8MZkvy+asZ/8dNdNPwxdaHkkluANVKTF9G+0CvmtPf+EJ9DWbFb86IQIewW8eF1NErcgsd+y
	eEi8ukaLAmkafb4QWQAjYJ542uE+qcHi04cVvXVBi61cZhWZg9IvQbb7Bq7sLqK0ofB6qa6e2Oj
	ZeeqOGLc4jhze6Tkf5kQHLhIuwTVNlQrt7aNpMQExW3XtXWFR4bKmQ23vlcWfUmExNj14bai5k8
	90Ng33Cwscymyfhbzk1ddrV+kOHOMGPTPfPjAx7UNfhUBUXVQAUPCMgjrMpBptPnMaEhDipzKWl
	0L5ENR7FYOhOYMcCUe37wUjmJMlNtrD/glVfBAn9ijT2lk5LNi4eIVfnFpyjINzViO+NtFubMrb
	D8Dh0K5F6gBsiovZXWJv26gqoRbrcTDVZxiBRm69TjrsG57T4gkI1wFnyu+/D5bm8zvH3C32EbY
	CZmNURNnYqKPAdLmgfpht6uz/wq0YfjY30DRKTpPigmQovCvNg5Mb72ZdVbhOF6qhX5vChpppOt
	t7Q0+KpHhtOtBoEMOMBrKyk44gFJCl5MzFssFP171QZCfiLBYlCjgmT7cmCXkHjoDX6OlCXBqm/
	U8CagUWopknjZWXMam/IB/xmYvh3gL9VUR2ScThE=
X-Received: by 2002:a05:6402:5113:b0:6ba:9d0c:cca4 with SMTP id 4fb4d7f45d1cf-6d2ff8cc12fmr7731168a12.33.1798273165639;
        Sat, 26 Dec 2026 00:19:25 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:24 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:07 +0000
Subject: [PATCH 09/15] scsi: ufs: core: add mcq_set_irq_state variant op
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-blazer-ufs-v1-9-b40144510d55@linaro.org>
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
X-CRM114-CacheID: sfid-20261226_001928_251767_F4F7A1A7 
X-CRM114-Status: GOOD (  12.43  )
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

Host drivers with per-queue MCQ interrupts enabled in vops->config_esi()
can run their completion queue handlers while the controller or queues
are not ready.

This happens during probe before queue initialization, on probe failure
after ufshcd_config_mcq(), when HCE is cleared on reset, remove,
shutdown, or link-off suspend, and while
ufshcd_mcq_make_queues_operational() resets queue state without holding
cq_lock.

The core triggers these gaps because ufshcd_hba_stop() disables only the
main hba->irq before clearing HCE, ufshcd_init() does not disable
host-managed MCQ interrupts on its error path, and ufshcd_config_mcq()
calls vops->config_esi() before ufshcd_mcq_make_queues_operational().

Add an mcq_set_irq_state() callback to struct ufs_hba_variant_ops. Call
it with enable=false in ufshcd_hba_stop() before clearing HCE and in the
ufshcd_init() error path before ufshcd_hba_exit() so host drivers can
disable and synchronize their per-queue MCQ interrupts while the
controller is stopped.

Call it with enable=true in ufshcd_config_mcq() when ESI is enabled,
after ufshcd_mcq_make_queues_operational() and ufshcd_mcq_config_mac()
complete.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd-priv.h | 7 +++++++
 drivers/ufs/core/ufshcd.c      | 4 ++++
 include/ufs/ufshcd.h           | 5 +++++
 3 files changed, 16 insertions(+)

diff --git a/drivers/ufs/core/ufshcd-priv.h b/drivers/ufs/core/ufshcd-priv.h
index 8352c0dbda2e..33dbdd03d0aa 100644
--- a/drivers/ufs/core/ufshcd-priv.h
+++ b/drivers/ufs/core/ufshcd-priv.h
@@ -305,6 +305,13 @@ static inline int ufshcd_mcq_vops_config_esi(struct ufs_hba *hba)
 	return -EOPNOTSUPP;
 }
 
+static inline void ufshcd_mcq_vops_set_irq_state(struct ufs_hba *hba,
+						 bool enable)
+{
+	if (hba->vops && hba->vops->mcq_set_irq_state)
+		hba->vops->mcq_set_irq_state(hba, enable);
+}
+
 static inline u32 ufshcd_vops_freq_to_gear_speed(struct ufs_hba *hba, unsigned long freq)
 {
 	if (hba->vops && hba->vops->freq_to_gear_speed)
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index fe1719826a3d..ed9b748fb558 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -5217,6 +5217,7 @@ void ufshcd_hba_stop(struct ufs_hba *hba)
 	int err;
 
 	ufshcd_disable_irq(hba);
+	ufshcd_mcq_vops_set_irq_state(hba, false);
 	ufshcd_writel(hba, CONTROLLER_DISABLE,  REG_CONTROLLER_ENABLE);
 	err = ufshcd_wait_for_register(hba, REG_CONTROLLER_ENABLE,
 					CONTROLLER_ENABLE, CONTROLLER_DISABLE,
@@ -9502,6 +9503,8 @@ static void ufshcd_config_mcq(struct ufs_hba *hba)
 
 	ufshcd_mcq_make_queues_operational(hba);
 	ufshcd_mcq_config_mac(hba, hba->nutrs);
+	if (hba->mcq_esi_enabled)
+		ufshcd_mcq_vops_set_irq_state(hba, true);
 
 	dev_info(hba->dev, "MCQ configured, nr_queues=%d, io_queues=%d, read_queue=%d, poll_queues=%d, queue_depth=%d\n",
 		 hba->nr_hw_queues, hba->nr_queues[HCTX_TYPE_DEFAULT],
@@ -11563,6 +11566,7 @@ int ufshcd_init(struct ufs_hba *hba, void __iomem *mmio_base, unsigned int irq)
 	return 0;
 
 out_release:
+	ufshcd_mcq_vops_set_irq_state(hba, false);
 	ufshcd_release(hba);
 out_disable:
 	hba->is_irq_enabled = false;
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index c0eb33845360..f94fe6a1c20a 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -421,6 +421,10 @@ struct ufshcd_tx_eq_params {
  * @op_runtime_config: called to config Operation and runtime regs Pointers
  * @get_outstanding_cqs: called to get outstanding completion queues
  * @config_esi: called to config Event Specific Interrupt
+ * @mcq_set_irq_state: called from sleepable process context without spinlocks
+ *	to enable or disable host-managed MCQ interrupts around controller stop,
+ *	probe teardown, and MCQ queue setup. Must be idempotent and safe to call
+ *	before @config_esi.
  * @config_scsi_dev: called to configure SCSI device parameters
  * @freq_to_gear_speed: called to map clock frequency to the max supported gear speed
  * @apply_tx_eqtr_settings: called to apply settings for TX Equalization
@@ -478,6 +482,7 @@ struct ufs_hba_variant_ops {
 	int	(*get_outstanding_cqs)(struct ufs_hba *hba,
 				       unsigned long *ocqs);
 	int	(*config_esi)(struct ufs_hba *hba);
+	void	(*mcq_set_irq_state)(struct ufs_hba *hba, bool enable);
 	void	(*config_scsi_dev)(struct scsi_device *sdev);
 	u32	(*freq_to_gear_speed)(struct ufs_hba *hba, unsigned long freq);
 	int	(*get_rx_fom)(struct ufs_hba *hba,

-- 
2.98.0.rc2.307.g244b56dba8-goog


