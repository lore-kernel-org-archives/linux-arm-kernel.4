Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 846D3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zISehq1v;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hwBtEcVG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AZAGIM60XbW0mYvxvLdQx0FxpfhGqhHfmZNPS5j+g6U=; b=zISehq1v8u+5Tq
	kJfo0EDaUNXShM4XHbESNhqGTs5zsQQHPMiYQN2Ynzv7y8ftmFSNiPUCo5ZnVJyH+Oxhjyh8jh9vs
	42+tr5aq7qYsxlJVmdYUE4ELiUzxxXQwdAdaq1aDX5APSR67Tk9NTObA6Of6ltRn6gkZbpOtiLOLX
	kLXSDw7X7f27EA5d1IY6yJp8V6FXfNzKpE4WGDTtSd3UU268ZPDXl750HLEWIosk/yIuzdbm4OuPK
	h+5/Yoa8VtRFK1ldJmjcDk0/i29KJh8ngxgXXJemc6I+NOe3vZUqw9RvTfXldp9ys1L/abV1/awkC
	jWnBhngRRy15Tksu4JTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN0M-0000000H9iD-2gSO;
	Sat, 26 Dec 2026 08:19:54 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN00-0000000H9QU-3Pad
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:19:35 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so4734808a12.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:19:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273171; x=1798877971; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZAGIM60XbW0mYvxvLdQx0FxpfhGqhHfmZNPS5j+g6U=;
        b=hwBtEcVGNDLY8tTI5KODKm8nnKgZbIsZG2s8y6+G2i4DoC7S4nSiVpQEUPtgu5Bhhd
         TwZ4DC5PcSwdpHHUb7k+zyxFXvgLqItbUvURa0drG5vUDiCZxjCehLOSQZDSsc+CEapk
         uadJDbfrUJR2d38Bx4PeRVl+uxfgAutCRCRNnxllvwixgLlBU3J3z6JDTynu9ZGnIBUn
         +d8EQUbho7RwM02t6SX2CMt9fVQ9vJ6Js21LnDgg6KWZIF7BOuWh8I9i9O4t9VBRlcNN
         IYumDJMLU26kLYZTrb4rHoL69tNQz1Fz0gC7C6Zb3XWk6zYRAZBFNpmZSaUsiQ6gSpa+
         58WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273171; x=1798877971;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZAGIM60XbW0mYvxvLdQx0FxpfhGqhHfmZNPS5j+g6U=;
        b=xtoo/tJ8dyf8yYpEr5ZNPdJbmdzLzMHUI5kquElBdhB/1+uwQyLO1KQNQxsCmr9lNp
         QBPSX0WDNP+DuppTJbKP5CIX5GJythVHhTiByGwD8fpG4nYrC68NLjUjCyhSzd7VvOmZ
         isakbIq1I50pK5pifB//jPSPLHSBuOEwxnCLKJUTv397RJ73rbiJqHmWDjmxcIoO/nkH
         ZINQoPscxL4/1yCSXjFmKSGlkcrqxnTglIn+Ub015rbyBlK5dEeoOqceOeyvbJNfH97M
         l2wH7TqWqy1oWZrWQtm85zxV1fctPI3ffZRr6PvEjQgsiJlHnHx7L0Yyx6P8bLbRDi1x
         9+kQ==
X-Forwarded-Encrypted: i=1; AL+hErEnphgg0dkbSwH8mlGkL4hDA6JI+v6tw52icyN57FGa8oMASKUBml0Bwxi8q5Oepdd3qlevm2N0ehNH5nsi02WQ@lists.infradead.org
X-Gm-Message-State: AB4q+uFp6qa6UvGpzxjY5SASm/LKKw7reCEaE6C0OrRh2NJnfj3kXtic
	V8SwAbzSnjdii8L9WRCNNo0OyHZCYvUfYbha3cPGvb5QXUmnn/BZ1xuyU/H+SadRGQA=
X-Gm-Gg: AZFdTZcUw7nchWvavMVJQP7IEcRJnIOkI56lC85+tBsjXFFfjw7wjR4BULgi/gxW5bQ
	ranN7jSIj74ObzPhSMsNq66x+VPpfubWv8wXd2JgV6BI3cDCnhqV9qaBZKEw++z9x/DJuikL/Zq
	qtn566fD/pBRHxk1iguXd326WgMCYqH7YdU+3U4gpnN2UGkXXtr9MuFEr4so6EG7xYjEZt/+J9P
	a7aTDAKhFYWjzILrYPw99t/0yCJzlUNDERo2KBStabvQ8bkTDUhgG6U2D599nT4CuFvWOvos1G0
	bev9IQHdntJexMHLMlPc5QRpHlY33Kq5zR1UUpzJdDtyALtcWQ90dou9SvCiegsgWNscDn5qVc5
	6cKZLSqF/clrR38eer8qq0rpAPti0SqK10hCAQnPoLltFEnyx4Q0WHiVtr41NEr8jExd694N+cO
	1j287zcKR63YLMyD6C35u/P2o3f9h0Y4oBHmVWbGMDAxF1sB9QUIDplcmEi0wvFJNG0KJ1mDSw7
	5lyWZ6FE2dKcn0ldMaAT1akiUqkxpOlprLHY7YjCmmS5X3qDtjKBSPEhHmHA3oTQRoXm/67BDiJ
	z89kcf25E1IqShAP7YfNVzOgCp1dFdcwSx2/An/g4BQcs4hpDs6A0qlbK8Vq3/UAOBmtkZvKZ5N
	plhDRKUbBBGne+dovoS1dWcETntaHV6BfOn2wiEM=
X-Received: by 2002:a05:6402:4287:b0:6cc:db97:4d9b with SMTP id 4fb4d7f45d1cf-6d30055976fmr7737686a12.43.1798273170972;
        Sat, 26 Dec 2026 00:19:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:30 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:10 +0000
Subject: [PATCH 12/15] scsi: ufs: dwc-google: enable Auto-Hibern8
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-blazer-ufs-v1-12-b40144510d55@linaro.org>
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
X-CRM114-CacheID: sfid-20261226_001932_947825_7B2B7C0A 
X-CRM114-Status: GOOD (  17.90  )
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

Enable Auto-Hibern8 on the Tensor G5 UFS host controller so the UniPro
link enters Hibern8 automatically during idle periods to save power.

Enabling Auto-Hibern8 requires three workarounds on this controller:

- Atomic UIC command register writes when Auto-Hibern8 is active,
  because interrupting the register write sequence can break the
  command.
- Disabling Auto-Hibern8 and waking the link out of Hibern8 during
  submission queue abort, because submission queue cleanup does not
  complete while the controller idles in Hibern8 and clearing the idle
  timer alone does not exit Hibern8.
- Keeping Auto-Hibern8 disabled across software-initiated Hibern8
  transitions, following Synopsys guidance not to enter software Hibern8
  while Auto-Hibern8 is enabled.

Drop UFSHCD_QUIRK_BROKEN_AUTO_HIBERN8 so the core programs its default
idle timer, set UFSHCD_QUIRK_AH8_BREAKS_DME and
UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT, and implement .hibern8_notify() to
pause Auto-Hibern8 from software Hibern8 entry until Hibern8 exit.

Track the pause with hba->ahit_mutex and hba->ahit_disable_depth so
concurrent sysfs idle-timer updates cannot re-enable Auto-Hibern8 in
between. Clear the paused state after link startup and on resume when
the link is already active, as failed Hibern8 transitions recover
without a Hibern8 exit notification.

Host controller and M-PHY power gating during Auto-Hibern8 remain
disabled.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/host/ufs-dwc-google.c | 77 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 75 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
index d48fc9f0ea72..e6d184c32574 100644
--- a/drivers/ufs/host/ufs-dwc-google.c
+++ b/drivers/ufs/host/ufs-dwc-google.c
@@ -9,7 +9,9 @@
 #include <linux/array_size.h>
 #include <linux/bitfield.h>
 #include <linux/bits.h>
+#include <linux/cleanup.h>
 #include <linux/clk.h>
+#include <linux/compiler.h>
 #include <linux/delay.h>
 #include <linux/dev_printk.h>
 #include <linux/device.h>
@@ -19,6 +21,7 @@
 #include <linux/gpio/consumer.h>
 #include <linux/io.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/notifier.h>
 #include <linux/platform_device.h>
 #include <linux/pm.h>
@@ -58,6 +61,7 @@ struct ufs_dwc_google_host {
 	void __iomem *top_mmio;
 	struct gpio_desc *reset;
 	struct notifier_block genpd_nb;
+	bool ah8_paused;		/* protected by hba->ahit_mutex */
 };
 
 static int ufs_dwc_google_genpd_notify(struct notifier_block *nb,
@@ -187,8 +191,9 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 	}
 
 	ufshcd_set_variant(hba, host);
-	hba->quirks |= UFSHCD_QUIRK_BROKEN_AUTO_HIBERN8 |
-		       UFSHCD_QUIRK_SET_IID_TO_ONE;
+	hba->quirks |= UFSHCD_QUIRK_SET_IID_TO_ONE |
+		       UFSHCD_QUIRK_AH8_BREAKS_DME |
+		       UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT;
 
 	return 0;
 }
@@ -216,6 +221,42 @@ static int ufs_dwc_google_set_dma_mask(struct ufs_hba *hba)
 	return dma_set_mask_and_coherent(hba->dev, DMA_BIT_MASK(36));
 }
 
+/*
+ * Keep Auto-Hibern8 off while the link is in software-initiated Hibern8. The
+ * nesting count blocks sysfs updates of the idle timer in the meantime.
+ */
+static void ufs_dwc_google_ah8_pause(struct ufs_hba *hba)
+{
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+
+	if (!ufshcd_is_auto_hibern8_supported(hba))
+		return;
+
+	guard(mutex)(&hba->ahit_mutex);
+	if (!host->ah8_paused) {
+		host->ah8_paused = true;
+		hba->ahit_disable_depth++;
+	}
+	ufshcd_writel(hba, 0, REG_AUTO_HIBERNATE_IDLE_TIMER);
+}
+
+static void ufs_dwc_google_ah8_unpause(struct ufs_hba *hba, bool restore_hw)
+{
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+
+	if (!ufshcd_is_auto_hibern8_supported(hba))
+		return;
+
+	guard(mutex)(&hba->ahit_mutex);
+	if (!host->ah8_paused)
+		return;
+
+	host->ah8_paused = false;
+	if (!--hba->ahit_disable_depth && restore_hw)
+		ufshcd_writel(hba, READ_ONCE(hba->ahit),
+			      REG_AUTO_HIBERNATE_IDLE_TIMER);
+}
+
 static int ufs_dwc_google_link_startup_pre(struct ufs_hba *hba)
 {
 	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
@@ -233,6 +274,13 @@ static int ufs_dwc_google_link_startup_post(struct ufs_hba *hba)
 	u32 tactivate, val;
 	int ret;
 
+	/*
+	 * A failed Hibern8 entry or exit is recovered by restarting the link,
+	 * without a Hibern8 exit notification. The core reprograms the
+	 * Auto-Hibern8 idle timer after link startup.
+	 */
+	ufs_dwc_google_ah8_unpause(hba, false);
+
 	usleep_range(500, 600);
 
 	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(PA_TACTIVATE), &tactivate);
@@ -323,6 +371,29 @@ ufs_dwc_google_pwr_change_notify(struct ufs_hba *hba,
 	}
 }
 
+static void ufs_dwc_google_hibern8_notify(struct ufs_hba *hba,
+					  enum uic_cmd_dme cmd,
+					  enum ufs_notify_change_status status)
+{
+	if (cmd == UIC_CMD_DME_HIBER_ENTER && status == PRE_CHANGE)
+		ufs_dwc_google_ah8_pause(hba);
+	else if (cmd == UIC_CMD_DME_HIBER_EXIT && status == POST_CHANGE)
+		ufs_dwc_google_ah8_unpause(hba, true);
+}
+
+static int ufs_dwc_google_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
+{
+	/*
+	 * If an earlier resume rollback failed to re-enter Hibern8 after
+	 * PRE_CHANGE paused Auto-Hibern8, the link is already active and no
+	 * Hibern8 exit notification will follow.
+	 */
+	if (ufshcd_is_link_active(hba))
+		ufs_dwc_google_ah8_unpause(hba, false);
+
+	return 0;
+}
+
 static int ufs_dwc_google_mcq_config_resource(struct ufs_hba *hba)
 {
 	hba->mcq_base = hba->mmio_base + ufshcd_mcq_queue_cfg_addr(hba);
@@ -362,6 +433,8 @@ static const struct ufs_hba_variant_ops ufs_dwc_google_hba_vops = {
 	.link_startup_notify	= ufs_dwc_google_link_startup_notify,
 	.negotiate_pwr_mode	= ufs_dwc_google_negotiate_pwr_mode,
 	.pwr_change_notify	= ufs_dwc_google_pwr_change_notify,
+	.hibern8_notify		= ufs_dwc_google_hibern8_notify,
+	.resume			= ufs_dwc_google_resume,
 	.device_reset		= ufs_dwc_google_device_reset,
 	.mcq_config_resource	= ufs_dwc_google_mcq_config_resource,
 	.op_runtime_config	= ufs_dwc_google_op_runtime_config,

-- 
2.98.0.rc2.307.g244b56dba8-goog


