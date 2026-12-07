Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E74606A324
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KZ9cN2Nn;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZgyJ9I4B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AzP/BepOGJN9bB0Cv8U3xsEXsUmPefBAW8/5sKoMzd0=; b=KZ9cN2NnNJ75lW
	DuYG/cSRxGAOo8uDYUUGCuSnLq49AJUQ0YDh2RO2xkPzm17Xisv6BE/6YLSyzAzukY3vNztyTf0w2
	cpxxpGIeUwP2XFlCmXItoW3B/KVWSavaOoVhZjeBHBADEgRez8yDjNTB5oFnr2BnhJmvPycFd8+NF
	PGVlG2X381P6uuEYrQUHXAmu6WlzqbGKfS5aRbskoy04flEgKeqvVTMJm8Cy/CV0xBfccen5h9/yv
	vzGqqV0RawohybXEmJmVC7ABovALoMI/BM31XnL8cV7epNLVrQlnUrp+7EbGmgQvkOfd0eQ4URBPp
	Nf9eM1DTo7qHgkJNysTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabxk-00000006XQp-19WX;
	Mon, 07 Dec 2026 16:53:16 +0000
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabxd-00000006XNl-3jlM
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:53:14 +0000
Received: by mail-ed1-x52f.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso3798554a12.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 08:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662387; x=1797267187; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AzP/BepOGJN9bB0Cv8U3xsEXsUmPefBAW8/5sKoMzd0=;
        b=ZgyJ9I4BTPIOwL/dEAiqmE4EKByb+OJ3D4TOHEB7W07G2d8bR9Z58+KS9z9lSHyTLe
         xLRzfMBJtqPH9drMl07cSAh/G6mLJeJdw5brrPGQ6FW7vRk2SuF3LZSZqaZs8SA700u7
         SyWJMBYv65OjEGHdFM/coNCtXhfX/qxnUx8b2+fXNkmqvXewpgllise8/zJ9WDUJCQT7
         xQs6usOD8B4W9hNgBv+Z9Gdp+UVLT+nwWE7oJoCOWfU+rj0Fdm93lArzOwXKk2Vfi0II
         y73bW/T2fJkkvqvSrcqJaQOL7jdF/4d78rCiMd1cpRyDjXhdnbI4o0g009602SW2dUsK
         1PgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662387; x=1797267187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AzP/BepOGJN9bB0Cv8U3xsEXsUmPefBAW8/5sKoMzd0=;
        b=FFQFbFT/88JwlLA2QgAhz5ajzBDgdFPiKGL5abDvuD56X20gvl5QT8tYnATtXjytMc
         RFldKMD0I9C0YTwcv+ntmc6a+YArcVgLzjwetHogdeIk8+4iEu6UtivL9F0N43+sPOHy
         9Ar0Ag//ioFf38whGcKeI+96X+ucPlKUX37D+Wn1Xt64NywWL394wQSvEGkwJ15vTs3c
         OpKK4FWXZk6zp1H5HkVjK5eqhiotAXTrLfrG/59Tr1100lmpiPJsku+hGy5Qjd/+5YJA
         f1Z3TwK3rdKKY6rRYjyrFLbWad+1bOMTP0qDO4mAJ2QV4uk4IVhJgnjvpQXijlNLzN6t
         KdrA==
X-Forwarded-Encrypted: i=1; AL+hErHhagmI/Iesr4r2qHYpF6FSBlM1R28CQKwx6XfVTbcCxhJfCfG9+fGozJuN6WjOUA4cB+7w0yNCc8JHBYQUvsYZ@lists.infradead.org
X-Gm-Message-State: AB4q+uFCujOyDK8bfhMKMR5IDpgNYkUImuItVyvu2o4FiD7rYoVOtQmX
	oHhXQGtnp1sKgjtp/Lppmt8C+GpQED4RWFouIC/FIhA15PV+4dhQCDYRTWkxj+GPanc=
X-Gm-Gg: AZFdTZekg4QLwk5G8UkcYlXn/pk6b1YTGJkXRcumU88r32eOXAJXlJ7hvUc4LXFqacx
	WPhHxAe4Pyqv+2ZawzqCt4vhpVE2m9pg9hqE+S2o4L7uqP7hS+2dbE9/RnxBFXpD02fU0yS1LGN
	sec2rCU4j4TkbFlv090QGihF3Q8HbVXlH1ueg82FYc19QO18Hp7Ot1dIGEaQUUVFlQtsQ2foQdo
	yEy6hLpdC9usqgQrXgUyvuNohDvJaorFPBS0ujbV5oanndPdlbglwmqYzKKVowf54V4nulh1B+4
	4Xr3YotelVbwejCR+j4X7QZ+0KKJG8j/Z5wvrm5me5z2T8Et51rIhTzyxsso6YvT0B5V9YZWY03
	V7adpAHdc5B5fQfp+bayXE9B/Oxmpy0ay9UF7zjW7W0O4gkRDsLm4tA5kFcn50ziUoC5tcXh0u0
	qvPDBKLkqcQmB1nHM2EvldRj0n9kQCB+OGf7lfXwCpsGiNFDXM4r9gVN+My9M5GQkrQVhUxLxw2
	HK8i3E3eHLARaBRAPGaVR25Iu0mR74fI+bO9ZNGwDaC511qIEk5vEu5VBI+RM4cSRWARr2+F6/f
	or/5X/BDYpRKAyo40kzC0/3p+pLZdgWvAgHXwPG/0JXldMYjft7ZuNKAWbawmlz4b3mpJAxL5JJ
	7N2xpgN9J78GAxi+0Ds37Ah/MwsO/b9EJd7WqAx8=
X-Received: by 2002:a05:6402:249e:b0:6b8:791e:5d4d with SMTP id 4fb4d7f45d1cf-6bcc0c6220bmr6103035a12.27.1796662387534;
        Mon, 07 Dec 2026 08:53:07 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:07 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 07 Dec 2026 16:53:01 +0000
Subject: [PATCH v3 1/7] arm64: dts: exynos: gs101: raise critical trips
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-1-cf7a288d17cb@linaro.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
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
X-CRM114-CacheID: sfid-20261207_085309_959386_0A882B96 
X-CRM114-Status: GOOD (  13.60  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pixel 6 can shut itself down for overheating shortly after boot. A
debug kernel (KASAN, lockdep) based on next-20261123 with
"thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling" [1]
and unrelated pending fixes did so in two boots, 67 s and 68 s after
the kernel started and about 12 s after the login prompt, with no load
test running:

    thermal thermal_zone0: cpucl2-thermal: critical temperature reached
    reboot: HARDWARE PROTECTION shutdown (Temperature too high)

The critical trips of the three GS101 CPU thermal zones are at 105 °C,
only 5 K above their hot trips at 100 °C. The acpm-tmu driver programs
the hot trip into the TMU as the temperature at which the hardware
throttles the CPUs, so a loaded cluster is expected to reach 100 °C and
to exceed it briefly. On a non-debug kernel with all eight cores loaded
under step_wise, the big cluster zone reaches 101-102 °C within 22 s
in four of four test runs (two boots, sampled every 100 ms, load
stopped at 101 °C), leaving only 3 K of margin.

Raise the critical trips to 115 °C, matching the final trip of these
zones in the vendor gs101.dtsi.

Link: https://lore.kernel.org/r/20261125173959.2198116-1-christian.loehle@arm.com [1]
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


