Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3BE606A324
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YBwOz2uS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QH4wR9SY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2Qo1rOKxnM8uwZw5TGPZx4wu6Dys9JfYx4fU18MWcwg=; b=YBwOz2uSCtaCdZ
	uk7EjaM1YGAGPoLlnC5bOWSxeL755zsp3YQ0k6r+DwusXMLZgUCM2CmoptMejOYSUFVyuK3hgZOfQ
	I6vXWf+3RTOhaGdzN++ZoPmykPsvf4iHtC+JnvQKEmVVMFmt8+mtsD8y7Eq3/evIVraWNnEby9OX1
	bE8wDjFbuMYVH2Bc0bu6BXRGWl4OgJe2pMJWdUG4GATno7/qkP1h/V1kE7zow0Gaz8sIWZHle3UFu
	prCvZop/GbLH8Z+Q9G3Vi6rYOslOP4DRAwf20EL1qbbrcWYAfEq+5iIhlzBRNZ/NDO8lPuNUZ4Fi1
	UJYz3nYKBn0jr8V2RZsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU2u-00000001RZl-3ffJ;
	Sun, 29 Nov 2026 01:49:40 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1g-00000001QSt-11to
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:25 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-33fb4680717so7708524eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:48:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916904; x=1796521704; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Qo1rOKxnM8uwZw5TGPZx4wu6Dys9JfYx4fU18MWcwg=;
        b=QH4wR9SYcawR5YskQb+jpqJQUZr4JFUHn3Zqe68o3zdX/GCUenDVy7XmAPkJ6uY0nH
         RCJEgE85wcMXUXkEmziTvaLEfXEI0IwCpF2c4x26crfW5sp+qD28TLahiP8Rw/u8rBLA
         PO8WTlT+uCsJJ74nqfHk3rac5zCWfkL4lsOk+s0nwvC+cRI5pVBPEDXhlXur6Do4aKc9
         twDgNI/SXbxHkNToo2bayAGZNhbOccXhEGzlU9uyMNyknvFZn7Z1O4I7LaEiOreWhds+
         ehbDM7uH5rzM1iOvQSzArplDibofPa4k0Ok2wztdr/5DGD2f4Vb8i4Qji5E2cIaE6ZLL
         DaWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916904; x=1796521704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Qo1rOKxnM8uwZw5TGPZx4wu6Dys9JfYx4fU18MWcwg=;
        b=OpqrmvESL1+wGOYcQD5GBBEqrBRL5xRjJA/iV1p/INsV8HkkSWzWp7sgcH3OXnoV4h
         qFq3gKZQ3Xh4Tn1JvL9ngkWTA11MW3nz9qL1euDauQMMwac9P6Hza2AAYxtsvFxQKAwO
         dWIqBL2d8pgIQMoRYpDLWAqbGk01Mlm1W3qUpktRPw9MKosrSIArCYVLDbYvSVM3Tcux
         AHXakVwMICXC74qtf8KbEhT7Vv6V7SzutYEfqW0zK8gPOt92KA+aE1yEQQmoaxg1yniA
         apnYGoEStN8dM6NCAR9KmNkDvVlgsjp+EOvIgaymLtcCvSWDVFBxKyVK3g6xwuOBcnfx
         OP7g==
X-Forwarded-Encrypted: i=1; AL+hErGs4wJgjXAr1tUMl0oBkPtmX5QL58TuTdDFS/DPsC1iFS5iSMo1EE80bljj2jSM6Jee05WOfMKCQYCT0p/oGxDd@lists.infradead.org
X-Gm-Message-State: APuU4Z+7KBN8Vao3eORxSQE1FEfJ2ib3iX6wndXW1UR6avvTF14SHjUK
	GZCbCUdfo72k5yQX3PgSnGFkjNnicokt+mwEN6VPFMzGnWDGiWURRVM6
X-Gm-Gg: AZFdTZcxAq/AgoeNL1TPa2iMeBeAKiA/Z1XiFCcsIHi0xhU4EpNawOaBOd95MOhlp5i
	JqCgOBYV3pPRyxhYvWfoehe4mT6v9GjkS6BUGZBvFVMfHNwlOlHMLTvOI30vVrFdpFg1P8vbwpA
	TMr8WXx8F0O5nGW6AgpP5nk1N85KFSrdymOiL7LptSEnaLYP/LQTsbpJNz3dca0HLpETDu58+cL
	DvNwDNMWC7k0Fi6yjOxqLNWFswVad+Ix+JNnL9gVlIosSogWxwExIdAjlGtNVFK4gVW0xI/SJ93
	3zOvoHlPLnq6OKXJ9Pco1XUIHTBSF4WRXCc8fs7v9Gs9guihASGD3ARPxCmMO9QonS8vUrFC/Es
	rvPTdZakJPxd3HJgmqfT+7i/9uGUy7SV2kxxvcrCN6UX2vFLvv6la2kR1hh3LagedFeumlJI050
	K/hYUoBzNm5uhcC9l8jmJs30hND+MZPONV/eCW/y7C171uhrUjPVlN6zqf20UWJSbTDpUOfPkte
	OAGf43OejkjxNFOwr0+7sg0d9O4XRMU3DrQB3hqAnKdW1+lzfyqjvVufNJKx4DCCz9KNUliSg8h
	CuT34DxbOAoJ7sfj46Ft+Oac1PyNilsb9nrFtsPa0iN5lDSY2F/ACffNbkpERpg=
X-Received: by 2002:a05:693c:41d4:20b0:386:cedf:5e51 with SMTP id 5a478bee46e88-386cedf61efmr13535235eec.26.1795916903581;
        Sat, 28 Nov 2026 17:48:23 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:23 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 16/33] dt-bindings: clock: mt2712: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:28 +0900
Message-ID: <20261129014745.3375923-17-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174824_296755_30C88590 
X-CRM114-Status: UNSURE (   9.24  )
X-CRM114-Notice: Please train this message.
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_APMIXED_NR_CLK
- CLK_TOP_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_PERI_NR_CLK
- CLK_MCU_NR_CLK
- CLK_MFG_NR_CLK
- CLK_MM_NR_CLK
- CLK_IMG_NR_CLK
- CLK_BDP_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VENC_NR_CLK
- CLK_JPGDEC_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt2712-clk.h | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/include/dt-bindings/clock/mt2712-clk.h b/include/dt-bindings/clock/mt2712-clk.h
index 0800d9ce7c6a..b46eb1a38f2d 100644
--- a/include/dt-bindings/clock/mt2712-clk.h
+++ b/include/dt-bindings/clock/mt2712-clk.h
@@ -24,7 +24,6 @@
 #define CLK_APMIXED_ARMCA35PLL		12
 #define CLK_APMIXED_ARMCA72PLL		13
 #define CLK_APMIXED_ETHERPLL		14
-#define CLK_APMIXED_NR_CLK		15
 
 /* TOPCKGEN */
 
@@ -221,7 +220,6 @@
 #define CLK_TOP_NFIECC_EN		190
 #define CLK_TOP_NFI1X_CK_EN		191
 #define CLK_TOP_APLL2_D3		192
-#define CLK_TOP_NR_CLK			193
 
 /* INFRACFG */
 
@@ -232,7 +230,6 @@
 #define CLK_INFRA_AO_SPI0		4
 #define CLK_INFRA_AO_SPI1		5
 #define CLK_INFRA_AO_UART5		6
-#define CLK_INFRA_NR_CLK		7
 
 /* PERICFG */
 
@@ -282,19 +279,16 @@
 #define CLK_PERI_MSDC50_3_HCLK_EN	43
 #define CLK_PERI_MSDC30_0_QTR_EN	44
 #define CLK_PERI_MSDC30_3_QTR_EN	45
-#define CLK_PERI_NR_CLK			46
 
 /* MCUCFG */
 
 #define CLK_MCU_MP0_SEL			0
 #define CLK_MCU_MP2_SEL			1
 #define CLK_MCU_BUS_SEL			2
-#define CLK_MCU_NR_CLK			3
 
 /* MFGCFG */
 
 #define CLK_MFG_BG3D			0
-#define CLK_MFG_NR_CLK			1
 
 /* MMSYS */
 
@@ -361,7 +355,6 @@
 #define CLK_MM_DSI2_DIGITAL		60
 #define CLK_MM_DSI3			61
 #define CLK_MM_DSI3_DIGITAL		62
-#define CLK_MM_NR_CLK			63
 
 /* IMGSYS */
 
@@ -371,7 +364,6 @@
 #define CLK_IMG_CAM_SV_EN		3
 #define CLK_IMG_CAM_SV1_EN		4
 #define CLK_IMG_CAM_SV2_EN		5
-#define CLK_IMG_NR_CLK			6
 
 /* BDPSYS */
 
@@ -403,26 +395,22 @@
 #define CLK_BDP_TVD_TDC			25
 #define CLK_BDP_TVD_54			26
 #define CLK_BDP_TVD_CBUS		27
-#define CLK_BDP_NR_CLK			28
 
 /* VDECSYS */
 
 #define CLK_VDEC_CKEN			0
 #define CLK_VDEC_LARB1_CKEN		1
 #define CLK_VDEC_IMGRZ_CKEN		2
-#define CLK_VDEC_NR_CLK			3
 
 /* VENCSYS */
 
 #define CLK_VENC_SMI_COMMON_CON		0
 #define CLK_VENC_VENC			1
 #define CLK_VENC_SMI_LARB6		2
-#define CLK_VENC_NR_CLK			3
 
 /* JPGDECSYS */
 
 #define CLK_JPGDEC_JPGDEC1		0
 #define CLK_JPGDEC_JPGDEC		1
-#define CLK_JPGDEC_NR_CLK		2
 
 #endif /* _DT_BINDINGS_CLK_MT2712_H */
-- 
2.56.0


