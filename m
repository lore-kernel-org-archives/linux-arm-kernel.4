Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BB5606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y0OGkzBx;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pN1hUcV5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Emo3bpg1NPDlBV1DS9ag6ahJ05oxmzFb/5DD90t3k8o=; b=Y0OGkzBxWTHQy1
	8Aaemy76Nj6BDMxB9uw3hPQNsCmpfopTlEk1LeVIoq+/+VFfmwf3TJyPPWkVfWfK4QR+egp/cq9v0
	c6BLZdsMZVNTIrYd2c1ORgHdZ18nkH5h1gbY4hT9x4HT9hb4PgKZDfOO1uVVqY2Q15upGz9b6WSTS
	BGYoy/MVTZYhdLIAebWceA5dgGi0tYxquFnuXQ3JEaw19npdAHUS8YABLOcZhTcAqw/S80FUdzAiS
	bG98RuJpMCJwai4XVbyt2lcKmtxwo8JbCg/sXRGDZKAIom+3rIJF3bARbQV9+H7s1rqYW7GZ8zfXI
	0yzAfY9clXPeiSIIQrnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn00-0000000DWnA-3wSA;
	Wed, 16 Dec 2026 11:16:44 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmzu-0000000DWcc-1vwA
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:16:39 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c5578d07096so333628566b.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419796; x=1798024596; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Emo3bpg1NPDlBV1DS9ag6ahJ05oxmzFb/5DD90t3k8o=;
        b=pN1hUcV5B1808YNYNXS7ZwPJfvuaGN82pv5oUp3v7n+8eqDn9rBY7/fAhGpsQ8391j
         zt2Bl7pk24+7itlhMu5V6tCSfxKWQ+z64IRbtY2O2wQRIJHKuAwzbKXg9KvCRy4ISG6g
         UvQx5SDlwCNABXiVdmXoMHA8dYB4ZgCdUt8telVNdeie7tZ8eE9DGcPhzXb3FQorTaN+
         NjYOflrQORRzv+kPMtWNcqS4tmkOJ7/1eO9MdYXP+39H4Fmd5MEJEE6N4psk0/8RQVRa
         tbDYD80VLw3kY0QCQh1LluLGtKMZTJLy4tUoFlJnkCjvPCZsna/75KhFK3jfPq7kFdjU
         Cz3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419796; x=1798024596;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Emo3bpg1NPDlBV1DS9ag6ahJ05oxmzFb/5DD90t3k8o=;
        b=gaMzL7z9oT4bPZd0aj9h4YqTuiK9XAZoMWZwO+tMi3czncgdyEsNqXf2rQpFRSb3WE
         4T1VIStIht+Ushyw9j+nMZjlbcgK5v1G+3/L4KM+d0e0AWXgy9q356c4GyOBOosMaM/L
         LsYySLs7ZNsanzsao+KPjcDBsmf+5N48NvjRcxMk62UfSHtee8rq6HmRhfz/rj6G6hiC
         VpluqEZcQjW2DHKoyGjnJuLMAYS81TZMaTBP0KSVm9OsDlDE5n7x86eFmJaGB4eEONMg
         DpkRttAvA1UXTumdCunigXtE3uqE4VoZuGrBLBl9hpYf51TvDqELdq4tGvkLKHcuL3hA
         8kNA==
X-Forwarded-Encrypted: i=1; AL+hErHF/P5TAHK4GokGodhL7v4MUIVeYPAnXc3iYcw2xxsxALEGEjH71mFTeLRrhDJ6OYsw7HKf2vnP83tQgitqRmod@lists.infradead.org
X-Gm-Message-State: AB4q+uEfAh+e7xTc8mjKlxk21k2M5K5SzXHFIV3Ztw4fJWgYy2rfZYNZ
	zYwx1/I6xQuexYVUQLtg1pIGfE9wfv/d2hlPFNjg9g4cLaAB+w68c6JXKS8tGz8KT+M=
X-Gm-Gg: AZFdTZejMXmPpXGbADsnf9mXCUzvfqQHVwAAdDDYxOXcmPSiTn4AB0Dh+RQMVier3Vu
	nBiI7Nd48oMH4RgoAnETDMpPXPZ2jqgAq9xO+S8oSBnFKKVportNv3qq1ew1GEvBBVLUvICbrta
	VTk9ssyDYpxPvPekTId2AfQohTl7fhuMYcSVrgmWHQaezlxEzjZqTgG+V5hZqdmsHQB7I6DnSx/
	o0FX7KtLpoIzCUV8h4Yq/qI5Rzj1p6LCBnN3nCpLylqonl/oEtSahHcWqyW7wFldS0iaFuRi48T
	4M/dTrNzFlUiLW8s7P5imepHNp7r2KPVCTd10ovmP9n7JMjcSbGizIDqRYlAy8XDqGbmqX/6Dya
	oYoT0QLzKOdne2mKBccFKcZNky6Hw3RphkULr3qsMLwRZL29lQozl3Fgd3kyCkuy2gwokBNI4Jm
	1q8hpBtAtT1sKCcRbmbgb1J73btPYyEZg+KFOqWkRkS96mjrVRiZc/84/nHXbcpXVYMSLaJvAyq
	jr2h1IQA841X4XvqVC01cZIWhUlTl6Z6x94I606u6j04jQO24vTW4DYQUCrwzbMg6jsWDmlNU0f
	sHIRbnyppztiS8evcQ2HajXKkTnm+C9HBH/R0sVHWfvTDiFJM1AP4PV1Xv7FI6MK45Kv
X-Received: by 2002:a17:907:1907:b0:c52:4a90:fb91 with SMTP id a640c23a62f3a-c5674bb5c22mr151459966b.11.1797419796108;
        Wed, 16 Dec 2026 03:16:36 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:35 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:23 +0100
Subject: [PATCH v6 5/7] ASoC: meson: aiu: add I2S Capture DAI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-audin-v6-5-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
In-Reply-To: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1482; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=KsaDhybMkLGTxWiiF5S/+IFh0Ltf4+5Cw0KRez9dhy4=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxdxclw7dKjzCsEh+us2tyF31NvmHWVIX2edmt/l8P
 ejuOP9uRykLgxgXg6yYIgvL9Hu/C0rVHhonnCyAmcPKBDKEgYtTACayx5GR4Z93XaL29Wu36yqU
 vJq6H93+o3baOm1LvOH8y2ueBt85/YLhr8iy1ov9j2Z+vqW3dKa/0EvZlZ3Pc6zetIWJSR68sGD
 TWxYA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_031638_601766_E530F541 
X-CRM114-Status: GOOD (  12.03  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add capture stream to CPU_I2S_ENCODER making it able to handle both
playback and capture streams. Captured data is formatted from
"audin-formatter-i2s" widget, buffered from "audin-fifo" into an internal
FIFO and then bulk transmitted into RAM when the FIFO is full.

As for the naming of the stream "I2S Encoder" is kept as base following
the same pattern used for the playback stream and with the goal to minimize
changes.

Supported format for capture is currently limited to S16_LE because it's
the only one that has been tested. According to the manual also S24_LE
should be supported, but this is kept as follow-up.

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 sound/soc/meson/aiu.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/meson/aiu.c b/sound/soc/meson/aiu.c
index cc890579487a..7be288cbdec6 100644
--- a/sound/soc/meson/aiu.c
+++ b/sound/soc/meson/aiu.c
@@ -153,6 +153,13 @@ static struct snd_soc_dai_driver aiu_cpu_dai_drv[] = {
 			.rates = SNDRV_PCM_RATE_8000_192000,
 			.formats = AIU_FORMATS,
 		},
+		.capture = {
+			.stream_name = "I2S Encoder Capture",
+			.channels_min = 2,
+			.channels_max = 2,
+			.rates = SNDRV_PCM_RATE_8000_192000,
+			.formats = SNDRV_PCM_FMTBIT_S16_LE,
+		},
 		.ops = &aiu_encoder_i2s_dai_ops,
 		.symmetric_rate = 1,
 	},

-- 
2.47.3


