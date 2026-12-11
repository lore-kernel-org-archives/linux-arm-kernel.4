Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D40606A338
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 16:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xg+/o5oc;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=AcKHFA1e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iBjczfEdBNoacNJhUDv+0bR6v1qX72/+KG76fQ7YoIE=; b=Xg+/o5ocplwY5V
	vfS3Mfu1n59MiWwLzDAzPLYKHSjvf1CddcqqFb7/6wQ1M9fxVXsxqxyX9t7AkJAd3MKE6yAHiz8OL
	vA/DcFZOe+9B/5u3h1fsMkra4igIaY7yh2nnJSJUlyC3aJO40xQ4CYr8jJAeXmMscinTsBmc+QJcY
	8cnDeJUgtFk0/mxCAgL3kCwdhc3LU6O9oea6IaDTpqA/W+mFksHBgSVYr0y2m3ur60KE4EhgIrxOc
	1Yk3qpBrZcbqjchN6oNNAt7jj/+OtJFM5440814Wwj0GDNCQCXjO1bfVd8rMgcbQsWuRA/z7cswhO
	1Rwb4GZkAHBVQsYogVLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Eq-00000001H1V-3lqi;
	Fri, 11 Dec 2026 16:12:52 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Ek-00000001Gyj-0EW7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 16:12:47 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so9647955e9.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797005564; x=1797610364; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iBjczfEdBNoacNJhUDv+0bR6v1qX72/+KG76fQ7YoIE=;
        b=AcKHFA1etR1Nlwpvz59g4XOAM2gvxUuOM99mM+s7wrbP6WM6QMF7UvBo9q/VXnknEY
         rtsHjpXqO2U5KhWfdYSIteY6BR5ufneEWJQ5C9vF1oi9ycGZW5khAAJGGqlQ6SEmmBP2
         v6DHsEo7nZy2mKaOrTDqv9OCBo3eU7KBF+Vho=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005564; x=1797610364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iBjczfEdBNoacNJhUDv+0bR6v1qX72/+KG76fQ7YoIE=;
        b=mugljWoN45Ynu5P7/7FFi9TBQ2b4KaxBxobf34LZ27NiIx4KWbKn6MF06nKgAwbxSD
         USt6Ui5TzBoLFP5RgFGpRfWgaax2qKVCWjUmpnKMHtVb++dgKRW3CNhkKeRB+caDc/aC
         UvtQOpy1N1y7wzwd4k8hxP9oqeo1mbgdT0u9Va2O+yOJAbADPd2KGcJ4/K0qFNpWjhM4
         5nsjx4oIlWKw4MkTYJz1i+k6RhXmkAw0unkbIpT5+SHe8+Z+niTZ8jn+Ve9zWhKatbrJ
         JvgS+PQMjrwPmAC1HhHRbXN8gHk0gaoUQ2DbkC5PIFfFMNGeL/tNbKBc03rBX4AEUUl1
         ZfzA==
X-Forwarded-Encrypted: i=1; AL+hErETJGYBkyncShCaLx8oWtxOZfuFUhuR4vnleBHuqiKy0NPsrw+8OmCJCrzsZoXR5fFUmUTgqIqb+uK8BpwVQU93@lists.infradead.org
X-Gm-Message-State: APuU4Z/fA1WkiBbpVDqfezTiazMgyRTp7/e5vKExLL/StAwojjdDih4t
	wggfGgxwkTaoAMOjSfncE27Gu0sjkK03+EpdzqNX5TctlH/dwkgs5i9PR/74Hj9VZ2o=
X-Gm-Gg: AZFdTZc49rb2naFEvC4zwfZeW7czSxxzNlhsV9TH3pg7GYYvkryaUUwFif92xXOBsVP
	6JZAuVrxXNTc+V8oohnFXprBduJW4hNprPLqf8UNi8X4q9vzxr4GANMCATapKctiMlm5AY7Dg7o
	f6p4JWz4WfjowRCZOGlraCIzvAPwj5O5MoHsBYjolKmVTfvJhZ37BsYKyJTxh3LH/bWQktXicgR
	/P3922e41RfpclwvIEpDPqBeQHN0vjxXSZI5pyqPip3H2NpRwH/x8TlUOS8Q7ybmrJTsM8IAmZQ
	Et3I5YgqZOKb5vpgYDGcierq97+S5rwnBqw3ed1JfzDMREGkxUKxED5aXoLb6+dV8Z2qK/JHdwn
	6KBBOOS0crUomryI3BVu8lMFqFCxIaXPeJQOOz25UZaR8rqIDiahLUElM5VjerWMvyexk46emGO
	kFAlQQL6rP9a7c+/933+//Squ3DkuQxgBkrUAvq/y5CZvT+XQlbv50nuGbjSLjyfzjOXnbfOFwo
	1brmlUx/Adhp0+CAs/NIv69T4MhlB4XXU+ANligJan+PVzDoSTFH3OyNdd2aLLGokQWBVVTSnsS
	WyHQsWH3yr0DPKyC9SyWYO/owYh2bMqAQmmzBkYc0vJeqA2rNh1UK8qZ+Dbq1zRpCepBEqIPd2h
	WU2qVbFhuBfGP5iyaRsPKqz0H3e3ScBUOgAly0QSwHR8qxoAjSNzjXvwh+AAzSTjiJtDkocvtIs
	BJhk39EAjYR424hwoD1Wpp
X-Received: by 2002:a05:600c:354b:b0:4bc:1525:74a7 with SMTP id 5b1f17b1804b1-4bc27a4d99bmr60131335e9.35.1797005564212;
        Fri, 11 Dec 2026 08:12:44 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-50-146.pool8288.interbusiness.it. [82.88.50.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm6568922f8f.33.2026.12.11.08.12.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:12:43 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Yannick Fertre <yannick.fertre@foss.st.com>
Cc: Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>,
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: [PATCH 1/2] arm64: dts: st: use the LTDC kernel clock on stm32mp235 and stm32mp255
Date: Fri, 11 Dec 2026 17:12:33 +0100
Message-ID: <20261211161237.1651668-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211161237.1651668-1-dario.binacchi@amarulasolutions.com>
References: <20261211161237.1651668-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_081246_123182_A4CE89F2 
X-CRM114-Status: GOOD (  12.68  )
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

The "lcd" clock of the LTDC is a fixed clock, so with the RGB output
the LTDC kernel clock is never enabled nor set to the pixel clock
rate, and the display doesn't work.

Use the LTDC kernel clock as "lcd" clock, as on the other STM32MP2x
SoCs, and drop the fixed clock, which has no other user.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 arch/arm64/boot/dts/st/stm32mp231.dtsi | 6 ------
 arch/arm64/boot/dts/st/stm32mp235.dtsi | 2 +-
 arch/arm64/boot/dts/st/stm32mp251.dtsi | 6 ------
 arch/arm64/boot/dts/st/stm32mp255.dtsi | 2 +-
 4 files changed, 2 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/boot/dts/st/stm32mp231.dtsi b/arch/arm64/boot/dts/st/stm32mp231.dtsi
index deeda0a252ce..44503977c1dc 100644
--- a/arch/arm64/boot/dts/st/stm32mp231.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp231.dtsi
@@ -58,12 +58,6 @@ clk_dsi_txbyte: clock-0 {
 		clock-frequency = <0>;
 	};
 
-	clk_flexgen_27_fixed: clk-54000000 {
-		#clock-cells = <0>;
-		compatible = "fixed-clock";
-		clock-frequency = <54000000>;
-	};
-
 	clk_rcbsec: clk-64000000 {
 		compatible = "fixed-clock";
 		#clock-cells = <0>;
diff --git a/arch/arm64/boot/dts/st/stm32mp235.dtsi b/arch/arm64/boot/dts/st/stm32mp235.dtsi
index a3423c247df5..ad4fa972683c 100644
--- a/arch/arm64/boot/dts/st/stm32mp235.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp235.dtsi
@@ -7,7 +7,7 @@
 
 &ltdc {
 	compatible = "st,stm32mp255-ltdc";
-	clocks = <&clk_flexgen_27_fixed>, <&rcc CK_BUS_LTDC>, <&syscfg>, <&lvds>;
+	clocks = <&rcc CK_KER_LTDC>, <&rcc CK_BUS_LTDC>, <&syscfg>, <&lvds>;
 	clock-names = "lcd", "bus", "ref", "lvds";
 };
 
diff --git a/arch/arm64/boot/dts/st/stm32mp251.dtsi b/arch/arm64/boot/dts/st/stm32mp251.dtsi
index bf1542818be2..17026b40fda3 100644
--- a/arch/arm64/boot/dts/st/stm32mp251.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp251.dtsi
@@ -65,12 +65,6 @@ clk_rcbsec: clk-rcbsec {
 			compatible = "fixed-clock";
 			clock-frequency = <64000000>;
 		};
-
-		clk_flexgen_27_fixed: clk-54000000 {
-			#clock-cells = <0>;
-			compatible = "fixed-clock";
-			clock-frequency = <54000000>;
-		};
 	};
 
 	firmware {
diff --git a/arch/arm64/boot/dts/st/stm32mp255.dtsi b/arch/arm64/boot/dts/st/stm32mp255.dtsi
index 4d4d100d3f89..85998ec9036a 100644
--- a/arch/arm64/boot/dts/st/stm32mp255.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp255.dtsi
@@ -7,7 +7,7 @@
 
 &ltdc {
 	compatible = "st,stm32mp255-ltdc";
-	clocks = <&clk_flexgen_27_fixed>, <&rcc CK_BUS_LTDC>, <&syscfg>, <&lvds>;
+	clocks = <&rcc CK_KER_LTDC>, <&rcc CK_BUS_LTDC>, <&syscfg>, <&lvds>;
 	clock-names = "lcd", "bus", "ref", "lvds";
 };
 
-- 
2.43.0


