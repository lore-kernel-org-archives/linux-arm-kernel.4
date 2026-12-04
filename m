Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DE3606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 00:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3T2L6wiD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OfrQtvlK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Z01O5RYZUh1DGro/W4JEbA5XERYbHgmbQ9zhgbhO+W8=; b=3T2L6wiDLzFlhi
	s3TiYHDMhbpbwDJb2qMGkR3VlLHx+B2JPpJhwxjBXDGOrBm6HAFrhM9jdcWuv45iwFJ/9Q2ZwST08
	1Kr6NPEQLzQ3KbFNtGunNu4ojgwa3Xro4Pe6lUZuIfVcY4F5JdyvHZRPqQiClvAlPFMC7kpTjdyz+
	hILCflMXu+EzDKkO+Ujcp0iC2DlNG338eGVtPaTTjTUzCDbNiE7cKiPKsJPewppyW/fh1jHA1jI/Z
	sOvTAcWFrLn+4dFW+yWjV0Gy6pp08QS/QrQjUnib3pO0Xmx6VFaLC34U0pNFPLRKs+MdQ16n1+8qk
	VDib46ra1F90hFLfRYZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHe3-0000000GHzx-08F8;
	Fri, 04 Dec 2026 00:59:27 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHdy-0000000GHyB-4C7L
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 00:59:25 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f02ee04378so4502355ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 16:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345962; x=1796950762; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z01O5RYZUh1DGro/W4JEbA5XERYbHgmbQ9zhgbhO+W8=;
        b=OfrQtvlKV5TEnE89hReMwxeXfrpp0zjXDsjV7u4b6S7FIKUwaOxZFNqef7+mnimNT7
         0Dj5pXdPIYTPSvVUOb3KtgpjZFgpIHptp/HSKvXZen2Vl08F0Pfz4B1qLYmwTt4P/uST
         182waJ2J3Osmg6V3Q+2YwZX8J0R6EqJx2wvzOm0+fE+WOFr3rtW2s99l31vDHxsjrzg6
         WdXXAPqvu7DEDJqciF3U4SbZOByvQR/TANLthveVhTwiA9XrNprd7BcVv7qtJInr2WXv
         +jZJwk7hT37YIrdfuI26qsHtdVOO+X1BKHUty86nrmp6d1R2TT9Yw+Vx/pFZJ4vdXarw
         4TwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345962; x=1796950762;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z01O5RYZUh1DGro/W4JEbA5XERYbHgmbQ9zhgbhO+W8=;
        b=K4akxfBlpHQjcaKQpbKainS838fSz+l4dtHsWHqzNTugJQ93ujfAMT/5v8sK+tupUC
         SSbrieZDjMKd0GzH5YRCO3778/XNm/QbtunE4ZrSit2XPx9pA8tmJIv9y3VvUlEpTPvk
         pUZnGFUWO7AEHCu37kWozUCQUTB7FsE4q6o3aQhvaNws6bUib+4G2dLny0/G1eGy9tL0
         Btn6Ahm50YYJoId3soZu97E4Nq+7oNvnsoOCq1ZFtz60z7FGSjHkYkMxJNxWsjWipNl9
         3mT8XiPHC9+mNlsJn9ZjU/Tztiqei2f8pVSk1ku0On2xrUx40LhAPJdxcKz3oyKGl2dE
         kccw==
X-Forwarded-Encrypted: i=1; AL+hErHpK7503ibnfCImOhbpZq0vmvsVdgYT8U7IJ0xUJKP2e06HojmOxo26V6XgJzBpQdV3Iadrx3bPOh+adneWWHLZ@lists.infradead.org
X-Gm-Message-State: APuU4Z+8UQoeE1DsSxugd5Sst40iTg81kambn5l+JL0GxJSosQwRltDf
	WDzkCWhK+MsCRjtqgNHEg6EBvjoaKag9rs54QFHth+PZfqNWc3TWUIh/
X-Gm-Gg: AZFdTZcYwkpxc7QEqSdzgkq7dc5hnfSckYmN97nUA2e/3IFPBu6/y2H8doUMZc4GIEr
	kvwqyo/y0MmudmxOGlumXO2MQu307cLVlSREhx1mRQ+l5HXMhq5dkv0RBQJ0zMCOV3nvZAUcQYI
	oAAGoKNvDZ+8t85gRpxlSXNBAK+uhFkeIOfwXqkaJpQOcUEyhN27F+lu0GmuWc9V1fjrJOk8gFT
	/6K4UfKkCAA56RyInYfczt4Qiteah/7NaFeT4bU7XPhwMMmP1zLTYYl/vQ7ERl1DJQpmvc0ouk0
	IwlnIQnRrzM/hBuP8UnKYZ0Yrxj2nbfYIC333vyTXbrNSSXRIdk7EU6Uo7MCaRarwL3q/RbMpcf
	9jMMcWcKSCa233xsF07TZb7CLOF4X2KZEHg5/qFHBmMUdoVF4sQchXT4AAfMeUZOp3nluc313NR
	kccLJ1ciFAs6IEJ3nRODKJvd9ZcBFudneUIgQKGU6A1/rcVoh9bn0gY52o2Ta8Qa+/xYG9l8T7i
	MsjEyVrOCc89wC7c4QEPX+GezOw3+aNIIG3PF8pJKtrtCeLiUnH0YSQpn9vkEsWDwWqSmL78+Og
	iXBgvUEe1vT370ICTtKD11582Yx0kZ89ME/X/g==
X-Received: by 2002:a17:902:ce08:b0:2f0:3123:8995 with SMTP id d9443c01a7336-2f1ba164a6fmr2643695ad.22.1796345962151;
        Thu, 03 Dec 2026 16:59:22 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:21 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v3 1/9] dt-bindings: vendor-prefixes: add phytium
Date: Fri,  4 Dec 2026 08:58:57 +0800
Message-ID: <20261204005905.29740-2-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_165923_987663_BA53ED30 
X-CRM114-Status: UNSURE (   9.55  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the vendor prefix for Phytium Technology Co., Ltd.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93..374568acb2 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1331,6 +1331,8 @@ patternProperties:
     description: Phontech
   "^phytec,.*":
     description: PHYTEC Messtechnik GmbH
+  "^phytium,.*":
+    description: Phytium Technology Co., Ltd.
   "^picochip,.*":
     description: Picochip Ltd
   "^pine64,.*":

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.47.3


