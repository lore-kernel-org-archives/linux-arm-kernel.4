Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD52606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LjCMzYD6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4lovzNn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XAVXvGOHtw9xu9Jul8Nr9m0peYvvFP+l9mMrGHspMZ8=; b=LjCMzYD66CAK3P
	dwC4nHfSVPEL8XgdGOuUaJKsuOljzuAD9a1NuIHQs5dKf/pNFQweQXD4GNTY4SqooV1FPXkztou3a
	JPXLlQChWOr1lCoYoir7czmjMc1aVCpEci1z996W4rfqZFZRgDRtX1p8sB5TjwzEwp/kluvOemybJ
	/0naKPDhW/gV1UvQXoLixr1eXlYX5BZ3Lv3OG/wi+Isvthri+OstHnyy5X8kXdzzTEH06fY41SY18
	JRk9/HpatL+QBaDCHhs1T3CBwGxxzjibA2A/Yt1Z4QykEWDFC1ef+qd7WL9rxgEdnXtkNlsS6FYEQ
	n2y6Hy7IxONkvYN0i9Og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsy-0000000FB0a-3qYQ;
	Thu, 10 Dec 2026 13:08:36 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdss-0000000FAtP-0fQ8
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:08:33 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso643030f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 05:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908107; x=1797512907; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XAVXvGOHtw9xu9Jul8Nr9m0peYvvFP+l9mMrGHspMZ8=;
        b=w4lovzNngQZBC0w6Li8HnOY0Ilbf9YzOr7/YyKBPnOf4oyGEuEguhHfscCVZpol9k/
         yrYuvGhZgg1WYzsSB+k4gzT2MdZGQNPECiTerKCAyrr2JhWvAIk/hX11Zhz3fpEwRzRf
         MxwiA9JLRuV/necP7cr7pyy1c6G7pYBh9/3G8bErE/fioVIBL49JVXb3aFalmv9zmS6u
         n+JVEL5gyGrEjzxvgKdgfmfn54ju32Ft1RY2f25iYXfe7WxpSgRHKCj7c5GzvTnfxMZM
         YQEjcmkevy6zBhIN6Zta/z2B2pxHnCWGof0L3IsYKR/tykKudYU53DJWS0JVMg96Dpp6
         0xMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908107; x=1797512907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XAVXvGOHtw9xu9Jul8Nr9m0peYvvFP+l9mMrGHspMZ8=;
        b=hrQeeB3NhQJXq6g+vChH/vhpfDYQCph9DorZAIhFZxolOa4so40nxc0wabf7JFaqZD
         5tFGFb9pkJ8v389+Ufmp6wmTGnaLRpZwsq54zAKVJm2iUvsWGFHu+2dkXFhXCKK3PTW1
         daiShvXtgRy87xI1CVFeec73AMHAzGi2uULVMwk6hbQVRnPutLkw6x0OFR8SD4/OWklh
         bJvpcsM5p4RsuV3zegAl2qNfwc2++okTXFql4+h1doSleRWXRXOIBSSiyCn9atLU1bYI
         cHwvxw4y7whf/un33CBRI5UE53k9O5DgAWYRdev0lAP/ezXqz5jCzBKyN5K6jGTRay/4
         CcOA==
X-Forwarded-Encrypted: i=1; AL+hErHe/yOFaKyoaehKUGn2+tyqRo9faXWcvBpKlh9NBzUPIc0Qv86Y3wWo3reKwKgQYDmhRBiEE2ZRO2HQNrVgHoBt@lists.infradead.org
X-Gm-Message-State: APuU4Z+bSfttEXk7J521ZG8O5/LiTo6E7YolKREmI4I0u1+TepunUl6v
	XCQPhi9seSFSIT1gWqtLkX/6+Ci9NEweTdl8Y+g9BULfYjyO6lbei9ey
X-Gm-Gg: AZFdTZfPkqbUHLY5kaHPVp5v/mui7Elc+QHbe+YIfhkggpaMwb0InpG1Tr+Q6qtH7aH
	zvCSr4jEOuNjFU71JG4oiMFt23iI6kf4YKD5nCvsTEAqXXyuJjgItfvKbmGwXtcgbcy7srSQyur
	FF0QWt8PlI1RLyMJCK52tHSW3dCVn7K2jPk2dcjWwjYHOxU5dzK/EmIVcMHsVSpuXSZxdSOOiSq
	siidE9SQgCNqfpWi6gc+lBe/z9OCdx3xLjcX0eWcavsNtm+vSJ6bz8TvwHoFtKRqtzcfullIW9l
	2x+YGM7yt3x4wxYIBUUfz3s2+02oK1GL1gbfnwB+A8cr8OsU8XeIderQhCHtRKU3kr1yjf/QhX9
	gKpK3H2L7aR/igR5DvaOmhTtOl9cznkciTlAAxwCzX9Q2hLrMEnnVvO15/0+D8/Ic5Fuyi6jhsi
	rakvswipI24WdPKtRV4TzBzbE9DEWd9fnKr35bZKwSB5BT3PPKU3Bj8kjx1uHTgpeVchZtxOs5d
	ojSU9Db6Bd6zbT3kqMc9zCVNF9gZ5t0HDz+BMlnEwqka80JBrs5lgmRV84UpzClKGeBt9wssk6+
	E+fUkspoT2a1QEMbVWND+Nz6/ChSUBdAHUnoFwkjQ7j5sw6hFW4=
X-Received: by 2002:a05:600c:524f:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bc0ed3522fmr117303865e9.17.1796908107258;
        Thu, 10 Dec 2026 05:08:27 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4e5613sm80900785e9.15.2026.12.10.05.08.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:08:26 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Weihong Guan <weihong.guan@gmail.com>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 2/2] ARM: dts: rockchip: Add Luckfox Pico Mini A
Date: Thu, 10 Dec 2026 14:08:21 +0100
Message-ID: <20261210130821.2029783-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210130821.2029783-1-angelo.compagnucci@gmail.com>
References: <20261210130821.2029783-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050830_230784_3F888570 
X-CRM114-Status: GOOD (  14.38  )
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

The Luckfox Pico Mini A is the Pico Mini B without the SPI NAND: it
boots from the microSD card.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/rockchip/Makefile           |  1 +
 .../rockchip/rv1103-luckfox-pico-mini-a.dts   | 44 +++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-a.dts

diff --git a/arch/arm/boot/dts/rockchip/Makefile b/arch/arm/boot/dts/rockchip/Makefile
index f1cd927e6a118..ed1b54425c9bf 100644
--- a/arch/arm/boot/dts/rockchip/Makefile
+++ b/arch/arm/boot/dts/rockchip/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 dtb-$(CONFIG_ARCH_ROCKCHIP) += \
+	rv1103-luckfox-pico-mini-a.dtb \
 	rv1103-luckfox-pico-mini-b.dtb \
 	rv1103b-omega4-evb.dtb \
 	rv1108-elgin-r1.dtb \
diff --git a/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-a.dts b/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-a.dts
new file mode 100644
index 0000000000000..74fd37804600b
--- /dev/null
+++ b/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-a.dts
@@ -0,0 +1,44 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (c) 2023 Luckfox Electronics Co., Ltd
+ */
+
+/dts-v1/;
+
+#include "rv1103.dtsi"
+
+/ {
+	model = "Luckfox Pico Mini A";
+	compatible = "luckfox,pico-mini-a", "rockchip,rv1103";
+
+	aliases {
+		mmc0 = &sdmmc;
+		serial2 = &uart2;
+	};
+
+	chosen {
+		stdout-path = "serial2:115200n8";
+	};
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x00000000 0x04000000>;
+	};
+};
+
+&sdmmc {
+	bus-width = <4>;
+	cap-sd-highspeed;
+	disable-wp;
+	status = "okay";
+};
+
+&uart2 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart2m1_xfer>;
+	status = "okay";
+};
+
+&wdt {
+	status = "okay";
+};
-- 
2.53.0


