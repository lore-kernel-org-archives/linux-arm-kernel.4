Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CFC2606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 09:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pcbDRjU1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfAV2g3L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vVUbsKHc/obfsWc4pcvfZT1uNredbPjt4EkPtnmHX5k=; b=pcbDRjU1shm0bx
	fmyi+VosSQE8d16BoC7pQQd45+rcjNFO8JxkosUgmsYBhGTN4x8fbvtlPajglErP9p6CyMIr7a2go
	kTXEp5b0qPKyC8wfp+kkluc7p6LY82u/QQpofsqKz5y7myPixcD+ms+XKgiCWm+dy+FXt+c+FLBbV
	emCHhPLsh0+kDpTaZaVRUerftk3QmF99/Njtk9jY2ZHuwlqjetjRQKnUiCUVgcyYA0kQc2jfQLLtS
	30JDn0gnf0iwKWYWjYhlp9YuYQ2iw+btUj4pu24vZR9N++rZi3s7IAZ4WX2zr3QcrqU+hu3hB+WLE
	798OnGqKEaxGEIcijGtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5R-0000000ElYb-1YBM;
	Thu, 24 Dec 2026 09:26:13 +0000
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5D-0000000ElFp-2PJF
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 09:26:03 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3b53c453402so390993a91.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 01:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104359; x=1798709159; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVUbsKHc/obfsWc4pcvfZT1uNredbPjt4EkPtnmHX5k=;
        b=wfAV2g3LJSkgCU/sHYgsdjMXY/9rASwqDMcYZ33VsR7VyJ4t8wvh15caUlKW2Z8ZMd
         KCNxMnqzAFpU7pneHMwu3JA7d40E/VBadPVRp8DqLLOq2R0EVPlULQoKn9XqPUHAcry4
         2JFtjQdnvSweIXqxn9dOMiMCiYhDBl0O34XYCFDBNmR5E+gMNDc1kky8tPXeSuIJR44Z
         +9uvv0Pwotn6FyjmsZKuPJ+gH5z56hNGCcEMwbWkz+Hs6jFTe7nZSC5fSc0l/b6ykMRR
         mMb698qiLCgmwLxyKMZCWiadIHUisq7gHx3Ay8dQmIIFS6f7Byy0ght7+RU90q77S9LO
         4edg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104359; x=1798709159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVUbsKHc/obfsWc4pcvfZT1uNredbPjt4EkPtnmHX5k=;
        b=uKgCoHwVsGc6IUHxFcFwPCLl24P3TxhtsuTGL8kVjC15vrR+UKXxmPs1iiPxTcgsET
         GZUKA1ShBr9Ei/cvDdWOJjrjvDvW0sumRXGYz5Ll084dKY5qZGfqXpkQ9SWUwbfnbbLN
         VBJ0EOotbbPkmZFhYRhoyil3Iu5IfvZxZcLF530qSJLnoW/vXqzNS6mZyc2Lnfn4oK6o
         T2CfxIWQljBwrbW59ImitwMB2LcdcdwhJv+zu4gZES80RK7nsg8a+mPc7I2f16tczFCq
         Yr8Lr+zeddpMvFgXSAWLFPZC8Scp758FgG1foUybxSgezxEps1RqhzvszzzmYukvX6xY
         xERQ==
X-Forwarded-Encrypted: i=1; AL+hErHRlnIePXIO9yLC+lU+8FMAG204O/xpYbxZ+4eNpss5JpqgcXr0mahRruy4QNnYtJRxT4V6l+UqeuVl2wCstWfb@lists.infradead.org
X-Gm-Message-State: AB4q+uGeGSXGeqYxAHcHI8svJX+qFTpCcSS7ZQK9iRRQFmZwT30SHVMQ
	zPkEZFAZktjGwQ8uwg4IeagdZvsy5N+s7bgRQQohT4cb72ARSWB7GvA8
X-Gm-Gg: AZFdTZfTlKiiYpNCEehseF6axU9MjGZFZhoUpt8R7G5OK7Wv4UG+RS6DRfmDxkWexHv
	bqRURl9ZrW8N8B35MnABIQOW4kCFK68stVuNowGwPx6mT3OwP5pQ/XP2GhI+/nTHL2Xs8QfHMm5
	JVUmtQE2+ajOTy4NLjKsv5QJzKw3IekR8qh4UDI1eUquL31nCHBJ4tGePmKBIbmvpPJzedjNN2k
	ef7j4o+l0+bPHAUg9XF2FtoGtiUwtcPCC2CCswJcU3/FAKMT6y1HD/+/Qjtuje8R+Z5l+/vw/Hu
	uQxfivnJogNwAa/FSuf1g2093iFMieSf+GYGmaKC1R8jGkcgfk2T+7GpPnuIZNfXi04qqh3tyrx
	LnEiSz4KJd72a0ptPcTrKizipnsjPTaaheXxxEpHZV9H76MAxCRE+VIpiggEc6nAwfAQp/dIlaH
	iJ5Gr/zY5ffu9T+EJbptw4mqI1DgmabOD0X7RAO6apWBQf1AJvEyjYEjrT8HbFLzKX56IlsPEzP
	yxi2nmSmElhmQwVGHOXaPgispT0MhsjHM4NcHvQeTKMlz8bz67dC3DgWG6e461Bw+bIS2PGKZYw
	4SJ6P8fBxkf0UgHjFHyBeN+yi0ZYpwTWfXAww+lkD52Wz/RfKxP5aF8DLi8RVU9Hb0d6sGsCodg
	tMUugFGgoisTnXkS6Y5b01GxcIuxbkWRy4aKxpgzzF+mQrFdnuCSn380h0KyCrY4=
X-Received: by 2002:a17:90b:3f87:b0:3b3:bcc2:490 with SMTP id 98e67ed59e1d1-3bbbaec49d7mr12581661a91.1.1798104358279;
        Thu, 24 Dec 2026 01:25:58 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:25:57 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:08 +0800
Subject: [PATCH v10 03/10] phy: rockchip-samsung-dcphy: Unwind power-on on
 PLL lock failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-dcphy-rx-v1-v10-3-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
In-Reply-To: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Guochun Huang <hero.huang@rock-chips.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Michael Riesch <michael.riesch@collabora.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, Jason Yang <jason98166@gmail.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=1805;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=pakcFtBtt+O8jU7ziEaV42XDA8xQmwA1YpWxMz5BpEU=;
 b=6vgnEAOFtJie4hJKxp1d8x3Q5bjWhg7h4iV017fwlmH3LevC005qLwXwu/thIgnOV04JcJOQ3
 nFR8JuSg+npBFQ9FwmsIHqE+1U7zwDW5eSQFaOSXzc6RbM3WbXUaiI6
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_012559_669643_01D51F00 
X-CRM114-Status: GOOD (  13.89  )
X-Spam-Score: 1.5 (+)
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

samsung_mipi_dphy_power_on() returns on a PLL lock timeout with PLL_EN
set and m_phy_rst still asserted, and the PHY core does not call
power_off after a failed power_on.

Today the APB reset at the start of the next power_on cleans this up.

A later change moves that reset to runtime resume, so the leftover
PLL_EN would stay set, and regmap_update_bits() would not even write
it again.

Unwind the power-on before returning the error.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-phy/sashiko-outbox-174059@kernel.org/
Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
Tested-by: Sebastian Reichel <sebastian.reichel@collabora.com> # RK3588 EVB1
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index 7382043e1f31..ce1bc62497c5 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1343,8 +1343,11 @@ static int samsung_mipi_dphy_power_on(struct samsung_mipi_dcphy *samsung)
 	samsung_mipi_dphy_clk_lane_timing_init(samsung);
 	samsung_mipi_dphy_data_lane_timing_init(samsung);
 	ret = samsung_mipi_dcphy_pll_enable(samsung);
-	if (ret < 0)
+	if (ret < 0) {
+		samsung_mipi_dcphy_pll_disable(samsung);
+		reset_control_deassert(samsung->m_phy_rst);
 		return ret;
+	}
 
 	samsung_mipi_dphy_lane_enable(samsung);
 

-- 
2.56.1


