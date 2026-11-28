Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21366606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 23:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=41K7Lnq6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgkUTb1a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OaHiVX5GbX80MznGFoAM1EQ7Tj1gEPGMH1RCsSNRz0o=; b=41K7Lnq6AZJAHM
	g5ZxHp4NvKIK5983Doy/88C7l36ux+gIRy72COw0XRhBo3Ryd0zcP0ffm76WM9eoKsm9R6YHZv+ru
	kLJ6tbhjhz5Vr/34qhaWBnGUkabFfDxFhmgLQFlKHqz4u2jWo6TBbMaTrR8JYyj8fWmsIttniEnh1
	X9TlHjeQGJfNiS11Q1LEBQ8toci802gzNp3/Thau6zCl76TGtZe6+kIjNxI4Y9jPQ417WZv/fzbcU
	Wmxp7+duX1NCjKKNp7nV/MobdG+B29rZ8TGIMvgb9U/OIrgaaoLBc9X/OyNHn2Uk+183gXSPcHT5t
	hLMm9m82E84a4TibprnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXRnR-00000001IyU-1p9X;
	Sat, 28 Nov 2026 23:25:33 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXRnO-00000001Iy3-2h5V
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 23:25:32 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-14394530ec6so3591178c88.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 15:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795908329; x=1796513129; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OaHiVX5GbX80MznGFoAM1EQ7Tj1gEPGMH1RCsSNRz0o=;
        b=JgkUTb1a8lfv+Y43NudSItpweSo0Q2oqihyyCBZDdx3Ug1sAf1BmypyQTQDavJvqUS
         +7gw3TI1eNwyrDYyLbdPVEZrnmRhRJa2bEFLEZZBzES5KQl1y3+u/n10knj+ya92Op3E
         cV8lVQzEkw/Y1nQ5WinvGO3uFullq3AcdgczPAKej8yjtlJdU2itYrAURicGGNaoUM3L
         HWx6w1urI0wkFwG0iCf4+1lVv2wqhyNOaAtCxSCWwbDJoCLSyQBTIIrw0kjvphF9rtF7
         tLMDckxxuXZ9W6wYWtxNhQl8QrYmEMkOFFdEboQExu2FL017l3CcQ8DF232OyIF81PH2
         CZPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795908329; x=1796513129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OaHiVX5GbX80MznGFoAM1EQ7Tj1gEPGMH1RCsSNRz0o=;
        b=pLALfD/jYv8BBvNc7sE3y1PTwydtYHheWE9RuoF6VYepOL1lOcGbD8wRLnwqKiaEpj
         TQ+f1pdlmUDTzf3Xs0vn6dCfU9edet8Bw27vTo4r/qqV6IOqju7Iq1rL5k5AntTlQYXP
         GOZt05jQYEGxCJQx6DqLXgVYzHHyTRU3JJ/t1x3LuWjF89k3e8pG/gIQb5L3r3iG+RaZ
         juoupRp8ICkLExN/15RtlgbdgaWGZ4XB5raZx0FZSbs1NjsDqqMPBjX6KJGXRtbqV1wq
         JDt3BC+b/OhVbAg45hQp/qjWpJcjumFlcLGyxij5jq3AbrOi40PREcr8DKDilfycdqPr
         2Qng==
X-Forwarded-Encrypted: i=1; AL+hErEO+OUJpNUVQ2xBNOhYg3uyNX19izz9Ri3TONnwZSMcXIMlM7GGZTGeJBrTDCjSRHM35QUZsnrvqYgkpqTqNaLc@lists.infradead.org
X-Gm-Message-State: APuU4Z/UIIVy87G6BzhHvcY2+wACWx5w66qdz3/lp2v8No5OtdpdeyxF
	FU4kMQZ1QSlbU91AOt5zn7MWC7yIplf1TRbSXXN2FFAkrCR2TY85SHPt
X-Gm-Gg: AZFdTZfAPFBfcyYM0HkLg2Kmr6e59XIdRV3bKnGBuvLs4cc+tA8wx6igeugdNOGwqT4
	hFFlPAk2vCZmHmzVvt0bxmm1uCQ55Mf0ID6FLDiELbNhMIs3HJncgyVFxdE1k2G4ZBQyorNzqWo
	IVoewupH15Cj8mv3bSToovOz/K0ulsBlbj1n70RMppaO+Jz2Os7ivxgDL6N7rP8C5STHJhD3nbO
	NZJNLGeNpoHEcb3u15lIdetegq4pbHjCHHpOUq65Ze2YpSP6xXFv74A9tsVDtzmsoUED3fcwyId
	UCfqUplKGNbHxIGlUvzQhIRVwpEINjvmgOt7NHesa75IOgHSNOSwB/i6Cl9WLK3GTdFHI8+aeYr
	qPobPAAgCrf4yiAnrY/zaGmvAMJo1YIxT7uJF+C3RIk6XmgxrEgRGibivakU5FamwSNhWdKiftd
	DNgOWs9EIjlcBus3RFTBt0fpoAZgFpiQMOM9tgLp54rCYMvoK9nqWo51yzdBW4AbO8EYODOkCZV
	93oR7lGubgKBxumSc+Z36BsO951ZoJyEfXIzxIjhslmqnLdQCBVt2bRcc/ZPFvBq5hWIVjdXmkT
	VFEU+itsUqZ9oGT0v36C/yGPYkoUbsqE4PW2P9KXV4D1EG6Skvkrvub5w4BXOndZ
X-Received: by 2002:a05:7023:b18:b0:168:3243:c937 with SMTP id a92af1059eb24-1b5568bcb9amr34237563c88.16.1795908329304;
        Sat, 28 Nov 2026 15:25:29 -0800 (PST)
Received: from prasanth.alps.lineo.co.jp (vpn1.lineo.co.jp. [203.141.200.204])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm77413157c88.6.2026.11.28.15.25.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:25:28 -0800 (PST)
From: Prasanth R <ragaprasanth@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Support Opensource <support.opensource@diasemi.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Paul Cercueil <paul@crapouillou.net>,
	Frank Li <Frank.Li@nxp.com>,
	Marco Felsch <m.felsch@pengutronix.de>,
	driver-core@lists.linux.dev,
	linux-pm@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Prasanth R <ragaprasanth@gmail.com>
Subject: [PATCH] PM: wakeirq: Clear driver wake IRQs on unbind
Date: Sun, 29 Nov 2026 08:25:09 +0900
Message-Id: <20261128232509.3175087-1-ragaprasanth@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <8497d7101dc7524be91edbaa5a9face5@gmail.com>
References: <8497d7101dc7524be91edbaa5a9face5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_152530_691855_45852797 
X-CRM114-Status: GOOD (  24.71  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A wake IRQ set up by a driver with dev_pm_set_wake_irq() or
dev_pm_set_dedicated_wake_irq() stays attached to the device after the
driver is unbound, unless the driver or its bus clears it. Many drivers
don't, and unlike the I2C core, the platform and SPI buses don't either.
When the driver is bound again, dev_pm_set_wake_irq() warns "wake irq
already initialized" and returns -EEXIST. The same happens when probe
fails after setting the wake IRQ, for example with -EPROBE_DEFER.

Mark a wake IRQ that is set while a driver is bound, and clear it in
device_unbind_cleanup(), which runs on unbind and after a failed probe.
Wake IRQs set up without a driver, like the PCI WAKE# IRQ set when the
device is registered, stay in place.

Drivers and buses that already clear the wake IRQ, directly or with
devm_pm_set_wake_irq(), are not affected: it is gone by then.

Tested on an i.MX6Q SABRE-SD: the snvs RTC and power key drivers can be
unbound and bound again through sysfs without changes to the drivers.

Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/r/20261125072026.2997493-1-prasanth.r@lineo.co.jp
Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
---
Dmitry suggested doing this in the driver core instead of in each
driver [1].

- It fixes rebinding of the platform and SPI drivers in [1], for
  example rtc-snvs and snvs_pwrkey, which I tested.
- Only wake IRQs set while a driver is bound are cleared. The PCI
  WAKE# IRQ, set in pci_device_add(), is kept.
- I checked all 64 callers of the wake IRQ setters. None sets a wake
  IRQ on another device that has its own driver.
- Wakeup sources from device_init_wakeup() are not changed. Drivers
  that check its return value, like rtc-atcrtc100, still need
  devm_device_init_wakeup() to bind again.

I'm holding v2 of [1] until this is decided.

[1] https://lore.kernel.org/r/20261125072026.2997493-1-prasanth.r@lineo.co.jp

I used an AI assistant (Claude) to find this and write the change.

 drivers/base/dd.c            |  1 +
 drivers/base/power/power.h   |  3 +++
 drivers/base/power/wakeirq.c | 22 +++++++++++++++++++++-
 3 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 521232519..06ebe7ee8 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -596,6 +596,7 @@ static void device_unbind_cleanup(struct device *dev)
 	if (dev->driver->p_cb.post_unbind_rust)
 		dev->driver->p_cb.post_unbind_rust(dev);
 	devres_release_all(dev);
+	dev_pm_clear_driver_wake_irq(dev);
 	arch_teardown_dma_ops(dev);
 	kfree(dev->dma_range_map);
 	dev->dma_range_map = NULL;
diff --git a/drivers/base/power/power.h b/drivers/base/power/power.h
index 8823aceea..e8b7611ec 100644
--- a/drivers/base/power/power.h
+++ b/drivers/base/power/power.h
@@ -30,6 +30,7 @@ extern u64 pm_runtime_active_time(struct device *dev);
 					 WAKE_IRQ_DEDICATED_MANAGED | \
 					 WAKE_IRQ_DEDICATED_REVERSE)
 #define WAKE_IRQ_DEDICATED_ENABLED	BIT(3)
+#define WAKE_IRQ_DRIVER_BOUND		BIT(4)
 
 struct wake_irq {
 	struct device *dev;
@@ -44,6 +45,7 @@ extern void dev_pm_enable_wake_irq_check(struct device *dev,
 					 bool can_change_status);
 extern void dev_pm_disable_wake_irq_check(struct device *dev, bool cond_disable);
 extern void dev_pm_enable_wake_irq_complete(struct device *dev);
+void dev_pm_clear_driver_wake_irq(struct device *dev);
 
 #ifdef CONFIG_PM_SLEEP
 
@@ -90,6 +92,7 @@ static inline void pm_runtime_early_init(struct device *dev)
 static inline void pm_runtime_init(struct device *dev) {}
 static inline void pm_runtime_reinit(struct device *dev) {}
 static inline void pm_runtime_remove(struct device *dev) {}
+static inline void dev_pm_clear_driver_wake_irq(struct device *dev) {}
 
 static inline int dpm_sysfs_add(struct device *dev) { return 0; }
 static inline void dpm_sysfs_remove(struct device *dev) {}
diff --git a/drivers/base/power/wakeirq.c b/drivers/base/power/wakeirq.c
index ad23f0fa5..6280c007c 100644
--- a/drivers/base/power/wakeirq.c
+++ b/drivers/base/power/wakeirq.c
@@ -30,6 +30,10 @@ static int dev_pm_attach_wake_irq(struct device *dev, struct wake_irq *wirq)
 		return -EEXIST;
 	}
 
+	/* The driver core clears this wake IRQ when the driver goes away */
+	if (dev->driver)
+		wirq->status |= WAKE_IRQ_DRIVER_BOUND;
+
 	dev->power.wakeirq = wirq;
 	device_wakeup_attach_irq(dev, wirq);
 
@@ -106,6 +110,22 @@ void dev_pm_clear_wake_irq(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(dev_pm_clear_wake_irq);
 
+/**
+ * dev_pm_clear_driver_wake_irq - Clear a wake IRQ set while a driver was bound
+ * @dev: Device entry
+ *
+ * Called by the driver core after a driver is unbound or fails to probe.
+ * Wake IRQs set up without a driver, for example by the bus when the device
+ * is registered, stay in place.
+ */
+void dev_pm_clear_driver_wake_irq(struct device *dev)
+{
+	struct wake_irq *wirq = dev->power.wakeirq;
+
+	if (wirq && (wirq->status & WAKE_IRQ_DRIVER_BOUND))
+		dev_pm_clear_wake_irq(dev);
+}
+
 static void devm_pm_clear_wake_irq(void *dev)
 {
 	dev_pm_clear_wake_irq(dev);
@@ -209,7 +229,7 @@ static int __dev_pm_set_dedicated_wake_irq(struct device *dev, int irq, unsigned
 	if (err)
 		goto err_free_irq;
 
-	wirq->status = WAKE_IRQ_DEDICATED_ALLOCATED | flag;
+	wirq->status |= WAKE_IRQ_DEDICATED_ALLOCATED | flag;
 
 	return err;
 
-- 
2.43.0


