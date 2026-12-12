Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A66E4606A331
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 12:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i6e7BzGv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qsOzrvG8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0hxHV6W6GGMWIxZn/5j0s/Zo1HTmctOdErz0M926sD4=; b=i6e7BzGvEq5Ze5
	LWUAIKc8S9xePG2AOZXW0RQLysKQZyg27AkvIGHdWCkzvVqQh0EFWiHsJxNNeN+7JPoVRFBppolw/
	d5DCh+dL1FgNWUBouHSZfLOp1vvGtZLMCPbIsB82oQrBa+/oXD2073AYPkSYY1cuD6MesU0zxJEy1
	5LW1AHeQl2FRL/x5K+YqGV6Fed35zHdGQ78i/SI7DoKGK6L6BsFbWrqwHLUlh2gA6rp/wU+TBTOui
	jFk3oah5R1M9ksPONfzSYXbzjonx17SdKmoStvF//RW5YlxMtbuK9je0Xr1Ze9w7DZO96Xxt6EIf4
	hkDt3N3p7oSXYpcMO27g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMbM-000000034ub-3a6I;
	Sat, 12 Dec 2026 12:53:24 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMbJ-000000034tE-2pLC
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 12:53:23 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so1413239a12.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 04:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797080000; x=1797684800; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0hxHV6W6GGMWIxZn/5j0s/Zo1HTmctOdErz0M926sD4=;
        b=qsOzrvG8ma4Y4cMYpncITGmaZuUBReZc+i52kf2Xgz7V3splprfXvJ/JhPOFoWhgtx
         XzpAvRpBe4IXX/NwfTESp+6O3X38E8R7W041yYV1JPSbc/3sLDMgG5IrN0MGc3GbsUOb
         0ekuKNbZdYRW4ixwBUdFa7Z5XnPeuZQxotu4y57gqyMJF/j2ilgPvy7G38tqY8OX42QV
         F/eaePEUhSniHUu6sdJPupkoPUiXz5JtP8WC5AfwxUyKBgT9BqiAXzPlH7eNK/XL7t/K
         YAX0RbkjsOrVAKq0z5b/o8nj1QiiAXMSPaPHfMgVIltEx5qtYW36l3uWcEbS3ZNlsROo
         dr6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797080000; x=1797684800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0hxHV6W6GGMWIxZn/5j0s/Zo1HTmctOdErz0M926sD4=;
        b=hDWNtLebcDtn0rAXK5WZl7GkuQepFRIjMoIGPWd03UAnfL2iJ4tdY8DpCBOB3INZtg
         gf7hzZ91ts2RV3aebMqqWZDZTuoa6M0UlxVvNSndFMDDxovEYqw5jUWNVoNGHr6A+pQK
         da6UUhhH8HwdPKE/5tt0TBBLO+ehgDxgAWy+TbnaCNt+xb/FzAnXP+OuWHsE48N7bYGj
         n2odH7Qc9Mo4Wp9BBisKkSOsGTna/QwRLOmPJ/f2deBf1aI8ffBYyt+WGuqQlLa8ZXYr
         ZU9aP/9DKtt6Mk5RQlio94M57DsVOA3c8X6ND8jgxKmmQfTADcJ3PHkMKwX6KfR6FRkz
         CLfg==
X-Gm-Message-State: AB4q+uGfYSyvYNBJxwmodatjcLzNecaJldKWVdqjnO6XHdgtFzm4KHLm
	sGU0RP73BCClg8F/fx5ZE/gWXpJU86H8sfRMTecm25FeHl4NpGmCW1btOS4uMbiV
X-Gm-Gg: AZFdTZfPzob9tHrMP8oLxQwjDwvinXAGkJli/hnpyssFzWImK9suoN3jz5JZ082/91p
	g5WvDQPgs2QSJGEmu7VKwylcrMQB6O9ZT8Cuo+9QgULTjdXIAIqdDyOXnHCCSlMgTG7oWGpVR8g
	RCEDjXtAIB5UhqZ8KRPWERKgkWPCJL2+ryH0BqGeAdr35/bxBFrJRNrMM+ztjEdwqeOciI3Sw6h
	dho4vDTMPsDZg9Rg3zSk4XfQlRXaIWXOLShJb/p1XlVThPvA/M4gMmYk+7dMZ4M0NAZxL8Bsc/i
	NgSw76+LiJ9FaTtasZTZQrmPEyvFoMrIhflf5A9GNXhwyUBREbaRFsH1I5+azHQ8LYFcQgRPqlf
	ww3AwCK3D/1PcCZBmMXqLUA62+fkisxBf9g0ckle3GRV4Nx10gXIuHDrZL6hYe8+y0OglrFLeKP
	JLkglWdOhXxDfkjkSNAJ6gSvTV4Fvr0fsAJRZ6twSQHhYuP4YKpO5mvo7q+upVsGcZaPT2t6z0m
	i6Msy3DsEI1rq7cI7riBsy7aZk09dEYID9xZNGO9l9onzr7YR2NALVXYIkEaGcEICzoz2vK2+uG
	JJe/ojpYqmIbXOgtXH/wddFyJA==
X-Received: by 2002:a17:906:dc8f:b0:c50:5cd7:2901 with SMTP id a640c23a62f3a-c55f3af5c7bmr51051466b.23.1797079999605;
        Sat, 12 Dec 2026 04:53:19 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d099265esm190234966b.48.2026.12.12.04.53.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:53:19 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v4 2/3] ARM: dts: broadcom: bcm47622: Add watchdog and MDIO
Date: Sat, 12 Dec 2026 13:53:10 +0100
Message-ID: <20261212125311.1494299-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212125311.1494299-1-wafgo01@gmail.com>
References: <20261212125311.1494299-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_045321_792525_51FCCB77 
X-CRM114-Status: GOOD (  12.39  )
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

Add the watchdog and the MDIO controller. The watchdog is a separate
block at 0x480, like on the other BCMBCA SoCs. Reboot is done by the
watchdog.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..acaa19bc858d 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -102,6 +102,14 @@ psci {
 		method = "smc";
 	};
 
+	mdio: mdio@80411300 {
+		compatible = "brcm,unimac-mdio";
+		reg = <0x80411300 0x10>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		status = "disabled";
+	};
+
 	axi@81000000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
@@ -126,6 +134,11 @@ bus@ff800000 {
 		#size-cells = <1>;
 		ranges = <0 0xff800000 0x800000>;
 
+		watchdog@480 {
+			compatible = "brcm,bcm6345-wdt";
+			reg = <0x480 0x10>;
+		};
+
 		hsspi: spi@1000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
-- 
2.56.1


