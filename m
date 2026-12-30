Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AEF4606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eL4rqr9G;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gSRqixYu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xjaboELYonBtQtSGyeaenhTIgfFpPA/AOMkvl5E5iEk=; b=eL4rqr9Gu3nUM4
	sKBSnhsJcPCn8OlTJSiLdIgkkRU+3YkE1F1bSNQ3BtLnqc6CHQfioVvMtdZ/GBZ+E3ifraoX3Cvz4
	+HXMcI2DPESHCxUVAVkh09wQWxAGMEiUrgkNE0urErHYWNDjVRYTxzvPhst2bF3nzcGVdR85C3ilm
	NkFgRFco5tsC44OraxwNGr8uecn92AOQPcvHuDdYLlUwanc5ggtbULj1P0GPKjteCQTqwyopYmK5F
	966o7dhiA3bNwZvHqYmDve9xJV4lvYsoX/u9UknaykkSj47VpyaHpxG61TVtoFs91z+1XLNpLL3sB
	j4Il6zN8W2ZLGylEGyug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir9q-00000005RAU-2MRs;
	Wed, 30 Dec 2026 10:43:50 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir9O-00000005QoN-1LOM
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:43:24 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c5678b92ac1so837005066b.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 02:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627401; x=1799232201; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xjaboELYonBtQtSGyeaenhTIgfFpPA/AOMkvl5E5iEk=;
        b=gSRqixYu+JbClff2nL4XIkKOLeBOStLxruKos5mvEH6niaJm8H0emN71pTDnVQpkBy
         B7wLuBS2xrYY7Gf0FHfYFtGFlXFxrPj+cCWwIU1oK50ySJ3LbqNcCyHaAHdXQx8J6lQk
         hB/8yS84w5vHz/7vk55tlom5vKWvQvY1J+CY2xXN7AwvlOU7RzMkTH1FgmpW3oZGp4HX
         qC5egxsvOVi72/GvHuK7XhM4Vma1AlhbXOFkV41LjiKPrtZb8aY3cG67GaZkiF8QEJBa
         sgH2Q4GD3vZR/QVX4plN+1wq1j0kXqDfyeGNUONNDMTq+sNtbo28mRteS5cWLkbj5mxd
         5sTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627401; x=1799232201;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xjaboELYonBtQtSGyeaenhTIgfFpPA/AOMkvl5E5iEk=;
        b=RWDRsuo8ocPzlwhDsMV0ioAmMIbAk8pvJrMX4FnGdCheYvcvVIkeit6CMeZC4IpbfG
         fIB6fAJ3llPbnlDjIP5UlhlGmAUBqBFe8Mk2tg6UvjelBlDz/9zfwrYlEu5HWNV5vqMH
         6CjsOhxhw44K4DbEoLKPmJ2BhjRF5tmWVqwcCdyXsF2stY+dj84OPxjlW+Y86nqze7hG
         uW0gqF8CpY9FiYHu2Xrjp5nQolYYR6yUAwuTMKVKstCbysusGVawnDLCER3HrUdIi0Ag
         LICUJTRnpsRhBADo23YuALzSQbqbVy4RJtCoWuykrvWtiQbE5l3iVOci7KHUcv8UDQYD
         QL0A==
X-Forwarded-Encrypted: i=1; AL+hErEgT7xLlWIMcHh+t8LGNFzltNuLpH5Ozdk8ayTL7kG0pKv2DpkO9UlO+TuhDVyazhSotM0kfO+KrN3aR1FAyLyZ@lists.infradead.org
X-Gm-Message-State: AB4q+uHGAwVjYLdKKQmAWIlgMT7+SytqHIwMLsOlH887/UP/Bcq/9+78
	vSpO35Ysu5yB/qbfv09Uop0CXH5zC5oquQdm9jQjHs6lb1qUYASvsWszBgD90b+wKs8=
X-Gm-Gg: AZFdTZdEG0ULZ+26KC7GkUFjLwW/+Abh4809LqB5x5teYp+XiLUWSc6STJeLj0uPh8m
	d8KpXVY/UiK7tgfN7t7BE9IT+tTqLllrlxaj4s/Ojo7loiO8ePJHHgV3s9yjkeIFlzHxjd2v0L5
	LGmWWLxNOjBNb3rFdOvu1aqdL7lCx0tDl/py7scshXxw4pfSr7kerAH+4v1Yr/VVMwdL7O2D1ar
	75Z6r6yXr25CxqYKViucoahf+XTz/Dvp0Ze+6o76L27WqOrDlxf0b2CObGNrILogVZlcXyn3DXB
	LXWOyGJlA8d/sLaYcmGfga4tV+ADR5J5LdV0OhyQIWnlL+lQB/J7R4rJaDl+z4E1Wy9K5/GKfCJ
	c/dtm1fY8fimPYiKM3xamheUn8cNbZxIKzDHVJ9Xlku1jcxyI5LsFx2wJYTvIq6Z2UN6NFSO5T2
	5e9KdNa7/aBBsaw2z+S/hG2NvQo/vMN/5JxmsAH9HcJTxa0P8QJzx4TbJxDMYd37RU+IW006DIn
	RseJGUPhPoKyBsQqdGKIl8FkPA1R1uWR3L3ralZdCWvuoEdxS8unLq3Kx9yIbbxd2a0+g7dzsOK
	izLom+EmI6f4adDuyiYhkkdVACzAzfH5B/dJoWP+wyNJjCxrD+KwtmhUj3hN/WsavRuyH0BKAqI
	l3FfI/755wRcFv/jDwyXtlLpNGRWXaeOknDh9mUM=
X-Received: by 2002:a17:907:da4:b0:c59:bdf2:c5d3 with SMTP id a640c23a62f3a-c59ea94435fmr1523929166b.43.1798627400761;
        Wed, 30 Dec 2026 02:43:20 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:20 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:17 +0000
Subject: [PATCH v2 12/15] scsi: ufs: dwc-google: enable Auto-Hibern8
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-blazer-ufs-v2-12-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
In-Reply-To: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024322_453549_2582DFBC 
X-CRM114-Status: GOOD (  18.73  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 drivers/ufs/host/ufs-dwc-google.c | 82 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 80 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
index a78cca5f4054..04c4cd624236 100644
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
@@ -20,6 +22,7 @@
 #include <linux/io.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/notifier.h>
 #include <linux/platform_device.h>
 #include <linux/pm.h>
@@ -59,6 +62,7 @@ struct ufs_dwc_google_host {
 	void __iomem *top_mmio;
 	struct gpio_desc *reset;
 	struct notifier_block genpd_nb;
+	bool ah8_paused;		/* protected by hba->ahit_mutex */
 };
 
 static int ufs_dwc_google_genpd_notify(struct notifier_block *nb,
@@ -188,8 +192,9 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 	}
 
 	ufshcd_set_variant(hba, host);
-	hba->quirks |= UFSHCD_QUIRK_BROKEN_AUTO_HIBERN8 |
-		       UFSHCD_QUIRK_SET_IID_TO_ONE;
+	hba->quirks |= UFSHCD_QUIRK_SET_IID_TO_ONE |
+		       UFSHCD_QUIRK_AH8_BREAKS_DME |
+		       UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT;
 
 	return 0;
 }
@@ -217,6 +222,47 @@ static int ufs_dwc_google_set_dma_mask(struct ufs_hba *hba)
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
+	if (!--hba->ahit_disable_depth) {
+		bool skip = hba->ahit_skip_restore;
+
+		hba->ahit_skip_restore = false;
+		if (!skip && restore_hw)
+			ufshcd_writel(hba, READ_ONCE(hba->ahit),
+				      REG_AUTO_HIBERNATE_IDLE_TIMER);
+	}
+}
+
 static int ufs_dwc_google_link_startup_pre(struct ufs_hba *hba)
 {
 	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
@@ -252,6 +298,13 @@ static int ufs_dwc_google_link_startup_post(struct ufs_hba *hba)
 	val &= ~(LP_AH8_POWER_GATING_EN | LP_POWER_GATING_EN);
 	ufshcd_writel(hba, val, REG_BUSTHRTL);
 
+	/*
+	 * A failed Hibern8 entry or exit is recovered by restarting the link,
+	 * without a Hibern8 exit notification. The core reprograms the
+	 * Auto-Hibern8 idle timer after link startup.
+	 */
+	ufs_dwc_google_ah8_unpause(hba, false);
+
 	return 0;
 }
 
@@ -334,6 +387,29 @@ ufs_dwc_google_pwr_change_notify(struct ufs_hba *hba,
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
@@ -373,6 +449,8 @@ static const struct ufs_hba_variant_ops ufs_dwc_google_hba_vops = {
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


