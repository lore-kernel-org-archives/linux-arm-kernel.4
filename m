Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D6A1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 00:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DvEEvEk/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LYEJrtep
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rlRDHOujDWkuxB9cYODeFdILd/sZo6y9rHuGjJ6Jzao=; b=DvEEvEk/VNUPhqEPXqNjs3UiE3
	T3gPDGeem7bePLHhgI71WZiatOaRX3o//pF/s91k0L/c7dNINwO9D41faeT2gCxYxC4vShCm4NHva
	GhFbcCnGG7Oa6iqoX+e4asmXtBGrWjP/AV2tKDKsQa+IxFUDnVLAzvt8IxCNviYIx4TyIwldqjo7q
	NNmB+ngGnTZRGezuTQrTa9SaQO5e4bCGR7PEi40Kbj991pf79fSRl7JW8I5GCYFvoN9IyDHXNT/wr
	aS3V6B6M0w6NLllZRTknVlTfvAtgUATIORZQzm7Pu6ucdc83sXtGfbfVatAYo1Ba3vgdQfD/Zp9rf
	jhPL7BMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeLyK-00000000rSa-3WFL;
	Fri, 18 Dec 2026 00:37:20 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeLyH-00000000rRy-2awF
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 00:37:19 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-387486ad5abso2358878eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 16:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797554237; x=1798159037; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rlRDHOujDWkuxB9cYODeFdILd/sZo6y9rHuGjJ6Jzao=;
        b=LYEJrtepA2x2eiSoFPcbwdcSUrNbOX2NKTehPf7Gh89B0sWYfWXuF8nk04tnnMzXsf
         0l7e3IQKw2qYcmrCbQzH9W3GzVYMwthPqr3DC04HLIqyhMzAHQhkuXcNkjmz8ake4tDO
         GTsEVQ/iQ2O6uNWcbf+GoXxWSZd08sGMZt4AkrpoQnCCSfGacI6QTZHBtDY1ejRBoR2b
         7/y1mMdK362uylo1w/p4/X7BssJwhE8Ak70AdB8wE4ylwFI3PAftY6BZKlzH3Mbsf0f0
         qrYHn3+R6GpEpuQ54lFsshv7+Gnn4QP0KSHv9xTsrcVPF08JS5UEdZvv+J/3k/c4n7Lq
         34Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554237; x=1798159037;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rlRDHOujDWkuxB9cYODeFdILd/sZo6y9rHuGjJ6Jzao=;
        b=ph3x9ezlssFKfXkaa522m9FBgE6987FGQsPmJwn5nS3kfP14Hd9/QZGy3jajxXG8x4
         dxJC4mG+CEhJlSoSOFJL/qIaiPPtJ0RG48wgVe3tgbuy+b6rH6HCrWPvPFVBAZ2QgM31
         Sa63rs29HtTbGsNlrKCQMv49EFZ4HBL7+/MC6PpmaHE+X27Tj8qUcY+kvcqD9NdRuvGq
         M2ZQyWNpvv/YXIw135tc0fhIfzVazRbqZY0Ue9XgxOCnJdSCju0ag4YIVt82wDZPS9V6
         3/sejIKyxipQLW7Dzfbrky7oIP9UMgImjotqIYEn5IxiiwAmh0GeNDI/Vosf1Gj6WTYm
         /qAA==
X-Forwarded-Encrypted: i=1; AL+hErFMOe6MIxOTwrozhvZNOq/wb/ROGEC5kYtTwhfodMEAu2B325kdzbmguxc+1DdMbDUTWkqpxG9oeUTDZMszQVSJ@lists.infradead.org
X-Gm-Message-State: AB4q+uElKOCkuxDCUgdLlElLDZDndFR1vNiKivhBhztkNT/LTa2Xg3Q7
	QYQKYSf5tJW0kbvEq4gFM92RhESolt7eeieuA/1srETqpdHe4//3+EzFfEnC8w==
X-Gm-Gg: AZFdTZfNUb3D3MMIZPJiyi3HIT+THNVeMv4DFeQqVjiC0wkAdlYs8QlMuUKo2MJZI7b
	UqoZnTrE0q7T2/oSgqTMKWto3abS6hwLBKyoMhpkBMV9s1LBBQ2J4CDnXQ7DPib5usOJtQ0gduc
	oNAwfrY9hzA+YsfHu1tBWbQLYwZWsGlnDUcq/DSWDqBzu5ZGJUf9d5sSUGWt/zgL2k5maTN+GuY
	jlDhYiItqC7CFfFIwIn+cCSQCLMhPWoiJbzLWX/ZBn44plXYrpo9bBzW761a21uQQL21xnstEun
	DWgMVW9YfxW4NiUuuedeRfHGy+HuesKs3vcbwFmBdfbJVT5PwXEtjCsfUaw72kl2RMQyBHfWyXR
	5w108Girc01bI/+uYfNsf5fHH0UWdq/VH9w3CfuG+sB4pFOAJXuNpR4a4v4zOwbxfanBO/6dNlX
	iVI2QmoLM/Viz08Ig5tWCOxxv02OCLrw9z0i/pzWMZ3wwQTGJBXheN59sZJpqzbgrDdTcazkkY8
	QWRErl+jr4siZ29hXZ4DHFT5R70YpZCAI2mEnAt9RVWT0VnbakXORrVTkt3meK4LG5twppR1/lO
	fUz2yFbXxA/Hf4f8fkec9VvpTAWhwl9E7zXOWmrHiR6VH3xd8SeH/yalOJEtifR96rJ0mShTTGV
	hg/qam+4ETue+Vwh2befMUkmY1zsVj5FzB2LSoAEMXmLLmw==
X-Received: by 2002:a05:7300:549:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38a84d610a0mr440198eec.14.1797554236625;
        Thu, 17 Dec 2026 16:37:16 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:cdd0:2452:deb8:b338:9ba9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm22736104eec.0.2026.12.17.16.37.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:37:15 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH] arm64: dts: imx93: Remove unused DSI address cells
Date: Thu, 17 Dec 2026 21:37:08 -0300
Message-ID: <20261218003708.208822-1-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_163717_663255_E827A69E 
X-CRM114-Status: UNSURE (   8.61  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.9 (/)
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

The i.MX93 DSI controller has no directly attached DSI peripheral,
so its address and size cells trigger avoid_unnecessary_addr_size
warnings when building i.MX93 DTBs with W=1:

Warning (avoid_unnecessary_addr_size): /soc@0/dsi@4ae10000: 
unnecessary #address-cells/#size-cells without "ranges", "dma-ranges"
or child "reg" or "ranges" property

Remove the cell properties from the controller. Keep the cells in
the ports node, where they describe the graph port numbers.

Fixes: 892f06a07df4 ("arm64: dts: freescale: imx93: Add MIPI DSI controller node")
Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 arch/arm64/boot/dts/freescale/imx93.dtsi | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx93.dtsi b/arch/arm64/boot/dts/freescale/imx93.dtsi
index 1123e372eb79..2ae41c5534de 100644
--- a/arch/arm64/boot/dts/freescale/imx93.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx93.dtsi
@@ -70,8 +70,6 @@ dsi: dsi@4ae10000 {
 			clock-names = "pclk", "pix", "phy_cfg", "phy_ref";
 			fsl,media-blk-ctrl = <&media_blk_ctrl>;
 			power-domains = <&media_blk_ctrl 0>;
-			#address-cells = <1>;
-			#size-cells = <0>;
 			status = "disabled";
 
 			ports {
-- 
2.43.0


