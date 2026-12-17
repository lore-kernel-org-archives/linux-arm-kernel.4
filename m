Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB975606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YaM4SHSi;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ppP3Ie5Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iM/wDN3pgF0BnnD7AISE+yuzxMbjc6dzmNpUefMOQ30=; b=YaM4SHSiSR7uSxgIw77KfNvhcs
	7Y8E6R/tfcBPkTHpGROlpxkMtuPC03HD57bpbn1LnX3aTjOD5MAUqKgc/DSDT1ocsBoM/MDh855v0
	TSL/yJrDP+Wu3lNty8oxqMN3QFgZywiFdqQXpKVLoSsPR/l6Q1F6aeoq31s/OKOlsIZ+QFDtbDLt/
	GidPkF2+Xc2gUD03PWsx/R3gDrsUryCKQk9Fm6mHoJGY0ba+s6tNCTrRxtpFEoiotuG5Q0UqIbq0l
	ItsSPxfJhcO3bkK3amB8bGISSlbYqgIoND8VinTgUCvUq9QKaRbIsRzh1EDYMH6oYfxuXRT8u2B0r
	XuUm1Bfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe975-0000000GTfn-3xLf;
	Thu, 17 Dec 2026 10:53:31 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe96p-0000000GTVu-2ods
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:53:17 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so4767975e9.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 02:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797504794; x=1798109594; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iM/wDN3pgF0BnnD7AISE+yuzxMbjc6dzmNpUefMOQ30=;
        b=ppP3Ie5Q8LVKFw1jpGrGZLlGz2KUKFq4lGaVJQpMdLOcWAK2Hxt6kCGGddjAnXWopQ
         +7M2bamwzq47BBDYuaHEoH40T2cSbgLie+wODsXgmm2XdqG/EKF2jotMtn41rTELOM6v
         S0EHLM1hgogl94ypHLWdfcoDAKLfHU7seAs30VqFS5IvO2HeqZtAefjfg/dxdyhGcasA
         QKucBZCw7Qs0Sd0OSIh+wPTD5igLNyPTY8KA+mYT1lB7VbaAqqtTqw/oHjaQvqU5Yyld
         uF03x922T7cjbhbwe40jyWOqiKJNd7H0b9oRgZi86uWrRuKjPUoDMABuNKapICiEtU9+
         CY2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504794; x=1798109594;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iM/wDN3pgF0BnnD7AISE+yuzxMbjc6dzmNpUefMOQ30=;
        b=Bv1RRZ0n1lPPffiIZ0aXADnh5ynnAGSMfCe43dZM/UlPjYQi1ErwVDuTZ/6awvQT/j
         Xs1E3YTzrQb1IJiNe1HgchYoEMaMoWNFHKyaF6hREUU3Ah0BFFqRR6Daba7ryHAWIX8F
         /O7/qR3KUkuMWayq1K8bAPAjtWdW1CIDDmwu9U2RnzqaEznnAyWWFiq90F7YVEEl9Q0o
         +WqqZWOzXVKg+a7daR5PBNweqKW+tgGEfXWW+YSEYhBixIGY/DdqDUOoZdYD6R2V+fw8
         NAtCAm1a1sVdQsUeFnErT3/uB1e/AvxnOGOEcmWOLbjo9fLtQX0sycYPRhmL5NaeG6pA
         qXkg==
X-Forwarded-Encrypted: i=1; AL+hErFcN01NV7ip2Z4P30LTEu+b9YtUdPidltnIG8xshr9+w8r5+Llmh+JsJ30jY+JlXsrl5WQXxc/3kP4QEawwdbjz@lists.infradead.org
X-Gm-Message-State: AB4q+uEyfHHdVnZ4xjQwb1eeBWRB9icPZex1GrgUEi0cekvTt1vYMfvV
	WyN8WXSQkE0ehdQh922Xu+cP3cgm4E8iqnEwhxIksq+8/U8zZ8t/jCOWtfPXTkUGLnQ=
X-Gm-Gg: AZFdTZdmLHEuLtEBJiegOzQIpTegnjupHxr1uzrE8y+Q/OGXd1s5eGiRYlg010Ih8Gq
	GOMRsxUL6A1O/D165G0TWHHrBbqkwrVNpR4taxjGgeRD5aYpFWxvP9suQ+NqGOx9wNGVIzdkRjP
	Zuxmfju1rXSFr4uFLFv+hFuwbISZJvCJidtXJRdYvJDP5/jLMtw3Tvh79s+9CzIsycFi9JRJNEH
	+cv3mFVl8bEx3XR5WOrjiqoBPleoJBc8g7PXFW+rp+UE0Ijm0LEkWVrNlyad08OuUAHIW7K2EYi
	pnpRLFFAX/XQqy5niKYeJ2ne/Jb4oIzJ4mYNBGhH3J5w9G7mMoOlYtWlWPeltuDeKAcBxZA/QFH
	ZjSoHAGAEKxQ+8SKLGSJVw74qMES84XnxT/DAVEDDcbsrTitHuz5lYE9WtZKQRu3uIJv9bqbFB8
	Hv2X009OIGPW4Nx3dIKzGRNkBsT0ycx3t1B/zkYSruCtWRNBOBsEA0yDzM9NH5zj//nYdcsnQAe
	L6PtLStAzAzHFEhc4Fp7+NDOwprGnMcAESNJ+DMgZU9XYXbPaZSoCHakN33EsTWae0VIMRQl1+4
	AiIxOAHEqAD1ZARMTmycghpeJhbUFRF20W9JtRSWpwx3LO7wyAWjxUCmbmx9WnM7Jtg3
X-Received: by 2002:a05:600c:628c:b0:4bd:88e5:58aa with SMTP id 5b1f17b1804b1-4bd9e0badd5mr28241565e9.15.1797504793610;
        Thu, 17 Dec 2026 02:53:13 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm14343606f8f.44.2026.12.17.02.53.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:53:13 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Subject: [PATCH 0/2] ASoC: meson: audin: extend register range to 1KB
Date: Thu, 17 Dec 2026 11:53:04 +0100
Message-Id: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABC/I2sC/yXMwQrCMBCE4Vcpe3YhWbQSX0U8xHSs6yHKri1C6
 bsb6/GDmX8hhymcTt1Chlldn7Uh7joq91xHsA7NJEH6KPHIeRq0stZiyA42jGzbTg5xLyGn1Id
 E7f4y3PSzpc+Xv326PlDevx6t6xchfQUGfAAAAA==
X-Change-ID: 20261217-audin-increase-reg-range-251420a99609
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1052; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=8jLdGN0gzRJyQE4xJ1bBlloN5oF9i9lNWcwSQuMPNzo=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNnK+0UtWYwuN56NcnbVuK5+I0Zx48LtGXnpOR8UD7iw/
 9rL4fS6o5SFQYyLQVZMkYVl+r3fBaVqD40TThbAzGFlAhnCwMUpABPZZsPwP/XpvL1RB5bpWjdz
 BofUTEpxX5Z7W/++yc2nC2omNrFvfsTIcO94AFP36fMzXI+GFUs92dsg8bJ73ZTcbqOd3RG+G6R
 6mQA=
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_025315_788679_E79631C3 
X-CRM114-Status: UNSURE (   9.63  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Following an offline discussion with Amlogic engineers, it turned out that
AUDIN actually takes the full 1KB range, not 0x148 as it was originally
proposed when AUDIN driver was introduced [1].

This work has been tested on 'broonie/for-7.5' because [1] has already
been merged there.

A big thanks to Martin for the help in gathering this information from
the Amlogic team.

[1] https://lore.kernel.org/all/20261018-audin-v5-0-4b8cc13a1b22@baylibre.com/

Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
Valerio Setti (2):
      ASoC: dt-bindings: amlogic,gxbb-audin: extend register range to 1KB
      ASoC: meson: audin: extend regmap range to 1KB

 Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml | 2 +-
 sound/soc/meson/audin.c                                         | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
---
base-commit: d4ca287397a87eed6b15ee2b744f647b927fffae
change-id: 20261217-audin-increase-reg-range-251420a99609

Best regards,
--  
Valerio Setti <vsetti@baylibre.com>


