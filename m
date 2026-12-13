Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D9B6606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dybM9CTv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZR2yXmx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VkFt4IJYwdszqweHpcGMPNjeTNifTGDLdQRHCnJSml0=; b=dybM9CTvBWmafe
	4l2Sm6mRaVUkj3bVWT5OIGCCj/bEqSXyePgShPRpCBtMvBU0mRwOe3C+1CQDr5aKp7D4lDn6elqai
	1QoQQoTUF+eKRfM4XBzR9b6VHfNZN+p/qx9ENTN/3jmySOyvqxP60JhTRK2ZBe9AxNDGtByCODFFG
	sLp564eVkUBdgXg2SXfTaWl8Cr2MqIf89wofVaxKMrJBbV0BNbP5xJVlpFm6CnyrXhV1E+5KX+Zja
	VbVS1r7FZdjDIhuWX8rI+NaYhVrQwHwnrZW93xIR2/Aox5wXv17/ANYBCudUJtTDO42j7jL5AUHLN
	TNUVfNln7lhDF1pkQvtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchr5-00000004jTU-1c41;
	Sun, 13 Dec 2026 11:35:03 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchqk-00000004j80-01UW
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:34:45 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c527383d51eso355959166b.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161680; x=1797766480; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VkFt4IJYwdszqweHpcGMPNjeTNifTGDLdQRHCnJSml0=;
        b=zZR2yXmxbpijAgsyQomMLaEkNnbzQX+n8PtsZg4Dupeogofm7qktY1saTUUjWCybvL
         vmu8NNdfM3KjfmPowAz1ZDNP/u5s8ECJIWDUCZpBze3nAgh2LZagr+dbr7WQQ10mCuil
         b9OVeB/cDss7waFiKf5f1ALd51aJ6ZpuBLABFTiAuiWQnHC+90MQkpfIKBySha3BjRX1
         BX+3+zicAFfMAKLHPjMD0c+jQTDUNhc1OwLqBH0g2C3/Pw+OlBWduoFXT1Kv+yc/41+R
         gb/JDZ5bjWwxCmHUsSFzZ+GCoX7kuN3Wjz7WqT1V67II51X5HUH/RMUu6TXW61zzJ9kE
         VUow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161680; x=1797766480;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VkFt4IJYwdszqweHpcGMPNjeTNifTGDLdQRHCnJSml0=;
        b=RJqJB733CieaXulZVpIawIYa71wV0k0PK2tKKCTkZ7b3eS5qa3wlIF89/jGDPz8744
         3KFz9RZwUsyXYMf0W/4WOSKcuwLS8uD+6P4vARzVMleAFvUPBEPSg6lAbGesK3eQKX9B
         seq9nHljiai7cSiFLiWpBNkObSDidS9H4KqeRRIXoj0nhIsawAUwljWynN7lcw/e2tdg
         djbxiMx6eRbFUI/pz/BxBZ7jBUs/TvDYCOSmC85HERSC94X8+3pz+4rhROSCjvDVsf10
         rQuHQk6rmZzw34CSEfd3x5eJWI0R7bmHLQTt3FOqrnLqd0ekP6wCF+rurfxOyl3KAP/C
         C0fw==
X-Forwarded-Encrypted: i=1; AL+hErGzAy9TNzCisV9aPJTWcZGFlv2lyk83qYnOxAms0fG30873YLLLYWdQoQ5bstpxn5OQQv98HagPES5fk+1X9Pdp@lists.infradead.org
X-Gm-Message-State: AB4q+uG3jbnPWTMbVkJLf/2Cekoc69FxaCnbMZRzcdYSr3IZqxmHHdA4
	32dNLBAQub8OaEbYOaH6HrCcLxTdh9r8ocx90TFUHfUqTLLBWUE8kzkw
X-Gm-Gg: AZFdTZeCYq5ZSg1sVVQgsSLEAU8PMSrm8Ca07/FGSIHtG+6QdIeCNlaVXN6Eo9M2oGK
	9+r/jprbxJs0ybHfQvGLDBceTB0CYMS2RfOh9RXoN+Xl9Y7xY+cccFRrA37s0sMD9ZnVisKjq9L
	sOpdzQIwXuIaXwMDk/slmWbAsb0p1JK3uGrnDz61m1Sbhw1G3ef+9LWxjWpV/LTGQNLYDgMW8Lx
	npxWoGGjW3kxTn+IAaMnTEp1K3R9IaN3vbyz5hmeON7FZdS0YkYOZFCBM+PvqZ1l2VN4HTG6A7A
	8bwnbDNb5zqSnXGQuzZ+TxjFVlRbzvFj2SD4C1HsrHM73Q6RTYkgMLJhE73WswSBO7A7Iokh/JM
	CgKc2eFji4TqM19QsGyyMeVD9bL+OzA/ct0HUKdEoQNsEsvUFwnJVK4l67SW5RMV0zRepBpaie9
	phy6XrErCjCsWCKU5K8FTqY1SOVNUcYs9Q4mVIhkwxfajjTkdJvdofZAZVR2SffkJHc03osbcem
	9thSlWufvcIxcdmqO1xJa9po4hFGnDR13Oo02FSpuan+RzJG8IRMU3gY5Pqk07F9mP2cfpTzodr
	wNhRzggdRI4s3CXOMVfq5Xax1Ds=
X-Received: by 2002:a17:907:5c7:b0:c55:64aa:921a with SMTP id a640c23a62f3a-c55e936c158mr301583866b.3.1797161680159;
        Sun, 13 Dec 2026 03:34:40 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40db0ef8fsm947498a12.21.2026.12.13.03.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:39 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 12/25] bcma: core: Pulse FGC after reset on d11 rev 128 to 132
Date: Sun, 13 Dec 2026 12:33:47 +0100
Message-ID: <20261213113411.2139181-13-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_033442_081857_F0E7511A 
X-CRM114-Status: GOOD (  11.97  )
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

The vendor ai_core_reset() calls _ai_core_reset() for both master
wrappers. For d11 cores rev 128 to 132 it clears force gated clock
right after setting it, and pulses it again after the reset is
released. Do the same on both wrappers.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/core.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/bcma/core.c b/drivers/bcma/core.c
index 1cda615a5a21..438a771f5bd3 100644
--- a/drivers/bcma/core.c
+++ b/drivers/bcma/core.c
@@ -80,19 +80,40 @@ void bcma_core_disable(struct bcma_device *core, u32 flags)
 }
 EXPORT_SYMBOL_GPL(bcma_core_disable);
 
+/* d11 rev 128 to 132 need a short FGC pulse around the reset release */
+static bool bcma_core_needs_fgc_pulse(struct bcma_device *core)
+{
+	return core->id.id == BCMA_CORE_80211 &&
+	       core->id.rev >= 128 && core->id.rev <= 132;
+}
+
 static void bcma_core_enable_wrap(struct bcma_device *core, bool second,
 				  u32 flags)
 {
+	bool fgc_pulse = bcma_core_needs_fgc_pulse(core);
+
 	bcma_core_disable_wrap(core, second, flags);
 
 	bcma_wrap_write32(core, second, BCMA_IOCTL,
 			  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
 	bcma_wrap_read32(core, second, BCMA_IOCTL);
+	if (fgc_pulse) {
+		udelay(1);
+		bcma_wrap_write32(core, second, BCMA_IOCTL,
+				  BCMA_IOCTL_CLK | flags);
+	}
 
 	bcma_wrap_write32(core, second, BCMA_RESET_CTL, 0);
 	bcma_wrap_read32(core, second, BCMA_RESET_CTL);
 	udelay(1);
 
+	if (fgc_pulse) {
+		bcma_wrap_write32(core, second, BCMA_IOCTL,
+				  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
+		bcma_wrap_read32(core, second, BCMA_IOCTL);
+		udelay(1);
+	}
+
 	bcma_wrap_write32(core, second, BCMA_IOCTL, BCMA_IOCTL_CLK | flags);
 	bcma_wrap_read32(core, second, BCMA_IOCTL);
 	udelay(1);
-- 
2.56.1


