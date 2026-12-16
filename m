Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1679F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dxsL9/OM;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CGNTy7Cx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=H7fZ9zZuHpF5ebq4/2Y7LxMado2rOXMprTEOu0oruwo=; b=dxsL9/OM8F6Xdx
	MrtrYGvmbHS5Se4PjXyg+ogCfPF/wlhjUkiJeV+obtjOLYLG88XI878Sh447P4Ao6renkIfdV0Pv/
	6xUuesaNXxdwmEdTl/UCirSBEs0qq4aWqfb9N9uWhANUU6mP+RGy3ThWXtbZIYR2Jts/zoHsDvYIB
	9s4i255GjPquBMR2ub5yDJYTh+5lwxXhurMJEWFTsfVkH7sSfZOtSOz8YOFTkfoyq9GKMO8mE34xk
	3gdvrQlenJqltzH1vNhlA7thqDOhmrP4vEThSqijziCEs3XdoxidnU333xarS+cnEnNr5a1xqgccM
	hMVe+Va8nvYx/Ar/sr3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn03-0000000DWtg-1TX7;
	Wed, 16 Dec 2026 11:16:47 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmzv-0000000DWe8-2uz5
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:16:42 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c50aaad19fbso224009466b.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:16:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419797; x=1798024597; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7fZ9zZuHpF5ebq4/2Y7LxMado2rOXMprTEOu0oruwo=;
        b=CGNTy7CxKTgNdtiRpRmDqPjJS3I81WQT5ykV0JK/o0U9i1piBrVshFQ/tf33SpU5Sq
         dbuj0v4bG6KS+dQRMQjnfg6qEy3cJCKNZxpOWAVQ5KrQWQfRfdspwroqcUpzwPG7YEoX
         LWkaHGqNGDfDzMwOwMSPNXKYuap1Xj5Wyk8wdVlve/3R2qZSjOcE6g+8Nr2UiO4JGopE
         CrLvCoaMiwD1SSNlMJqpau3MWQZpqknUovX3cUc6P7/LLxH89n+Fxdt7dag3j3acAMrc
         pAcy9K4MHm1G4jY7qJ6ZNbKDboXSj6SIkTa4wD803cTQLK9X2v7EkqZ5snjLr7TsKVS6
         jYxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419797; x=1798024597;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H7fZ9zZuHpF5ebq4/2Y7LxMado2rOXMprTEOu0oruwo=;
        b=C0OyeTfioFNrjxMX5n9Vjssf4jBp2GESTPPfsllMcz1F3BbFXWvTGpGkvCsbPWzJuG
         9ybz7aMbQewHJn50ZuJbc3nN537NCrkbAHKIlJf3BUPZEQIOm/nFG/HBy2n6tfn4iR36
         4P0HWDRaaoapbbGnZtUrSaijWrbD3BrNYpynnQ4XEHjV91MFwVU2nJyc6VZm6tE/Ihgc
         4S2vgOooCqIq7u9FB1vJOrFFomck+5wtCKIOzxW3FUEdoNVDlyBcEubW9W5CfDkWkaub
         0DBXMAe8qNj6A97wuSxM0ot6+VsKD21gwnlLIMzCeHiFLCYvDSCIGtt08l/QKCECk3jY
         S+2A==
X-Forwarded-Encrypted: i=1; AL+hErGHRGL6HSpuJhjp3xBewcE0o44QNETgJwyRUNy/TnJgY+1OmgVwrFNuDNSkJBTtBsK/Uh84tNjzqUjssDE521Qm@lists.infradead.org
X-Gm-Message-State: AB4q+uEdnGWPLdb/+LVuHDTZi+rouskmcl2y+k2F6EyVDO0FLZiW81WV
	TuN/rfZczbUP53kShf5fXOfwe2+zi1V8CsoAhgpm8Eucdd5ihxu3SzpAyoriaKbNRao=
X-Gm-Gg: AZFdTZee/2biChHJIoN/R/04E1P8ehpDtEy1axY+GMqlt7pI9d6j/Eex+Pm7lSVYIlc
	5vnVQcMTaNPyW3GY2t2GCCqEU2GGTKaNikqgbwp0ZcaDkX/X6ak6/sHfQ56mAEslCRUs8u5O4e2
	CB4zY0I7hhRPU1l08HnlB3zno/L/QpRWF1fd7uzllcj/I/mLwFzgOJEDAzRtkoyDDPZUTKqsgIA
	yUpqHqmclvCPX/NuJeAWXhCmqa82a+22hrN4Zyum2I5zJx0Yroqw/iUaXOA0OA70b5o94T0rVpF
	tyXHy9ADyNnQtX+Jeg7ZmYwQGRROSGlQqXZYQYWxX/XBrrvKaMowbkSUA7Efy+m18oVnT3uETJ6
	dZHKZYJsV7vky0tVojxRTEi4aHPjimGz90gKrntJ5RAWS7+d5lKtYSb2yzdpL7rfC6v92nQ3S/C
	IW33ijlLl4PEVmNIlQ2RVRklO3zUTZUj7Yrxw83Klp6Ef2ZFbBexi/tCo2Y5lfrjbUF/GBqmQlN
	7pvm2d93y9yW5op/4K1UQM0/GIxNR2tWjrS8daMup1eyRyHQUOGDB6RNce6Gn99RBpSlNU53t24
	TGqcdfoPBvyU4xMps0KzseCu1yOVlNtkmI0lx0KCb90Sv+o=
X-Received: by 2002:a17:907:3ea9:b0:c55:7046:e095 with SMTP id a640c23a62f3a-c566e429193mr213069866b.2.1797419797264;
        Wed, 16 Dec 2026 03:16:37 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:37 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:24 +0100
Subject: [PATCH v6 6/7] ASoC: meson: gx-card: add support for audin FIFO
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-audin-v6-6-8589dad916ff@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2209; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=llzBv11NHDcW4PlscjTwbkI6FuBtTd6N4cTFUZnvLc8=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxTwHo194nrxUu7HszubSztMsR39+3pe9JEjdS0Tvo
 MmHZSbOHaUsDGJcDLJiiiws0+/9LihVe2iccLIAZg4rE8gQBi5OAZjIS0uGvzKfP/xasO2kg9ys
 BKOzEy7zRl84w/JqffqSIz6erVpauucZ/nBcPfbnbq5Qmv6C5pCpfxvZ3dYoWLDbnV4osNZCdmp
 EDDsA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_031639_785794_7EF23540 
X-CRM114-Status: GOOD (  12.86  )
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

Slightly modify "gx_card_cpu_identify()" by making the compatible matching
string an input parameter. This allows to easily support also AUDIN's FIFO
with minimal changes.

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 sound/soc/meson/gx-card.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/sound/soc/meson/gx-card.c b/sound/soc/meson/gx-card.c
index 026f8e9fb680..c99cc7adb92b 100644
--- a/sound/soc/meson/gx-card.c
+++ b/sound/soc/meson/gx-card.c
@@ -66,10 +66,10 @@ static int gx_card_parse_i2s(struct snd_soc_card *card,
 }
 
 static int gx_card_cpu_identify(struct snd_soc_dai_link_component *c,
-				char *match)
+				const char *compatible_match, const char *dai_match)
 {
-	if (of_device_is_compatible(c->of_node, DT_PREFIX "aiu")) {
-		if (strstr(c->dai_name, match))
+	if (of_device_is_compatible(c->of_node, compatible_match)) {
+		if (strstr(c->dai_name, dai_match))
 			return 1;
 	}
 
@@ -96,21 +96,23 @@ static int gx_card_add_link(struct snd_soc_card *card, struct device_node *np,
 	if (ret)
 		return ret;
 
-	if (gx_card_cpu_identify(dai_link->cpus, "FIFO"))
-		return  meson_card_set_fe_link(card, dai_link, np, true);
+	if (gx_card_cpu_identify(dai_link->cpus, DT_PREFIX "aiu", "FIFO"))
+		return meson_card_set_fe_link(card, dai_link, np, true);
+	if (gx_card_cpu_identify(dai_link->cpus, DT_PREFIX "gxbb-audin", "FIFO"))
+		return meson_card_set_fe_link(card, dai_link, np, false);
 
 	ret = meson_card_set_be_link(card, dai_link, np);
 	if (ret)
 		return ret;
 
 	/* Or apply codec to codec params if necessary */
-	if (gx_card_cpu_identify(dai_link->cpus, "CODEC CTRL")) {
+	if (gx_card_cpu_identify(dai_link->cpus, DT_PREFIX "aiu", "CODEC CTRL")) {
 		dai_link->c2c_params = &codec_params;
 		dai_link->num_c2c_params = 1;
 	} else {
 		dai_link->no_pcm = 1;
 		/* Check if the cpu is the i2s encoder and parse i2s data */
-		if (gx_card_cpu_identify(dai_link->cpus, "I2S Encoder"))
+		if (gx_card_cpu_identify(dai_link->cpus, DT_PREFIX "aiu", "I2S Encoder"))
 			ret = gx_card_parse_i2s(card, np, index);
 	}
 

-- 
2.47.3


