Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84735606A338
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MYMOSDbI;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tkld2KT9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TEqH3Yo4M/9DyubuSiEa4uV7R6KbERy4FUP3UdyRcTw=; b=MYMOSDbIPo8HXE
	mfw5LrBaAuEAE1J6pMu92Vn493pJuujP89VQO8V6z6g3NbwwmcBUDGeeFQZldSTH+ei4F/2iv4cTj
	aE44ZZwlIXj5R6B2q86xJaciQt9CtGWCYbh52Uk+pD+jMvBJNl2WUKs3OvNOW10NJukg1lNK2HI6d
	MOU4O04kITv82zqtJqIWWmfulQnR1v1l1IzB6VBM5h1h1R6asLaxENvAQKPJaJCJ+9aANNmxFDLSH
	y7ch50X+wWxB+7uALerBq2iZ184c0ZNzAGwytrKlrsXsp0lzEfXNu+ewlYylcthcTqBD5h4wBSafO
	8HJdpZc1BOPAT59QVfoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQAp-0000000HTVN-3BJY;
	Fri, 04 Dec 2026 10:05:51 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQAS-0000000HTKk-0dSe
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:05:34 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c4d28f75d62so136004666b.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796378726; x=1796983526; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TEqH3Yo4M/9DyubuSiEa4uV7R6KbERy4FUP3UdyRcTw=;
        b=Tkld2KT92YEHQZsgxEE7OeRe1Vtahd3YaCe7wEMI+hysI9/a9GIiF8J0oc+IlXT2R/
         1RnAHrpEQOQbrk9sfaVEBV1t3rF19lIUmNLKaPW8RNPzaX1abTJaRKiVVTnq4V/qhY+W
         fDxqBvx8hm2IEmQBPHX1JxxJ9/qbAoqxInkDVrhjSsfgNCV/taSnm5zNPQZp8DTKjUsU
         lqX2n6lyd6tnyJT9iH8i1XqiH7sZSmekS+Ia7X8cbYNab3SEjsrfOk/qw6bkKzlCOdtn
         eTZz1bEhytnAfUGL7KN2ag4lquizPW5HsoVYbz4NGEILhClkVZcuL5aXwh2DvZ6Ong/I
         k24g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378726; x=1796983526;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TEqH3Yo4M/9DyubuSiEa4uV7R6KbERy4FUP3UdyRcTw=;
        b=A10ZwtK7sJQ0ZWp4b1YjCtr63/RgIA39JSNBHpL9s85Q59yyQ3JrKjOf2pLIfJQNOo
         W2HZZPMTNNhLmxghcZuRPYG5QbwG1P+gliNs4ysfl+IsaCVEYkSmPJ6aRD8Gyy8tUVUu
         YwJS1xLyUnKjwsRV7H8RkCF2lYO8BFKYQOtdIiPatYPrBDM7PDJ0bnHnfNF2Rki6ddy8
         8PjxZWuXioUjtkvfiZ5eWYW4RLdauJKmkBMsqMcgivS1jHQzdlCgCWJndI5ii0cHvXIc
         xCwPAVUOvkyw76mGecHYbfByYHSdkETFjf69pJ5vGASMs0FFYanllUsiodh1yzl/Mm4E
         0pfg==
X-Forwarded-Encrypted: i=1; AL+hErF/TXH6LVSh48wW82/TGdmv/7cYmtMe2Psg610PekWbwrBs0HqT+DoxjqFu7+Pla5JTMrBs9W07SY26Nc8VJSbV@lists.infradead.org
X-Gm-Message-State: APuU4Z/ciUbSd7r/fmaFOf36JWVk+sWV/tuaDzLv2MQx3Eo8M9fh6TG0
	XYlfVWstAlHeZ6mEY/1bQK35gXj7Aa3ocSfCK8JDFQuAwL6IMW4EsrBFGfIFPza4lzpG8WI3emV
	S0ACVdsY=
X-Gm-Gg: AZFdTZclfA06QSVwUqPE68wWVB6qK+O8Lyy5aZIWl/MvRfNIlLi3ThW1EjoB7kZ7JOp
	W3XjANRL3sPmo6295/PnVH5B4C99HprhXzcOcgf54DIkXb2kO24KZTciEiO48w9cyKuQCk6lFwv
	NPSFmEx5gYoZuQVDPaDUtOUM4USDcmhpDIUvd1/1RgExGdgWQWgBj0xbeMm9+zyOYug8OW8MFR4
	Db7atIAMQvFcUiavW9AakEjUiwSIw2KG3l1bb5mMf4+MobGm2LWGANl4IiMgOO4jg4t/AoW4RNL
	z6WPJQ7havyLoG5IvNP9VwCuysoWxKnsipt+Cd+M0LEPib2/PVscLDVwO/Vz5cozWKLQwFZsMae
	Lfj9aLO40bje/HQPcCL1iYLJ6gFsFNAblGSva0dc1LxYrKpl1PZCM2kgTNPBOHA+y9u7JSSJ5xZ
	GyM5rkm13dLNUMARTVCAyM8dbfottTF9A7pnPqi3b87Xtyr84DtvuEFbCW9hRzPf0o5PBD62psX
	dqaFuzZ7/wdWzDi7lJ+0450ujesS83ztwaNe/LsnFSB6wSDYj/9t2s3t8W6JQpuS2rfMBLKJHpT
	XyPzZwu5smoiI2Z6Uk5lClZCZxJxuMXrA1bT/CaHXOIQvc2sQIo1b6Ol1egZ1040JsmH4TGRLhr
	EDB6gln3HmE/+nOaQWg==
X-Received: by 2002:a17:907:802:b0:c49:8fa2:4a22 with SMTP id a640c23a62f3a-c52624c4ea0mr97554966b.41.1796378726092;
        Fri, 04 Dec 2026 02:05:26 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm96229666b.59.2026.12.04.02.05.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:25 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 04 Dec 2026 10:05:23 +0000
Subject: [PATCH v2 1/6] arm64: dts: exynos: gs101: raise critical trips
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-b4-acpm-tmu-irq-storm-v2-1-614fe39140ce@linaro.org>
References: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
In-Reply-To: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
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
X-CRM114-CacheID: sfid-20261204_020529_100133_7CEF2240 
X-CRM114-Status: GOOD (  11.92  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Raise the critical trips to 115 °C, matching the final trip of these
zones in the vendor gs101.dtsi.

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
2.56.1.915.g69d5ec7298-goog


