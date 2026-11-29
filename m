Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAADA606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r2j+yupK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MYuUxKqP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xuF0mIPSCAuMh6W2zKIJt2rN/Ug4rBN2+oK1jQ2rYxw=; b=r2j+yupK7TBGZn
	g0lHWI4cA/KJmKvKX7BPWX/vGu0xe7QLzgYZAern1MEv2MgS4X2qvwtY+p59IT4YMLkkKmW7IlT8g
	99Qfs6YAcNUz9wY2gcH5++VS/WuCoJCptFPNcw896N+cgN45MkVkkYRISuwPMRCCa3wBIiuSRMSrg
	Z4JIrXLke98mhT+0rtMpGBeENhSH+IHT2U8PiRIYWB1NcYP/FS/uBgWBun3+7nj7Uv1+Zu+ObgX0D
	lFim+balIQhkFIxVlj5RQXXMWYUbl+KYG4bSVLBKlAOT03KdtoLSHa9Ma9BbgJPRjFfX1bjLPyXnz
	Hf2GlbWHPW5hwsszG8+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU4z-00000001SzN-3KhI;
	Sun, 29 Nov 2026 01:51:49 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU2G-00000001R79-0izl
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:49:03 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-386ab9ab619so13393738eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:49:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916939; x=1796521739; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xuF0mIPSCAuMh6W2zKIJt2rN/Ug4rBN2+oK1jQ2rYxw=;
        b=MYuUxKqPrqIhXwVweHRSlt64pjwVFD6bxSmzm0LZwe6jgrSPZDsDMEXaWiMfxl7TJ9
         KFnStnaaNq6SiX66xCDnWWeMAsHBGB5C5OD8x3q1G19B2KKpiSgcfvrL8RasLFoXhnVL
         8lEDP+Ban9D39ejbKdXz5L4OU+LT1UM2UnDKGIxnDtGuI9putemzOeEzpE/x0Md9LNaN
         OHyDxbddN0c1IysxUwbOujuxonsd6MMfcjYfD0tDmAtsRROHjlOHngQg72IKKmufuodn
         z9Vp2k6IhKwSiccMlCXESZhlMQPS5+HBs/MjgfiD54MXmSCV1Y25HswrBQXWm+9IH31/
         xH7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916939; x=1796521739;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xuF0mIPSCAuMh6W2zKIJt2rN/Ug4rBN2+oK1jQ2rYxw=;
        b=z1VF0Fa9YzG/vyvgnpkEjcmDet3vPqwzgdsqnWIrWduyKFBsYpphYYQtEr2qJD4NoA
         CfWsH6xgqbilTUXS9SPCs8EOTPtg4yoj+QouN2DtSMZhB6fTCgalcjS4lpeV8hS+x7Lb
         hDriML8a0YM6YXSGj1U/qtQSurRewt+FUY+BCwSVWgixCaTokFA0CNI9Y4Irxpi02ceH
         QwU+x5KOx1l7HaoM6dpj9gI+Z4fBNmKe1l4dJgx+0WkdPjvefjdVHVcB0N2T31QXyj9+
         F+RkoVyyMLa9nJNgm+1vldYoGr0vIcZiLsySX0vQXpg8gjs7xHWAVDB89+G6wXIDwqZi
         6FIQ==
X-Forwarded-Encrypted: i=1; AL+hErG3DZnKu3bHhBIGT5GhuwovLl9FRy/xBthijSpyMYLUSscGi54syvmZkRFzk4na+eYJogvuhpsWmA2j9wifxjHY@lists.infradead.org
X-Gm-Message-State: APuU4Z+6DdNZDnJFT4NyYMs/lnN0XbBZEOytVIKNDMd2E/Hi3bek6A02
	puA7V7TVwTPWzeT163F41DkgVEozN88HuyStmHRpYOFk+sc3JZOu4H2k
X-Gm-Gg: AZFdTZdVYLQPdcjTBPdumiEvljLKelm0/DjEzWZeb587WRGEkeV8Irp3pjSGMh8SFvY
	oboIUsh4ZZkn2tbOK3VHM7ISUJ/mEEw1iuxKj6scKKv+LV4VpDU1YDiPEyToLZ9rEeWM52X/CMI
	AWm69jAiEx/zbH9CLSTO4uSI9HqcXYBvIkS1gK83wZDx04RfiAgzy2rXUGqSz+PTfK0f0tXeHtu
	46p0CbqN705lWFk+93+SB34B/zSKqX38kjsCuLk5R18rlOL5maT6zhfBDBHBNZjIRausA1fFOEA
	jTmt4MI5L3TklyYPhDqcZrnd87ciocTq+mytw9o9z1b9vVlPecnqD37I0XXikHO+pXXgeeHsmcv
	e0Ts8MMjN7bzXXF/TUVr84lhJxzCwxBiuth1iJEu6CxKXRV48GGR/4tRvBaz4qBk06zJc/8sZjP
	Oz8FetOv7qdrc1fFb/Labd88Two9halsBG7E5Q1SGWmjH9I1NIxyZUwW6jrR6ROAxjmtE9RIrge
	MVgYUxXMfPeEHPupGjjGKI6fbusfAnUmAKtjom5ddnCyWHz+W/JJ0+zXGt06LeZqfeq1GNx+WOh
	KoinwL4JLyx5Wna72WXAwgZoeYlbS76VcGhdKx+P+w==
X-Received: by 2002:a05:693c:6010:b0:385:849b:7899 with SMTP id 5a478bee46e88-385849b7adamr33592887eec.4.1795916939463;
        Sat, 28 Nov 2026 17:48:59 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:59 -0800 (PST)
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
Subject: [PATCH linux-next 29/33] dt-bindings: clock: mt8188: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:41 +0900
Message-ID: <20261129014745.3375923-30-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174900_234104_30E01DF8 
X-CRM114-Status: UNSURE (   8.56  )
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
	UPPERCASE_50_75,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_INFRA_AO_NR_CLK
- CLK_APMIXED_NR_CLK
- CLK_AUDIODSP_NR_CLK
- CLK_PERI_AO_NR_CLK
- CLK_IMP_IIC_WRAP_C_NR_CLK
- CLK_IMP_IIC_WRAP_W_NR_CLK
- CLK_IMP_IIC_WRAP_EN_NR_CLK
- CLK_MFGCFG_NR_CLK
- CLK_VPP0_NR_CLK
- CLK_WPE_TOP_NR_CLK
- CLK_WPE_VPP0_NR_CLK
- CLK_VPP1_NR_CLK
- CLK_IMGSYS_MAIN_NR_CLK
- CLK_IMGSYS1_DIP_TOP_NR_CLK
- CLK_IMGSYS1_DIP_NR_NR_CLK
- CLK_IMGSYS_WPE1_NR_CLK
- CLK_IPE_NR_CLK
- CLK_IMGSYS_WPE2_NR_CLK
- CLK_IMGSYS_WPE3_NR_CLK
- CLK_CAM_MAIN_NR_CLK
- CLK_CAM_RAWA_NR_CLK
- CLK_CAM_YUVA_NR_CLK
- CLK_CAM_RAWB_NR_CLK
- CLK_CAM_YUVB_NR_CLK
- CLK_CCU_NR_CLK
- CLK_VDEC1_NR_CLK
- CLK_VDEC2_NR_CLK
- CLK_VENC1_NR_CLK
- CLK_VDO0_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 .../dt-bindings/clock/mediatek,mt8188-clk.h   | 29 -------------------
 1 file changed, 29 deletions(-)

diff --git a/include/dt-bindings/clock/mediatek,mt8188-clk.h b/include/dt-bindings/clock/mediatek,mt8188-clk.h
index 0e87f61c90f4..0ea5f9ec51d2 100644
--- a/include/dt-bindings/clock/mediatek,mt8188-clk.h
+++ b/include/dt-bindings/clock/mediatek,mt8188-clk.h
@@ -294,7 +294,6 @@
 #define CLK_INFRA_AO_66M_MCLK_CK		75
 #define CLK_INFRA_AO_PCIE_PL_P_250M_P0		76
 #define CLK_INFRA_AO_RG_AES_MSDCFDE_CK_0P	77
-#define CLK_INFRA_AO_NR_CLK			78
 
 /* APMIXEDSYS */
 #define CLK_APMIXED_ETHPLL			0
@@ -313,11 +312,9 @@
 #define CLK_APMIXED_APLL5			13
 #define CLK_APMIXED_MFGPLL			14
 #define CLK_APMIXED_PLL_SSUSB26M_EN		15
-#define CLK_APMIXED_NR_CLK			16
 
 /* AUDIODSP */
 #define CLK_AUDIODSP_AUDIO26M			0
-#define CLK_AUDIODSP_NR_CLK			1
 
 /* PERICFG_AO */
 #define CLK_PERI_AO_ETHERNET			0
@@ -333,27 +330,22 @@
 #define CLK_PERI_AO_SSUSB_XHCI			10
 #define CLK_PERI_AO_ETHERNET_MAC		11
 #define CLK_PERI_AO_PCIE_P0_FMEM		12
-#define CLK_PERI_AO_NR_CLK			13
 
 /* IMP_IIC_WRAP_C */
 #define CLK_IMP_IIC_WRAP_C_AP_CLOCK_I2C0	0
 #define CLK_IMP_IIC_WRAP_C_AP_CLOCK_I2C2	1
 #define CLK_IMP_IIC_WRAP_C_AP_CLOCK_I2C3	2
-#define CLK_IMP_IIC_WRAP_C_NR_CLK		3
 
 /* IMP_IIC_WRAP_W */
 #define CLK_IMP_IIC_WRAP_W_AP_CLOCK_I2C1	0
 #define CLK_IMP_IIC_WRAP_W_AP_CLOCK_I2C4	1
-#define CLK_IMP_IIC_WRAP_W_NR_CLK		2
 
 /* IMP_IIC_WRAP_EN */
 #define CLK_IMP_IIC_WRAP_EN_AP_CLOCK_I2C5	0
 #define CLK_IMP_IIC_WRAP_EN_AP_CLOCK_I2C6	1
-#define CLK_IMP_IIC_WRAP_EN_NR_CLK		2
 
 /* MFGCFG */
 #define CLK_MFGCFG_BG3D				0
-#define CLK_MFGCFG_NR_CLK			1
 
 /* VPPSYS0 */
 #define CLK_VPP0_MDP_FG				0
@@ -401,14 +393,12 @@
 #define CLK_VPP0_WARP0_ASYNC			42
 #define CLK_VPP0_WARP1_RELAY			43
 #define CLK_VPP0_WARP1_ASYNC			44
-#define CLK_VPP0_NR_CLK				45
 
 /* WPESYS */
 #define CLK_WPE_TOP_WPE_VPP0			0
 #define CLK_WPE_TOP_SMI_LARB7			1
 #define CLK_WPE_TOP_WPESYS_EVENT_TX		2
 #define CLK_WPE_TOP_SMI_LARB7_PCLK_EN		3
-#define CLK_WPE_TOP_NR_CLK			4
 
 /* WPESYS_VPP0 */
 #define CLK_WPE_VPP0_VECI			0
@@ -434,7 +424,6 @@
 #define CLK_WPE_VPP0_MDP_CROP			20
 #define CLK_WPE_VPP0_ISP_CROP			21
 #define CLK_WPE_VPP0_TOP			22
-#define CLK_WPE_VPP0_NR_CLK			23
 
 /* VPPSYS1 */
 #define CLK_VPP1_SVPP1_MDP_OVL			0
@@ -489,7 +478,6 @@
 #define CLK_VPP1_VPP_SPLIT_DGI			49
 #define CLK_VPP1_DL_CON_OCC			50
 #define CLK_VPP1_VPP_SPLIT_26M			51
-#define CLK_VPP1_NR_CLK				52
 
 /* IMGSYS */
 #define CLK_IMGSYS_MAIN_LARB9			0
@@ -502,22 +490,18 @@
 #define CLK_IMGSYS_MAIN_WPE1			7
 #define CLK_IMGSYS_MAIN_WPE2			8
 #define CLK_IMGSYS_MAIN_GALS			9
-#define CLK_IMGSYS_MAIN_NR_CLK			10
 
 /* IMGSYS1_DIP_TOP */
 #define CLK_IMGSYS1_DIP_TOP_LARB10		0
 #define CLK_IMGSYS1_DIP_TOP_DIP_TOP		1
-#define CLK_IMGSYS1_DIP_TOP_NR_CLK		2
 
 /* IMGSYS1_DIP_NR */
 #define CLK_IMGSYS1_DIP_NR_LARB15		0
 #define CLK_IMGSYS1_DIP_NR_DIP_NR		1
-#define CLK_IMGSYS1_DIP_NR_NR_CLK		2
 
 /* IMGSYS_WPE1 */
 #define CLK_IMGSYS_WPE1_LARB11			0
 #define CLK_IMGSYS_WPE1				1
-#define CLK_IMGSYS_WPE1_NR_CLK			2
 
 /* IPESYS */
 #define CLK_IPE_DPE				0
@@ -525,17 +509,14 @@
 #define CLK_IPE_ME				2
 #define CLK_IPESYS_TOP				3
 #define CLK_IPE_SMI_LARB12			4
-#define CLK_IPE_NR_CLK				5
 
 /* IMGSYS_WPE2 */
 #define CLK_IMGSYS_WPE2_LARB11			0
 #define CLK_IMGSYS_WPE2				1
-#define CLK_IMGSYS_WPE2_NR_CLK			2
 
 /* IMGSYS_WPE3 */
 #define CLK_IMGSYS_WPE3_LARB11			0
 #define CLK_IMGSYS_WPE3				1
-#define CLK_IMGSYS_WPE3_NR_CLK			2
 
 /* CAMSYS */
 #define CLK_CAM_MAIN_LARB13			0
@@ -563,37 +544,31 @@
 #define CLK_CAM_MAIN_CAM2MM0_GALS		22
 #define CLK_CAM_MAIN_CAM2MM1_GALS		23
 #define CLK_CAM_MAIN_CAM2SYS_GALS		24
-#define CLK_CAM_MAIN_NR_CLK			25
 
 /* CAMSYS_RAWA */
 #define CLK_CAM_RAWA_LARBX			0
 #define CLK_CAM_RAWA_CAM			1
 #define CLK_CAM_RAWA_CAMTG			2
-#define CLK_CAM_RAWA_NR_CLK			3
 
 /* CAMSYS_YUVA */
 #define CLK_CAM_YUVA_LARBX			0
 #define CLK_CAM_YUVA_CAM			1
 #define CLK_CAM_YUVA_CAMTG			2
-#define CLK_CAM_YUVA_NR_CLK			3
 
 /* CAMSYS_RAWB */
 #define CLK_CAM_RAWB_LARBX			0
 #define CLK_CAM_RAWB_CAM			1
 #define CLK_CAM_RAWB_CAMTG			2
-#define CLK_CAM_RAWB_NR_CLK			3
 
 /* CAMSYS_YUVB */
 #define CLK_CAM_YUVB_LARBX			0
 #define CLK_CAM_YUVB_CAM			1
 #define CLK_CAM_YUVB_CAMTG			2
-#define CLK_CAM_YUVB_NR_CLK			3
 
 /* CCUSYS */
 #define CLK_CCU_LARB27				0
 #define CLK_CCU_AHB				1
 #define CLK_CCU_CCU0				2
-#define CLK_CCU_NR_CLK				3
 
 /* VDECSYS_SOC */
 #define CLK_VDEC1_SOC_LARB1			0
@@ -603,7 +578,6 @@
 #define CLK_VDEC1_SOC_VDEC			4
 #define CLK_VDEC1_SOC_VDEC_ACTIVE		5
 #define CLK_VDEC1_SOC_VDEC_ENG			6
-#define CLK_VDEC1_NR_CLK				7
 
 /* VDECSYS */
 #define CLK_VDEC2_LARB1				0
@@ -611,7 +585,6 @@
 #define CLK_VDEC2_VDEC				2
 #define CLK_VDEC2_VDEC_ACTIVE			3
 #define CLK_VDEC2_VDEC_ENG			4
-#define CLK_VDEC2_NR_CLK				5
 
 /* VENCSYS */
 #define CLK_VENC1_LARB			0
@@ -621,7 +594,6 @@
 #define CLK_VENC1_JPGDEC_C1			4
 #define CLK_VENC1_GALS			5
 #define CLK_VENC1_GALS_SRAM			6
-#define CLK_VENC1_NR_CLK				7
 
 /* VDOSYS0 */
 #define CLK_VDO0_DISP_OVL0			0
@@ -657,7 +629,6 @@
 #define CLK_VDO0_DSI0_DSI			30
 #define CLK_VDO0_DSI1_DSI			31
 #define CLK_VDO0_DP_INTF0_DP_INTF		32
-#define CLK_VDO0_NR_CLK				33
 
 /* VDOSYS1 */
 #define CLK_VDO1_SMI_LARB2			0
-- 
2.56.0


