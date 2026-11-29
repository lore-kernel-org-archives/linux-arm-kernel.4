Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25757606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cEAKoKhr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sE/86Knc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sNOtzdPKGfmbohlz+ZJXg77FFplqTjzsmG+kFFyDD1c=; b=cEAKoKhrP+szRK
	2jPaf4xv8Fai1XvNWCZHYwK1Mm8RD46J8DHWfFjSt8BLx3qOiHDf9du2J3k3S254vHyczHOlzwBcU
	aNz60hdNVjcR4GTWzf6C+HWmQVzaTB+bQNbjGxcwFPkpl9Qpbpnt24tEMiOuQvB0seTMT5rnx/Co/
	tnhoheFotosYbvp1ZfzO5WdpTyclGirTcDw6X6AcMGNA5dJbAZFft5vzomhKOrezJsC5t/TVtbGBq
	HLklO4x7eeKVoGXHMb9FLKWdhKTs5+3z+B3+N2FZPum9ve7+b3dzUo5XX4EvTCOhvyjx3H8C2/7Z/
	rSaTF1SBAhsAz25u7TeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU4o-00000001SuK-2V3s;
	Sun, 29 Nov 2026 01:51:38 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU2D-00000001R4T-1ZbG
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:49:00 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38699cf08dfso12196252eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916937; x=1796521737; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNOtzdPKGfmbohlz+ZJXg77FFplqTjzsmG+kFFyDD1c=;
        b=sE/86Knc4zBUG9lNVqIOa2kog4BcgC0SlWdYJJP+e1bnZUJkYRcjoZ5QedCkJAHncJ
         kKid2aL9j94StSWFK8kqqDxW0T5/gbcTLCbg6ROfe0BZn5/OoWjRgSJLnXiWtICjnDXh
         maLlIyi4mAxAVR75QEpRynnD7gjrze/HKP2LfTbRCdoFskAzvuPgg2jwdsjciAwah6Mo
         ProY4S9rxAWXdoPfPqejVTqm/PH01uKEFwz77bUFaVq3Hu+SvPEY6HnA0XtGNcIKqZx5
         9eUyQhdJny+y2TEtLpRgK3mICJI7Y0Ums4WFDpoP8RBM6yw8Ohz2zTW7cyn4pXiMg4Pj
         vQ5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916937; x=1796521737;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sNOtzdPKGfmbohlz+ZJXg77FFplqTjzsmG+kFFyDD1c=;
        b=FdxXNA66EyrC7/BfTI/O3PhyoqzAl7YK4RTtTScrYuPRW42tjUSb6VPvX//YCIwfLR
         lMbLlDSiZ5Jf2h3jVSNLUTUgfGdCG78D/+0AAR1pM2LsByCwp2CJ4noL7HJyVSv0vBrZ
         6bzk2zu0d/rR4xzh2ZtcOhFJfKNrkvDrrZqIm/FD6rmDaNSPBwNqy5NibJv7c1g1ziM5
         opI5V4Q2LrQwk6My0kPbt1vcdXOolM9dybxywt2gTfYi5AiRHPZf8XpmCot8/AgglY0k
         QFTKUz1/uvL0zZUdhijmHYkyS/V6VCOezA4lSlOscYSNxKUIc/JdgREAQnbDoCYDuOSP
         hang==
X-Forwarded-Encrypted: i=1; AL+hErFfbu/6agwT6z2jVYSuKsl3nmmMfkCmSni05Jo6gdSkgCjpYq9X9CbipXUHM5N5vZup16YCvUB0hrPvBBz1mqq7@lists.infradead.org
X-Gm-Message-State: APuU4Z8OTUj7jHpMw1k+J1sTJag6WjJ0xozF4T0/51wKeBsl2vkBqoxv
	s4LuAR/uj7C1GSImu6kBF3/LGi4ZLMvVYgtg/FnqhQeiI4UX8GaNFSz6
X-Gm-Gg: AZFdTZfMVdgEh+qgcqrtGW/w4ZYRDUxlwLQqwyesNjm09gW1YyJbv0D2LTAZuT8sI7x
	7U4SDwQ0rfQb6uiGgR6ryr0wga6Plifeln1RdPIqWlUNp/JvZySeiiaRKwZi0AbkqOrPI23X1Q9
	GP+3bB1yH7TWKc7o58+cxtyvKg5r+0PXHwf34HdF3igi0lCZw2G1CNSN8BLjfWPy9sCuD8J0DWy
	qbq85MLpg+YRuiVXuiA9uiL1ez1KtEwi4lZIGrspvHIDuSom2OJw84I8Gj2LEcjQGIjZv9oS7ag
	EGIR6jiX8IrBabliXNS1uQjHHOv67BwSMeTkDUAAacQ2NNe2VSiSUp1UoPolf03pVMSqvRufW7v
	WKuz7tZZp3eBBPgLtxVYKXxbHDHxEgB3tI996Hus/YlQPWhuhi+fdRNVFGLvd3/L/V3dA2i3bX8
	PZkWthqJRH1SV6/LT08mbajHAUAXuuLCm0t407pVqXYdzcsMelwKjRF9C6qZ4FBzXb4BwVhqwAd
	HkdgcdzsAp7kXX4Mua+PuqABRk84G5aGYOlDDCfoqDxJ89ozCk3XCnpdZp1FryBkc5yFDpy4l7W
	EKM3s7QZJOwGN7kb1l8GHPFtxVA6Fm8q9Mrk56pqpA==
X-Received: by 2002:a05:7300:d083:b0:380:f112:3cc9 with SMTP id 5a478bee46e88-3857093f06cmr27703073eec.38.1795916936682;
        Sat, 28 Nov 2026 17:48:56 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:56 -0800 (PST)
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
Subject: [PATCH linux-next 28/33] dt-bindings: clock: mt8186: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:40 +0900
Message-ID: <20261129014745.3375923-29-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174857_473896_29EC0E06 
X-CRM114-Status: UNSURE (   9.26  )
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
- CLK_MCU_NR_CLK
- CLK_TOP_NR_CLK
- CLK_INFRA_AO_NR_CLK
- CLK_IMP_IIC_WRAP_NR_CLK
- CLK_MFG_NR_CLK
- CLK_MM_NR_CLK
- CLK_WPE_NR_CLK
- CLK_IMG1_NR_CLK
- CLK_IMG2_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VENC_NR_CLK
- CLK_CAM_NR_CLK
- CLK_CAM_RAWA_NR_CLK
- CLK_CAM_RAWB_NR_CLK
- CLK_MDP_NR_CLK
- CLK_IPE_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8186-clk.h | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/include/dt-bindings/clock/mt8186-clk.h b/include/dt-bindings/clock/mt8186-clk.h
index a70bf67af47d..b2f650653d0c 100644
--- a/include/dt-bindings/clock/mt8186-clk.h
+++ b/include/dt-bindings/clock/mt8186-clk.h
@@ -12,7 +12,6 @@
 #define CLK_MCU_ARMPLL_LL_SEL		0
 #define CLK_MCU_ARMPLL_BL_SEL		1
 #define CLK_MCU_ARMPLL_BUS_SEL		2
-#define CLK_MCU_NR_CLK			3
 
 /* TOPCKGEN */
 
@@ -152,7 +151,6 @@
 #define CLK_TOP_APLL12_CK_DIV2		133
 #define CLK_TOP_APLL12_CK_DIV4		134
 #define CLK_TOP_APLL12_CK_DIV_TDMOUT_M	135
-#define CLK_TOP_NR_CLK			136
 
 /* INFRACFG_AO */
 
@@ -257,7 +255,6 @@
 #define CLK_INFRA_AO_FADSP		98
 #define CLK_INFRA_AO_FLASHIF_133M	99
 #define CLK_INFRA_AO_FLASHIF_66M	100
-#define CLK_INFRA_AO_NR_CLK		101
 
 /* APMIXEDSYS */
 
@@ -289,12 +286,10 @@
 #define CLK_IMP_IIC_WRAP_AP_CLOCK_I2C7	7
 #define CLK_IMP_IIC_WRAP_AP_CLOCK_I2C8	8
 #define CLK_IMP_IIC_WRAP_AP_CLOCK_I2C9	9
-#define CLK_IMP_IIC_WRAP_NR_CLK		10
 
 /* MFGCFG */
 
 #define CLK_MFG_BG3D			0
-#define CLK_MFG_NR_CLK			1
 
 /* MMSYS */
 
@@ -323,7 +318,6 @@
 #define CLK_MM_DISP_DPI			22
 #define CLK_MM_DSI0_DSI_CK_DOMAIN	23
 #define CLK_MM_DISP_26M			24
-#define CLK_MM_NR_CLK			25
 
 /* WPESYS */
 
@@ -331,7 +325,6 @@
 #define CLK_WPE_SMI_LARB8_CK_EN		1
 #define CLK_WPE_SYS_EVENT_TX_CK_EN	2
 #define CLK_WPE_SMI_LARB8_PCLK_EN	3
-#define CLK_WPE_NR_CLK			4
 
 /* IMGSYS1 */
 
@@ -339,7 +332,6 @@
 #define CLK_IMG1_LARB10_IMG1		1
 #define CLK_IMG1_DIP			2
 #define CLK_IMG1_GALS_IMG1		3
-#define CLK_IMG1_NR_CLK			4
 
 /* IMGSYS2 */
 
@@ -349,7 +341,6 @@
 #define CLK_IMG2_WPE			3
 #define CLK_IMG2_MSS			4
 #define CLK_IMG2_GALS_IMG2		5
-#define CLK_IMG2_NR_CLK			6
 
 /* VDECSYS */
 
@@ -361,7 +352,6 @@
 #define CLK_VDEC_CKEN			5
 #define CLK_VDEC_ACTIVE			6
 #define CLK_VDEC_CKEN_ENG		7
-#define CLK_VDEC_NR_CLK			8
 
 /* VENCSYS */
 
@@ -369,7 +359,6 @@
 #define CLK_VENC_CKE1_VENC		1
 #define CLK_VENC_CKE2_JPGENC		2
 #define CLK_VENC_CKE5_GALS		3
-#define CLK_VENC_NR_CLK			4
 
 /* CAMSYS */
 
@@ -388,21 +377,18 @@
 #define CLK_CAM_FAKE_ENG		12
 #define CLK_CAM_CCU_GALS		13
 #define CLK_CAM2MM_GALS			14
-#define CLK_CAM_NR_CLK			15
 
 /* CAMSYS_RAWA */
 
 #define CLK_CAM_RAWA_LARBX_RAWA		0
 #define CLK_CAM_RAWA			1
 #define CLK_CAM_RAWA_CAMTG_RAWA		2
-#define CLK_CAM_RAWA_NR_CLK		3
 
 /* CAMSYS_RAWB */
 
 #define CLK_CAM_RAWB_LARBX_RAWB		0
 #define CLK_CAM_RAWB			1
 #define CLK_CAM_RAWB_CAMTG_RAWB		2
-#define CLK_CAM_RAWB_NR_CLK		3
 
 /* MDPSYS */
 
@@ -428,7 +414,6 @@
 #define CLK_MDP_IMG_DL_RELAY0_ASYNC0	19
 #define CLK_MDP_IMG_DL_RELAY1_ASYNC1	20
 #define CLK_MDP_IMG_DL_RELAY2_ASYNC2	21
-#define CLK_MDP_NR_CLK			22
 
 /* IPESYS */
 
@@ -440,6 +425,5 @@
 #define CLK_IPE_RSC			5
 #define CLK_IPE_DPE			6
 #define CLK_IPE_GALS_IPE		7
-#define CLK_IPE_NR_CLK			8
 
 #endif /* _DT_BINDINGS_CLK_MT8186_H */
-- 
2.56.0


