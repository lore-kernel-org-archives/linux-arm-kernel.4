Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51855606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oC2aOFUy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vey6ILzk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LpAamxJ/L67ylQmFuaRUHLuEvj3OxLJP/od0QQLNGOc=; b=oC2aOFUycb/ChZ
	aiwT8+cZdNgSB5+ZQPPbCQhh2jW4XKsEj8CBNQsqTGCFPq1H4jv9QGQyAlJyv28oNNXql6e2kKKY+
	YLypqr7a+hVMu0iAbasjM1ekLurMW9RLSzJr5xdK0VMhvWwYCUQMgtZk6Fb+kapmdcTA1+qG005Ni
	WBKM83XzsGM15eegKawyzrOptrbPO4J0kFdGDQhWBWgsgk5EiLrImMYpwEIDKvAWaF9oWPZQITn6w
	ok6XJ3Lj4zbL0PChpIyJzMi3koMJ4zPhNEadWmXtFCMdIwnk/8d5i44dJWb8jUtbxvJIogqgDLP+v
	OMep7W0Xc6H/2IyDt4nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJ2j-00000006U53-0lot;
	Sun, 20 Dec 2026 15:41:49 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJ2F-00000006Tg8-18TP
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 15:41:23 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso1250296eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 07:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781279; x=1798386079; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LpAamxJ/L67ylQmFuaRUHLuEvj3OxLJP/od0QQLNGOc=;
        b=Vey6ILzk9VI5KLM9NsMWM2DrICqnNtaGlU+JWYcTrZ1eIyLujSBdh2R5qgrn6QaJJp
         JG2ERqZ1YGkGMDea6lWBnBbiOQbCJzAzt31Xz6K/5F/ZzwiYst8rRSVxNsOmgwo3us5p
         DhfjHIONWdmI0hXInv6Ss5bDsEGI3gklumUwpkdKXkC+g3MZxGc+Qd/hCEe3nt8bKWp2
         8mOXWO1uQGusFqk7DJXCG6ncKtE8Qrt8XYGRbELid1Sp2G5nPl/+jzsyR9gGiSh0QqrC
         6Qo3bsfpwvmXNokk2Mpm2HkiofTVqaFk4byTGEBbo4NwUEVHM/VQRLqNIoelu07ae9uE
         Jxfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781279; x=1798386079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LpAamxJ/L67ylQmFuaRUHLuEvj3OxLJP/od0QQLNGOc=;
        b=NWVxwpPzDAKZmv7nHsxz7d0Q5wg5tL4NMXfL0o2XPn/chAKQtA4PjCR3vpEDlFnTE5
         /eBQ/NUhavNs6mpIEEo/NKUSbkmTdiSHMhhQIfVHzCAEgfxidyekKc5PbWPe7SJ/QR1o
         1I1D19Yi9fUOtOC7XiGpDGcvc7Yfv4U7CAKLpa6mFHik2ie2DrrxJvaclatRCtenmNxp
         w8mjx+gn/iZolC/5IBjZaK2FsqDVTYqkDqxtJgt2ugeIzBdBPKV886xr/K6Kpmmqjhq9
         NWt+vlW5KnnGf779NGSLuuqjq6YA+5cNx5M18nIgMhmY8QH25m2D7FhtkrLl32DTZmQP
         52IA==
X-Forwarded-Encrypted: i=1; AL+hErFMKcysNdtMd9bzG5dpmy0q+W7OM6WNTZPXtA24RXAjLOfczuKhHcbuDt4Sx5UrHYiUrQkiRg4LSFYBBc06rnYD@lists.infradead.org
X-Gm-Message-State: AB4q+uHtQREvhgV8OIXe3HJS3LacXLEwuvDeYXgxa1d6fbiYS0Akr5so
	mdPtuVvpbublxBy0GYcMhNtB6ebbxQqqSghGbOovjAUpqt4g+zlsHQwV
X-Gm-Gg: AZFdTZfySsH0lYTCmJwX7yZkIdBdn3VT9VlOVxN7FcmT+qb+4hsDo+SpbuOSFH/5XrQ
	lzF8t/u0YA42FbFqIc1wtTUMJXc9guupeEsWiXBRsbi38FViEJR4DUbIRNOpWZ7oLKzb91k4IfP
	ztOhflImIyNBc2wlgSwB6R76369QNJVP1rLYx+svjltIwcmhTRmE7gdBuz69u93GE0dPisZfJTx
	o5XskZgQToR7h1qjOZW7/SrEoWPjHIjhNpKNwN5fhPIKRBm17Hlvrhf0e4bl5rjP0wtrOdt6PJs
	AnbavgdBq9b+oXwlwHRTzNWbTGc4mUI67lCMATPQBoNTkFRVsYZunEOl3vbsGI1QxEBvqPxFqEI
	YSelzPhPCvYmuK/taJl03gZ+uFjapJpa1g789wW8NZ2nvMcgvWoGWGNXAiHM2WzwFJ9fCvRETyn
	AlfdO/F5hOH+naIhPaJ8YfTkXMSET94+0o7gsKnGU1TWAYzexC1Kl9JDMO0+VAnG0j8eniOEEGu
	0taBaoESd5fTLhDaCOQtWLK5aGiIwOVUT2imb2CtQegJ81j/bNRslEMdkKNmIRIXVrD388SEp1i
	8uQciRjRVqw1z31qkCrtRSTerYLQGpmpdrJgAHxnTFcIAtR18caSM0LKQHXXDInOPtukjgKQO+l
	d19pkXJe2q0BGAXHIUEGH
X-Received: by 2002:a05:7300:5415:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38a9a3c1a21mr6872199eec.14.1797781278613;
        Sun, 20 Dec 2026 07:41:18 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm16162993eec.11.2026.12.20.07.41.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:41:17 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 4/4] ARM: dts: rockchip: Add Luckfox Pico Mini B
Date: Sun, 20 Dec 2026 15:40:55 +0000
Message-ID: <20261220154055.2545623-5-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220154055.2545623-1-weihong.guan@gmail.com>
References: <20261220154055.2545623-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_074119_343799_5E4A064B 
X-CRM114-Status: GOOD (  19.22  )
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

From: Simon Glass <sjg@chromium.org>

Add the devicetree for the Luckfox Pico Mini B, a small board using
the Rockchip RV1103 with 64MB of in-package DDR2, a 128MB Winbond SPI
NAND and a microSD slot. The console is on UART2.

The ubi partition ends 1 MiB before the end of the NAND: Rockchip's USB
loader, which every flashing tool goes through, reaches only the first
261120 sectors (0x7f80000 bytes), so blocks past that would keep UBI
headers from an earlier image across a reflash, and UBI would refuse
to attach.

Signed-off-by: Simon Glass <sjg@chromium.org>
Tested-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v5:
- End the ubi partition at 0x7f00000, 1 MiB before the end of the
  flash and 512 KiB below what Rockchip's USB loader reaches (261120
  sectors, 0x7f80000): a reflash through the loader never rewrote the
  last blocks, and UBI then refused the stale headers left there.
  Angelo's layout; the reason is in the commit message
- Add Angelo's Tested-by (given with this layout)

Changes in v4:
- Drop the SD card and SFC pinctrl, now the dtsi's defaults

 arch/arm/boot/dts/rockchip/Makefile           |  1 +
 .../rockchip/rv1103-luckfox-pico-mini-b.dts   | 89 +++++++++++++++++++
 2 files changed, 90 insertions(+)
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts

diff --git a/arch/arm/boot/dts/rockchip/Makefile b/arch/arm/boot/dts/rockchip/Makefile
index e9f9e0ac3..f1cd927e6 100644
--- a/arch/arm/boot/dts/rockchip/Makefile
+++ b/arch/arm/boot/dts/rockchip/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 dtb-$(CONFIG_ARCH_ROCKCHIP) += \
+	rv1103-luckfox-pico-mini-b.dtb \
 	rv1103b-omega4-evb.dtb \
 	rv1108-elgin-r1.dtb \
 	rv1108-evb.dtb \
diff --git a/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts b/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts
new file mode 100644
index 000000000..324faa09d
--- /dev/null
+++ b/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts
@@ -0,0 +1,89 @@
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
+	model = "Luckfox Pico Mini B";
+	compatible = "luckfox,pico-mini-b", "rockchip,rv1103";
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
+&sfc {
+	status = "okay";
+
+	spi_nand: flash@0 {
+		compatible = "spi-nand";
+		reg = <0>;
+		spi-max-frequency = <75000000>;
+		spi-rx-bus-width = <4>;
+		spi-tx-bus-width = <1>;
+
+		partitions {
+			compatible = "fixed-partitions";
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			partition@0 {
+				label = "env";
+				reg = <0x00000000 0x00040000>;
+			};
+
+			partition@40000 {
+				label = "idblock";
+				reg = <0x00040000 0x00100000>;
+				read-only;
+			};
+
+			partition@140000 {
+				label = "uboot";
+				reg = <0x00140000 0x00100000>;
+				read-only;
+			};
+
+			partition@240000 {
+				label = "boot";
+				reg = <0x00240000 0x00800000>;
+			};
+
+			partition@a40000 {
+				label = "ubi";
+				reg = <0x00a40000 0x074c0000>;
+			};
+		};
+	};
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
2.56.1


