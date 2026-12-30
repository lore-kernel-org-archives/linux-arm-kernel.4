Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E62606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jX4yemWu;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zPOktDtw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mEaa/4vYAZFtEqF/ZRb4R2V+NfaX4uHwFAyeaMh/OlY=; b=jX4yemWuAqt+c7
	L3eLYl3QHaghkqfY6gTw1R8ckMI94KZ7VKMgpCqhsrBhKPvBLkGl6F1Q9rv+5gJ2VG6rZ0bV35DCg
	6K0hv6dQlZ61JKu2uScLxQt6w8yvFv3B1xjDEWzaNgAY+Mzkl8kNAYXEMvyrtbcuNEKS1GtXK1C5x
	RcOi+C19Ccp7knmZ6YdACrHWCuQWrLodJYmtbjQ6AdRbwwB8KaqDSihQZw9bHUiWWXuctE+Grn0t3
	AYtI/MPika5Subp/K6PUCCRJqyq4IdigUt1EZupkuQKK/sdQI7zrSUERuPnpFJmAtmBaONCbIt1m/
	pH9ZICdKJULlHSyJintA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir9p-00000005R8R-2Dm1;
	Wed, 30 Dec 2026 10:43:49 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir9M-00000005Qmp-3ogi
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:43:22 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c55ca0025c1so1102162466b.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 02:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627399; x=1799232199; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mEaa/4vYAZFtEqF/ZRb4R2V+NfaX4uHwFAyeaMh/OlY=;
        b=zPOktDtw+9WZJ1y/MpZZqIKfCL5NmO9INg6aOOWc8EH74MMCOOMhML9RlpMqmt+Pb5
         rjLe81vRuhc1oQRQqMxP0eqj/IL/IA4Qb8rrLM47O1xeUT1upwDgFAUPzmI0VI4r8SKa
         hqHRQMh/sz/LKOf6y9DP+/FBXR6Lx3e9sby99yvBoS+3d+/ONMUtjquxfO5M57jh36uS
         GLva9KEm4D2dm0zvO4X7Bsox5fnob+UVeti7UX0x1A++A+VEppqgxXGly8O80XUQx9Lz
         tAeebnIjfvcCwk2Yhq+WNbKARX9GhjtKRpUFf/KxLn7VvdVe9GPv0qcUgBI76ERur3pD
         A5HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627399; x=1799232199;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mEaa/4vYAZFtEqF/ZRb4R2V+NfaX4uHwFAyeaMh/OlY=;
        b=Ug09EpnDcclt+BVBSJRhm3/G4Ki5GrHh/99D3UmbzMWzKoEfw46Kzx4QLnRnR7+WwQ
         Y1lVZ6gNxTea8/nSrPO+PzbXbnAxk8LYpE1xZYbijRqf8SreZiql/GVCViVZqQJ0M/m6
         c4TUPWmGsuvcT6gmQan8Cf9n+OkVRMloEwHY7LsKauPff5rUXBg3m1FszGvzgbUp40N4
         Nev0T4pPBlVYE96hAChPSA9uzFMc3z9PFHMUMZGIIwFXHr8bJ66L0CQnyyhyHRygwkZZ
         IFZVHe663wuzeQTXlt78uww2IzcmP+6Cz+k9Zi1vRJz1JEb6ZCjScG8z9U8XdLYqNhwv
         u+Ew==
X-Forwarded-Encrypted: i=1; AL+hErFyLhD3YJEUeGrFS66jj3xtKDzw3bwz/RI/WkTnzqbfVmFGhQU1RkK0kr8vwyRbzDE9ONtGazTIgA3VflSaMF9/@lists.infradead.org
X-Gm-Message-State: AB4q+uFWmAaTA1xqVEUrYpaBShqFtAsmFokq563Rj5svQE1XdXHR4vjq
	yleqiTN52sxtCbIyR5tVXA8vbQ/2VDDqGvGvAxGgA/lnEQHYqvcuvClEOVZuEWWBOLA=
X-Gm-Gg: AZFdTZd+saESmJ7u5K+uQxEYWqgICzyRgWd1vIcsmzTIQLgtv8scoPwOYHAW7Xfzess
	MfJBLDZjWD+/lNGRWUKUm7C2gXchBvKXFvs4wrSNOlaAZAHqmDR048iFMf7E9sY5CO1J2/UPq4i
	PTiXz8f3Uxc00DAeNW4bQHtzHIIRuHuVQMP5EJ7ZkjbWRGpzPs3QWs3IrhtesQES41lLMLfJTND
	sGS2UBuQDin0I2ztWcm2J0fd1wAtgAah+E0UqQ2O35qvn9xL1u/mBoiVVITE2loQbNsfOWF1+MY
	lepGvwdHcW8prT88Vj0FyNwP2N14d/nRGKqX+gDcafCMOYk+7Bjs1lUugNpWRBITbJXEciSVJaW
	MaBL3wdMmjFMLVNfmJcnU73MMDD8NLhm5Ljd8JkZ8Sijubf+55ZGqHZem6u4aml6AwogfqzwimG
	++7a4IZruLKCwO7XbVDfAj01Q+tA9XyYRBj5EgXopREnXguq0uYyoT+HgyWat4TjT+FJhUi+f61
	2/vchT78eJDKJNkNJyonLeTm/YkB4y2MB3LiFdBndd32m8X8dC3hgzZfdifLv0MoZib9DkKhjWO
	0NLgz7HbEptoDxsa62OuNaxiSmKrB3+GrE36R/N3hAHNHS4yeolozdil2uqZ8z7PJ4AIV1VVNtR
	ZxYWIt8284Xk8KeqJ/f+HhSN4yPU3S9zX5hWiAEWAhOy2+oBBxqnJClNeC6kj
X-Received: by 2002:a17:907:3e20:b0:c50:4b7a:de71 with SMTP id a640c23a62f3a-c59ea819692mr1518484666b.28.1798627399371;
        Wed, 30 Dec 2026 02:43:19 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:19 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:14 +0000
Subject: [PATCH v2 09/15] scsi: ufs: core: add mcq_set_irq_state variant op
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-blazer-ufs-v2-9-e7a333deffb9@linaro.org>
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
X-CRM114-CacheID: sfid-20261230_024321_024336_B0707A0A 
X-CRM114-Status: GOOD (  13.66  )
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
it with enable=false in ufshcd_hba_stop() before clearing HCE so host
drivers can disable and synchronize their per-queue MCQ interrupts
before the controller stops, and on the ufshcd_init() out_release error
path before ufshcd_hba_exit() tears down the host.

Call it with enable=true in ufshcd_config_mcq() when ESI is enabled,
after ufshcd_mcq_make_queues_operational() and ufshcd_mcq_config_mac()
complete.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd-priv.h | 7 +++++++
 drivers/ufs/core/ufshcd.c      | 4 ++++
 include/ufs/ufshcd.h           | 6 ++++++
 3 files changed, 17 insertions(+)

diff --git a/drivers/ufs/core/ufshcd-priv.h b/drivers/ufs/core/ufshcd-priv.h
index 764d762a74a4..25e40f0a519d 100644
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
index 6779a5c99295..ed12f3f75cc6 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -5214,6 +5214,7 @@ void ufshcd_hba_stop(struct ufs_hba *hba)
 	int err;
 
 	ufshcd_disable_irq(hba);
+	ufshcd_mcq_vops_set_irq_state(hba, false);
 	scoped_guard(mutex, &hba->ahit_mutex) {
 		ufshcd_writel(hba, CONTROLLER_DISABLE, REG_CONTROLLER_ENABLE);
 		err = ufshcd_wait_for_register(hba, REG_CONTROLLER_ENABLE,
@@ -9504,6 +9505,8 @@ static void ufshcd_config_mcq(struct ufs_hba *hba)
 
 	ufshcd_mcq_make_queues_operational(hba);
 	ufshcd_mcq_config_mac(hba, hba->nutrs);
+	if (hba->mcq_esi_enabled)
+		ufshcd_mcq_vops_set_irq_state(hba, true);
 
 	dev_info(hba->dev, "MCQ configured, nr_queues=%d, io_queues=%d, read_queue=%d, poll_queues=%d, queue_depth=%d\n",
 		 hba->nr_hw_queues, hba->nr_queues[HCTX_TYPE_DEFAULT],
@@ -11565,6 +11568,7 @@ int ufshcd_init(struct ufs_hba *hba, void __iomem *mmio_base, unsigned int irq)
 	return 0;
 
 out_release:
+	ufshcd_mcq_vops_set_irq_state(hba, false);
 	ufshcd_release(hba);
 out_disable:
 	hba->is_irq_enabled = false;
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index 2dd315bb00f6..20ead48c95c7 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -421,6 +421,11 @@ struct ufshcd_tx_eq_params {
  * @op_runtime_config: called to config Operation and runtime regs Pointers
  * @get_outstanding_cqs: called to get outstanding completion queues
  * @config_esi: called to config Event Specific Interrupt
+ * @mcq_set_irq_state: called from sleepable process context without spinlocks
+ *	to enable or disable host-managed MCQ interrupts around controller stop,
+ *	probe teardown, and MCQ queue setup. Must be idempotent, safe to call
+ *	before @config_esi, and serialized by the host driver because the core
+ *	may invoke it concurrently.
  * @config_scsi_dev: called to configure SCSI device parameters
  * @freq_to_gear_speed: called to map clock frequency to the max supported gear speed
  * @apply_tx_eqtr_settings: called to apply settings for TX Equalization
@@ -478,6 +483,7 @@ struct ufs_hba_variant_ops {
 	int	(*get_outstanding_cqs)(struct ufs_hba *hba,
 				       unsigned long *ocqs);
 	int	(*config_esi)(struct ufs_hba *hba);
+	void	(*mcq_set_irq_state)(struct ufs_hba *hba, bool enable);
 	void	(*config_scsi_dev)(struct scsi_device *sdev);
 	u32	(*freq_to_gear_speed)(struct ufs_hba *hba, unsigned long freq);
 	int	(*get_rx_fom)(struct ufs_hba *hba,

-- 
2.98.0.rc2.307.g244b56dba8-goog


