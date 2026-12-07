Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 636CA606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZAyZ5Z/i;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k5DusGAE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jdTiGTwglbfOqc/8amEFZh8pCtk9w6L03gA93pJ0ZyI=; b=ZAyZ5Z/ixzZv6F
	x2YRXT0a0d9fMM5M7hYh7LSaQlc9RtxVlwRAUl8hFHINeLk0D3TWKoX5GfeNwLYyu+JIBe5aTSv58
	e21V/pJp3YMtURT8zyTycIOD4qXThpS4TWIdBsOrqAfRNAqxO0k4j3/0kIor3jwgCsBHTlQUot9qv
	5iKGPcGahiMw0JvseVWaAteiCNPQxvLr1vXfqTXAjqEBxRTD9Diq+GkOihnfLtphXGo+4eKIm584a
	aHcTQtiQslsSUWFhhFHjuEmbbI9/NzcA3afC7JV6YoU0asGuv8IiCu4/t+rzeNLxRwLbElbl9Brhf
	PLL6qnLMvWm/GKS3/hiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaftg-00000007K5z-0Hcr;
	Mon, 07 Dec 2026 21:05:20 +0000
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafsz-00000007Jx9-3lWf
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 21:04:40 +0000
Received: by mail-pg1-x52c.google.com with SMTP id 41be03b00d2f7-cde84cb8803so1316440a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 13:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677475; x=1797282275; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jdTiGTwglbfOqc/8amEFZh8pCtk9w6L03gA93pJ0ZyI=;
        b=k5DusGAE4woLTZhKcC2D0xq0r/qKKA7/2CeLizVLhU3s23g07CqkJFf/3qGU8rMKf6
         5SkuYdV2DvPAAh/yuzcnDjhjJOOZ/Ex4xvNKOIUJk17VzlklncReXoZDY3V3Wvy9/jKJ
         fBemIqdGaOdNiKlfSNb1nlHlHWPA9RB7yKJ9rMsEkpQM/6ISpnUwMFkh7C0cMkMgiqUD
         FBYhVgFmazZw96KrRMbJeEfOzEFBS/JoTTUFqbBTvSmxC47OJRaJ4rnFUuLDTtZoDbZC
         x5UIgUFPeFWYwRJfZNcDXwbMaBDt/xDTQcE8T7pQbK4cV1tU7bRhqnP5Dtr8hcfFJA+b
         vR9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677475; x=1797282275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jdTiGTwglbfOqc/8amEFZh8pCtk9w6L03gA93pJ0ZyI=;
        b=DMgwY5mTfsI/fjG9vwCA/2Y8B3/aCJ+DxyQq1A8U3eiQQLTm9Z68qfIgvl4VYsNz1I
         vb5tXtPRrFRhKEP/pfzwHWqiXt7eRLiSf9Mn3qGLmoO9gdUzorQb5Tl5bQL48u3dvYRn
         ABLAoYn8jmiUOpfLfanr2LG1D6qBRZjcc/ne+ZD0cK5l6CtFoF/siDJ+XzQODOZALaGe
         RAjTJqQh72+JGf8p6yRBMLOxcTHCqdQf5ypEbbmaF5YTWPNihAnwu5nzIXuX6dPv2OnX
         5PHTRkXSXOCUgU1ASpsjg3aqQgOUt43RYhW50IolvGw0YOvEn3+DidgDDFNK3zhxH3WL
         ypOA==
X-Forwarded-Encrypted: i=1; AL+hErF0WUEfKKAH1/YkR1V/FIHIrLjjEMPAhHUb5lxhkXH91AFQFO17FpKFBSXg0QltHK0UpDlcZbZtuDqZrIwcTKKD@lists.infradead.org
X-Gm-Message-State: AB4q+uG/s4ZGm4A1Gt8ppA0ReyMGvmUpFbzpBxESf6cPSdlAFAQ7SjoC
	qx5+m1JZTgg3PYLvlF/7qS5w65ncqC5+FWZ5vGN1vXuIkgvKAAOXDIU/
X-Gm-Gg: AZFdTZd9XZtRlEw5qbW0n0e9OEhg+wp4lnXl595jY3/1IaqagNEf/s8oknpXtn+cTnO
	/cxOQRxHYwxzMRzc71Jq0VnSLCkwCINaq5QdVucGaHOVZk4gWb0OH+zm4+5tGQgHf3wRenFPbtG
	hKbJ0JXn6++HheCIN1S/0Cn51zmn1QbsZSoTgQ6O8GWTzeCeSOe2i/k0Ayq9LKPk1rGM7xhrS54
	EuJ+n+GDeLxFGsXeRXbbH0TLKkVAzQC7VnEaBQWHu6X4IC/pXmH0tXtM5x7ViugJRSyQ2oMiO+k
	EswryTrEqiaP1YbZlY1rVBOwbtTses8K7RgWg02mZWS2snQ8K9/DEwR20kYYUKEK7qZFChmiVmW
	zLVYpmz68+oIHA6myP++5l+V5HFwD+7hqmgH9oicXUITltyQLNqAejzA+T9xa1Jw6nLCItRHhw0
	Lpp7ke8EhdL6qd8oat5e1dSPqOa8cdy0clsl4rspxQsGPpzpoyoZzO/+s3FgvKogqFt7dr+v2VQ
	kUvX68NQOkueEYg7oxmGpEZT7jScVu/HWg0rUkggoseRXMTEtz/tS2Ir9WLq1SM36GuN85FItBE
	0vU0ZTPKwjGW7oBCQ9hTmamOlmVJuQl+8XmQAWMgEBKI2rvbBSyYmJr2OlGj0nQsgOZfE/5ZjdD
	5NMjyW1P6ZqxMnVqedYO43RpUhiaEp3yjamnU5L6X07seORzaKZGQWR88V6Z+3gWgzFPuz2nsaU
	gcvw==
X-Received: by 2002:a17:90b:562c:b0:3ab:9c73:12f with SMTP id 98e67ed59e1d1-3b5e0635c9emr10625844a91.24.1796677474629;
        Mon, 07 Dec 2026 13:04:34 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm111111a91.1.2026.12.07.13.04.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:04:33 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rosen Penev <rosenp@gmail.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH v1 2/3] ARM: dts: BCM5301X: Archer C9 v1: enable gmac2 alongside gmac0
Date: Mon,  7 Dec 2026 13:04:11 -0800
Message-ID: <20261207210426.70691-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207210426.70691-1-rosenp@gmail.com>
References: <20261207210426.70691-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_130438_279822_96C51EEA 
X-CRM114-Status: GOOD (  12.54  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Port 8 is the switch's IMP port and connects to gmac2, which is present
on all Northstar SoCs. Port 8 supports all switch features, including
those that rely on trapping frames to the CPU, so enable gmac2 and its
CPU port in addition to the existing port 5/gmac0 link. Port 5 stays
available for traffic that cannot be offloaded.

Requires the addition of an nvram node to specify the correct MAC
address for GMAC2.

Also specify the WAN MAC to avoid having to do so in userspace.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../broadcom/bcm4709-tplink-archer-c9-v1.dts  | 24 +++++++++++++++----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/arch/arm/boot/dts/broadcom/bcm4709-tplink-archer-c9-v1.dts b/arch/arm/boot/dts/broadcom/bcm4709-tplink-archer-c9-v1.dts
index bedd0b2219d8..71522b1c5e3d 100644
--- a/arch/arm/boot/dts/broadcom/bcm4709-tplink-archer-c9-v1.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4709-tplink-archer-c9-v1.dts
@@ -20,6 +20,15 @@ memory@0 {
 		reg = <0x00000000 0x08000000>;
 	};
 
+	nvram@1eff0000 {
+		compatible = "brcm,nvram";
+		reg = <0x1eff0000 0x10000>;
+
+		et0macaddr: et0macaddr {
+			#nvmem-cell-cells = <1>;
+		};
+	};
+
 	leds {
 		compatible = "gpio-leds";
 
@@ -127,6 +136,9 @@ &srab {
 	ports {
 		port@0 {
 			label = "wan";
+
+			nvmem-cells = <&et0macaddr 1>;
+			nvmem-cell-names = "mac-address";
 		};
 
 		port@1 {
@@ -148,13 +160,15 @@ port@4 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			status = "disabled";
-		};
 	};
 };
 
 &gmac0 {
-	status = "okay";
+	nvmem-cells = <&et0macaddr 0>;
+	nvmem-cell-names = "mac-address";
+};
+
+&gmac2 {
+	nvmem-cells = <&et0macaddr 1>;
+	nvmem-cell-names = "mac-address";
 };
-- 
2.56.1


