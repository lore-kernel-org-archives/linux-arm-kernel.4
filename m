Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F3F5606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HnIvxmuY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A5wJOUNy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kS0yr3x48/H4jxfzDBCOHkoTyp/tE7DezKyPpOOcq80=; b=HnIvxmuYPXUkfL
	D9P/jjngcemBDqwUSMEqtk+sRSELTCXmNzNo+P7QOxbhHhL9ZnR911/XL56S76uUeuFbEdUTjmC/G
	Mut5DiZZe6xdVVBl1XZv2SJetAGy3qffwND2ja62MpvkJ4vT5x8rXBC9OUadpsMrZVpqxiOHMtWOW
	KhbPTpCqbcRjtv1i9tJm95hFym49UYUe//K8bHFxJH46wPEsj6eYoiN41tXAFwyeomY/NGgOnNiC5
	2GjLag9fvpHdD1r2y3KYx5D1wT1HT2TV//8Xh623XQxP7HPG7fT08Zi5mKCzUsXnUPDxdHzLZ3Xu1
	s/mmNrCXdSUT4BT1EvKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU3e-00000001S8N-2SQ4;
	Sun, 29 Nov 2026 01:50:26 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1u-00000001QiT-1m7K
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:40 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38692f62b22so13294936eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:48:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916917; x=1796521717; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kS0yr3x48/H4jxfzDBCOHkoTyp/tE7DezKyPpOOcq80=;
        b=A5wJOUNyYpmH7TM0U0zDmNwvpfFZP6VlZ1/AIm5kdh6ciDCwrZY/QQ/s7uh+6Qf6/r
         kwJlZR4GqdItWP2gKOxQluNq2mIp7gI5yrIlSsgv0d/JwiVZdW08SuOc38QfeXYjAGik
         GaJnXyh0L3rzepPROXACAMj5z08yUpw7lfM7WD85JGxBdXkaqfA5AJ0nl7VQsnohaywM
         2dTkcv6PE/9wR9Srh+WgY5WS1oSnc4X+DLnMVuPo5QMY++fk9tBuodVYOlJKmBtbbaIr
         85xL0ltKvnfW1FzJggngOni0hxG/FJAZ5DU9ccjE4CobeHzG+L8TLh04y2OmpEnvOOOE
         Df4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916917; x=1796521717;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kS0yr3x48/H4jxfzDBCOHkoTyp/tE7DezKyPpOOcq80=;
        b=P9SCRdAQyd43uEIsRnNm5b0nJiPLWZ6WDWCms5k3tAGxEWmAzuXLl+KDkvLLDxDJVE
         +A2PHOP4AVQ534cO2r/9oXbgz9zyaSG9LOXrCRXfuQ4db/0JqrGRlWbalXAjipyDytop
         8JJYHEhWGS2epfhxVTziKxnzEGgj8BYG71+bbHbzdbFqvq7IgLUANNIvFMSyU0GYATC9
         3hiqwoeeODSfFYd0Cz11OdUFEOYks49DdwnbmxLc0vbVLwAcY2D32CHE78hrSTJkcRky
         tkjinQhGeCPj/gSjLPKsLPnrbnfe93hGtVDYNUu1zRP7eT+0IYtU/Xz5aqSR2dgJqLR9
         mwaw==
X-Forwarded-Encrypted: i=1; AL+hErE+YGXStZ4fX3NhPdfI/8NqgQYtyiKNqZBdozRnjsi/BrSNG8JWTexLT4PWVX7VBts8VfVtmQfkSPq7cFWJ3HtW@lists.infradead.org
X-Gm-Message-State: APuU4Z8SKjwUCal4DtTOi0hRfiexH4Nyvs+33fN9sWlRgHd7fHZDmeJV
	NuYfj97GaXaPu1vuuK+wHsvPrT3A6xszuC0N9KV4d/Hjo3lcPiMd95BU
X-Gm-Gg: AZFdTZdiIzf7NEU5Qm3Kup7LGq3Zb/11shoJj7guGn4VrQf+uVggktSsb3tTkXIcHiS
	+k2mfMcyBnuDUjcAQQufBCn8nzkfTxeUFz1kMaWEXJ5tSPofc7firyJCqhXUpfWHE1Iohw1AFTa
	oHglo2J5dKl7ScgDQ0HH2WMehACwLhptx3WbnfYM1sNwgErhROnjkolxizkcX+mjEIBl0CbexmM
	4dTNrWACWMR0odX77/BuTJQW18Ctk+umzNMUPxoEKontU1ZS5ZfkINfZnQvGomWTkGaIur9lJ/1
	Oo+WnllA2TlCHqL7EmdmKnp1K1sJod9uuHox3sp7g00VORyk7cv9ENzcmxUsk1B4OQtBYp2QNPv
	dtBFCfYCPbEQco6yJNmHiX2sN7n2wo7L6+IHyiDhYHbTkGdxVT0mGbyduUartL2iYqowofqOfju
	wV6jjqVZsjQ357o+RFh6BHKyHe4k5ILfkGwjqx3BCwn7cLcmhJH61CbAgpIaJXnrwy1JLDo0XVo
	M8vsOBgEkRSiBJcPDfQBO+zGFT8N7+pS3in5Y+7PENZrahAw1SYDmPpA2Y0RixLjw62P5VoszMl
	soDRhFsP7kOCc4tYUTrAxp6tZI4bc+suaVZTmUlrqg==
X-Received: by 2002:a05:7300:6d03:b0:375:b560:a323 with SMTP id 5a478bee46e88-3856c0ce045mr40449982eec.1.1795916917428;
        Sat, 28 Nov 2026 17:48:37 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:37 -0800 (PST)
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
Subject: [PATCH linux-next 21/33] dt-bindings: clock: mt7622: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:33 +0900
Message-ID: <20261129014745.3375923-22-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174838_463400_7A5E14AF 
X-CRM114-Status: UNSURE (   9.36  )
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_TOP_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_PERI_NR_CLK
- CLK_APMIXED_NR_CLK
- CLK_SSUSB_NR_CLK
- CLK_PCIE_NR_CLK
- CLK_ETH_NR_CLK
- CLK_SGMII_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt7622-clk.h | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/include/dt-bindings/clock/mt7622-clk.h b/include/dt-bindings/clock/mt7622-clk.h
index a173eb132892..4756cb752a09 100644
--- a/include/dt-bindings/clock/mt7622-clk.h
+++ b/include/dt-bindings/clock/mt7622-clk.h
@@ -118,7 +118,6 @@
 #define CLK_TOP_I2S3_MCK_DIV_PD		106
 #define CLK_TOP_A1SYS_HP_DIV_PD		107
 #define CLK_TOP_A2SYS_HP_DIV_PD		108
-#define CLK_TOP_NR_CLK			109
 
 /* INFRACFG */
 
@@ -129,7 +128,6 @@
 #define CLK_INFRA_APXGPT_PD		4
 #define CLK_INFRA_PMIC_PD		5
 #define CLK_INFRA_TRNG			6
-#define CLK_INFRA_NR_CLK		7
 
 /* PERICFG */
 
@@ -163,7 +161,6 @@
 #define CLK_PERI_NFIECC_PD		27
 #define CLK_PERI_FLASH_PD		28
 #define CLK_PERI_IRTX_PD		29
-#define CLK_PERI_NR_CLK			30
 
 /* APMIXEDSYS */
 
@@ -177,7 +174,6 @@
 #define CLK_APMIXED_TRGPLL		7
 #define CLK_APMIXED_SGMIPLL		8
 #define CLK_APMIXED_MAIN_CORE_EN	9
-#define CLK_APMIXED_NR_CLK		10
 
 /* AUDIOSYS */
 
@@ -238,7 +234,6 @@
 #define CLK_SSUSB_SYS_EN		3
 #define CLK_SSUSB_MCU_EN		4
 #define CLK_SSUSB_DMA_EN		5
-#define CLK_SSUSB_NR_CLK		6
 
 /* PCIESYS */
 
@@ -259,7 +254,6 @@
 #define CLK_SATA_ASIC_EN		14
 #define CLK_SATA_RBC_EN			15
 #define CLK_SATA_PM_EN			16
-#define CLK_PCIE_NR_CLK			17
 
 /* ETHSYS */
 
@@ -268,7 +262,6 @@
 #define CLK_ETH_GP2_EN			2
 #define CLK_ETH_GP1_EN			3
 #define CLK_ETH_GP0_EN			4
-#define CLK_ETH_NR_CLK			5
 
 /* SGMIISYS */
 
@@ -276,7 +269,6 @@
 #define CLK_SGMII_RX250M_EN		1
 #define CLK_SGMII_CDR_REF		2
 #define CLK_SGMII_CDR_FB		3
-#define CLK_SGMII_NR_CLK		4
 
 #endif /* _DT_BINDINGS_CLK_MT7622_H */
 
-- 
2.56.0


