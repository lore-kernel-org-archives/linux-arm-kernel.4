Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D216606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:22:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jwyOXtJR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FROfcn88
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X3PP2XLoHcSoSK8+w6q9I/8e0T5dlvDnBmYm0jnH/NI=; b=jwyOXtJRTgFE3H
	IguFylK4nzn/h+iB/J0ooC6dlGalchUKmTGhglwCNQSfNttN/FvK6+GOdjpuUbsFmFvSfWwsttUOg
	V+OT/C8HTQCNzBbJvlU44q3aKn9sEkj78uYYIc8BOsCOcbbtfKxZu9jQhvHbb2EYVHlGKnRXrxhiI
	QEhxytkp2JHU68cJpRHUe7DaYo6QM9vo4Mrj6k8CcZwaWvCpP555SswIaBP9HJnEh9I0JPM5IwcoR
	nr4YEy1qeD5Ad7BTBV87DCugBVMLBSmqlKbJc+jiaLapsn1Q4kVf7r/01ABgr/bvF4EMkYrNrRZaA
	YYsn+iVJd1lXR7taq6SA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf2F-0000000FTqS-0l7S;
	Thu, 10 Dec 2026 14:22:15 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1w-0000000FTP7-3RoU
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:22:02 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bc20334795so6560925e9.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912513; x=1797517313; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X3PP2XLoHcSoSK8+w6q9I/8e0T5dlvDnBmYm0jnH/NI=;
        b=FROfcn88SA0Py22bHaMoAVKw8P0xqeglvm4YMdWLwVuthGzd9f4b626snmLUdK0ROc
         Z59JCo6lI7irIWgzgZD3hG+pB7nHPjIkCwk0h3ptH8sbpj4Cr2X2XIXopej6+dhaf5Do
         SdsNsSKu5o8n/jt1gO9D0bOeTYU0hbUPhJDyCoadUevRcCW99j59UyZFsXXQ1XBbZ861
         f2Iy9h/zWjHrwoFZ4Iicmt2B1QDyD6ibpn1/CFvx0wPkRlWdzF+ZhzesWPWzzbOqcxVl
         E4tQxvV7x4tKV439zTw0zjfhHAyyXNZf+KH12eSTCuOlzTt2w5vXKwYk+BvBGzVzP1Yk
         INkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912513; x=1797517313;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X3PP2XLoHcSoSK8+w6q9I/8e0T5dlvDnBmYm0jnH/NI=;
        b=HG64kfpITXM9B3VNGee4EN0Vx1VNr6pypRSPm2ArKfRCvW9rrCVa42x9eUHAJMQA/8
         H8XWP5crK9yDNJjm0D1cdAALNRwxLZ3gkJmBX8IE6/J5lWf/PZP3FnJUuQRvff1dfPo6
         6EeIOldNXA5sneE48eRqqh+2/SnGPKNEg8mJPeh4mrceAqvvYN1HhNkvu4NuAA8t0QKj
         tiE9kNbiUTWpks9/++o5EwYEbvCOKtFJHKRS8wsxFgl92mDkJaTfKIVH5fdRkac+pHFG
         6r/op6CDVjz804jFoZ36chY5QDFroa8QztFfBkEo2/qSIW78ynsb7ok97nEsYbK38g40
         MQ0w==
X-Forwarded-Encrypted: i=1; AL+hErGY5GiV4adsiFzoCoNF+0g4zytTS/XVjr/oP1Jalg07yEtXbKzXbvfq4Hz48wfQT9U05w/pkaWHYDbNemFypfGe@lists.infradead.org
X-Gm-Message-State: APuU4Z8fwKrUZr2hq6+pzwGF9uPTDscDhXonvWMMS/Xk2wfAnbASV5bv
	EL3qaxO5akLVvjAE05pbz6mAGle8vfNfgJtc043+ukXxqYWzOLoLnwy6
X-Gm-Gg: AZFdTZfPZ1U9gAN+2wR5Bw2spd59zUaN3sO1W90wOMxI1biM0IAtISYPyeo6izoduwL
	QlX7GYgVid+jdemsyIP4cwZfoOdzWVvJIEnsI8cTFaS9COYIlHZW120K/iUUZcIrBIVBP0kINR6
	0pjnNaTB5jy1G/9q+4Nne5/YCEzPasOhbBcHL2I6oc06AdsUG16g5rPp/yUgsOSy9/l8r6S8qLH
	xI2xa4n/fwDCfo34hYi1YPViPQusPaGDlxh8U9VKN6ILgaQGCni+2OGm5M6/yFvix4tB9AbqtiS
	bOfkju04cgwZ14Kp39YaLWfG70SlkJJFr2S96GmvsF4Ys3vGA7xnrg89LW4bInMAoP2nIzqCFTx
	gRKEwkUDi0CXbKT4jjr5UdxTErlk6PpBwahN8yijpOoXdN4/FoWfG8RHHDdqmiICMyozjDN5F0O
	r/sHFCh1lans0yixXljLcJj8YrrsLKECZsAbUyOXiuDNisYWowqZup7OttD2jKOyAZVjeE5UY3Q
	ELtNLAUhnGNz05X87kXlp/mypi+k1eLidsuRMHxPwPWUynyC71m71CoF2ttTXJCaWO3gfikr7TC
	KLfMJWejFObh7eLbmDFiktq7D496BK31UGHWdfgej2M315utUHBw2NClltg8JD2P/L5e2YSI1vY
	D
X-Received: by 2002:a05:600c:3e0c:b0:4a1:813f:2a60 with SMTP id 5b1f17b1804b1-4bc0ed141aamr115134425e9.11.1796912513549;
        Thu, 10 Dec 2026 06:21:53 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:52 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:50 +0000
Subject: [PATCH v5 10/10] arm64: dts: qcom: Add Samsung Galaxy XR
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=8134;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=MUbN6TsYNMzwTU43dtqhIt9vDN94ULaGUwfoRoPWYc0=;
 b=MIyTb6zolMVE47x7R9ogGx/6m6CatRf9OBuKTLWQ7d1XKnbqLckFSkI7xriueZLNRcchU0/OB
 R4G9Io7rpqPDaeq6EaLBrRAANVRgvAjxrsRQeLLFTXZVdb4X4rfJj8U
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062157_245538_5869B345 
X-CRM114-Status: GOOD (  17.01  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the device tree for the Samsung Galaxy XR headset, which is based on
the Qualcomm Halliday SoC (SXR2250P).

Supported so far: the PMICs and their regulators, the power and volume
down keys, USB in high-speed peripheral mode and UFS storage.

The vendor firmware has separate device trees for rev22 and rev25.
They differ in hardware that is not described here yet: the display
panels, their supplies and the DMIC drive strength. So the two .dts
files only set the model and the compatible for now, and the rest is
in halliday-samsung-xrvst2.dtsi.

Tested on a headset with board id 24, which gets rev22. The rev25 one
is not tested on hardware.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |   2 +
 .../dts/qcom/halliday-samsung-xrvst2-rev22.dts     |  13 ++
 .../dts/qcom/halliday-samsung-xrvst2-rev25.dts     |  13 ++
 .../boot/dts/qcom/halliday-samsung-xrvst2.dtsi     | 214 +++++++++++++++++++++
 4 files changed, 242 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 5b99987ec2bb..b6851fd4c0dd 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -27,6 +27,8 @@ dtb-$(CONFIG_ARCH_QCOM)	+= glymur-hp-omnibook-ultra-kg0xxx.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-lenovo-yoga-slim7x.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-qcb.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= glymur-sip-crd.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= halliday-samsung-xrvst2-rev22.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= halliday-samsung-xrvst2-rev25.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-advantech-som-db5830.dtb
 
 hamoa-advantech-som-db5830-el2-dtbs	:= hamoa-advantech-som-db5830.dtb x1-el2.dtbo
diff --git a/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts
new file mode 100644
index 000000000000..10d34ed9b264
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts
@@ -0,0 +1,13 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
+ */
+
+/dts-v1/;
+
+#include "halliday-samsung-xrvst2.dtsi"
+
+/ {
+	model = "Samsung Galaxy XR (rev 22)";
+	compatible = "samsung,xrvst2-rev22", "samsung,xrvst2", "qcom,halliday";
+};
diff --git a/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev25.dts b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev25.dts
new file mode 100644
index 000000000000..0d022c2ec125
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev25.dts
@@ -0,0 +1,13 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
+ */
+
+/dts-v1/;
+
+#include "halliday-samsung-xrvst2.dtsi"
+
+/ {
+	model = "Samsung Galaxy XR (rev 25)";
+	compatible = "samsung,xrvst2-rev25", "samsung,xrvst2", "qcom,halliday";
+};
diff --git a/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2.dtsi b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2.dtsi
new file mode 100644
index 000000000000..cc225c78016d
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2.dtsi
@@ -0,0 +1,214 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
+ */
+
+#define PMK8550VE_SID 5
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+#include <dt-bindings/regulator/qcom,rpmh-regulator.h>
+
+#include "halliday.dtsi"
+#include "pm7550.dtsi"
+#include "pm8550ve.dtsi"
+#include "pm8550vs.dtsi"
+#include "pmk8550.dtsi"
+
+/delete-node/ &adsp_mem;
+/delete-node/ &cdsp_mem;
+/delete-node/ &video_mem;
+
+/ {
+	chassis-type = "headset";
+
+	reserved-memory {
+		video_mem: video-region@87c00000 {
+			reg = <0x0 0x87c00000 0x0 0x700000>;
+			no-map;
+		};
+
+		adsp_mem: adsp-region@88300000 {
+			reg = <0x0 0x88300000 0x0 0x3400000>;
+			no-map;
+		};
+
+		cdsp_mem: cdsp-region@8b700000 {
+			reg = <0x0 0x8b700000 0x0 0xf00000>;
+			no-map;
+		};
+
+		sec_xbl_ramdump_mem: sec-xbl-ramdump-region@a7d00000 {
+			reg = <0x0 0xa7d00000 0x0 0x300000>;
+			no-map;
+		};
+
+		uh_heap_mem: uh-heap-region@b0200000 {
+			reg = <0x0 0xb0200000 0x0 0x40000>;
+			no-map;
+		};
+
+		uh_guest_mem: uh-guest-region@b1000000 {
+			reg = <0x0 0xb1000000 0x0 0x1e00000>;
+			no-map;
+		};
+
+		splash_mem: splash-region@bfc00000 {
+			reg = <0x0 0xbfc00000 0x0 0x7e90000>;
+			no-map;
+		};
+
+		sec_debug_pool_mem: sec-debug-pool-region@800100000 {
+			reg = <0x8 0x00100000 0x0 0xff000>;
+			no-map;
+		};
+
+		sec_debug_log_mem: sec-debug-log-region@8001ff000 {
+			reg = <0x8 0x001ff000 0x0 0x901000>;
+			no-map;
+		};
+	};
+};
+
+&apps_rsc {
+	regulators-0 {
+		compatible = "qcom,pm7550-rpmh-regulators";
+		qcom,pmic-id = "b";
+
+		vreg_l1b_0p912: ldo1 {
+			regulator-name = "vreg_l1b_0p912";
+			regulator-min-microvolt = <912000>;
+			regulator-max-microvolt = <912000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l3b_1p2: ldo3 {
+			regulator-name = "vreg_l3b_1p2";
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l10b_1p8: ldo10 {
+			regulator-name = "vreg_l10b_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1800000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l13b_2p504: ldo13 {
+			regulator-name = "vreg_l13b_2p504";
+			regulator-min-microvolt = <2504000>;
+			regulator-max-microvolt = <2504000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l15b_3p072: ldo15 {
+			regulator-name = "vreg_l15b_3p072";
+			regulator-min-microvolt = <3072000>;
+			regulator-max-microvolt = <3072000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+
+	regulators-1 {
+		compatible = "qcom,pm8550vs-rpmh-regulators";
+		qcom,pmic-id = "c";
+
+		vreg_l2c_1p2: ldo2 {
+			regulator-name = "vreg_l2c_1p2";
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+
+	regulators-2 {
+		compatible = "qcom,pm8550vs-rpmh-regulators";
+		qcom,pmic-id = "d";
+
+		vreg_l1d_0p88: ldo1 {
+			regulator-name = "vreg_l1d_0p88";
+			regulator-min-microvolt = <880000>;
+			regulator-max-microvolt = <880000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+
+	regulators-3 {
+		compatible = "qcom,pm8550ve-rpmh-regulators";
+		qcom,pmic-id = "f";
+
+		vreg_l2f_0p88: ldo2 {
+			regulator-name = "vreg_l2f_0p88";
+			regulator-min-microvolt = <880000>;
+			regulator-max-microvolt = <880000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+};
+
+&gcc {
+	vdda-refgen-0p9-supply = <&vreg_l2f_0p88>;
+	vdda-refgen-1p2-supply = <&vreg_l2c_1p2>;
+};
+
+&pm8550vs_c {
+	status = "okay";
+};
+
+&pm8550vs_d {
+	status = "okay";
+};
+
+&pon_pwrkey {
+	status = "okay";
+};
+
+&pon_resin {
+	linux,code = <KEY_VOLUMEDOWN>;
+
+	status = "okay";
+};
+
+&sleep_clk {
+	clock-frequency = <32764>;
+};
+
+&ufs_mem_hc {
+	reset-gpios = <&tlmm 224 GPIO_ACTIVE_LOW>;
+
+	vcc-supply = <&vreg_l13b_2p504>;
+	vcc-max-microamp = <1300000>;
+	vccq-supply = <&vreg_l3b_1p2>;
+	vccq-max-microamp = <1200000>;
+
+	status = "okay";
+};
+
+&ufs_mem_phy {
+	vdda-phy-supply = <&vreg_l2f_0p88>;
+	vdda-pll-supply = <&vreg_l2c_1p2>;
+
+	status = "okay";
+};
+
+&usb_1 {
+	dr_mode = "peripheral";
+	maximum-speed = "high-speed";
+	qcom,select-utmi-as-pipe-clk;
+
+	status = "okay";
+};
+
+&usb_1_hsphy {
+	vdda-pll-supply = <&vreg_l1d_0p88>;
+	vdda18-supply = <&vreg_l10b_1p8>;
+	vdda33-supply = <&vreg_l15b_3p072>;
+
+	status = "okay";
+};
+
+&xo_board {
+	clock-frequency = <76800000>;
+};

-- 
2.56.1


