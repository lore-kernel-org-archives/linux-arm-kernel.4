Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 551C3606A331
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wzSOaMR3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nWDl2wjd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Cpx9rZoOOtFyiZ9r4mKHsHCFVHdoxHuatlorxFbcECo=; b=wzSOaMR3fvL4/m
	fj5yZVke2K65NMW80OCuMLVCHra+bRyLFamvadep+hjFSLSXhe6ZZEy5bWspdYffxXOHdgAoPCsHO
	F/NJQYTOJvC4gidY3oVHOFpAQDfwAAnmuKWlfPrzcpzLViRptGaS82ubW4lkv1cLKaUybhccco495
	XHTTRxXmh9UxjR1PVG+XhQsQsjKIRzbj4SGwtubD3NV1XrS7AqUV9CFsCl9kid94+m9coFEU/w+c2
	xTocoStEOtIM2bwo9+ZhZ4yQL/0+X01vUJNpz42eJFQvnSehY4WceN/WR+MxZcJiexJoMwuK9oxK3
	XvbSGH+Rthj/1/2yvOnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc19V-00000000tpP-0nv4;
	Fri, 11 Dec 2026 13:59:13 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc19A-00000000tXR-3Fu7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:58:54 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bc2d6c2339so4819245e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 05:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997531; x=1797602331; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cpx9rZoOOtFyiZ9r4mKHsHCFVHdoxHuatlorxFbcECo=;
        b=nWDl2wjdTKeoUgzF88+vdDq7geQC119Bo+2JGo6EZa7g1/MnWMbyyRVZEMUZFGUZ1Q
         nSWxKnIqFuVlqkvHvDRP5JAzqnW1eOiSZxBdcjzeEkSxrBEkaNuwN7X63RE3mEIF4+ro
         JrKy5z5dvrlSPyxKmjVjFJCnyYq+cOBZCq4lbmpFJJ2iBbojejEJz03l/UpjNgKn0jqU
         A8C3BQVkLSYv6B5xigyzOpYOgbg6gb86uO391C94wtHRJUBPsFBIw4ghCYb7ocSeIqLQ
         5Kb5KqX5OdBGf+crIJsNaQQs2E7FyOqLAIaCASau2/E2y7turY1nv+gZq8eEMhtJjfyZ
         Ud+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997531; x=1797602331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cpx9rZoOOtFyiZ9r4mKHsHCFVHdoxHuatlorxFbcECo=;
        b=w3zQuLmajbt4lldyi5wADs1fIIgyiZoaRg/Ve1Jr8R5zOuiB4GGTXtiJ3hieDF5d52
         Yh6tnlqMV1hkSdcglUdCvtMLlolMGyiMkcXwmPHgHJNIOZbKsSlBBu6b5bqN433SicjW
         MtzNWt5sb50aBuDwWnT09ZAh2tZP3fkTLOAycOaVx/q50/8oIJsgF/O5sEdisuE7TUrT
         0zwU38juT760cWpcuZ1ruveBmY/0TxwSh45+MQQ0k7b+HDJGRCB3uA0M6yQ7Oo5YrJld
         Fy3qLlMPxbueIk8xMZmXGoIFvuvxgt+4iNHHgJxtKhWuEkq9vIPucaREqVVX6ifUmhDQ
         NR6Q==
X-Forwarded-Encrypted: i=1; AL+hErFiV5RfyTyLU5Fikc7m5PNg7fruQy7beIXmAHRQFlXOPg1mhHvWoMw0MLpRlPdJXjjLDSqZXIDID7sHwdUSQy0P@lists.infradead.org
X-Gm-Message-State: APuU4Z8zfmAqvk2k+yXlzq6YuUuEJeDJyVdfe+etToDMRlbqg/a5emUq
	xXuTgq/5bcUFDT1ZO2TwRebPjKkFpmnSM331UfNe8ZGIh6nXL2NCLhXP
X-Gm-Gg: AZFdTZdrGE7YZfyZlOkLYTjeJD9+iaXjDPjARzQwsatVKw9lIbbZz/JnKk2sCmrAlbB
	tfB+MevhE/v4N9V13eM0CY/HsUfFZ4SLF97JzLg+1b75+jpUKRcAxF4vfraYCvvCGwNUf5DwtMJ
	FI/Mj/5mIvXOw6PLkegpPoJoaRaS1MsbDORS6EVCUtkQygGikcX5eDuvP32h5E+kQTxyvNUYnSF
	eVYFgcARrLzMd5CSMJ0UzJejZ68Y3OTXAYfar6ZrnS94ImMdtWQ3bggZitOJfsZqR/kYopPtQIq
	Qc9y1rtx+H441vwDO/W8C4Aa82Z2zE907rDwhlAgoc8b3ga09cenN+s3uGUCyG7rZRiyAVJgtO9
	xYe0Aoet4afQpcOEiawL7w5JzyRtr1n/YpbHL4MzXj4fw/V9tfXGbDj3zs5HE4hgZGAtG3lIQgc
	UeG83xNpYDCve4PCWYkyoqOaTmFe7bemc7jrkppCWrPBygvTIdD223ORbShJpDJCA1xvSJUlxsc
	01wh4vJEe8n6KFtRgS16Lf7BnwRAZPMIvYs+0XlRdfYzYsSPrJd7lFbAbAvrCGawMCUA2d9xwbQ
	wdxc7o1hqPXcZn6NwerX+D022tw2v9aNRWnPrtmppMCGTyfwW/8=
X-Received: by 2002:a05:600c:8519:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bc27a543f3mr53835855e9.35.1796997531150;
        Fri, 11 Dec 2026 05:58:51 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:50 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 6/9] ARM: dts: sigmastar: infinity2m: ssd202d: Correct memory node name
Date: Fri, 11 Dec 2026 14:58:34 +0100
Message-ID: <20261211135837.1216279-7-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_055852_855888_D98F13F0 
X-CRM114-Status: GOOD (  12.90  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daniel Palmer <daniel@0x0f.com>

Memory node name didn't include the address which was causing
validation for all of the boards using the dtsi.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/sigmastar/mstar-infinity2m-ssd202d.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-infinity2m-ssd202d.dtsi b/arch/arm/boot/dts/sigmastar/mstar-infinity2m-ssd202d.dtsi
index 176e10a298968..74621a7628b21 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-infinity2m-ssd202d.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-infinity2m-ssd202d.dtsi
@@ -7,7 +7,7 @@
 #include "mstar-infinity2m-ssd20xd.dtsi"
 
 / {
-	memory {
+	memory@20000000 {
 		device_type = "memory";
 		reg = <0x20000000 0x8000000>;
 	};
-- 
2.53.0


