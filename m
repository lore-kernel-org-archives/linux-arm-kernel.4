Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD03606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 12:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gr62FOeu;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=XUSIFb1E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TCEf3nJBK9Lk15plCHN0vdyd2+G0oduJg5ZJtJaYnzY=; b=gr62FOeuHzLT+i
	8NWAWpAhQJ/KxU/Yv+u7RasAphFn6YelREJQ8unVFgpmtF06NJ5rhG6X/QE6DM2uJex9XSYkoAZO/
	Gt/NxI3Jd7W+2KzmGNR0kifT2JIx5JB/9pMn6kgMFkR6UBUVjoFqUAbaJ6RXnq9fdJShuVjvqcO8B
	gtyIykTk1oM+d2W2JEeJr1bMBA8b+PugpY3znOu0tc+N3/8ZHhqaWUW5vH3wuTc1H0GERwXs4WvbT
	GtpNZuLbrRHwc70FUZWC1De+Od/i1oNKIt5k5yTg2ZOeuVzsZGOc5r3G/M30iemwbjWSSex4JtTd1
	MKALilphYURtQoGOD+8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjs2-0000000BWv9-0wJJ;
	Wed, 02 Dec 2026 12:55:38 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjrw-0000000BWoi-1gS2;
	Wed, 02 Dec 2026 12:55:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796216129;
	bh=kk+SHk9mTOjFoTS+9q1+6e38urXhXVPYHD5lA3Fg55o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=XUSIFb1EEvNDRgLqfYjpdPW82cyWaXcDo54TK+i/XPtRL3UwoCnnJr59klQ9IejUt
	 uBxdfNMdjeHBbp+Y282LK40imzrQwpTQGnLIVVJdg5sUu9TzxMq2mOPVmGeddLhJlu
	 KgaqHu8ZPeBQawat/iSTMts7fm/0DEQqNwVuN3X+9wQjMzUdrQvT79ItGV0Ci0KFoi
	 BlxRDwSoHKw3gz9pqiprMFfwBIFaYCwrF6ZZp7+M+pOBUl0e0RzZff6WVstjhlByif
	 iEOOnN2QK9XNC2x6xp+o/jgy0oEdjPQ9pW6/7oLnFME8ZwqP14dfTLM0KmRGPgct0N
	 APTdK6TEFcfHw==
Received: from yukiji.home (unknown [100.64.0.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laeyraud)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id EE61817E0A61;
	Wed, 02 Dec 2026 13:55:28 +0100 (CET)
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Date: Wed, 02 Dec 2026 13:55:08 +0100
Subject: [PATCH 3/3] usb: xhci-mtk: add MT8189 remote wakeup support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-mt8189-add-usb-support-v1-3-5749ab20ec84@collabora.com>
References: <20261202-mt8189-add-usb-support-v1-0-5749ab20ec84@collabora.com>
In-Reply-To: <20261202-mt8189-add-usb-support-v1-0-5749ab20ec84@collabora.com>
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Mathias Nyman <mathias.nyman@intel.com>
Cc: kernel@collabora.com, linux-usb@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>, 
 Mingjin Ge <mingjin.ge@mediatek.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796216126; l=1677;
 i=louisalexis.eyraud@collabora.com; s=20250113; h=from:subject:message-id;
 bh=brUDzx5RGJLEedSt33UcCGdWZXDTRix4LcANZKteGJI=;
 b=+hfVdEIo0/wqiavQBth+aWC9L01ZHD8LWs1wY4hTgpc3Wvhu9tdPFzuDT8FMaNSSLPMckxV6D
 f0Zbs9tQ2GDAL4dlhr10882zxDM0f8CerHXMpu4WbhTd/TZIz77AM9A
X-Developer-Key: i=louisalexis.eyraud@collabora.com; a=ed25519;
 pk=CHFBDB2Kqh4EHc6JIqFn69GhxJJAzc0Zr4e8QxtumuM=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_045532_709263_86309DE7 
X-CRM114-Status: GOOD (  11.31  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mingjin Ge <mingjin.ge@mediatek.com>

Add specific register definitions and handling to support
remote wakeup for the MT8189 SoC.

Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
Signed-off-by: Mingjin Ge <mingjin.ge@mediatek.com>
[Louis-Alexis Eyraud: reworded title and description, modified
SSUSB_UWK_V1_10 value to match MT8189 mediatek,syscon-wakeup
parameter value from bindings]
Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
---
 drivers/usb/host/xhci-mtk.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/usb/host/xhci-mtk.c b/drivers/usb/host/xhci-mtk.c
index 122104eea048..45ec1e98c287 100644
--- a/drivers/usb/host/xhci-mtk.c
+++ b/drivers/usb/host/xhci-mtk.c
@@ -96,6 +96,10 @@
 #define WC0_IS_P	BIT(12)	/* polarity */
 #define WC0_IS_EN	BIT(6)
 
+/* mt8189*/
+#define PERI_WK_CTRL0_8189	0x0
+#define WC0_IS_EN_P_89		BIT(18)
+
 /* mt8192 */
 #define WC0_SSUSB0_CDEN		BIT(6)
 #define WC0_IS_SPM_EN		BIT(1)
@@ -129,6 +133,7 @@ enum ssusb_uwk_vers {
 	SSUSB_UWK_V1_4,		/* mt8195 IP1 */
 	SSUSB_UWK_V1_5,		/* mt8195 IP2 */
 	SSUSB_UWK_V1_6,		/* mt8195 IP3 */
+	SSUSB_UWK_V1_10 = 110,	/* mt8189 IP all */
 };
 
 /*
@@ -381,6 +386,11 @@ static void usb_wakeup_ip_sleep_set(struct xhci_hcd_mtk *mtk, bool enable)
 		msk = WC0_IS_EN_P3_95 | WC0_IS_C_95(0x7) | WC0_IS_P_95;
 		val = enable ? (WC0_IS_EN_P3_95 | WC0_IS_C_95(0x1)) : 0;
 		break;
+	case SSUSB_UWK_V1_10:
+		reg = mtk->uwk_reg_base + PERI_WK_CTRL0_8189;
+		msk = WC0_IS_EN_P_89;
+		val = enable ? msk : 0;
+		break;
 	case SSUSB_UWK_V2:
 		reg = mtk->uwk_reg_base + PERI_SSUSB_SPM_CTRL;
 		msk = SSC_IP_SLEEP_EN | SSC_SPM_INT_EN;

-- 
2.56.1


