Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD15B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 01:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jShe9cZT;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=brKngsf6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QzWJ4aPzK0xCRKASwRVLHtzfSFXf3yuvT5PLnLvyyFg=; b=jShe9cZTKlIK/3
	CKl6IVCPOyqiRJxD7CIm684BTeO+s0mfG6sk1FVJqpfhcc2OVhqz+YKbDuWdItUzR7sh6fcFhF9hT
	3kLOIrp5FTMBM2xj4Z5sIAZgOHWevWjysUpYYpTbSS7bgdDk4uAyO+F6NvdBePYhQsT5Tb/knh2tG
	y+h7JiGXGmhVg6WZwI7y8YT0UefOtwRfGrz3aiZTB689ZNGTvvKDXPN7dYyqIV6meXBK8A5Buslsu
	6639Ngx5GIDJt9tQL3PK678H6WYWZV5jMcRKPNylg9etqgwq/WfaEdTenucEVsrMOaW3hDhTwJ3aN
	95AsO9xybXMT/3ay2peA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXza-00000003odK-2u7H;
	Sun, 13 Dec 2026 01:03:10 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXzY-00000003ocA-1kOz
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 01:03:09 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f037bc348dso17828655ad.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 17:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797123787; x=1797728587; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QzWJ4aPzK0xCRKASwRVLHtzfSFXf3yuvT5PLnLvyyFg=;
        b=brKngsf6x7dA2f6ifaVTlgXT1dqBkMXmwgc1zMkns1ARlXbh9WrqLw8Xr9CpJopfPI
         kohQrrKIuyrfGbuwp953iCsZhuyf96VbSlLZgQgDU5OsTs4+y3BgJknjvOWpSilUlhD0
         VxFsK4d1BXAQyWIYq9vzZSy6PZOmavBmjPsngkfhIhN/QKqFoQPOAiWvdHW/EiTovQ/3
         Z4824Y4QFpMf4vd5wWudXdVbuY5xe1SqwXCcyzvb86/wbHnaKJQm4uIF2fDLdv+RK3dr
         56yMqPCVLBp/U9tr4NJ2GKQUq/maeG/+sQr3z43cPhmU/QCeQZXu/XqCx+jcbhEr26z5
         4k8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123787; x=1797728587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QzWJ4aPzK0xCRKASwRVLHtzfSFXf3yuvT5PLnLvyyFg=;
        b=K4h7DhqV1A8fLwL3BXCzidFP6dctlmaT4r7V+L7E/Ax8oB+kos2jGNYcOWtfBHGVo2
         oatBLsIcSfQj71JC4P1A0Mz1ocHvPcgByYm5wQmptnrgUVOv0LDG5PXEgP7lGky/guPC
         wzU6C2OcNPXY3Eg1DyGBPJeEQO92kCHvtGRIf+u4ASht5yKZrhovL3NUbE6ZRwziPiUk
         NI266WaMbH8XxH5DLzO6guXJZV9N0fyrhiE0G6sBitJcqufuTHZdGdssRf0QWhhL3w8m
         4650Gh9bqCcHBTzrwnfnQHJzdm/MCGG95yraovKiu7jYjA9SllOVIBsknVAzNAs+BzVo
         M1iQ==
X-Forwarded-Encrypted: i=1; AL+hErH+xdf3PBM6UR/VF0LNjjqSD3L55hLrvxl/nvrQbOwnWSTd+D9C5LsAqnp14pazPXQitOHO0TOBAh7odM/9X2xc@lists.infradead.org
X-Gm-Message-State: AB4q+uE+8aORLm+tqzkQpj1hqLWWJduR7O3Ih+vcPewf1JBmezEYKJrT
	gzPB9TD2kuACIG0W1ORSjKVlYZqaCMBioJcDDUJZE5mJejPfcrWnqk1x9NwQqUuTnwI=
X-Gm-Gg: AZFdTZd7pMuNP1MQiQt1W0BHuFa37n5jN6vUK3J/ktRvJWxhLW+uH4jn2jeZM0XwoBZ
	Wp6YcM+aw2NmatndoNvDokqLiM870VYi9Z7aVrkL3Rs+CBXf1383DdXt+Hi7+fYNsENComHUhaH
	lTGdtumDMsvk1RSc2fFMf4RZOruVagACv1FV8yj3Gat860rwXhEDIb9wgD172S44LVD9oLWg3KW
	RchV6Vt1cZglu+JuVD+p2KtUl5CKJLN61s+9kTWOuXrJevjLb58wu2rFCFPx5H3wXoykLbNrtyD
	gFwPHmmph4vZdfqq5m3Au2s8Yn0l7PxAXDesRpAnKfrEKBWgjTLwHi1Em+fhCj6lSkAHAc6oBgX
	6NQv6iHVRN0OdMgwmZgOfIviqOR/uffyhzSkCXFMfhniSOCqWPp6sApbQfK1P8dHvvn0fZIDC88
	1mm4UTtd+7Y/8GXc3oDNCQ9V2fJZwHHQ3rP93j/+y74jqfUER2WRoDZ4SWNOM6Sa4p5u/9PMn1D
	C4TsQjsbzmbBR+cH0Ka3oBs+Z51/RyjJ28LVUg9BUmc0H2WjM5BEoQXCcWJA8ZFyoEqLblyZ9nF
	K7YBSULOjyZjnHMIVyOdutL+nR+ECvop0jW0g9pD7UxBPukPxVIywQbgwoNKuFJ107AtTtDtf6U
	EI5C65s5H190sYC0s16Ly2QKs11oysAN03Nk=
X-Received: by 2002:a17:903:1a8e:b0:2f0:6b8c:deac with SMTP id d9443c01a7336-2f49f38af5cmr24054485ad.4.1797123787454;
        Sat, 12 Dec 2026 17:03:07 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f63sm9830005ad.12.2026.12.12.17.03.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:03:06 -0800 (PST)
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
Subject: [PATCH v2 1/5] ipmi: kcs_bmc: Initialize device state before requesting shared IRQ
Date: Sun, 13 Dec 2026 01:03:00 +0000
Message-ID: <06c75c6fad17eec3b6b1322ebcd2fc0b72234d09.1796936388.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796936388.git.william@wkennington.com>
References: <cover.1796936388.git.william@wkennington.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_170308_458787_7383EA1C 
X-CRM114-Status: GOOD (  12.93  )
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


