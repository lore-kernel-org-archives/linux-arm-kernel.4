Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18FF8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 01:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FsenMMeV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DfBS87DK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HqCBhS6kt3zhRkg6eDGwX1QcVWuOdBDrH7r+cw5qg08=; b=FsenMMeVps5vIn
	8HA6K2XbCSge2hz4xtshX8Trjf8y06JDTHlOPGC8sa0Pfj3ST74tvz8o3mu7qZR4eU+L7r7JZZVHt
	AR9KssdI8lLCWrTNhdmUy1pQhaju44MEWfBl32+Ke6aaLOnuiD3f3nvUkDJxnvbGWWnCnsZXd+/bc
	sUHlC4FWyDELQy2OflZ8G02GThj5WVLrF+MD9PZrJEf0tIBG2QuHesJJnBNAy8e5OVMJ/cuUPCeg+
	NnLo1pjbim3/L0BZYQ7s9kctgGX8rrA+rnWckpZ3ZneaBxto6ja++Su9MuC4o+9VLIj953oK+YCoH
	WU+8NnTes80vpqaaO5VQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZKo-00000009tZy-3DFA;
	Wed, 02 Dec 2026 01:40:38 +0000
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZKe-00000009tUN-2Fqo
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 01:40:35 +0000
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3b439e37813so6646902a91.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 17:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796175628; x=1796780428; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HqCBhS6kt3zhRkg6eDGwX1QcVWuOdBDrH7r+cw5qg08=;
        b=DfBS87DKL5GWBFOiTTT0fRbkgnBtBmlpPOO65gdmz4qXfYKbEdnLh4EDICpJYfHve2
         P3hovsGPsQ5wP9c6862D27LtS6YJnRfca9s0tocazmxn4z92sgBQJS9pJtycxpH6W0Nh
         LCaOSZxj32mgHfHHXwV8ua6SIRxX7OPPwn0d5/sTpH18wNGjzcbH6bNJ3U6qd3Z7icqM
         kkXoQexkofR5KJwro2kqJpHZfyQLAhV2Z+G2mVCJla+opVTYUlY+oy51tmNBvKJ1S1b0
         8J+LSO+/j3BxSGFGbeM6XiEd2NFeDle91s3+XOhirtdkrpyJGWvDZkI8iXPHtGAlicCt
         3BiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175628; x=1796780428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HqCBhS6kt3zhRkg6eDGwX1QcVWuOdBDrH7r+cw5qg08=;
        b=Q3Q+Q0odyiZ1lOXpDzE/cVbnyUlK6Q2yvuDAkI2DPsFQ2FPi7go68mpzMxz9SxJqAF
         70TdD4lRaJLOED0LspY+HfBSQpaQ+t0qVf+wjq0mCo/exR1bP7UilvE0JmcDZpsGlpXf
         /wNrC2kta1Jf74PAMek9lDrJujSZtZNMTSmIQ5ol63HZ25byUy1V2+eSFbsdkp4HLtAL
         43qW5pAbZRFp0K2WN4q94yOu807O9AwguG9N47gkPZyWNazlXm1D9zgukcHVroH5qPDI
         A37tAdmtNixcr78adPMkSpdPrtHTSfnaWsV/i6Jj80JbaOKxszFSj1UVxOmzRBlKAmHl
         gNoQ==
X-Forwarded-Encrypted: i=1; AL+hErF/Yi87wD+3iVHI6u74EC0u/+/hZN5QHuaoBJ1f84mBVNwZKEjfx/ujAV/NqQIBqdTLsT9ZIpRqHPSikVvKSFA0@lists.infradead.org
X-Gm-Message-State: APuU4Z8sQfBLJour3sbE02fu+PRpXl9uO0zcTT1CKgmW3cwxvGIj9gNH
	97jWEZc6pjSC6hocUe/GYejSu7pRYjDsDblnmK9eaxZ8Vi9mVEzGJ/by
X-Gm-Gg: AZFdTZdCKbdbGb/YQAtHnDNj5q3wNsdcK7pAYUQGHEoi+S7K/U/hrlVJ5Yau5iWUYOZ
	M6n4bgr9NKQXztxYoBdVkPveI//WqMY6j9pRCef+PMV8AxbZPwn0Dm1vMYcsGzomFDlnbr9M6mc
	yl5TsExjQSEOdK4E047y61pUb/+h8My5C7s0aJ6YYmm9ZlqXpWAlfCmhnXL7AU+u6KRLWmAvRyD
	kTI2sQj1aspgGGSK7XsgEGcCxjCWtqqVygGRonwyYCaajTbW7k9AgKDfuLzbXMcoUNbs6xeYObs
	VdH9ARE8KC9c9PIl4zfE2a5a87l1P7TDZ6cQBkPE8GXUXAu4rf3Z2RF0NVBtpMxvo4fW3t3dvE7
	a9Y+3dxpF67Qvt6dJsVF9VYFgjMq0CZDLQMUJ2EETvGDOcF1uM15NkO24JOag4qrPwOFjXu79iI
	afVybYPTDQYGm/fUDvvRE3K6eE50U8XQVkFj0JJ0FURz+xPq6B5utUfoyjpTX55gkyDt5tuZBqZ
	JzaAiFrLGIVl7ST6LL5LNMkjn6eOebZLfxxp8Egqarbhbmcnt5XDgM8ymatkJK3qaTMstRehmgX
	7RGEdfj86t7cPoy5p0AEAftSPTAq+jp7HS94a+Ca1X0oVR7N4xizmjPOA87kiyf4dw9caASwR3O
	E9pQVS8VpKKEkxtn3NA==
X-Received: by 2002:a17:90b:4983:b0:3ac:403d:6239 with SMTP id 98e67ed59e1d1-3b41caeb091mr36508463a91.43.1796175627976;
        Tue, 01 Dec 2026 17:40:27 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm44652325a91.14.2026.12.01.17.40.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:40:27 -0800 (PST)
From: Joey Lu <a0987203069@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Hui-Ping Chen <hpchen0nvt@gmail.com>,
	Joey Lu <yclu4@nuvoton.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Joey Lu <a0987203069@gmail.com>
Subject: [PATCH v10 3/4] phy: nuvoton: phy-ma35d1-usb2: remove unused linux/io.h include
Date: Wed,  2 Dec 2026 09:40:00 +0800
Message-ID: <20261202014001.424366-4-a0987203069@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202014001.424366-1-a0987203069@gmail.com>
References: <20261202014001.424366-1-a0987203069@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_174034_602791_97062039 
X-CRM114-Status: GOOD (  11.17  )
X-Spam-Score: -1.8 (-)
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
	FREEMAIL_FROM,FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This driver never performs direct MMIO access (no readl()/writel()/
ioremap()/__iomem); all register access goes through regmap via
syscon_regmap_lookup_by_phandle(). linux/io.h has therefore been
unused since the driver was first added.

Signed-off-by: Joey Lu <a0987203069@gmail.com>
---
 drivers/phy/nuvoton/phy-ma35d1-usb2.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/phy/nuvoton/phy-ma35d1-usb2.c b/drivers/phy/nuvoton/phy-ma35d1-usb2.c
index 9a459b700ed48..0b9976fb15c17 100644
--- a/drivers/phy/nuvoton/phy-ma35d1-usb2.c
+++ b/drivers/phy/nuvoton/phy-ma35d1-usb2.c
@@ -5,7 +5,6 @@
 #include <linux/bitfield.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
-#include <linux/io.h>
 #include <linux/kernel.h>
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
-- 
2.43.0


