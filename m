Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F498606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 22:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JlB9kbBn;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E3HxnpHy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TG5tYtsC9MGhKLyVNM0aEiqJ/IS0lNn6VUAYu565lY0=; b=JlB9kbBnL0OnAc
	nmRxzu80E7WaM2JpiiUbxzXBgQ7cWcYDUV+wGDjOQ01GiZN9aXHpz6OWBXUuFI43jK0rGW1fJDls6
	cWgcavtLc5SWiYYtZcSTWOuZyeNIx2yESkzUqYZ14bmx9HAferYO5eaVEkNcGzg/JGsmizq2KX47F
	le5b/b+rke37mACMvAhQhs4iidJqBOQ276YwcUpmPUAM3NXik33LyEWUDKzclRGnEmEQyQILNnB69
	SxMaG0PdBjkrimUKv4So2LSGgA6NLw8d4RBZsEE3gV62J3GE/ZN2Ji2Hu5CA0sOHHOukR2djUYdS4
	3wLAKO+Kb1svOtIsIqVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK4E-00000000cq0-2DMj;
	Thu, 17 Dec 2026 22:35:19 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK3K-00000000c66-2EN4
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:34:25 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c553eed3da8so179776466b.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546861; x=1798151661; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TG5tYtsC9MGhKLyVNM0aEiqJ/IS0lNn6VUAYu565lY0=;
        b=E3HxnpHyJQOhz6TkwtwrdY30ejWZTWDVf2ksSmVuL815QSn2OiimC8MZN3+jpR6PGT
         aVLzE9aj9rsYsDza68A2JTzb5FOWCzKkeWiEMqjiuqqEPoDiWTkKRj0+S+Eu18p/GjXL
         5NPkFI+wSxkroUwfTFgFhulngQK1xFDs2agB2oP0mDvCbr9RE13lojgRD1BHIaPk9qih
         hyOb0fZzo6Wqqj/GrUcfcyJ+otDcY+zd+EnP1XAx9QmNT9fuNneCYosjiJ4gXSWdpiFz
         003KYEKBCbZQ7b+6drXcHoDAt3Y9wYAhm4Sl8jKe5NREVaejcikltnf4OOeJELhTGLtn
         Am5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546861; x=1798151661;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TG5tYtsC9MGhKLyVNM0aEiqJ/IS0lNn6VUAYu565lY0=;
        b=rroueZ5tAyIFDPGKzZRT3PKZl6CPwiWyf5BlySLGjQ+hlfCTv9RBps5w0OOoJiEetq
         CHsylpTTepFUnxroWaT2EzVvOnx6Em1DYr1tdkIXuOOSXmwznRWArp8H1HZ8CNdtyyZ9
         rybM4SPLAsnXTT5JJH3p9j0aORzz4yyKVHuKgezAP7OrFOV0T7Ug7KeRGPlQDiLPy7Ze
         vIhxQi1bTLxMLi7XMr2wgtFiABlZznvmas9BR0S2HnXIwM9Jr7EumI+tisW8Zo6wgZuV
         w/N0N3cEa2U5ParhmExTxS2ESrPX8+O0358qsiZxqmihxDx84fxBmXcvygun5+lmvTfD
         RBIA==
X-Forwarded-Encrypted: i=1; AL+hErHlZtqiWG9O/5kG/TYkA9y6a/PfNcmICfrEgN51l48mPPFr+UTKAH6aMzXwx4ENBgdMnDvziGhh6apnpuBFZplg@lists.infradead.org
X-Gm-Message-State: AB4q+uHI73pZ/LPamNBNLuqwuTqNKfcg2RLCIH5YiS9gOssHjqSbV5bf
	Af68mjKPZErKdLOVI/wlGbtVaTgvaxzhmK4Wg3huwPqlQVA0H75OvgukI62gzCti1xA=
X-Gm-Gg: AZFdTZcpt2uNOtMB8ehw+V3BQWcqgdOlGd8Zan5PgK+fMFGlcyqDCwAkD4Tr7K8FsBE
	lUvlWHCaNrbomvYVQi47aGFzOLITeR9/UIRMQLLI4eCb6o+i+fyxx7OLuP/8owgp62t+z3BzKWw
	9wgxFn7jyrTIGAxBKzLi+xCEpOdEpgEPjoUq2ZOk9mbgL7IsWLhmEE7cFflQNrKnyai3vc54PJJ
	KkJWqiFxjF0usELCqhVvbYjHulbiw5xVRGs1WW722yUsYELMBQ5m3MaljwQ3/ZpNjq9f5fG4vgr
	nO5nU2V91j3ZHNdV0ls6ZIAk6QSdHlBu5e6k9suHvEbuHr8v4dJEDOIm5ck0nv/sE8Brfasgbvq
	zrXbzbkAY+89nwKczT5etl+pRyUcqmIDiyoPVc1NMRNpG/eOitmHKSBFU9Myfqs9QB+ccnlpNbR
	zSHlqYltsaL6ImIK3CeLm7RmsZO9QHD8fu1X8Xo1AjbHvoNWdH6dvW11IovSomKEZPPIQFwaf1b
	zaRbuQtkEl2IBJxuRglLkcVZPNvcKVcrrgcQoldtI75Yvf2m53HuafDlTUTNbHj2zyi+zCTYnlZ
	7T3plWDH9W0fj/UdpYkenFNrifkxkpKYl9ZvXisEdD001ONxcgUPRw6McaILZs/4g67ew3hkRf6
	19SPRpLQdzA+Z3G0IcQ15tKiKEtxhZF3poTyXuRk=
X-Received: by 2002:a17:907:948e:b0:c55:a79d:3ffe with SMTP id a640c23a62f3a-c56a36db3bemr244543866b.27.1797546860886;
        Thu, 17 Dec 2026 14:34:20 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:20 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:17 +0000
Subject: [PATCH v2 16/18] arm64: dts: exynos: gs101-pixel-common: add
 s2mpg10 power hwmon
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-16-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_143423_640933_6FE827D0 
X-CRM114-Status: UNSURE (   9.45  )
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

Expose the primary subsystem and external power meter rails of the
S2MPG10 through hwmon so standard tools like lm-sensors can read them:
vdd_mif, vdd_cpucl2, vdd_cpucl1, vdd_cpucl0, vdd_int, vdd_tpu,
vsys_pwr_modem, and vsys_pwr_rffe.

Add an iio-hwmon node referencing the power and current channels of
those rails and the voltage channels of the external rails; the fuel
gauge already exposes battery voltage through hwmon. The power, current
and voltage of a rail carry the rail's label; lm-sensors shows them with
their units.

The S2MPG11 external sense rails differ between Oriole and Raven, so
each board defines its own iio-hwmon-s2mpg11 node.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../boot/dts/exynos/google/gs101-pixel-common.dtsi | 30 ++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
index e6d6e0c90bb6..775158855fec 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
@@ -65,6 +65,36 @@ button-vol-up {
 		};
 	};
 
+	iio-hwmon-s2mpg10 {
+		compatible = "iio-hwmon";
+		io-channels = /* vdd_mif */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK1>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK1>,
+			      /* vdd_cpucl2 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK2>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK2>,
+			      /* vdd_cpucl1 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK3>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK3>,
+			      /* vdd_cpucl0 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK4>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK4>,
+			      /* vdd_int */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK5>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK5>,
+			      /* vdd_tpu */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK10>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK10>,
+			      /* vsys_pwr_modem */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_EXT2>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT2>,
+			      <&s2mpg10_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT2>,
+			      /* vsys_pwr_rffe */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_EXT3>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT3>,
+			      <&s2mpg10_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT3>;
+	};
+
 	reboot-mode {
 		compatible = "nvmem-reboot-mode";
 		nvmem-cells = <&nvmem_reboot_mode>;

-- 
2.98.0.rc1.299.g237ac43ce3-goog


