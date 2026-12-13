Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1462F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4sU2J8Na;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0XR92No
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rTwN9D6UrYX2Ho2MOiEkOK0yuVITso+708wSL8It6rs=; b=4sU2J8NaSxvyzA
	OucEdBPXJkukV6j65slyUsJB2yOkHhvrfZFznsApU2tTps6nFZiLUOtDVk03zM8r9XO8NwjZztJqE
	9PYbAcVtocdrCVyts0AkroYiLFahO5zky+FmqyIe6SIoRQws92/kq1o0rs+x2OPnjMesAf+0zmzg6
	HvgGTv4z4mPlv7BhJEnSqtwITGycJQoI+dP3PT4D1mmEST/9ijT8vrs4elzTf0GUyWESLAJou/R/m
	LJuj3AM1IugpS1m1AaNAlRickD9dJcGzGHEQBu6xFsXvengJk4uODDCR+uuRp0hi7ihTvBDJEnUKf
	sr5NGFKdsy8nKt8PYttA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchr6-00000004jWA-3fUd;
	Sun, 13 Dec 2026 11:35:04 +0000
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchqn-00000004jBh-380E
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:34:49 +0000
Received: by mail-ed1-x52f.google.com with SMTP id 4fb4d7f45d1cf-6c3755fe72aso988311a12.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161684; x=1797766484; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rTwN9D6UrYX2Ho2MOiEkOK0yuVITso+708wSL8It6rs=;
        b=O0XR92NoIb/skvx79kuLoeM8QAetK9flhhelYc72zKNQwUXQm1SjkN7LYn079LbDGb
         Hk2Q4qFtslWS7I6YnkxE/YFcbOgNhvMCLIIUEkrdIv0MJbGvtVwqRHKkh8mVszc51dDa
         P7iW1wlmrcwAoVTgyS1NWdvMVQ8YlkVPRC/vJ7gASgjZM4MzoqU5p4Ww7r2H/1b2joCs
         /gzAlzE2BOE3Oq+Fd98kAMlYdg7QDz3V/R64o+R2uEAvjwW1SEPiqJV6cZFKdU/SVVIQ
         IhDtwy95mbV/g9E55TnTP9C7LSuL2FloXmS3IOrVo9PQFHcF197z8zyrfLv31KOZfJ9A
         oshQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161684; x=1797766484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rTwN9D6UrYX2Ho2MOiEkOK0yuVITso+708wSL8It6rs=;
        b=J6eIAZ3Ma97S3sqYIvunUuGO3i8Ect6hyNI9QuPYmdH4xuqOtyakFU88M5vXYTksU8
         nmDXx0TufuA5J4wvWmCuxLzbGehf/7tvzcuY3lpoKGRft2+odbYXZkhGFexmOZwcQtY9
         bXRUCUDINj8U9Wni9SbpT0KE4in4qfpF4ABHIfnPDuPMv0kaZhTRjBzQsv/5Xneb+a+M
         Fr5CYxqjNNrnZKtxt3T7csohS/6kWJgFQT4BqHSMY8juHC4a12u/GNy9FW5enncqrsrB
         SbNngVYhQNxGSjU9t7dLlMSORAAlFsiHRvvannErzQKlG8gUCqwG7NiGhf+6/hPSH6X+
         EJug==
X-Forwarded-Encrypted: i=1; AL+hErF5ttuh+aPOuzAL+U8whQzlC/pdbiEo2POjCNziDpGUQ1EDi5NxZCxBdzhzbO/gNW4jObv1c6XyffTiB0ptiLQh@lists.infradead.org
X-Gm-Message-State: AB4q+uHZq4O3cqIGY124n4tDrJzm+luu/3TLeiXvmst5uhfVCXlnrs2i
	k0fjRk4LFkOgllYj18A+jUD985c1Gq8W2bCoX+6e0wKXgYh3tH+vab73
X-Gm-Gg: AZFdTZe38asPSSosxEGF3GpQLG+A7NMriipiqQWrxWpdZuqWxzY0VSDuGNbNTZzE/Ww
	k+uSndFhNhvhcpnnuHVLIhmR9HtJQRB32XhKAjBHImOWxyf33JPzlQHPyOcjFluAfs0V2undnkO
	5zib7mrmNgUQXd8SAf/pgZW17L6YhiZ8fsl4E75uZ9aUoRVmh2K/LezoMLvAh8XTO/42LpXu+QU
	yCrWdFwOnX2MyAlCVuV8bKTuEyli1UFgImGuqe34jO/tdkxSy05Mbmy9Trw4vAXxSnsnjU7/wcN
	TnY2m/G6Mf3s/mf96PUVwK2BB7pEbFwsw0JRzyutD26i0emBCBjHz+sMe6D1XsAkqgZA9vWGII1
	BOWKBA+VrwdJioy/Joo3zsZRM38azYUT8XBAP6F/Tj/6WAmgxy+vUnvRpKZJnWdi5Fp+nIc4vQC
	21yMKQEV4mDrQRuoRQ2Co95sdWYuCGhwUXt4eFtqhiu3gxNPnxzzyihe62V4FGJlXbAmaiWcBxQ
	x3C2Lz2yVGKgsQWtiSVLz1HnNs/9RayY3ioT4Lc9qfMLLCn+l2xVrKgHDxMFTKMOznQXl8WB7/b
	YRS6yegRwCqRYyl+41NlJ46MzQ==
X-Received: by 2002:a05:6402:440b:b0:6c4:4db9:1310 with SMTP id 4fb4d7f45d1cf-6c44db914damr1080769a12.18.1797161684007;
        Sun, 13 Dec 2026 03:34:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acba171sm1032954a12.1.2026.12.13.03.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 15/25] ARM: dts: broadcom: bcm47622: Add PMB and WLAN buses
Date: Sun, 13 Dec 2026 12:33:50 +0100
Message-ID: <20261213113411.2139181-16-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_033445_872527_DE891CDD 
X-CRM114-Status: GOOD (  11.74  )
X-Spam-Score: -1.9 (-)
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

Add the PMB power controller and the two WLAN slices as bcma buses,
with their power domain and the D11 MAC interrupt. Enable both on the
RT-AX56U.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      | 37 +++++++++++++++++++
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    |  8 ++++
 2 files changed, 45 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 4e9fc2a85b26..760cf136e084 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -5,6 +5,7 @@
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/soc/bcm-pmb.h>
 
 / {
 	compatible = "brcm,bcm47622", "brcm,bcmbca";
@@ -102,6 +103,12 @@ psci {
 		method = "smc";
 	};
 
+	pmb: power-controller@80320100 {
+		compatible = "brcm,bcm47622-pmb";
+		reg = <0x80320100 0x20>;
+		#power-domain-cells = <1>;
+	};
+
 	mdio: mdio@80411300 {
 		compatible = "brcm,unimac-mdio";
 		reg = <0x80411300 0x10>;
@@ -129,6 +136,36 @@ gic: interrupt-controller@1000 {
 		};
 	};
 
+	wlan0_axi: axi@85000000 {
+		compatible = "brcm,bcm47622-wlan-axi";
+		reg = <0x85000000 0x1000>;
+		ranges = <0x84000000 0x85000000 0x1000000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+		#interrupt-cells = <1>;
+		interrupt-map-mask = <0x00ffffff 0>;
+		interrupt-map =
+			/* IEEE 802.11 (D11MAC) */
+			<0x00001000 0 &gic GIC_SPI 47 IRQ_TYPE_LEVEL_HIGH>;
+		power-domains = <&pmb BCM_PMB_WLAN0>;
+		status = "disabled";
+	};
+
+	wlan1_axi: axi@86000000 {
+		compatible = "brcm,bcm47622-wlan-axi";
+		reg = <0x86000000 0x1000>;
+		ranges = <0x84000000 0x86000000 0x1000000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+		#interrupt-cells = <1>;
+		interrupt-map-mask = <0x00ffffff 0>;
+		interrupt-map =
+			/* IEEE 802.11 (D11MAC) */
+			<0x00001000 0 &gic GIC_SPI 51 IRQ_TYPE_LEVEL_HIGH>;
+		power-domains = <&pmb BCM_PMB_WLAN1>;
+		status = "disabled";
+	};
+
 	bus@ff800000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
diff --git a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
index 329b79bbcb1c..d36a574d6b1a 100644
--- a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
+++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
@@ -148,3 +148,11 @@ partition@f700000 {
 		};
 	};
 };
+
+&wlan0_axi {
+	status = "okay";
+};
+
+&wlan1_axi {
+	status = "okay";
+};
-- 
2.56.1


