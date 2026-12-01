Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA20606A331
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 13:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SBK4IzB+;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wGbM8VS0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hzcNdq+LKjA/8TIdvw1XlDMPlFi4AXtfe4yhVP04TEI=; b=SBK4IzB+xJnpMI
	Q7yJWUTrCdP/YsUVaEqqIbkEeKUlVv2jpOCIvkMQHm6aadSxXxMhmJruKrHzRVanXmBrdn3PVzs0D
	nB9qKMUol+m+2mwCftPWdQ4UBe5oSkGmMwtXnDTFwY4ThfFOg8d98Uzj6J2DgxEGC1rJuAhP1bBN3
	OdJqI3GeKMNpmGq4vMYd+A5BSNDHB2Wq6v5ntaUbaWmZ0MXX5/GXKjHsP3JIvOupWnEeDueXOdorm
	g6oCqHO+eQmfI0CbF4KyxILAscwbnbDZoRjvLQd5uNUmLPQsGDwYAdkcGc8uJ+pvgitkNp8iGzwhZ
	tCbViSJdzfQIH3+iPlOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNlx-00000008DnP-1U9h;
	Tue, 01 Dec 2026 13:19:53 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNlt-00000008DfU-2JmI
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 13:19:51 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c513a854320so937429166b.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 05:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796131187; x=1796735987; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzcNdq+LKjA/8TIdvw1XlDMPlFi4AXtfe4yhVP04TEI=;
        b=wGbM8VS0fFIXx+3myd7r+dPZf2AzQa2p0v1kr4WLqkp5iVsGsR+oom49TjbAX6H3ja
         k4CuJTfaj7J4EUDZRNgg7WtLTf9tbcAHYNb0fArGfw1Kw61eENuiIHL1IQ8kO9FLMiYb
         KFL9O89GahhCI9kErK/lylwzzTiI/3RQmmMPI2/Hx7dc8EUGRCEzEQP14L0Ro64Kl69F
         KDIkAS7mIe5xKaNcvp9+gHM8YRiSwQzxpaodaLlp6sajWoTh0vL8vpJAkjyuMclX42k0
         67u0bsuVKXkLbLpg7azTRDG1sUj4iIgydjsbTG8RHccR9Y88XnpwWI5kQAEHgGe4+D3Q
         uW/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131187; x=1796735987;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzcNdq+LKjA/8TIdvw1XlDMPlFi4AXtfe4yhVP04TEI=;
        b=pBaGLk3xw8TbXpJGqMtrp8xj/PzNVi+3mc6g3Yw9JpSENNWrUYLIJtruHT/CUQrF8P
         95VdCvYaZNbzmK7tnG8Yf4WTPkol+FtyxkwtBZc9GjQaMQ2jGPZEbBedFtCbA6EUbLxy
         jeG4sHMWeJGgDqrIn65LtzRjc0N+Ap/UNezYIl1a/WUWHRfbyiX/1946km6kd9ukjUB5
         0pCALOvbX6IDV2Gkl/YBD2T7LhrYwOBwO9K0AB0OKdiGXnkcZYUxeRX1r1oF18SGLu8X
         8Bzim6sy1AL2lUkpd702N8oSMnAgGu7ue1maVQYnVFeqHuZMmXmYkGXiUGDMUqVA2Zrj
         N/og==
X-Forwarded-Encrypted: i=1; AL+hErFZo7zyBm5ry6X+jdVhY5clVlNi61Sh60jBrjk9zGf0fROpRAANDWRDQHcHFiwFagmQFli8TLMKjgGuNwDcI3Ur@lists.infradead.org
X-Gm-Message-State: APuU4Z8SVNIvTvSPNN/8t8+Y3jNI1mUP68eLArvMD11WPmcyDcBxrp7C
	TELSdjLOT4olIWHlQ0IjvkSgMrFMEKp3J1beNOwRMjvU6h30iTSN90/T31NV06YWNys=
X-Gm-Gg: AZFdTZciRhdpe1CAhEW5usY/hzo89ohiMT76YqfU0GRw2b4Ogt2OtIiDsa3KHNYQG2J
	XgMuB+kJtb10tmf1Az6krHvNLDtTNCJ3N16T2DU0Qpams16BZlUgNMoU7cpI/SA4rB2j9FEYkW0
	Rp5WYQXSDGHNXEAONUPtyGnYgnpOV1GH3jB0v/TVhYIHG2DNp9nOKjkrJOy8WAm5Go2Z35NiBAc
	PkcHxXRrZxMsHMDo9+wRDjOhpvgbxinrSMY5hWVfQFCh0DyiICL+/+FUFbeMwfjWFDsQeHu5Ia6
	bXpGHGjzJAEt2H4Rd09p5WUrqZb64cysEKr5Y1RZxSeN0y8ZnK7w10XJyRnw3XrTfbflV0TGkWj
	w/KU6XfP4cEkUkxQkyk7/eOgWn+uIhp23Tr4E8Z4smr85WLuZbgabyfzlxnZDoS7pLULG3Z1rCd
	53mtjmLYHLMacpF14f0VBkBgQr05MEoGLFhBBlULJ1i5/fhCegXmABb70nIunP0vOkspALNxcaf
	kwYy+5LwkztMwLevoJRdWW1onw+n8tTy6CUx/4FlIpYCxoGjTsXFSApGAdJYQiDKupSRACIyVa1
	7yOVXPH977L7RIKq3U7FgbyLrP0kq+1CWoMFEgXyRpgcTXyWOzKzw0K8cxZJAAU1xwCqLFGHJ1E
	f/poGqb0vTG0v4IMbuAEII0k6m+dqYJ3nfBKqdxw=
X-Received: by 2002:a17:906:2445:b0:c51:257b:6c3e with SMTP id a640c23a62f3a-c513a84d6dbmr2365707766b.10.1796131187585;
        Tue, 01 Dec 2026 05:19:47 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1243292966b.62.2026.12.01.05.19.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:19:47 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 01 Dec 2026 13:19:45 +0000
Subject: [PATCH 1/4] arm64: dts: exynos: gs101: raise critical trips
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-b4-acpm-tmu-irq-storm-v1-1-265039ee23d5@linaro.org>
References: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
In-Reply-To: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_051949_611312_11E8ADD8 
X-CRM114-Status: GOOD (  12.30  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The critical trips of the three GS101 CPU thermal zones are at 105 °C,
only 5 K above their hot trips at 100 °C.

The acpm-tmu driver programs the hot trip into the TMU as the
temperature at which the hardware throttles the CPUs, so a loaded
cluster is expected to reach 100 °C and to exceed it briefly. On Pixel 6
with all eight cores loaded under step_wise, the big cluster zone
reaches 101-102 °C within 22 s in four of four test runs (two boots,
sampled every 100 ms, load stopped at 101 °C), leaving only 3 K of
margin before emergency shutdown.

Raise the critical trips to 115 °C, matching the temperature of the
final trip of these zones in the vendor kernel's gs101.dtsi.

Fixes: c916d3263609 ("arm64: dts: exynos: gs101: Add thermal management unit")
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
index 5ca8360ee97e..b81c332e6c42 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
@@ -46,7 +46,7 @@ little_hot: little-hot {
 				};
 
 				little_critical: little-critical {
-					temperature = <105000>;
+					temperature = <115000>;
 					hysteresis = <2000>;
 					type = "critical";
 				};
@@ -86,7 +86,7 @@ mid_hot: mid-hot {
 				};
 
 				mid_critical: mid-critical {
-					temperature = <105000>;
+					temperature = <115000>;
 					hysteresis = <2000>;
 					type = "critical";
 				};
@@ -126,7 +126,7 @@ big_hot: big-hot {
 				};
 
 				big_critical: big-critical {
-					temperature = <105000>;
+					temperature = <115000>;
 					hysteresis = <2000>;
 					type = "critical";
 				};

-- 
2.56.1.839.g22a8290db9-goog


