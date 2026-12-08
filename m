Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90180606A688
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z5klKdL7;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=laQlIB1t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QzWJ4aPzK0xCRKASwRVLHtzfSFXf3yuvT5PLnLvyyFg=; b=z5klKdL7sb5T/o
	TXnVrZmOJuLyMndfIWZ4kb1io6A3zKDGG12WIClVdfTswnAXT+PE2ixdZnnSbAHbke1r7XFZEJ56d
	SMb5GpY5havObtHkhtgjA3xnBf/aIKL7zmJ7VcJVdaUCXL/FSWYixNQRcK/9WbvTG/P9G7Aho8V19
	+TfAlLw7lQXf5ZUagYXRKItlJHPIuuhFtBO+j8IQykhOV34A1ZNiIyZBTRhlQkW07fL9Z1ddP9I/X
	vaVubmM7zBOvcJ3G4kPnZS/X/MtEjn9wzeNxRRrE8PAuDBlfgSuS+2b2XzMSThHY2CHCiYCsfF4bc
	ZjyjPUXLEGzOrWiL+YqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazrb-00000009xra-1Ayv;
	Tue, 08 Dec 2026 18:24:31 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazrE-00000009xl3-1jIm
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:24:12 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8b2382bf051so79599b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 10:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796754247; x=1797359047; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QzWJ4aPzK0xCRKASwRVLHtzfSFXf3yuvT5PLnLvyyFg=;
        b=laQlIB1toruSKK6LqLB5tRiSunMm8pd3NDMBQUROGKbF7c2br7fFDfhV5AgLDstpfj
         eh91Y/zvLTqUxhZNMkUK87jFXt4qNI5S+iMAemZWdInPFipBIrxej+1c3yxGDbCcr3Tc
         QXa04eh/PugOOfB24SxjZO3OVGVngg7gA51tI51Bs/9udiyIMZRiF1UJbNJNSCthiuI3
         ykVScWZKqPPd5TZOxvu8t5a2u+Mu9k7VzGmrSFgg5qJq3fKt/bJIIOB6HSDE9dIADfnG
         Thwp4zRO5KCyHoQd+OM24T/ccaXXQE+IdbW/2xf+P5jlw/JEgQ9CY1sC1yiTCECEIuwL
         srkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754247; x=1797359047;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QzWJ4aPzK0xCRKASwRVLHtzfSFXf3yuvT5PLnLvyyFg=;
        b=Z16gqmGtz4Y9osKj3Gz/52pv0VlXVVQgRL0nHat7iNIW5QOxdNAb5TxiWlCTONkLW8
         VenVFAVFBQyWLW53lH68wWq9Bc2TI6oakEWALT3wTm4SAlw+aYwjQtqwfi6lw1p/mFGx
         RXJERkiOVkv+wmSamyqVv08FaPQvfA5R7gYp8hcq1t9KvqGqUztflc+227gfJ5pdWT+Q
         VD3Gn1G2zrp28gxaQ/pkoi3vHkQlcXH3ASAmDBYrtCy1er119YN9hIDophYDj7kfeV4y
         aowBmTzSr3l5aR4+YKxPcOs9Kx1glTwVhTmmYCAbm/uABs2aJCwCut6IlkzFagTGL0oL
         WRFQ==
X-Forwarded-Encrypted: i=1; AL+hErEH+eqMnXt2qCkpRwMzuf9gMU/amEtb3OTe24DzDEm+dv/+10Z6i5UapsUo1Hdik/0E9njPFXxWUTOoGHJeM4ON@lists.infradead.org
X-Gm-Message-State: APuU4Z9bkfiTVMlHU6fSDK8wcRdC2wAkm6ojP+949LJp/Hmxpo3H4VP1
	DVYWQcqrrjnTuYrgCpye9TDPE0/BaMSS8KscnVHCESDYQc+aHE00YNdb4UbXN051Mi4=
X-Gm-Gg: AZFdTZf4zCjil6vDYpvZnF7t6tES5yRiQrZUpahw6jtNAJGL7HVhPA6Pkc7HOkT3QFD
	yil67M3+P0wtENe69FRzvGSQ5P00g2QRctYgD87whfwbVlu8igbrfVw3HLZ1g/RjhapmeayG8Eb
	ifchHC6Zmd52mpj4Gwu2a/VxCEndFYX4OwVhg3+3l1oVJQaQYcExD1ZPqu/WxbPg3TWpOuwwZ5T
	hZ6rSV5VMU9WeQgfpVXHuomn3Sc9/WQ+M31CHwjuNNoIq4R+N1PBQ/MBJfyUH7mKLiHCTMli5rf
	FCU6LZsi1ozm5TC4dXhNX2RL6/PT6v83BU8hy3na45fZPGwvXUVD53k3vRjeHc9OthKNHeVZdBU
	vMnFcE36ENhjNUU4NI0X5oxIC6/Z+6osTr20E3+Jwvqyywo0ujtGC/uk0e5qi7wfgM423ulOymh
	o096EFU3iyJvLE9uUbMuBbxi+oGjwIgwozBvtalUSFxqGKtuBbjO/WUu45VaFhz88dnfZeKWqwl
	g733Z+N7L4FXVWq4dWlbCjAiMKB1dXauaXMVn77yst3yv31rASIM2Bj2gcuQSri3BTQkFEz8r89
	K3FIIWulS8OFC62NbxZTa+K84c5VESS4T933NBWNM7oRpZPbbww8koYBqe/h953r37uTpkC89C+
	YbYBkzi8BsCCIrg==
X-Received: by 2002:a05:6a00:2e91:b0:89f:37a0:b2cb with SMTP id d2e1a72fcca58-8e5004a08e5mr401287b3a.49.1796754247559;
        Tue, 08 Dec 2026 10:24:07 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm231503b3a.1.2026.12.08.10.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:24:07 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH 1/5] ipmi: kcs_bmc: Initialize device state before requesting shared IRQ
Date: Tue,  8 Dec 2026 18:24:00 +0000
Message-ID: <06c75c6fad17eec3b6b1322ebcd2fc0b72234d09.1796754196.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796754196.git.william@wkennington.com>
References: <cover.1796754196.git.william@wkennington.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_102409_226278_C5529056 
X-CRM114-Status: GOOD (  13.25  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both kcs_bmc_npcm7xx and kcs_bmc_aspeed request their shared IRQ before
calling kcs_bmc_add_device(), which currently initializes kcs_bmc->lock
and kcs_bmc->client. A shared interrupt arriving in that window enters
kcs_bmc_handle_event() against an uninitialized spinlock, while moving
kcs_bmc_add_device() ahead of IRQ setup instead exposes client chardevs
before the IRQ is ready.

Extract kcs_bmc_init_device() to initialize kcs_bmc->lock and clear
kcs_bmc->client once before requesting IRQs in both device drivers.

Fixes: 7cafff991e32 ("ipmi: kcs_bmc: Decouple the IPMI chardev from the core")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc.c         | 10 +++++++---
 drivers/char/ipmi/kcs_bmc_aspeed.c  |  1 +
 drivers/char/ipmi/kcs_bmc_device.h  |  1 +
 drivers/char/ipmi/kcs_bmc_npcm7xx.c |  1 +
 4 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc.c b/drivers/char/ipmi/kcs_bmc.c
index 8b1161d51..c821b1979 100644
--- a/drivers/char/ipmi/kcs_bmc.c
+++ b/drivers/char/ipmi/kcs_bmc.c
@@ -101,15 +101,19 @@ void kcs_bmc_disable_device(struct kcs_bmc_device *kcs_bmc, struct kcs_bmc_clien
 }
 EXPORT_SYMBOL(kcs_bmc_disable_device);
 
+void kcs_bmc_init_device(struct kcs_bmc_device *kcs_bmc)
+{
+	spin_lock_init(&kcs_bmc->lock);
+	kcs_bmc->client = NULL;
+}
+EXPORT_SYMBOL(kcs_bmc_init_device);
+
 int kcs_bmc_add_device(struct kcs_bmc_device *kcs_bmc)
 {
 	struct kcs_bmc_driver *drv;
 	int error = 0;
 	int rc;
 
-	spin_lock_init(&kcs_bmc->lock);
-	kcs_bmc->client = NULL;
-
 	mutex_lock(&kcs_bmc_lock);
 	list_add(&kcs_bmc->entry, &kcs_bmc_devices);
 	list_for_each_entry(drv, &kcs_bmc_drivers, entry) {
diff --git a/drivers/char/ipmi/kcs_bmc_aspeed.c b/drivers/char/ipmi/kcs_bmc_aspeed.c
index c99e6ac64..5c1ce4eec 100644
--- a/drivers/char/ipmi/kcs_bmc_aspeed.c
+++ b/drivers/char/ipmi/kcs_bmc_aspeed.c
@@ -595,6 +595,7 @@ static int aspeed_kcs_probe(struct platform_device *pdev)
 	kcs_bmc->channel = channel;
 	kcs_bmc->ioreg = ast_kcs_bmc_ioregs[channel - 1];
 	kcs_bmc->ops = &aspeed_kcs_ops;
+	kcs_bmc_init_device(kcs_bmc);
 
 	priv->map = syscon_node_to_regmap(pdev->dev.parent->of_node);
 	if (IS_ERR(priv->map)) {
diff --git a/drivers/char/ipmi/kcs_bmc_device.h b/drivers/char/ipmi/kcs_bmc_device.h
index 17c572f25..f4f0d92a8 100644
--- a/drivers/char/ipmi/kcs_bmc_device.h
+++ b/drivers/char/ipmi/kcs_bmc_device.h
@@ -15,6 +15,7 @@ struct kcs_bmc_device_ops {
 	void (*io_updateb)(struct kcs_bmc_device *kcs_bmc, u32 reg, u8 mask, u8 b);
 };
 
+void kcs_bmc_init_device(struct kcs_bmc_device *kcs_bmc);
 irqreturn_t kcs_bmc_handle_event(struct kcs_bmc_device *kcs_bmc);
 int kcs_bmc_add_device(struct kcs_bmc_device *kcs_bmc);
 void kcs_bmc_remove_device(struct kcs_bmc_device *kcs_bmc);
diff --git a/drivers/char/ipmi/kcs_bmc_npcm7xx.c b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
index 75c2efd91..7f8c8b09f 100644
--- a/drivers/char/ipmi/kcs_bmc_npcm7xx.c
+++ b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
@@ -195,6 +195,7 @@ static int npcm7xx_kcs_probe(struct platform_device *pdev)
 	kcs_bmc->ioreg.odr = priv->reg->dob;
 	kcs_bmc->ioreg.str = priv->reg->sts;
 	kcs_bmc->ops = &npcm7xx_kcs_ops;
+	kcs_bmc_init_device(kcs_bmc);
 
 	platform_set_drvdata(pdev, priv);
 
-- 
2.56.1.987.g2ec0ab4260-goog


