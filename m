Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BF9606A69E
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 20:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=biPwLsXz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GNvAijm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DrV5hLP1C+FZfPCpc+CjkM1xEf3NbnuC20I6kxOCpfk=; b=biPwLsXzVbqbMy
	xm4s9z2rf9htMcrN0CXR4Va6WBRGqj1tPvpKVWnnNq2wVTNE6/742drX1wno9lSq6+y2aBLcXNXdm
	vNCzpQ0L29piDRppCcWRHpR4vTaCi6DTdNKLGko+uwMgfwKcR20yPLAJW2fvbXhjpJnzcSYxpcQwb
	+INwxWVaVSfOnz33RX6zVkF001gG49uAkPWpjsd02hjKXz7SHylrHBsG+ZII95jKjAAFKjtdiW/Ss
	1FVLy1TvLDzCMvRNF9uOWtzAdDtf9T7EO7c3f8Yipje8OrkhCrIV42LiHZwP/QUPfL5dzaqZ2O+eh
	z8HYK56fB/gNXeQYqOXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidjS-00000004XDy-1Mj0;
	Tue, 29 Dec 2026 20:23:42 +0000
Received: from mail-qt1-x82c.google.com ([2607:f8b0:4864:20::82c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidjO-00000004XBk-2sJx
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 20:23:39 +0000
Received: by mail-qt1-x82c.google.com with SMTP id d75a77b69052e-5608ce4f308so68848231cf.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 12:23:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575817; x=1799180617; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DrV5hLP1C+FZfPCpc+CjkM1xEf3NbnuC20I6kxOCpfk=;
        b=0GNvAijmQCq1LL8Fdv4PvwVrNjR46WEyo50VjUgUJRryyJB2DQtpcNudY1oRCVKypo
         OvydzpwMfx1bTEcTcibhXSPCGdjj2lJgBjvxYyvmbiZ6CVWMzVFyWsen7cbrD0tbfKVL
         8Fuzed8LWs7Y9+H/SWwKOUSLQbTOVheqp4Sr0eXt3537I3CDp/PXm95GR1YbX/32bQ+G
         LqeMXSLzz4K7Z9Rnxu52PbsZ+srko94GnTGM1CysAH7dwCmS6PEUwnD17qyK+WHq+YK3
         BqdKpLuU32JoXJKrgYX5uYU7yBaNfk0EATk7F3ZijFU776+c1pHNfIksCXcdriIUMwaa
         I3Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575817; x=1799180617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DrV5hLP1C+FZfPCpc+CjkM1xEf3NbnuC20I6kxOCpfk=;
        b=XDlaMca6wR1v6N4lEuL37LPkurBPHSlQZG7fREqKjwbO7nRjVCU67SWaR8AuduRr8w
         NZgCKXvtmPm1IxLBB1S179Jh998HgxshuBHIScc3x+vPj0dYbpNoz333Z57s44PENf/V
         9evDKDHZNaMVwdhwOKHFys9WB5S8dJgS0ULYA+3uRc9rIhyH6R0WVjiABXS8oRyFjeBC
         OAHu+B1V1zvRGJoAxud/DJpQlMdoHYBdN5wJbCjL1l5aOQE32+RFKsqxImytThA+6Lw6
         59Ciqbsq6ynF8+3x08FtvXt7UkRwW6c7wDrEiaU9VPQh7Lf69GqecbCEeuDJa+mpGig1
         RDng==
X-Forwarded-Encrypted: i=1; AL+hErFNfWxM6QmCWJApkuJsoLAZxNgMzmLnhxY6In1gFHbL/g/k/00TPSSXws5ff8qXtZku6wGQ2cCn0XBwSaiCTZy1@lists.infradead.org
X-Gm-Message-State: AB4q+uESIR6KemSvGUn1RqYXQ0RbX8HGHZ9F1LdUT1XuKUuLKdamKof/
	hVWi/5AYrq2fq2fHY3I5juY5k/RxaygK8LGy0ApoakBaBt5Viq78AyTU
X-Gm-Gg: AZFdTZfF1oDRtUu51FWeLkMNoC/Tp1HoLXMG5Q1N+jL6BNSwKWEF3ru+6MvjZOJh0D/
	LZBtdZSOIoYitPrVPt+1uoBjzy8g//Gwjz76NdfN0KnTFtKn4CrYr5hBOlK1df01lxQQFSlfPj/
	TUTaFBfuCCMuoqbwdPrtAjYDcqvfYvoJQ9WoBRnzBHCZiubFFi5Aho3qPtRutkRJkZyVGly4j9i
	aXSp5i6oo+GUqtxqzLgjhfhQVDH17MYOukb7gTN0GCi8H+b0FZVG/MHJCfeze9bNiFavomWD8MV
	HFePvaMpZiAEyP0teNDyjJxwH+A5nXhXWTM1T4OhTQOjgqxvqs7Y8jw+olNlpGwZ5DSxSuEQHeL
	NuX7Qs8DExdV6NmNZ/gJv4al9pcxrrhXTMHfggfV1Myq634/aSYZalBAHHOQGmg0YD3BMc8ldnl
	rgv3XKlpKgL9WkFHemEh7rpLW0COYS9OiAS7YGL+gnS1rYoJmJrOd48enCZ8dGHUOxeBOGlAw5K
	PLWEeH1HfHyIqCh6QTFxEO07NhAxLgw8IFCzGxMmOsPdazPg06+m1VAzeBHn2yCcSeWMskAyW/2
	XpBR8IpG7diiwF6g+bXZS+itVNJspEY5N2hAH4/sQqXMasM11hNh3U1WT4Krox559CHqmPLXbEm
	v99AVTSt0GMniFo12nfufq7ixfzjr9MUpf1SGZKtcG6DTs7sSiuBkcnhktUYNoQx6+/C9MgtMIp
	M5+t8F2A==
X-Received: by 2002:ac8:5746:0:b0:55e:296a:d6df with SMTP id d75a77b69052e-5608f4a0964mr402401551cf.71.1798575817494;
        Tue, 29 Dec 2026 12:23:37 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:37 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 04/12] dt-bindings: watchdog: samsung-wdt: Add gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:47 -0500
Message-ID: <20261229201955.731569-5-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_122338_735191_2C43202F 
X-CRM114-Status: GOOD (  13.05  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Google Tensor G3 (GS301) and Google Tensor G4 (GS401) have two watchdogs,
with the indices 0 and 1, and the same PMU register layout. Unlike on
gs101, CLUSTER1_NONCPU_OUT is at 0x1520 and CLUSTER1_NONCPU_INT_EN is at
0x1544, and bit 4 of the OUT register of each cluster enables the counter.

Describe what the cluster index and the PMU phandle are for, instead of
listing the SoCs that use them.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../devicetree/bindings/watchdog/samsung-wdt.yaml    | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
index a32c47831577..cb37d489e72a 100644
--- a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
@@ -19,6 +19,7 @@ properties:
     oneOf:
       - enum:
           - google,gs101-wdt                      # for Google gs101
+          - google,gs301-wdt
           - samsung,s3c6410-wdt                   # for S3C6410, S5PV210 and Exynos4
           - samsung,exynos5250-wdt                # for Exynos5250
           - samsung,exynos5420-wdt                # for Exynos5420
@@ -28,6 +29,9 @@ properties:
           - samsung,exynos990-wdt                 # for Exynos990
           - samsung,exynosautov9-wdt              # for Exynosautov9
           - samsung,exynosautov920-wdt            # for Exynosautov920
+      - items:
+          - const: google,gs401-wdt
+          - const: google,gs301-wdt
       - items:
           - enum:
               - tesla,fsd-wdt
@@ -51,14 +55,13 @@ properties:
     $ref: /schemas/types.yaml#/definitions/uint32
     enum: [0, 1, 2]
     description:
-      Index of CPU cluster on which watchdog is running (in case of Exynos850,
-      Exynos990 or Google gs101).
+      Index of the watchdog, which selects its registers in the PMU.
 
   samsung,syscon-phandle:
     $ref: /schemas/types.yaml#/definitions/phandle
     description:
-      Phandle to the PMU system controller node (in case of Exynos5250,
-      Exynos5420, Exynos5515, Exynos7, Exynos850, Exynos990 and gs101).
+      Phandle to the PMU system controller node, which controls the reset of
+      the watchdog and, on some SoCs, its counter.
 
 required:
   - compatible
@@ -75,6 +78,7 @@ allOf:
           contains:
             enum:
               - google,gs101-wdt
+              - google,gs301-wdt
               - samsung,exynos850-wdt
               - samsung,exynosautov9-wdt
               - samsung,exynosautov920-wdt
-- 
2.98.0


