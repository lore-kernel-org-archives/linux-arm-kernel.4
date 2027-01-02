Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 247B9606A684
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 14:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cNzKEUWt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0gY1v3sW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lVRlgBMD5Uc23BeS4A1mYhxDcN/+A94Pj6S1WsIryk4=; b=cNzKEUWtxZqdyU
	nedG5LCLzro0fbp4xyv56SKi4nyp/ivTAjgVa/8AIbuZnFslJQCeyd9vOZJ3sZnp02nq6j1Qix6uK
	XQ+dLF5CYw3iun1F02pRGIRPhWU4q/cINMdxyvhEYAPH0MQRZhnUpQBpd9IscsdHCUti0Fxl7/Am0
	EMpknrrk6oKwrd8wsqA6qP7ofSY8HmPP47phgbtvO/+aBooREeIPli/67G0BHM0a9Bhpl1V3b8eeN
	cXpG5lf205CdIumu7cFikFo9PjN7U39GzC/WCdqpMpo0VM92BiIHFLe1xQ/64SpXqhRjpMDPMNfwu
	jbTCwyPKckz27BX95cHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk0BM-00000002dqU-077T;
	Sat, 02 Jan 2027 14:34:08 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk0BJ-00000002dmD-0qD9
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 14:34:06 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bf5539cb79so918245e9.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 06:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798900443; x=1799505243; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lVRlgBMD5Uc23BeS4A1mYhxDcN/+A94Pj6S1WsIryk4=;
        b=0gY1v3sWvVbW+ppybCXJBpMTQX2rqhwCRLfD/5T+QrE2DK3i6G/mn8DAmNng9X0sKO
         wHseexq/C9bn4XQMlEPllbJ1N5q+sMPbqNJ1jllpSg7DJEnDMNsIKf9b8DoX1weyEsg9
         ASRTyZ6W24ibCWbNLlKEpN3AI+NSildLESbHCegDnCTBET+4z1+goSKBB/Nm/Qfj3A6z
         M+JU/hJNeZ5+efvuiHXT+TX1LwQhZT7NYbW96uvkla4vVnjikNv6pZRmuNK2mkOLFMvn
         6RVTJSkJa//QVUCI6WJLO5y6gG4w8njP6eUsiJwfe3Gr46/y3NjxWxqZ1tJVqJHwxuDr
         eBeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798900443; x=1799505243;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lVRlgBMD5Uc23BeS4A1mYhxDcN/+A94Pj6S1WsIryk4=;
        b=WqyFhEsLZXcji8bPG+JRp/9TPQNbVRDS4E/mTuLpehTy6I45+5sVoANvht7UsNm1Jw
         o0chMk8caRKoFviWEd2zV6Wt5/s5DLZCq6JDByhljdtp+qujXPtpev6q37g1N3KJrtl1
         NHdjr75FNu/zj3XlvcM0X/rXu+/mvtN4eK0XhDN9BK4a+WwePt3wVXkKv7bg0YrW5n40
         V0U/Y4FKg1dEmhp/1YrKXMZRKNKxy1gXFABCwPHNeCAqMo6WauW7ZMVrnz9cPkCydDz4
         kbtHiMEyVekGsKPQBnFGe0vX/e97aoPK45c22api0tx1TFrjsWTwNhFSAhmi0ItcNCa0
         ae/w==
X-Forwarded-Encrypted: i=1; AL+hErEDl/gu9WOpXwEWon2NRVev5gP+ilMUEmo8GmGn31cHvk8nMpJhYcyhj5UFmLMSVMNsdAG0fenQu22028esMMe+@lists.infradead.org
X-Gm-Message-State: AB4q+uFvcU6JUJyaF/51Iglom4Hhq3rCiEOOT2Oa4nQMg1e+JKQyAif0
	iVkQyO215STXOQHgBMdzyOf2iRI5RdNnZbzM5pzfRf6X8eahvfke5JS+
X-Gm-Gg: AZFdTZdl1kZebAs3XK+8/Aaq9WKzXJ4mrQafKUs5USifc7+GIZAvz/TthiIjYUaSsTt
	VpyYUD0Q/8GhFFYTocm5g54F6yGqaO0LvoOQ+T+YPYP2U0LRxva2usZg9PEINi7isg8DEvKSCRp
	4rQKR2B+MWd06MDk++sjv+ZwEV+z3DKIy3MwAWapwhhlo4fzQbr8Ygnzx3BG+6DLu0YMtPYwNCy
	YjRdy7Nlb57eYFiaRg8Zut+BLR+8hZeesppf+DAR5bfOHphw+6e3bj88U0P/m1d583hWZMlRh78
	QOkNFW3r4EOQGItjgWtvbUPNU2FAzc3QT0scevoVqmMxKiftbTElCLIvr22Knl7hD+knQ77EEko
	lZ5rJmkTR2UACna4Z96/lncPHSqsWefp06YUPPneGR+qTjrRUQobuk2K8+7+UBm9FEeLyVvJ4jl
	3/9XlZs80AVw5ljJjUd3QOgzanGexzkZgpbQuM4nKGVPiAZYaovMo0d9NFp40mKSFIq8gKxDWB5
	GMiaX+gL/pofVNZbnPYVYjHkwycRydgDBejJ9W18x4qwS2sfL27lpceOfyUfsChpgZM6kRJTALt
	D+hqdQutH93ebL7iAU9Udz5OcgB/4Pi85JF4bI6+5+wxh+zv
X-Received: by 2002:a05:600c:4ecc:b0:4bd:b9c9:557 with SMTP id 5b1f17b1804b1-4bdcf8d71damr535227145e9.23.1798900443070;
        Sat, 02 Jan 2027 06:34:03 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm916980685e9.7.2027.01.02.06.34.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:34:01 -0800 (PST)
From: Jose Manuel Delgado <jomadeto@gmail.com>
Date: Sat, 02 Jan 2027 15:33:47 +0100
Subject: [PATCH v6 3/3] arm64: dts: amlogic: add Magicsee C400 Plus
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-magicsee-c400-plus-v6-3-e090d6a74d53@gmail.com>
References: <20270102-magicsee-c400-plus-v6-0-e090d6a74d53@gmail.com>
In-Reply-To: <20270102-magicsee-c400-plus-v6-0-e090d6a74d53@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Jose Manuel Delgado <jomadeto@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798900436; l=2583;
 i=jomadeto@gmail.com; s=20270102; h=from:subject:message-id;
 bh=axfgBl7Yr3Ua3sgVZQXRLNGzsqtoARCLNUpNt5rDeG4=;
 b=4lNfIMzgB/G7v356+SBsVNMwb6iDsNfM0w8JRO9N8qs78R8RqDgT9ddITymRaoC6Fwj8rj5/D
 YbuWd/f9IkGDy/AwFsp3jKEpVp6oUbnlnjXoX8BvToUWP5EzI34ZfBH
X-Developer-Key: i=jomadeto@gmail.com; a=ed25519;
 pk=6rbeOYZ5L5xTv+UcgGvzqAev1CQDmqqEb+7hwO9nPJ4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_063405_423007_39EE93F1 
X-CRM114-Status: GOOD (  15.67  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add device tree for the Magicsee C400 Plus, an Amlogic S912 (GXM)
based TV box.

- Ethernet uses the internal PHY in RMII mode.
- The SD card detect GPIO is unreliable (electrical noise on the CD
  signal), so broken-cd is used to poll for card presence instead
  of relying on hotplug detection.
- Bluetooth (QCA9377) is attached to UART_A with RTS/CTS.

Signed-off-by: Jose Manuel Delgado <jomadeto@gmail.com>
---
 arch/arm64/boot/dts/amlogic/Makefile               |  1 +
 .../dts/amlogic/meson-gxm-magicsee-c400-plus.dts   | 40 ++++++++++++++++++++++
 2 files changed, 41 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/Makefile b/arch/arm64/boot/dts/amlogic/Makefile
index 369c435f03d8..18feee7a4d68 100644
--- a/arch/arm64/boot/dts/amlogic/Makefile
+++ b/arch/arm64/boot/dts/amlogic/Makefile
@@ -76,6 +76,7 @@ dtb-$(CONFIG_ARCH_MESON) += meson-gxlx-s905l-p271.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxlx-s905l-xiaomi-mibox4.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-gt1-ultimate.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-khadas-vim2.dtb
+dtb-$(CONFIG_ARCH_MESON) += meson-gxm-magicsee-c400-plus.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-mecool-kiii-pro.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-minix-neo-u9h.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-nexbox-a1.dtb
diff --git a/arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts b/arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts
new file mode 100644
index 000000000000..bad9e112975d
--- /dev/null
+++ b/arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts
@@ -0,0 +1,40 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/dts-v1/;
+
+#include "meson-gxm.dtsi"
+#include "meson-gx-p23x-q20x.dtsi"
+#include <dt-bindings/gpio/gpio.h>
+
+/ {
+	compatible = "magicsee,c400-plus", "amlogic,s912", "amlogic,meson-gxm";
+	model = "Magicsee C400 Plus";
+};
+
+&ethmac {
+	phy-mode = "rmii";
+	phy-handle = <&internal_phy>;
+};
+
+&sd_emmc_b {
+	/delete-property/ cd-gpios;
+	/*
+	 * The card-detect GPIO is unreliable on this board (electrical noise
+	 * on the CD signal causes the card to be missed at boot), so poll for
+	 * card presence instead of relying on hotplug detection.
+	 */
+	broken-cd;
+};
+
+&uart_A {
+	status = "okay";
+	pinctrl-0 = <&uart_a_pins>, <&uart_a_cts_rts_pins>;
+	pinctrl-names = "default";
+	uart-has-rtscts;
+
+	bluetooth {
+		compatible = "qcom,qca9377-bt";
+		enable-gpios = <&gpio GPIOX_17 GPIO_ACTIVE_HIGH>;
+		max-speed = <2000000>;
+		clocks = <&wifi32k>;
+	};
+};

-- 
2.98.0


