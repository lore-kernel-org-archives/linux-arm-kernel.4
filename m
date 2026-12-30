Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C867606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 08:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=07/oa/Ki;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbJwH/zO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hatxQBx+wWupw1FVr/uPi1oM1pNwLw7o8VKi8OwBLwQ=; b=07/oa/KiTOspsl
	DOOZ3Pc3hQrb3MQEXh6HHmC8CMHWvspGFwdXLAwSpasM2KeDsGkX15fQIWIy6sxlwlQRz5Xrhgk9M
	xPl1BkMvImnDQCIQ8rc+EZQ+zOm2uMMpxiySDi74I3ZeXM+8m3222+wCT1tjuzfZdGZ3T5WkaDWCJ
	fabfm77rWKm9TYm6MwxMKrOJf54pwYeyUIO6GuJutTtmKsQ9a+tbBfn5EqXhZBFGR+eKrc0Zx83aV
	QhaT5x1vB7VFn3ZU2x0QEy1ubOmAAaHjPNS92VoBUOssF6xl3lhhQqJovYMhGm4Mf9XEx35xHSg7h
	NnSEoDLDxsv6R8GNbUeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioyU-00000005CGy-20ve;
	Wed, 30 Dec 2026 08:23:58 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioyK-00000005CAp-1aPI
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 08:23:50 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso49607105e9.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 00:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619026; x=1799223826; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hatxQBx+wWupw1FVr/uPi1oM1pNwLw7o8VKi8OwBLwQ=;
        b=QbJwH/zOCoJZ9ZjgRQ7oUFdF7MRkAKh4dNbLzHsOrwq6uMVv9qswCPqNeS0ULzeZaZ
         OTBnQD4CwEUzm+sdKpKJMNEeMkjHZXpt/FBizVNpgLzEd8rLEj03Xoz+Q8VGf85h/yYF
         NVDI3NmH4oAKD8ZiOqI0UQCOuNrM8egC9vPx43qp9nAjRRxvgkZf1nP/+k3l879jE/Hi
         EL+771NCunQIp12RxG8jqg0ndhWYi1HZSbXsfs7QMGuj8xsEwkMALT6SAd1Y1mrzpl+e
         JYXAMoFHZq8zbnHWxaPY9iEyWglcM53ON4cZnXjHgBk97k+sELe2bOenTp0/7k+hpNw3
         nG5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619026; x=1799223826;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hatxQBx+wWupw1FVr/uPi1oM1pNwLw7o8VKi8OwBLwQ=;
        b=N5mfRa+cyOvTShDnAaGMweJPmWWkJ347MDAEHNuZyEpER2nN46IX92+solTctPq8KJ
         ImDFfuI6T4fWYaptstSnfmlKIKdE09HYW/tE2VP+Gpey5X301qF9bwXSc93Ss/dxErkV
         GMh9UsXoothLEQXopChSdWS2XUyJAOJtHxpdb50gdXJSm65alJ4M3w6IPMfIuA/S9InU
         QeUxcpVnfSKwfvwMdGMlvmMZM51wYD91bHcE/GUVBLU/Orfk5ejCXFPdGrA0oH0xFkrF
         RpgWM96LYX9z/bEZCiYTBHH+/jGTz7gkJ2pMyJpWENLek1W3HNlQk1cH3uyKHTP3d/O4
         K34w==
X-Forwarded-Encrypted: i=1; AL+hErEOdL9COHfXqLZ7BNWcc4i+7a5OfxWIkiU0PsYqusfNszw8XPcCgmXxCmXgJT2Sg62iCT1st2uETRucEA+m+8GU@lists.infradead.org
X-Gm-Message-State: AB4q+uFnccqhn93vUYl5AEg1LNu2GwA0TpxQoqJJsWHMlQZTQfG82XJb
	/op8wA/miH6Id6/Dg5/kjD7s3fxUUryFGTfulpLVjljuaU34GcHXzrlF
X-Gm-Gg: AZFdTZcikkyJDfgQvjz2GNKdXruCN4o5pAwzE96fJXSLmYDspWyIXpmbP3DORV0Pg3W
	OwEGGS0LXNKs0JrfrHjODLk/JFPoXnMMPtB6v9iW7TGOiU8UqI79jRgZxOBXoJOD6reuGz+TvVZ
	W50x/LJBm05GmkHsq/yj7oQT6FfzNFlMOsVumZPJGHM+ql9EMOR2MnkLafHgfIq0SDZB/D/seDx
	MFVB5s/H02YhQUL98xO9JfT8g/n1C9u+cO2He4aj29YsYYNMn9O3oJJyE6AxivNxrzuA5QO5lHi
	MrFsj4YaiMMjEeE1D2qTc8RW37i8Nh9mdhAXqcuDW8iGsOPR9pcATws7RhggzofGt+JIBn2n96G
	bGI8lcpdfHACEf5UD36nIbbxZh/gr1xLm9NjOyrDxNQCGY6+TNRlNC7LUAoLU5VYtyZqIvPJ+yX
	KVtcx7BNJ/bIEqKObaUjKFt4iEZj/Nj6Xd96gQcYiTdWNJ3JudEEvovQCRtM1Z0+QCTKKMb/Opm
	8ZDSZ7ccGgZiFHvgpxdoT0+q8yNrQJQx2WN5IAYON2n2NWeBIUFHXcBLpDM7NIUh3MAIm+PfVnD
	9OKTaPxqmK43DGTXyK7zo6ragN7Rj4hL9QHlBC5j2vFBvpBy
X-Received: by 2002:a05:600c:468a:b0:4bd:8d8c:26cf with SMTP id 5b1f17b1804b1-4bdcf8b771cmr443170545e9.8.1798619026233;
        Wed, 30 Dec 2026 00:23:46 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm73305677f8f.40.2026.12.30.00.23.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:23:45 -0800 (PST)
From: Josema <jomadeto@gmail.com>
Date: Wed, 30 Dec 2026 09:23:30 +0100
Subject: [PATCH v5 3/3] arm64: dts: amlogic: add Magicsee C400 Plus
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-magicsee-c400-plus-v5-3-6e6472dd33ee@gmail.com>
References: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
In-Reply-To: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Josema <jomadeto@gmail.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_002348_578618_E38457C7 
X-CRM114-Status: GOOD (  14.99  )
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

Signed-off-by: Josema <jomadeto@gmail.com>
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


