Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A08606A6A0
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 20:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lj5xWeKW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+oqJGrt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8tg2JOKzsPfttWd+9k5oRFM14j6w++h/2U6njQvliQA=; b=Lj5xWeKWBJbVM8
	sZn4Htd/wuUWtDf+RJ7xVLxkniXEv6K9JnsjvHO/dvA7TnKkf9glhuKXWBNE0fFO4+AxIGKSCsfvQ
	WjCajE/2l6oZQUYQA9z2YN/DqOaMHzRj8pkBFG43Rh/z5vqFpfEtG2FIghyVfR3pRGlRD2RjBIqOp
	Odw39KTemE1/P74BjtR/mYiqorU3BVZZJiZF4Xr21cBtnf2Fg2uAWcVcjpY4GwHefXMXdhn0jzHc1
	pmvnQ+6lEUjv1aqe0mJxaTmP/WSP48FTiCQjtlf5Ycmr+YQ7gF++YY8gfHUSBTP8+247SpmeJlawc
	t8dTTVBNWhqXHxsYcltw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidmN-00000004YW8-09kZ;
	Tue, 29 Dec 2026 20:26:43 +0000
Received: from mail-qv1-xf35.google.com ([2607:f8b0:4864:20::f35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidmD-00000004YSR-1x2V
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 20:26:34 +0000
Received: by mail-qv1-xf35.google.com with SMTP id 6a1803df08f44-9248b332c86so63029416d6.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 12:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575992; x=1799180792; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8tg2JOKzsPfttWd+9k5oRFM14j6w++h/2U6njQvliQA=;
        b=M+oqJGrt+aW3rhA7wH++Qi6+PgUp421dhj0ozoXT2B64q0if2sqsV84vDKZApHC01p
         m5KZ+fBCKV5dhkkpIVEvWB7LNfXLHwL6eyDwVYdIeMouhW9zGCTwkSJfN29m4R8gVqj6
         6Ku22bemPcQbClDNKXVFVxWH8Ai6Dhpn/hNoST55xPb2WvtKMLKLkfl1CkCClLgaDQbB
         QaA8UBajXaFdGAMYzudEgm1syDqOADUwXDHOnhFbMaYOqSsKRzwmQH2oWVZXZa8r0ymF
         V9rrNggSfYQfhvvy+rDSPo6ii/eJCdIdOoEjH+K3IZWV4vqRNWIOB7Rz1vaQEN0xTgG8
         frlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575992; x=1799180792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8tg2JOKzsPfttWd+9k5oRFM14j6w++h/2U6njQvliQA=;
        b=bdSHUN6wgoUm65B0QEL+2xMNhg4a1j6IrQOoHCISlHa+WIzse1YMKwFTyZj/jJVpSC
         pLcju722/nnjDVYFieDTq3blOsRgEiwykEO5IDa+v3AqLE5o8yjajb6YFdQ4C72efceb
         I8t+WHcLldnqPrQWFwJxr3R8Se7avC57Smdo8b20O1Lh7svLMAETtTaloKOpQnWH8vJ5
         d13eYX9+MSPpRdjDH0Mg19q5mYs83U3Qib9majByIsM9EJwzHEE7tCAALSPBpOOcLJj+
         jdrCB49AhdVlWXriRoLTT6AQHN/IUYa3gc4QQ7K4m6Vfwva99NGrRAqBtb2FhngXK1gy
         Ij9w==
X-Forwarded-Encrypted: i=1; AL+hErF5JI3UYMVdy4F2SgLhrUdL5kzJ2ypAD1ooiqcz/hKHNjX6unosQXN2XxHSwSdcM/CztbHh2HzjIK4DwIqKdbf7@lists.infradead.org
X-Gm-Message-State: AB4q+uHGkqs7tRZp4lD4mknGC1XP/B7WWLuOVV+Oy8YwFuVMijYW5gHa
	X37kGpvWp0C27q1/+LOl8tTlAfJlLrFFLUteHnZi3xlfxjMscB/odLAk
X-Gm-Gg: AZFdTZejJc3zGComXanOKsiweV9QXCswn6FlhMSgNS25RcSTcYOf8NynOwrON+3MZzG
	kG1QhLhr5UAT+h1OKCW0BOc/JydXLj33Pe0Q7iv/69T2rs9jghtHKYdnwTnxK49wLOKJNXWdQe0
	WLYxHuw3TY2sqlTp+czLBqBJdq8LgHwk8FWTsuygXwzAtBZYnHdbrQ3xvV6CeiV9RXeG/wN6fMS
	AuGiYha3ML6qbNvOdLDnjVA3V3j+9wcwbN6AN8vP7liqeiw1uXtu9Yf9fQKaW8o2kIl+1yFn4ab
	dus/CGB+UsWiYkQPWxXp+rtjf1FS7zR5Tn+OHF9AVBukhE/NexIfo78TruuF9gBXZPhV3J8/0n5
	/lmg86EDwzYcjs+UUoSTt0nKywVXSYQp8inHPuS69Yi/6oUmSD3dr+pGrGN7ZwZSsuGMTk6VFuU
	HOipTZEZRvRNA09qbunWB4foTBdBjNAX2DRbzEA46naQRKE9lX0HlcuIqBoa+p3NX7S/Nr+fuWo
	Q7ihbRQMdSpLor0SR2rY39nqm0l/6wJjfEwpgCRyFNM9o6nFKUCCqgc0CsRBD/ydeZ95avgYxZH
	zH/6Tt71IZvV266ThYQ2Veh7QFf7IfyHhH5EM5pyuFErGJfv/gd4O9bFogX8GPUxdEahhri+uFO
	kTIiiiaPGYp9oAQZWFrAfy0wMT7FAI3/1HRLgE/1gldGoKvDpHokTtgHFQmh9
X-Received: by 2002:a05:6214:234f:b0:926:6023:3350 with SMTP id 6a1803df08f44-926602336e3mr275722616d6.43.1798575992122;
        Tue, 29 Dec 2026 12:26:32 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:31 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/6] dt-bindings: pinctrl: samsung: Add gs301 and gs401 pinctrl compatibles
Date: Tue, 29 Dec 2026 15:26:22 -0500
Message-ID: <20261229202627.735341-2-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229202627.735341-1-trijalsaha2012@gmail.com>
References: <20261229202627.735341-1-trijalsaha2012@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_122633_517484_576523B7 
X-CRM114-Status: GOOD (  11.13  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the "google,gs301-pinctrl" compatible for Google Tensor G3 (GS301) to
the dt-schema bindings documentation. Like on gs101, the registers are only
accessible while the bus clock runs, so the clock is required.

The pin controllers of Google Tensor G4 (GS401) have the same banks, so add
"google,gs401-pinctrl" with "google,gs301-pinctrl" as the fallback.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/pinctrl/samsung,pinctrl.yaml     | 64 ++++++++++---------
 1 file changed, 35 insertions(+), 29 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
index 7e49ca7b560a..af82bdeea5d3 100644
--- a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl.yaml
@@ -34,35 +34,40 @@ properties:
     pattern: "^pinctrl(@.*)?"
 
   compatible:
-    enum:
-      - axis,artpec8-pinctrl
-      - axis,artpec9-pinctrl
-      - google,gs101-pinctrl
-      - samsung,s3c64xx-pinctrl
-      - samsung,s5pv210-pinctrl
-      - samsung,exynos2200-pinctrl
-      - samsung,exynos3250-pinctrl
-      - samsung,exynos4210-pinctrl
-      - samsung,exynos4x12-pinctrl
-      - samsung,exynos5250-pinctrl
-      - samsung,exynos5260-pinctrl
-      - samsung,exynos5410-pinctrl
-      - samsung,exynos5420-pinctrl
-      - samsung,exynos5433-pinctrl
-      - samsung,exynos5515-pinctrl
-      - samsung,exynos7-pinctrl
-      - samsung,exynos7870-pinctrl
-      - samsung,exynos7885-pinctrl
-      - samsung,exynos850-pinctrl
-      - samsung,exynos8855-pinctrl
-      - samsung,exynos8890-pinctrl
-      - samsung,exynos8895-pinctrl
-      - samsung,exynos9610-pinctrl
-      - samsung,exynos9810-pinctrl
-      - samsung,exynos990-pinctrl
-      - samsung,exynosautov9-pinctrl
-      - samsung,exynosautov920-pinctrl
-      - tesla,fsd-pinctrl
+    oneOf:
+      - enum:
+          - axis,artpec8-pinctrl
+          - axis,artpec9-pinctrl
+          - google,gs101-pinctrl
+          - google,gs301-pinctrl
+          - samsung,s3c64xx-pinctrl
+          - samsung,s5pv210-pinctrl
+          - samsung,exynos2200-pinctrl
+          - samsung,exynos3250-pinctrl
+          - samsung,exynos4210-pinctrl
+          - samsung,exynos4x12-pinctrl
+          - samsung,exynos5250-pinctrl
+          - samsung,exynos5260-pinctrl
+          - samsung,exynos5410-pinctrl
+          - samsung,exynos5420-pinctrl
+          - samsung,exynos5433-pinctrl
+          - samsung,exynos5515-pinctrl
+          - samsung,exynos7-pinctrl
+          - samsung,exynos7870-pinctrl
+          - samsung,exynos7885-pinctrl
+          - samsung,exynos850-pinctrl
+          - samsung,exynos8855-pinctrl
+          - samsung,exynos8890-pinctrl
+          - samsung,exynos8895-pinctrl
+          - samsung,exynos9610-pinctrl
+          - samsung,exynos9810-pinctrl
+          - samsung,exynos990-pinctrl
+          - samsung,exynosautov9-pinctrl
+          - samsung,exynosautov920-pinctrl
+          - tesla,fsd-pinctrl
+      - items:
+          - const: google,gs401-pinctrl
+          - const: google,gs301-pinctrl
 
   interrupts:
     description:
@@ -140,6 +145,7 @@ allOf:
           contains:
             enum:
               - google,gs101-pinctrl
+              - google,gs301-pinctrl
               - samsung,exynos8890-pinctrl
     then:
       required:
-- 
2.98.0


