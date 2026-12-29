Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1E2606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 20:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sB8PB/0m;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUlZNikb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5sMrpb7kcLV5k+/ZHZdCmdVLyhUi7OYj6Om/h8i8Lp4=; b=sB8PB/0mrRF5h0
	ibAotle0slXGI28j3AxfqNBJCRbuGqQ0gsP+iqL1b4SD2PQszyhirFWX35+ndaUPGVPaslFpjonDc
	ppSLZ6P1YsG6cr+xB4kXtLocP5KRLfHPEJvTjxjKviicVa/XNfgXbU3qrzzYKujavKt8fGwqwEv43
	We2PjBQlxdMclbHYaFOPchP7/BS8Z2qmSINQ1jfzz2sDzG37VIMJlnog4sNTSNPnfeqo1hKQATZFW
	x2Dewov9GLSgogW72j0RrmSHiHkiBVJ+Th+WXLpkyikBOrqX3f6yH3LTGJmeXs5YAAIxrPEayEL9F
	pCbAnP2BgNzR9Xxe+k3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidjy-00000004XYn-1AYP;
	Tue, 29 Dec 2026 20:24:14 +0000
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidjc-00000004XLL-1JIj
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 20:23:53 +0000
Received: by mail-qt1-x82b.google.com with SMTP id d75a77b69052e-5602618c178so78267981cf.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 12:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575831; x=1799180631; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5sMrpb7kcLV5k+/ZHZdCmdVLyhUi7OYj6Om/h8i8Lp4=;
        b=NUlZNikbX2Kt2CUMm1lVODFRmY+a74eVFQ1Y/8hGdaGqU81rlRqy5vEVb/oeNbeUHY
         oSu040m8n9BtyLJxJvrlNlxcyTGhH/Mv7jKqkMDZblAroHc1rc4sISHtRrlNLznoVfvp
         iiU6A8CQf3OoFD26qslZbZlWuU1Aya0+dTS7D3Pv4VhONKyq0RRD6gOB9t388c8nq8tl
         SIlaYE2LOm7b5u6kzYAuNhLul4onLFjfpgMcWZdXtnoZ2CfIQw4KI4u58sWU7oQUl5Wk
         HJaYJHU55T9V0HI8JUs1I0zs+DIx/6auvdx7zJ4ZUxmie8XfxEdcd2+70bwNm822qSLn
         ghmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575831; x=1799180631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5sMrpb7kcLV5k+/ZHZdCmdVLyhUi7OYj6Om/h8i8Lp4=;
        b=1X6PBkqrLEv+ZnlJaZ8wbkCalm/KwNA/T3W5EXi/uX2K6Z+5odTt+2i7vw+Suy0lE1
         Zathn0xfKKYsD2trjOvJoFyhxdjFNyjXtrwpVJnknj275eri9hR/4qsCUBgb70pPReQh
         YuLgx7r9EtX/kWRC4KSpMKeOhzWsqp/qL3WyT8dkqKlA5c0NirIhHr61v1pS/PSpDmNf
         oD9yTLVAXzZKNb53tPxei/zzE9AYgPc0SQLAwz1VmfI50fZQHdACdObvnh1WrKtMqm9K
         iKmk2N199SJw8mGecb5kWQ8yWnlA+SeQoWMPmaauSmeCEOmen0Ug5DQnt4da4+NI0hBr
         1EBw==
X-Forwarded-Encrypted: i=1; AL+hErFnMFkwrXbzd4hF6xDI/hGuNxyw4XXthjlds4cMV243+BZl5+YSHPH48O54brqlANjp3BgDRihZBbABkpUjT+2g@lists.infradead.org
X-Gm-Message-State: AB4q+uE6wJL0eSPXxpTx0OAFrgg+KKDkCYGWor8Lhnj2X4wpDuOSQe4t
	uj9L8rSebArr/WMlypR9P7LvPuHIezVtdENTNMr7GqltH141fP5hf/Zy
X-Gm-Gg: AZFdTZdxz8CVXj6b4GIJQws5bojyMRLaWr0bR9YV4q/x+5yeAuMRC5abV5qt4zWe+3p
	4Jqh2hOxgLbxadLuJBO/ajuan8vxSmNgDPXLFn9uBjYYk//snJgseiWoEnkGyqznbEMxd8biXCC
	F5pUdd6Fhh0xiZvjIpxm3P2/stqYkHBt5AZbpqd5J1KPT5Xxph9z4gjwZ2JSgf8rZDWR+k1gJMo
	hKtKo2kLPaySgtKMd/B2VmiaMvAG1mEzUZxrt9xYVKvCcjA0Fe3DvZqQhaae3kQ4fDnmZMoFK1A
	8JHAZy7weci1P09t+hSA6C1PL7hzArTetTP5iFeNqaDwtCKU3L0r7clTF+eaNOMz0v7lYqeMURr
	lhwHWbXtNN0IgSG17depRH0TWBwN1U4wt5aNnfujGGo4fsfpij5sJd/dlGMza2oVblaqh2n9h/z
	C/D+PnLRPgFtDirUnhdeInfu1r3PbrM+deOV/CtoRR01M2+WN7bVFhneMHmSTYe1uas87ZQGqf4
	YICs6LrzPNJGzqe1bUDILRm64rxTcNNt/bY+SskkWIxSB7/jZERcgRkCC3m9KopoEjgVk+OIFHJ
	E7/9YDC/wCaHg6qNcuwd7cQyxwjjL8Klih2DFDh6TLFbP3buZYVFlz575mWR/69qp/4zIXuwuUk
	u0qxONuPx78MQ5V0Ld26gHYFIvPbYgEfSFhQq0BhnZ+nsYDLMnEjGFyFmUPgc
X-Received: by 2002:ac8:5a03:0:b0:560:82f8:2a81 with SMTP id d75a77b69052e-5608f4e1933mr417237281cf.23.1798575831041;
        Tue, 29 Dec 2026 12:23:51 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:50 -0800 (PST)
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
Subject: [PATCH 10/12] watchdog: s3c2410_wdt: Add support for gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:53 -0500
Message-ID: <20261229201955.731569-11-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_122352_376006_CC453E48 
X-CRM114-Status: GOOD (  16.45  )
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

The watchdogs of Google Tensor G3 (GS301) and Google Tensor G4 (GS401) are
like the ones of gs101, but CLUSTER1_NONCPU_OUT is at 0x1520 instead of
0x1420 and CLUSTER1_NONCPU_INT_EN is at 0x1544 instead of 0x1444. Bit 4 in
the OUT register of each cluster enables the counter of that cluster.

Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (gs301)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/watchdog/s3c2410_wdt.c | 37 +++++++++++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/drivers/watchdog/s3c2410_wdt.c b/drivers/watchdog/s3c2410_wdt.c
index 7053963fb0ac..10221b469ec3 100644
--- a/drivers/watchdog/s3c2410_wdt.c
+++ b/drivers/watchdog/s3c2410_wdt.c
@@ -85,6 +85,10 @@
 #define GS_CLUSTER2_NONCPU_INT_EN		0x1644
 #define GS_RST_STAT_REG_OFFSET			0x3B44
 
+#define GS301_CLUSTER1_NONCPU_OUT		0x1520
+#define GS301_CLUSTER1_NONCPU_INT_EN		0x1544
+#define GS301_CLUSTER_CNT_EN_BIT			4
+
 #define EXYNOS990_CLUSTER2_NONCPU_OUT		0x1620
 #define EXYNOS990_CLUSTER2_NONCPU_INT_EN	0x1644
 #define EXYNOS990_CLUSTER2_WDTRESET_BIT		23
@@ -359,6 +363,32 @@ static const struct s3c2410_wdt_variant drv_data_gs101_cl1 = {
 		  QUIRK_HAS_DBGACK_BIT,
 };
 
+static const struct s3c2410_wdt_variant drv_data_gs301_cl0 = {
+	.mask_reset_reg = GS_CLUSTER0_NONCPU_INT_EN,
+	.mask_bit = 2,
+	.mask_reset_inv = true,
+	.rst_stat_reg = GS_RST_STAT_REG_OFFSET,
+	.rst_stat_bit = 0,
+	.cnt_en_reg = GS_CLUSTER0_NONCPU_OUT,
+	.cnt_en_bit = GS301_CLUSTER_CNT_EN_BIT,
+	.quirks = QUIRK_HAS_PMU_RST_STAT | QUIRK_HAS_PMU_MASK_RESET |
+		  QUIRK_HAS_PMU_CNT_EN | QUIRK_HAS_WTCLRINT_REG |
+		  QUIRK_HAS_DBGACK_BIT,
+};
+
+static const struct s3c2410_wdt_variant drv_data_gs301_cl1 = {
+	.mask_reset_reg = GS301_CLUSTER1_NONCPU_INT_EN,
+	.mask_bit = 2,
+	.mask_reset_inv = true,
+	.rst_stat_reg = GS_RST_STAT_REG_OFFSET,
+	.rst_stat_bit = 1,
+	.cnt_en_reg = GS301_CLUSTER1_NONCPU_OUT,
+	.cnt_en_bit = GS301_CLUSTER_CNT_EN_BIT,
+	.quirks = QUIRK_HAS_PMU_RST_STAT | QUIRK_HAS_PMU_MASK_RESET |
+		  QUIRK_HAS_PMU_CNT_EN | QUIRK_HAS_WTCLRINT_REG |
+		  QUIRK_HAS_DBGACK_BIT,
+};
+
 static const struct s3c2410_wdt_variant drv_data_exynosautov920_cl0 = {
 	.mask_reset_reg = EXYNOSAUTOV920_CLUSTER0_NONCPU_INT_EN,
 	.mask_bit = 2,
@@ -388,6 +418,8 @@ static const struct s3c2410_wdt_variant drv_data_exynosautov920_cl1 = {
 static const struct of_device_id s3c2410_wdt_match[] = {
 	{ .compatible = "google,gs101-wdt",
 	  .data = &drv_data_gs101_cl0 },
+	{ .compatible = "google,gs301-wdt",
+	  .data = &drv_data_gs301_cl0 },
 	{ .compatible = "samsung,s3c6410-wdt",
 	  .data = &drv_data_s3c6410 },
 	{ .compatible = "samsung,exynos5250-wdt",
@@ -720,10 +752,11 @@ s3c2410_get_wdt_drv_data(struct platform_device *pdev, struct s3c2410_wdt *wdt)
 			   platform_get_device_id(pdev)->driver_data;
 	}
 
-	/* Choose Exynos850/ExynosAutov9 driver data w.r.t. cluster index */
+	/* Choose the driver data by the cluster index */
 	if (variant == &drv_data_exynos850_cl0 ||
 	    variant == &drv_data_exynosautov9_cl0 ||
 	    variant == &drv_data_gs101_cl0 ||
+	    variant == &drv_data_gs301_cl0 ||
 	    variant == &drv_data_exynosautov920_cl0 ||
 	    variant == &drv_data_exynos990_cl0) {
 		u32 index;
@@ -744,6 +777,8 @@ s3c2410_get_wdt_drv_data(struct platform_device *pdev, struct s3c2410_wdt *wdt)
 				variant = &drv_data_exynosautov9_cl1;
 			else if (variant == &drv_data_gs101_cl0)
 				variant = &drv_data_gs101_cl1;
+			else if (variant == &drv_data_gs301_cl0)
+				variant = &drv_data_gs301_cl1;
 			else if (variant == &drv_data_exynosautov920_cl0)
 				variant = &drv_data_exynosautov920_cl1;
 			break;
-- 
2.98.0


