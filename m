Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A957606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 20:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dDcI6bEU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMhHRYvD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iMtzLrrFF8SuFBDF8UGFewxQ/rEt1ynDAEQO/hGGOCk=; b=dDcI6bEU4xQQmpkh4sMmd+Sy42
	EDsLMIPGJTcBeeyNRp5zB0R4a931a9JpgzGBpcwhQkcR17Ii+RDLLrNn5QeS3KkskCmleYewzSuVD
	4RdZ8cPIzjhOWSsn0QpJqRf4UGabuqMMthze7hlzLzsAZuBymWYT90UaDPKWauzdqbbhwZ42Zhhdc
	t6OGl5Y/lLVdjXjAjmFCNM86D2F+jz/rZmunK9Xa4tEjuli4LRq9sV3afqOMPCk0bfW/B8dLnG0HO
	SBITe8/Qfv0o0V+2dNKPxc7YgGnZ4g2/SmA4YBz02uQeIl6RjDTsFf86QFKSEwMkrwxGeiyynj0Uj
	JQJC4znA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjhR-00000009AI0-0Qsa;
	Mon, 21 Dec 2026 20:09:37 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjgt-00000009A0V-3ahA
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 20:09:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4CE6A6225D;
	Mon, 21 Dec 2026 20:09:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797883743;
	b=QjNAdTca9Bj3yKSp6NjFfoEefOObMurXJJ1HZVYMmmjThfTtVflafhpMx1mqW6umA5Cg
	 phawB3+fsc/ca7bPC+YJ94hZLleCATK2+z4+8vJF+hsLbu5PSwzMNl9PgBh/c9DL6VONw
	 axTKpvCwyarwS5uAdcOu1j+moyVCLIfZBNnE1pUsE5mx0GpkYlFk8N3GOuVkDmbJqOKvJ
	 gF6tkeJlcF/dPwn/7QWUPtuBdkuI17kIN1Pm96UYhtFdZAPkEoTyLcuh+wSkEDc7dG6nZ
	 argLQjNi+iis9cnStPgBVnVSJ6ekmK9rH2bDFMQzPeO8hzKgQJCRqgwU8Ddn5OrgnPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797883743;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iMtzLrrFF8SuFBDF8UGFewxQ/rEt1ynDAEQO/hGGOCk=;
	b=v0v/UUime5ApmihQLS3VUpWl5hs67PCsYiov5J2VRIKVzBxrzh2mSEduWJRn3nA01uK4
	 xjtCaBfpXZ/5GiOzbtdtY83fUCfVw2h9ZNLkoQ/Ihw+BdFuPgWFMynr4u0emD+nA0rkko
	 2RQ8XOlHCmxehr/3QXTwjq9kJZKPTOrw+dFAxmCYQIIeQo6JluwBi96EW0zb9tR6SWHP+
	 nJpBp7ikykf/HmJMCWngAG4sn/9jzhQ6Z9vRJolaTlhz/90E1uJ23kJJT3x3S5KH33ng+
	 cfmwJZNj4WE98X3fp/bDOLPUynsh4agJRVcZOxtJbxxVWalO0WSXmtB+MmI4E2Qj2PA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3BAA21F000DA;
	Mon, 21 Dec 2026 20:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883742;
	bh=iMtzLrrFF8SuFBDF8UGFewxQ/rEt1ynDAEQO/hGGOCk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZMhHRYvDyX3ClAIyRFiO8+irKoEvQ/L1sqFyEgVRRZPnE5qu+4OVzRg7b1mwi1rEz
	 WOv99w1SQDyijRvc600NWL8lO9XTsHJ5IFT8/cC/OHtFSeqAq8CjPAGXPhCUh6wTgb
	 mOot+B+bdEmBf1TC5d6JQxi9yqwrv0BzQFDoC9K0ktC3dOidSZvEoR1fQp+gsSIaf7
	 oNiBJJF8cQ2T6PjiJdyTxx53NpeEyIu0ka1aoX9ANl60+dWhQ4iCt29BOX86W/f7Ge
	 Dv1WzMPT4kH+2qLCEktAq5L+lZcPlOgfFpBaH2GUStFPaY46a+V2fjlZqiHJzIPzmg
	 yfruC2C6kU/0w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 955885644B;
	Mon, 21 Dec 2026 20:09:01 +0000 (UTC)
From: Aiden Isik via B4 Relay <devnull+aidenisik.member.fsf.org@kernel.org>
Date: Mon, 21 Dec 2026 20:08:59 +0000
Subject: [PATCH v4 5/5] arm64: dts: exynos: Add initial support for Samsung
 Galaxy Watch FE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-for-next-lucky7-v4-5-53db140646c2@member.fsf.org>
References: <20261221-for-next-lucky7-v4-0-53db140646c2@member.fsf.org>
In-Reply-To: <20261221-for-next-lucky7-v4-0-53db140646c2@member.fsf.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Aiden Isik <aidenisik@member.fsf.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5339;
 i=aidenisik@member.fsf.org; h=from:subject:message-id;
 bh=P9WNlO0F3JEY2qRk5rECVUxt/g5yeZvxXY4nsVK6Lzg=;
 b=owEBiQJ2/ZANAwAIAUknAbLEetfrAcsmYgBrKYdb8A4nwfg4/EegJmf/atNnyrSBkUqucacAR
 qC8/vBEXXmJAk8EAAEIADkWIQSDy8UkXGpc3JNbEaVJJwGyxHrX6wUCaymHWxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQSScBssR61+uK0g/8DZf9IsRUsQ5cFxMIP3L+BCTWVY6ZfME
 5LCMDSLu5EEZ8LpqDXqCuwhOs+miDL0ZCroqdwA2ga3oOYkjnDwpTsQ+fYlIj3U2BbfCzBPiZQo
 B3tZirJDN3O03i53OwPphHx7igtLXR6180hV2VtC8saBGGK3YOGdIl6LkCc10MAoCtM96ELF8NM
 RuwH0aoZ8uwG4+R8kGOO0L6v+coxn/rwLKiONlbBRyLEhvLmUzFDv9jxW2W+1HUSCU+xGXg0XPg
 29y/5UB11uQdvSzexnyDx3JsdMKEWklifko8Kne5X2cmLGnIBvjrJaUZw5Uae8OgV/xHw1WXamV
 c2TyIcWZv8zuBmgP2D8IGE4u6sxvW2OX8FTTlnPOXNVjY89ky2Yx9QcX4vXCBNeLkUIGUguZ3dn
 pZgg5c/124MdJju0oufN++aQTIMkp/smQjqjaB1/ncgZbVUWoDj8zkGYhnzw21sCB7o9ixxV7YL
 OVVKf8MVSAUYZ0CFKF60UxxL8ot4lAlbyexpxL7ijeTm9n2a1Jy4qEFrtSmYbd9gEAkUX5zGqnS
 Y740DnjZw0oZiAv7vAKX6cB4QBNzgjStULwu25Kgn6aFuhJ3147f8gmrvY7MY64+cKG86I929pf
 XcuoPJcqi5c21pxsLTv9hc4gQgzaIm8xTR6zcZwLMRRaH9bg15aw=
X-Developer-Key: i=aidenisik@member.fsf.org; a=openpgp;
 fpr=83CBC5245C6A5CDC935B11A5492701B2C47AD7EB
X-Endpoint-Received: by B4 Relay for aidenisik@member.fsf.org/default with
 auth_id=956
X-Original-From: Aiden Isik <aidenisik@member.fsf.org>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: aidenisik@member.fsf.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aiden Isik <aidenisik@member.fsf.org>

The Samsung Galaxy Watch FE (SM-R861/SM-R866), codenamed lucky7, is a
smartwatch developed by Samsung and released in 2024. It has 1.5GiB RAM,
16GiB of eMMC storage, an Exynos5515 (W920) SoC, and a 396x396 display.

Support for the following is added by this device tree:
- Bootloader framebuffer
- Memory

Signed-off-by: Aiden Isik <aidenisik@member.fsf.org>
---
 arch/arm64/boot/dts/exynos/Makefile              |   1 +
 arch/arm64/boot/dts/exynos/exynos5515-lucky7.dts | 215 +++++++++++++++++++++++
 2 files changed, 216 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/Makefile b/arch/arm64/boot/dts/exynos/Makefile
index 7534b773d28f..3ff3c643fc5c 100644
--- a/arch/arm64/boot/dts/exynos/Makefile
+++ b/arch/arm64/boot/dts/exynos/Makefile
@@ -6,6 +6,7 @@ dtb-$(CONFIG_ARCH_EXYNOS) += \
 	exynos2200-g0s.dtb		\
 	exynos5433-tm2.dtb		\
 	exynos5433-tm2e.dtb		\
+	exynos5515-lucky7.dtb		\
 	exynos7-espresso.dtb		\
 	exynos7870-a2corelte.dtb	\
 	exynos7870-j5y17lte.dtb		\
diff --git a/arch/arm64/boot/dts/exynos/exynos5515-lucky7.dts b/arch/arm64/boot/dts/exynos/exynos5515-lucky7.dts
new file mode 100644
index 000000000000..0193a5d99f5c
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/exynos5515-lucky7.dts
@@ -0,0 +1,215 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Samsung Galaxy Watch FE (lucky7/SM-R861/SM-R866) device tree source
+ *
+ * Copyright (c) 2026 Aiden Isik <aidenisik+git@member.fsf.org>
+ */
+
+/dts-v1/;
+#include "exynos5515.dtsi"
+
+/ {
+	compatible = "samsung,lucky7", "samsung,exynos5515";
+	chassis-type = "watch";
+	model = "Samsung Galaxy Watch FE (SM-R861/SM-R866)";
+
+	chosen {
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <1>;
+
+		framebuffer@9e0cf000 {
+			compatible = "simple-framebuffer";
+			reg = <0x0 0x9e0cf000 (396 * 396 * 4)>;
+			format = "a8r8g8b8";
+			height = <396>;
+			stride = <(396 * 4)>;
+			width = <396>;
+		};
+	};
+
+	memory@80000000 {
+		device_type = "memory";
+		reg = <0x0 0x80000000 0x3ea00000>,
+		      <0x0 0xc0000000 0x20000000>;
+	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <1>;
+
+		/*
+		 * Some of these misc-rmem regions belong to memory-mapped
+		 * devices, and will be assigned to drivers as support
+		 * is added.
+		 *
+		 * Other regions belong to the TrustZone firmware and should
+		 * never be touched.
+		 */
+		misc-rmem@87000000 {
+			reg = <0x0 0x87000000 0x200000>;
+			no-map;
+		};
+
+		misc-rmem@87fff000 {
+			reg = <0x0 0x87fff000 0x1000>;
+			no-map;
+		};
+
+		misc-rmem@8a000000 {
+			reg = <0x0 0x8a000000 0x31000>;
+			no-map;
+		};
+
+		misc-rmem@8d800000 {
+			reg = <0x0 0x8d800000 0x180000>;
+			no-map;
+		};
+
+		misc-rmem@8ffff000 {
+			reg = <0x0 0x8ffff000 0x33000>;
+			no-map;
+		};
+
+		misc-rmem@90100000 {
+			reg = <0x0 0x90100000 0x200000>;
+			no-map;
+		};
+
+		misc-rmem@98a00000 {
+			reg = <0x0 0x98a00000 0x600000>;
+			no-map;
+		};
+
+		misc-rmem@9a000000 {
+			reg = <0x0 0x9a000000 0xc00000>;
+			no-map;
+		};
+
+		misc-rmem@9b000000 {
+			reg = <0x0 0x9b000000 0x400000>;
+			no-map;
+		};
+
+		misc-rmem@9bd00000 {
+			reg = <0x0 0x9bd00000 0x208000>;
+			no-map;
+		};
+
+		misc-rmem@9c000000 {
+			reg = <0x0 0x9c000000 0x20000>;
+			no-map;
+		};
+
+		framebuffer@9e0cf000 {
+			/*
+			 * Reserve up to the end of the final page of the
+			 * framebuffer region, to prevent memory aliasing.
+			 *
+			 * size: align((396 * 396 * 4), 0x1000)
+			 */
+			reg = <0x0 0x9e0cf000 0x9a000>;
+			no-map;
+		};
+
+		misc-rmem@a0000000 {
+			reg = <0x0 0xa0000000 0x10000>;
+			no-map;
+		};
+
+		misc-rmem@a0010000 {
+			reg = <0x0 0xa0010000 0x400000>;
+			no-map;
+		};
+
+		misc-rmem@a0510000 {
+			reg = <0x0 0xa0510000 0x1000>;
+			no-map;
+		};
+
+		misc-rmem@a0900000 {
+			reg = <0x0 0xa0900000 0x2000>;
+			no-map;
+		};
+
+		misc-rmem@a0902000 {
+			reg = <0x0 0xa0902000 0x1000>;
+			no-map;
+		};
+
+		misc-rmem@a0910000 {
+			reg = <0x0 0xa0910000 0x3c000>;
+			no-map;
+		};
+
+		misc-rmem@b0000000 {
+			reg = <0x0 0xb0000000 0x200000>;
+			no-map;
+		};
+
+		misc-rmem@b1000000 {
+			reg = <0x0 0xb1000000 0x200000>;
+			no-map;
+		};
+
+		misc-rmem@bbfff000 {
+			reg = <0x0 0xbbfff000 0x1000000>;
+			no-map;
+		};
+
+		misc-rmem@bcfff000 {
+			reg = <0x0 0xbcfff000 0x1000>;
+			no-map;
+		};
+
+		misc-rmem@bd430000 {
+			reg = <0x0 0xbd430000 0x1250000>;
+			no-map;
+		};
+
+		misc-rmem@d0000000 {
+			reg = <0x0 0xd0000000 0x5d00000>;
+			no-map;
+		};
+
+		misc-rmem@dc444000 {
+			reg = <0x0 0xdc444000 0x2bbc000>;
+			no-map;
+		};
+
+		misc-rmem@df005000 {
+			reg = <0x0 0xdf005000 0x1000>;
+			no-map;
+		};
+
+		misc-rmem@df008000 {
+			reg = <0x0 0xdf008000 0x1000>;
+			no-map;
+		};
+
+		misc-rmem@df009000 {
+			reg = <0x0 0xdf009000 0x12000>;
+			no-map;
+		};
+
+		misc-rmem@df01b000 {
+			reg = <0x0 0xdf01b000 0x21000>;
+			no-map;
+		};
+
+		misc-rmem@df03c000 {
+			reg = <0x0 0xdf03c000 0x1000>;
+			no-map;
+		};
+
+		misc-rmem@df03d000 {
+			reg = <0x0 0xdf03d000 0xfc3000>;
+			no-map;
+		};
+	};
+};
+
+&oscclk {
+	clock-frequency = <26000000>;
+};

-- 
2.55.0



