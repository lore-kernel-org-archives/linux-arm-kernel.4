Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA94606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 15:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BsPTfott;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KU0gFEq9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5cExc22XAmaQyEIdzvhen1Zk26iX+wbmCr5MZsK6z0I=; b=BsPTfottZFOvZqWRbN7CZZwZbP
	7fab+l2/opM2T8YY4SvIRx5GK569el9ysf/fbLtT9lLnW3mtQ/f78Xb0gxyquOMWClOmmIxVbUC3d
	YzSs0d63FLHjI8AQJcBI2JqAtJIrEAoJQ8N3VPuva8YDsXfcRc5++x0Ppqn7h1xLwth6pncRsfDTv
	RoErwyDGny+6It+iFthyJWXXvxCvbyWMDN5bfSDB92yQWds5xZfYBTK2jAchepdkM/Q70xT7aU0R3
	zCTITlySeU9x9+FVJ4jUxClGh5jqaFRQpqpATbizU2fOu8+TGzCFY64FRUUMxDNHrpidzL2lcwwTK
	waSrYw2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh78A-0000000GTk7-41rd;
	Fri, 25 Dec 2026 15:22:54 +0000
Received: from mail-dy2-x07.google.com ([2607:f8b0:4864:36::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh787-0000000GTjC-1Itd
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 15:22:52 +0000
Received: by mail-dy2-x07.google.com with SMTP id 5a478bee46e88-38d397221d8so10326eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 07:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798212170; x=1798816970; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5cExc22XAmaQyEIdzvhen1Zk26iX+wbmCr5MZsK6z0I=;
        b=KU0gFEq9wIjXlDmB70YqE/nEIhJ8fqI7jwpyBek23R1oHCAQmp9Mhq1huaIp84n93V
         e9n3hZt52lgtPS1pxAKo8rp4qNt7jvO9egjntLMNNF2nM1DMsvXn4MhIQx76XJL/b7lm
         izpNd46JRwyImka0n0zyU3iaId2g0LDYSnYUYUBlOm2kiSIlCEcKcLYu7IGkSLPFA8lq
         P9Rl4AXkh3Bn74xrNnpEYY6jdtvu+C7Wd/H2q0m+KJPW2b3lem5t/AhLynuGshxoYesb
         +IlwCYsXTZbdnzLS7qruCxiuQW/rVLkGQZowNcv8dg1NJ5TDXwjOIe7guj1Ry3vc6jb0
         E5Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798212170; x=1798816970;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5cExc22XAmaQyEIdzvhen1Zk26iX+wbmCr5MZsK6z0I=;
        b=yLUuzeMhSvAtmq0RFcg49Z+2tzZpRsJw3BOeQBGPuOlpwJcb4wj1iJqQpSjusg1Ls/
         KiLWvri8rxpznyAcmeLJjnyDndYHW0QBF9oBHY45/ukwBHTNNDa48N45haf1rom6im1W
         L4ws5JT0I79b7UGVb3fXe7SKorVZx6b2T1JT0jAzVGrxSP9Hqh5+OgOtNrSYbE/kcEAl
         zIfO4hPfGQ0FPlN5PZVTXVnYCLa6MoSgkdDSAZuH0JNYljNfnL+F3rVeDvR8QVM6LwTH
         dRMgGXmDd+DRcAgAZ4P98KGVZZg1LHbsnH90VgOLS63WYzkvsWA/aByuEch/ZPyvpsTO
         VOzw==
X-Forwarded-Encrypted: i=1; AL+hErGztVqzY7PNsc6mEu4LFM7E3ng+/Z19nz6gvAdOTeqIEdqNUpgHyAoX5C3cQaTieFY4SfNxXiLC1IdikDg649/R@lists.infradead.org
X-Gm-Message-State: AB4q+uGUT8GqyMPFceUW9NW78kQ9JQhNn0Jw/ZiNqQu7dolN6dAkr+1m
	RZCbwQPvagToa+guhpmllSPwyCsrfzYMueHf7HoiTQJqQOwik+4jcfv/
X-Gm-Gg: AZFdTZebG9qp5ZzVq4GtaaEg2/teRf2MfCGhZUlMz2NRCSQAaW+u70zHgqHb8UrpwVT
	sGu1Es57dd5GJZeik+6XoCvYPmfCTq00/WWobqHFnR4w8see0pye5bN/eTrIMDwD1NFSRrHOJaI
	LrJsxFHQYAqfHxH64ZhCBIfopwMYWqDW1L1a7DU2AQqZWPFEqyrDPY0zMgvntfa8LCaemPIDlCL
	j+pQAi7QpQiCdLHjQvaj9LXfaU9L1aArhfdqTMxgPkyCnVRA1m8CrN6T5/daFHRwSSFayIERJ5c
	GjLn8gRmqt8/4lvhx7J2NLVgtW/iz9KDpcCPsyKz+sJzEDl1YpEMQBaeZyNfgPDvM0xyO/bjkFR
	4aeZ0JVMkxfmzP4CQteBXBNMwiAqik4yUJ0Frjhhvh1Gs0WL8oL7rh2r9L+zRXkeTsXOWqPDNmT
	JrFsocmS672ZP58vkMWwllr3zcs9xv8xYj3yICTtc1Hq2mYEMHhLCJJy799EZyIowmqcYVdgmT9
	6LufrSv5PT8vQErTUeFYXcdVHcInSk1WlV4nT7Azh7wbxouxpF9B26xWRQLuTWldCXcEdlrwYq3
	XYeI/mT2kXKigvxWsFN3ZAs/v9RLSFQqli76BMdgun0ac0J0xP8DOWkUyfK3J+x18zEjcjA+RAB
	j
X-Received: by 2002:a05:7300:6ca8:b0:38a:7c33:acb0 with SMTP id 5a478bee46e88-38b27895efamr15361432eec.6.1798212170090;
        Fri, 25 Dec 2026 07:22:50 -0800 (PST)
Received: from server.lan ([103.213.4.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm1057923eec.18.2026.12.25.07.22.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:22:49 -0800 (PST)
From: Coia Prant <coiaprant@gmail.com>
To: heiko@sntech.de
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	bigfoot@classfun.cn,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Coia Prant <coiaprant@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] arm64: dts: rockchip: fix USB OTG power on Photonicat in battery mode
Date: Fri, 25 Dec 2026 23:21:11 +0800
Message-ID: <20261225152110.4089097-2-coiaprant@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_072251_348244_F3FF5FD8 
X-CRM114-Status: GOOD (  15.29  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the Ariaboard Photonicat runs on battery, the USB port has no power
output and attached devices are not detected. With the external supply
connected, the same port works fine.

Per the schematic, the USB load switch (U12, enabled by USB_HOST_PWREN_H)
is powered from the 5V_OUT rail. When running from battery, 5V_OUT is
provided by the VBAT boost converter (U16), which is enabled by BOOST_EN
(GPIO4_D2). However, the boost converter is currently not modelled, so it
is never enabled and the USB power path remains unpowered in battery
mode.

Model the boost converter as a fixed regulator supplied by VBAT, and make
the USB power switch depend on it through its vin-supply. When external
5V is present, the hardware automatically supplies the USB power path via
the diode-OR circuit, so no additional software modelling is required.

This restores USB host functionality when the board runs on battery,
matching the vendor firmware behaviour.

Link: https://github.com/immortalwrt/immortalwrt/issues/1534
Link: https://github.com/photonicat/photonicat-hardware/blob/main/Photonicat_rk3568_sch_20221116.pdf (Page 15,18)
Fixes: ba124e06ce7b ("arm64: dts: rockchip: add dts for Ariaboard Photonicat RK3568")
Cc: stable@vger.kernel.org
Signed-off-by: Coia Prant <coiaprant@gmail.com>
---
Changed since previous:
- Drop 5V_OUT.

Link: https://lore.kernel.org/all/20261102174450.3000397-1-coiaprant@gmail.com/

 .../boot/dts/rockchip/rk3568-photonicat.dts   | 29 ++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts b/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts
index 0de422d67342..ce680428bf88 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3568-photonicat.dts
@@ -59,6 +59,27 @@ hdmi_con_in: endpoint {
 		};
 	};
 
+	regulator_5v_boost: regulator-5v-boost {
+		compatible = "regulator-fixed";
+		enable-active-high;
+		gpio = <&gpio4 RK_PD2 GPIO_ACTIVE_HIGH>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&boost_en>;
+		regulator-name = "5v_boost";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		vin-supply = <&vbat>;
+	};
+
+	vbat: regulator-vbat {
+		compatible = "regulator-fixed";
+		regulator-name = "vbat";
+		regulator-min-microvolt = <3700000>;
+		regulator-max-microvolt = <3700000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
 	vcc_1v8: regulator-vcc-1v8 {
 		compatible = "regulator-fixed";
 		regulator-name = "vcc_1v8";
@@ -148,7 +169,7 @@ vcc5v0_usb30_otg0: regulator-vcc5v0-usb30-otg0 {
 		regulator-name = "vcc5v0_usb30_otg0";
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
-		vin-supply = <&vccin_5v>;
+		vin-supply = <&regulator_5v_boost>;
 	};
 
 	vccin_5v: regulator-vccin-5v {
@@ -447,6 +468,12 @@ pcie_pwren_h: pcie-pwren-h {
 		};
 	};
 
+	power {
+		boost_en: boost-en {
+			rockchip,pins = <4 RK_PD2 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+	};
+
 	sdmmc0 {
 		sdmmc0_pwren: sdmmc0-pwren {
 			rockchip,pins = <0 RK_PB6 RK_FUNC_GPIO &pcfg_pull_none>;
-- 
2.47.3


