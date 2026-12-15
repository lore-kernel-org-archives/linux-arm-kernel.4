Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60972606A321
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 15:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4X66ATLE;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hAS7xQXN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7QR4uxRdLOMu+QHIaYntREjWFu8OGBMPIWmZaM078Ok=; b=4X66ATLEu2yRu/
	q0j10hUrbDkOHzLz/ON55+1FjHpSsYne2OlZSxNZfGIhoTJT4j+h/nub/t3cfADsttJGDkIM5PPv8
	m+A98vHYmFQpJ5U2bEUPXun2bq19Cu+vmxELRYPsl3PEm9WML3AGuVObjP+C2HfCCq3BdraFYag1u
	jJVmTkNrP7rOHSWYlolgAOGm++p1WZnIksvCECFhGZynhEWf+kMeJuAuOKhAfJSiC+L2ODJtefZZP
	3DBj1Io5DOG/nFYJaIFJGYDv8Z+I4BIy9J//XQYlGkg6WQeGrEFgcxsaZ9pPR4HS8tdt8EKkNpZWL
	xFBXUNAkqwxTlnnJdKaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUhz-0000000B33l-1lAp;
	Tue, 15 Dec 2026 15:44:55 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUhd-0000000B2pQ-2wIE
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 15:44:35 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c566b9e2899so28648466b.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 07:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349471; x=1797954271; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7QR4uxRdLOMu+QHIaYntREjWFu8OGBMPIWmZaM078Ok=;
        b=hAS7xQXNwcCONwZwKNSNv1d/xCllu6Ww4EnAEP68xYzgfmYI4uwoEubNY6uVcHvlbb
         X7OQsIg50m0EkFFAylk8aQgPIxXA+HpFH1j3fWnqeu1fXBQFyMSUWA8+p1uOy9R1GeTu
         +pa29ygo8SsiMmv4NBEJNZR8+YsuqwYblfVGfRmeVdDT7Re2Dl9r8AN9v58nFdwm0Ycm
         D3nMwyExYx3jwWuTUoFWVGrpVf8HfJVa0SdWP30OX5cF96V4g7FYsQuqxsK+u2Js2rwE
         X/7H/o9yOzeMYNmY6F6AUfP+gLcUsQjaz3nDHYpOuTj2+abG+Qf856duSkM4NUm9BVPF
         1s1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349471; x=1797954271;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7QR4uxRdLOMu+QHIaYntREjWFu8OGBMPIWmZaM078Ok=;
        b=DkZCWC9KjNXrO7tAxyiVzvFsBYm3tcOFNnZSYJ9mx1vmlwbDF7KJHZ2MRlELxuxToH
         q7UY0u/7PpgfBNxg17rCs2/4sPGG5XyWjsI2FQyZ3qEDHUSLMfwlCAHQeGl8ZXn7qx16
         +S4nz8jhx2cAreYIoRUEjxIfMDqAorW0EiqwxxF1avTwFPDA6sJA5oh6AMk0DwoKr9lR
         3Ps9nwfpLtcsAqzPvcyRsvYtuHGLsV6g3ahewYHPPmEKRTAIcmXz6lPGHWOPjFJ33axq
         61W5L3tdIR9PxJDjfOKzQdXoKArYpee9zbZ1jY9xC8rp7L/Rc6yKfKNQloUcJJLO9QQq
         uAHA==
X-Forwarded-Encrypted: i=1; AL+hErFfit7M1H16Oh0J5O+5FcZQcTxngoEmVp6gOFq3JPs9DZY6zbzjT1Lk0viU+EqSj64meVIa39yafYMkFLQAS6lh@lists.infradead.org
X-Gm-Message-State: AB4q+uFD4oh1K2Mvjb+NpYjoN+hd3MvZu5zzYnPdpFTxXQA8QH4Ggu+9
	Km2qFm/SVn1QYIKX7dis9lZf3s4ppZd2aIqQKmmYj4as7pch9qc3BCLcRUw+NSrIsQc=
X-Gm-Gg: AZFdTZeMg8YlxwTDebh33DhlNEjSvO9yyJBp6xot9dX+TZ60PXYtvxqavkrwr5iRbOe
	LyloVgFX4snJqskZ2Evr9fnvgd3aESWbGG3xF5b3Q/zfyVhjiqUI6C+K3KRW3MSS7o04XGm4K0g
	bu0nlKCGOpCV5u1YVMVCx+IDUCuIGWQaFAR0HfUUK9WBXoPLSxm2Yss+LIbGMenjbRJOrZIdbyt
	+OfqUKEZlkpZ7XZ8KqwuIm8UR8nIFii5Pn2a1UkOzxgM5LlZGl/qBfq02WUHadR+aWIg+OumL+p
	cnDNqav8Vs+Cj+JxgFKnTskLJFGefFWK3+l3Qhbx/+OCjn53HQTKWBq9T7BmheoTf9YiANx6PxQ
	+uuNAzfIBc73LNmz0fbysmoByGf8ImgMC3wUXsbIX/5Sr1o0H89eFjhyTGj278M50ETGpP6hMj/
	wyaih7VJmqUpEeyrqfdBSWZAXAnW4QCT+ay1nFyXKFdi3FhW/xI2C22zQTpFaZg7BmHSodXTD5Z
	2O66NgNNUicj3kun21kKo+yNAYocmHx7Mw4kiWaGaC5Ci5rRnSnjkJoQNzRKwI8eOWF9k2ltZHU
	m56ncWco28S0WePSftBtc8Noh0e0n0wI43M7XNGgNDHdpQyF3RJLndm3nXRPvWDs58d5/eT0DdW
	7rCRoiSp7L4a4o/MTdJnnK+ViyT6Wt+xyegH+ywER
X-Received: by 2002:a17:906:4796:b0:c52:1b7a:5e5a with SMTP id a640c23a62f3a-c564afe44c2mr236104966b.5.1797349471551;
        Tue, 15 Dec 2026 07:44:31 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:31 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:21 +0000
Subject: [PATCH 11/11] arm64: dts: exynos: gs101-raven: add power meter and
 hwmon
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-s2mpg1x-odpm-v1-11-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_074433_900236_A01E3624 
X-CRM114-Status: UNSURE (   9.51  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Raven uses two board-specific S2MPG11 LDOs for UWB (ldo4s as vdd2_uwb
and ldo14s as vdd3_uwb) and leaves external sense input VSEN5
unconnected.

Label the two UWB LDOs in the S2MPG11 power-monitor node and add
Raven's iio-hwmon-s2mpg11 node exposing vdd_g3d, vdd2h_mem, vddq_mem,
vdd_aoc, vdd2l_mem, vdd_aoc_ret, and vsys_pwr_display.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-raven.dts | 38 +++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts b/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
index 7c4273796a22..d2ecaeac3e52 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
+++ b/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
@@ -13,6 +13,32 @@
 / {
 	model = "Raven";
 	compatible = "google,gs101-raven", "google,gs101";
+
+	iio-hwmon-s2mpg11 {
+		compatible = "iio-hwmon";
+		io-channels = /* vdd_g3d */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK2>,
+			      /* vdd2h_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK4>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK4>,
+			      /* vddq_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK5>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK5>,
+			      /* vdd_aoc */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK9>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK9>,
+			      /* vdd2l_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK10>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK10>,
+			      /* vdd_aoc_ret */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_LDO2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_LDO2>,
+			      /* vsys_pwr_display */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_EXT1>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT1>,
+			      <&s2mpg11_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT1>;
+	};
 };
 
 &acpm_ipc {
@@ -47,3 +73,15 @@ &framebuffer0 {
 
 	status = "okay";
 };
+
+&s2mpg11_meter {
+	channel@14 {
+		reg = <S2MPG10_METER_LDO4>;
+		label = "vdd2_uwb";
+	};
+
+	channel@1e {
+		reg = <S2MPG10_METER_LDO14>;
+		label = "vdd3_uwb";
+	};
+};

-- 
2.56.1.987.g2ec0ab4260-goog


