Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BC7606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j1OiRGXY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c7KYUdc5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=opWMlxHdFX3F/hUPv6l2FiMG+Nezf0trBOgq7RUeNAI=; b=j1OiRGXYtDOQT0
	xHmYI9x4zl/3u6ujZBkm3NmYNcYDdXbOGH08XoIzs9rpRmjIZkzP1fUlHG3BFE4yScAXDptDjmyc3
	2Cua8DOrGpIsBgpsAkhMEuWH6neXdLpS6J9JAjm+R2F4pvqC4miTqConSgZ2FCViGCYrqsO+Rbn0h
	YQAN96ydlGsn5avVTXV0PKtz7H0TSFNwGL2t6N+T77nK/r30lJzA8zowGt5oW79YsQLp0HLkCbP42
	vesx7wmidrjqwFCkFdaQhrk/Hwu/bCLsM1VXp91K0hW3QZSFHM5QCc1qqjhI6xKfsLxI1mBYia0js
	2cF5+uP/OyGXp9MeoGvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafts-00000007K9S-0rKN;
	Mon, 07 Dec 2026 21:05:32 +0000
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafsz-00000007JxC-3lkn
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 21:04:42 +0000
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f11330e550so861715ad.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 13:04:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677476; x=1797282276; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=opWMlxHdFX3F/hUPv6l2FiMG+Nezf0trBOgq7RUeNAI=;
        b=c7KYUdc5gvtlOp+ZaNvC8VKIQ//4dWbV3Lc1ilmOq8FTs5s5uU8UevATR0BieUQZbh
         DzE45CpEzUDUjHVSFaZRT2Q9KOxdnB8bQ7cWOvnOGT7L8NXD19izYUrf9O3GAF6A5sFy
         vxjNO2MeQ6RCZ/f9NFjqNpLaOrwf46twGvngXa9vyL0c1X/ZTpIMqobSpfEhwLb8Ljhc
         HmPFGFSmEkHBxaWlOs/0B4y7EkHRKl4Glme4xLrXA3KM5LLwD0/T8Vg+cFjTmzVSCTWc
         8qqe1N03+eiLlifmR13j5xlJerv+9Ku+KsrngaVRZxGb2iFj1OMl1K6i9KRKqODK5eOa
         Pt+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677476; x=1797282276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=opWMlxHdFX3F/hUPv6l2FiMG+Nezf0trBOgq7RUeNAI=;
        b=CtudfDpyaCFiGekRYEkQOS63uHzyL/tDby17jMMv7gihUS6qG+GzRJiU97IGgnMW5P
         S+vy8+JudfaFSF/jsirlKtv4bk3FYaKRjnEExAmFTDZr+fISKIT9ke+r8sQPSobIJZ6U
         FzdUmJAd0RkuGBMtAKwYVdbHe/a11Y+F/ILev2thcJMQisJUnW95dJybJgaye6t9oAva
         SRcUDMCfA9FbljSHbOa05W9wp9aoXM9XeCfc9Vnbd6GpGZVQN3b0z+IfMUaBq/6SFJSI
         J6dR6PkQH3bz26dxubPv8aON9ZZxLttuqsGRoUYYZWM1I/9hvvMr7ww+mdPg8cL2gGsz
         d01w==
X-Forwarded-Encrypted: i=1; AL+hErESVkuay5uDBYmjq3UOTBWHLtsu+aO6LLPnK36CB+L6gz/IMi7tNrD2ogLNCbOLufGev3zO0cZrFwQkBIRQHs9Q@lists.infradead.org
X-Gm-Message-State: AB4q+uEvjGwYiZZ/T24xR20Z18WP+e/K3R7a5y7OiYWGR+n1V6iV2WYM
	eRPyFk/A6Mg07e/2c+K2i+4wWjmdOxnpRrxdLtCfSQIbNbgtOe8V8lFh
X-Gm-Gg: AZFdTZexHrZ0ZrOqGGC3g8zoHqqD+W332wjF3bbH8+slz1HSN8QifiWEodHVLRbiTjb
	ClaXH1K1M/sNjbXVxWw10jhQt0TBhzGvyrQZ5bsq6JS+ZHSogZrU62IGo89BH8mDchZM9x4FFFm
	XPW8RS4nOdPul2vGqyIleR3r0lizI/1eGSRgnySTWjXzv2Cuyb8JmD58JaYFAJuDh5YMdpRWTo3
	qSbvJgythvnmfdPjO0JI9ktvoFzVIyE3QGpcuvQOTClHl7RkB192rTLfpYBdyfxbzIweqwvJEfx
	0fltdxF+KOfc+rfmjkeSDanaMk1JfKZ/75z3U9gxdYRLV+oNqhww8xO19YrhZkZ2ofQmFQDrvxj
	hmQnNQgNtL3uaC0PXySWj5L8uD3qnkdeO7ySctMydtIozvsI8/pJzA7DZYh2vx3ABT10DFYNI+O
	xW68h3iXheLt4f7v8OLtocwAQCuiwZrdnLwDGzZxnoAsQVYpwT7gUnuX6tLknbzDlWmBS3vpA9X
	W4ouvKc8pBy03pqHtKCQw9QLRGtvhh0GaYlAZ7N8/fzXhCF9qpTCHt6lwIhkQkvXXqRtAvtBdxy
	oTKcJVAg3uWYOwc/Ew11k4M+mKxgPaTKEgsJNR75ExzyNtgCwMREVoImC3dv/W6jYDxdYBLMwv2
	TWcUAYqPS6KXy7QFXojO8/v7zbmQKOB85QT/JLJbzSZxzstyM0KnytS4iKC5wEW76iRqvqWUlCb
	i0OQ==
X-Received: by 2002:a17:90b:248f:b0:3b7:e5f4:2321 with SMTP id 98e67ed59e1d1-3b7e5f4241amr3364306a91.19.1796677476223;
        Mon, 07 Dec 2026 13:04:36 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm111111a91.1.2026.12.07.13.04.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:04:35 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rosen Penev <rosenp@gmail.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH v1 3/3] ARM: dts: BCM5301X: enable gmac0 alongside gmac2
Date: Mon,  7 Dec 2026 13:04:12 -0800
Message-ID: <20261207210426.70691-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207210426.70691-1-rosenp@gmail.com>
References: <20261207210426.70691-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_130438_338278_4AB40607 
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Boards converted to use port 8/gmac2 as the CPU port had port 5 and
gmac0 disabled. Port 5 is still usable and will be needed for traffic
that cannot be offloaded by the flow accelerator, so keep it enabled
along with gmac0. Port 8 remains the preferred CPU port as it supports
all switch features, including those that rely on trapping frames to
the CPU.

gmac0 and gmac2 connect to switch ports 5 and 8 on every Northstar SoC,
so enable them in bcm-ns.dtsi instead of in each board.

The base address in NVRAM (offset 0) belongs to gmac0, so where gmac2
was using it, move it to gmac0 and give gmac2 the WAN port's offset.
On boards without such an address, give gmac0 the WAN port's address.

Fixes: 9e649e0daaa2 ("ARM: dts: BCM5301X: use gmac2 as the CPU port")
Fixes: 7d53e394bbe4 ("ARM: dts: BCM5301X: enable GMACs in boards that use them")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm-ns.dtsi              |  4 ----
 .../arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts | 13 ++++++-------
 .../arm/boot/dts/broadcom/bcm4708-asus-rt-ac68u.dts | 13 ++++++-------
 .../dts/broadcom/bcm4708-buffalo-wxr-1750dhp.dts    |  8 --------
 .../bcm4708-buffalo-wzr-1166dhp-common.dtsi         |  4 ----
 .../dts/broadcom/bcm4708-buffalo-wzr-1750dhp.dts    |  4 ----
 .../boot/dts/broadcom/bcm4708-linksys-ea6300-v1.dts | 13 ++++++-------
 .../boot/dts/broadcom/bcm4708-linksys-ea6500-v2.dts | 13 ++++++-------
 .../boot/dts/broadcom/bcm4708-luxul-xap-1510.dts    |  6 ------
 .../boot/dts/broadcom/bcm4708-luxul-xwc-1000.dts    |  6 ------
 .../arm/boot/dts/broadcom/bcm4708-netgear-r6250.dts | 13 ++++++-------
 .../boot/dts/broadcom/bcm4708-netgear-r6300-v2.dts  | 13 ++++++-------
 .../boot/dts/broadcom/bcm4708-smartrg-sr400ac.dts   | 13 ++++++-------
 .../arm/boot/dts/broadcom/bcm47081-asus-rt-n18u.dts | 13 ++++++-------
 .../dts/broadcom/bcm47081-buffalo-wzr-600dhp2.dts   |  4 ----
 .../dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts    |  4 ----
 .../boot/dts/broadcom/bcm47081-luxul-xap-1410.dts   |  6 ------
 .../boot/dts/broadcom/bcm47081-luxul-xwr-1200.dts   | 13 ++++++-------
 .../dts/broadcom/bcm47081-tplink-archer-c5-v2.dts   |  4 ----
 .../boot/dts/broadcom/bcm4709-asus-rt-ac3200.dts    |  4 ----
 .../arm/boot/dts/broadcom/bcm4709-asus-rt-ac87u.dts | 11 +++++------
 .../dts/broadcom/bcm4709-buffalo-wxr-1900dhp.dts    |  4 ----
 .../boot/dts/broadcom/bcm4709-linksys-ea9200.dts    | 11 +++++------
 .../arm/boot/dts/broadcom/bcm4709-netgear-r7000.dts | 13 ++++++-------
 .../arm/boot/dts/broadcom/bcm4709-netgear-r8000.dts |  7 +++----
 .../boot/dts/broadcom/bcm47094-asus-rt-ac3100.dts   |  4 ----
 .../boot/dts/broadcom/bcm47094-asus-rt-ac5300.dts   |  4 ----
 .../boot/dts/broadcom/bcm47094-asus-rt-ac88u.dts    |  2 --
 .../boot/dts/broadcom/bcm47094-dlink-dir-885l.dts   | 11 +++++------
 .../boot/dts/broadcom/bcm47094-dlink-dir-890l.dts   | 13 ++++++-------
 .../boot/dts/broadcom/bcm47094-linksys-panamera.dts |  7 +++----
 .../boot/dts/broadcom/bcm47094-luxul-abr-4500.dts   | 13 ++++++-------
 .../boot/dts/broadcom/bcm47094-luxul-xap-1610.dts   |  6 ------
 .../boot/dts/broadcom/bcm47094-luxul-xbr-4500.dts   | 13 ++++++-------
 .../boot/dts/broadcom/bcm47094-luxul-xwc-2000.dts   |  6 ------
 .../boot/dts/broadcom/bcm47094-luxul-xwr-3100.dts   | 13 ++++++-------
 .../dts/broadcom/bcm47094-luxul-xwr-3150-v1.dts     | 13 ++++++-------
 .../boot/dts/broadcom/bcm47094-netgear-r8500.dts    | 11 +++++------
 arch/arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts  | 13 ++++++-------
 arch/arm/boot/dts/broadcom/bcm53015-meraki-mr26.dts |  6 ------
 .../boot/dts/broadcom/bcm53016-dlink-dwl-8610ap.dts |  6 ------
 arch/arm/boot/dts/broadcom/bcm53016-meraki-mr32.dts |  6 ------
 arch/arm/boot/dts/broadcom/bcm94708.dts             |  8 --------
 arch/arm/boot/dts/broadcom/bcm94709.dts             |  8 --------
 arch/arm/boot/dts/broadcom/bcm953012er.dts          |  4 ----
 arch/arm/boot/dts/broadcom/bcm953012hr.dts          |  8 --------
 arch/arm/boot/dts/broadcom/bcm953012k.dts           |  8 --------
 47 files changed, 122 insertions(+), 278 deletions(-)

diff --git a/arch/arm/boot/dts/broadcom/bcm-ns.dtsi b/arch/arm/boot/dts/broadcom/bcm-ns.dtsi
index 850b74a0fe6a..b2889d483635 100644
--- a/arch/arm/boot/dts/broadcom/bcm-ns.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm-ns.dtsi
@@ -335,8 +335,6 @@ gmac0: ethernet@24000 {
 			reg = <0x24000 0x800>;
 			phy-mode = "internal";
 
-			status = "disabled";
-
 			fixed-link {
 				speed = <1000>;
 				full-duplex;
@@ -359,8 +357,6 @@ gmac2: ethernet@26000 {
 			reg = <0x26000 0x800>;
 			phy-mode = "internal";
 
-			status = "disabled";
-
 			fixed-link {
 				speed = <1000>;
 				full-duplex;
diff --git a/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts b/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
index 433e3719cab6..be027b449bc9 100644
--- a/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
@@ -102,13 +102,16 @@ &usb3_phy {
 	status = "okay";
 };
 
-&gmac2 {
-	status = "okay";
-
+&gmac0 {
 	nvmem-cells = <&et0macaddr 0>;
 	nvmem-cell-names = "mac-address";
 };
 
+&gmac2 {
+	nvmem-cells = <&et0macaddr 1>;
+	nvmem-cell-names = "mac-address";
+};
+
 &srab {
 	status = "okay";
 
@@ -136,10 +139,6 @@ port@4 {
 			nvmem-cell-names = "mac-address";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac68u.dts b/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac68u.dts
index 9b741a402de5..1443a16ca5cd 100644
--- a/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac68u.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac68u.dts
@@ -93,13 +93,16 @@ &usb3_phy {
 	status = "okay";
 };
 
-&gmac2 {
-	status = "okay";
-
+&gmac0 {
 	nvmem-cells = <&et0macaddr 0>;
 	nvmem-cell-names = "mac-address";
 };
 
+&gmac2 {
+	nvmem-cells = <&et0macaddr 1>;
+	nvmem-cell-names = "mac-address";
+};
+
 &srab {
 	status = "okay";
 
@@ -127,10 +130,6 @@ port@4 {
 			label = "lan4";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wxr-1750dhp.dts b/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wxr-1750dhp.dts
index 62b028c0fb1e..110450d707ff 100644
--- a/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wxr-1750dhp.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wxr-1750dhp.dts
@@ -137,14 +137,6 @@ &usb3_phy {
 	status = "okay";
 };
 
-&gmac0 {
-	status = "okay";
-};
-
 &gmac1 {
 	status = "okay";
 };
-
-&gmac2 {
-	status = "okay";
-};
diff --git a/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1166dhp-common.dtsi b/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1166dhp-common.dtsi
index 6704340a9c84..81987183f7b0 100644
--- a/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1166dhp-common.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1166dhp-common.dtsi
@@ -188,7 +188,3 @@ port@8 {
 		};
 	};
 };
-
-&gmac0 {
-	status = "okay";
-};
diff --git a/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1750dhp.dts b/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1750dhp.dts
index 719631423600..3e6fbb62130e 100644
--- a/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1750dhp.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4708-buffalo-wzr-1750dhp.dts
@@ -184,7 +184,3 @@ port@8 {
 		};
 	};
 };
-
-&gmac0 {
-	status = "okay";
-};
diff --git a/arch/arm/boot/dts/broadcom/bcm4708-linksys-ea6300-v1.dts b/arch/arm/boot/dts/broadcom/bcm4708-linksys-ea6300-v1.dts
index 5d5f6bb4fdda..29fe5f70c9e8 100644
--- a/arch/arm/boot/dts/broadcom/bcm4708-linksys-ea6300-v1.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4708-linksys-ea6300-v1.dts
@@ -55,13 +55,16 @@ &usb3 {
 	vcc-gpio = <&chipcommon 10 GPIO_ACTIVE_HIGH>;
 };
 
-&gmac2 {
-	status = "okay";
-
+&gmac0 {
 	nvmem-cells = <&et0macaddr 0>;
 	nvmem-cell-names = "mac-address";
 };
 
+&gmac2 {
+	nvmem-cells = <&et0macaddr 1>;
+	nvmem-cell-names = "mac-address";
+};
+
 &srab {
 	status = "okay";
 
@@ -89,10 +92,6 @@ port@4 {
 			nvmem-cell-names = "mac-address";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm4708-linksys-ea6500-v2.dts b/arch/arm/boot/dts/broadcom/bcm4708-linksys-ea6500-v2.dts
index 5746dd9b7ae4..0f6f3ca16622 100644
--- a/arch/arm/boot/dts/broadcom/bcm4708-linksys-ea6500-v2.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4708-linksys-ea6500-v2.dts
@@ -57,13 +57,16 @@ &usb3 {
 	vcc-gpio = <&chipcommon 10 GPIO_ACTIVE_HIGH>;
 };
 
-&gmac2 {
-	status = "okay";
-
+&gmac0 {
 	nvmem-cells = <&et0macaddr 0>;
 	nvmem-cell-names = "mac-address";
 };
 
+&gmac2 {
+	nvmem-cells = <&et0macaddr 1>;
+	nvmem-cell-names = "mac-address";
+};
+
 &srab {
 	status = "okay";
 
@@ -91,10 +94,6 @@ port@4 {
 			nvmem-cell-names = "mac-address";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm4708-luxul-xap-1510.dts b/arch/arm/boot/dts/broadcom/bcm4708-luxul-xap-1510.dts
index eeda1a7a3ccb..ce67577db6b2 100644
--- a/arch/arm/boot/dts/broadcom/bcm4708-luxul-xap-1510.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4708-luxul-xap-1510.dts
@@ -62,8 +62,6 @@ button-restart {
 };
 
 &gmac2 {
-	status = "okay";
-
 	nvmem-cells = <&et0macaddr>;
 	nvmem-cell-names = "mac-address";
 };
@@ -84,10 +82,6 @@ port@4 {
 			label = "lan";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm4708-luxul-xwc-1000.dts b/arch/arm/boot/dts/broadcom/bcm4708-luxul-xwc-1000.dts
index 71164f47f354..4d30e4b2912a 100644
--- a/arch/arm/boot/dts/broadcom/bcm4708-luxul-xwc-1000.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4708-luxul-xwc-1000.dts
@@ -69,8 +69,6 @@ button-restart {
 };
 
 &gmac2 {
-	status = "okay";
-
 	nvmem-cells = <&et0macaddr>;
 	nvmem-cell-names = "mac-address";
 };
@@ -87,10 +85,6 @@ port@4 {
 			label = "lan";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm4708-netgear-r6250.dts b/arch/arm/boot/dts/broadcom/bcm4708-netgear-r6250.dts
index b1196522c6a7..8d84c98f2a2c 100644
--- a/arch/arm/boot/dts/broadcom/bcm4708-netgear-r6250.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4708-netgear-r6250.dts
@@ -92,13 +92,16 @@ button-restart {
 	};
 };
 
-&gmac2 {
-	status = "okay";
-
+&gmac0 {
 	nvmem-cells = <&et0macaddr 0>;
 	nvmem-cell-names = "mac-address";
 };
 
+&gmac2 {
+	nvmem-cells = <&et0macaddr 1>;
+	nvmem-cell-names = "mac-address";
+};
+
 &usb3 {
 	vcc-gpio = <&chipcommon 0 GPIO_ACTIVE_HIGH>;
 };
@@ -135,10 +138,6 @@ port@4 {
 			label = "wan";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm4708-netgear-r6300-v2.dts b/arch/arm/boot/dts/broadcom/bcm4708-netgear-r6300-v2.dts
index a17cc4e8f0ab..3fbefdd801e8 100644
--- a/arch/arm/boot/dts/broadcom/bcm4708-netgear-r6300-v2.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4708-netgear-r6300-v2.dts
@@ -100,13 +100,16 @@ &usb3 {
 	vcc-gpio = <&chipcommon 0 GPIO_ACTIVE_HIGH>;
 };
 
-&gmac2 {
-	status = "okay";
-
+&gmac0 {
 	nvmem-cells = <&et0macaddr 0>;
 	nvmem-cell-names = "mac-address";
 };
 
+&gmac2 {
+	nvmem-cells = <&et0macaddr 1>;
+	nvmem-cell-names = "mac-address";
+};
+
 &srab {
 	status = "okay";
 
@@ -134,10 +137,6 @@ port@4 {
 			nvmem-cell-names = "mac-address";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm4708-smartrg-sr400ac.dts b/arch/arm/boot/dts/broadcom/bcm4708-smartrg-sr400ac.dts
index 23d39c9e07d2..9ffb826d3488 100644
--- a/arch/arm/boot/dts/broadcom/bcm4708-smartrg-sr400ac.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4708-smartrg-sr400ac.dts
@@ -128,13 +128,16 @@ &spi_nor {
 	status = "okay";
 };
 
-&gmac2 {
-	status = "okay";
-
+&gmac0 {
 	nvmem-cells = <&et0macaddr 0>;
 	nvmem-cell-names = "mac-address";
 };
 
+&gmac2 {
+	nvmem-cells = <&et0macaddr 1>;
+	nvmem-cell-names = "mac-address";
+};
+
 &srab {
 	status = "okay";
 
@@ -162,10 +165,6 @@ port@4 {
 			nvmem-cell-names = "mac-address";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm47081-asus-rt-n18u.dts b/arch/arm/boot/dts/broadcom/bcm47081-asus-rt-n18u.dts
index 059c32126427..0579b9c3be26 100644
--- a/arch/arm/boot/dts/broadcom/bcm47081-asus-rt-n18u.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47081-asus-rt-n18u.dts
@@ -87,13 +87,16 @@ &usb3_phy {
 	status = "okay";
 };
 
-&gmac2 {
-	status = "okay";
-
+&gmac0 {
 	nvmem-cells = <&et0macaddr 0>;
 	nvmem-cell-names = "mac-address";
 };
 
+&gmac2 {
+	nvmem-cells = <&et0macaddr 1>;
+	nvmem-cell-names = "mac-address";
+};
+
 &srab {
 	status = "okay";
 
@@ -121,10 +124,6 @@ port@4 {
 			label = "lan4";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-600dhp2.dts b/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-600dhp2.dts
index c39fd4e9cb4a..b60c985e12f1 100644
--- a/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-600dhp2.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-600dhp2.dts
@@ -152,7 +152,3 @@ port@8 {
 		};
 	};
 };
-
-&gmac0 {
-	status = "okay";
-};
diff --git a/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts b/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts
index ca7d14278340..9118f23094df 100644
--- a/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47081-buffalo-wzr-900dhp.dts
@@ -142,7 +142,3 @@ port@8 {
 		};
 	};
 };
-
-&gmac0 {
-	status = "okay";
-};
diff --git a/arch/arm/boot/dts/broadcom/bcm47081-luxul-xap-1410.dts b/arch/arm/boot/dts/broadcom/bcm47081-luxul-xap-1410.dts
index efe7788c1abd..5e66c1f0ca6e 100644
--- a/arch/arm/boot/dts/broadcom/bcm47081-luxul-xap-1410.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47081-luxul-xap-1410.dts
@@ -62,8 +62,6 @@ button-restart {
 };
 
 &gmac2 {
-	status = "okay";
-
 	nvmem-cells = <&et0macaddr>;
 	nvmem-cell-names = "mac-address";
 };
@@ -80,10 +78,6 @@ port@4 {
 			label = "poe";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm47081-luxul-xwr-1200.dts b/arch/arm/boot/dts/broadcom/bcm47081-luxul-xwr-1200.dts
index 717954be8032..b981cca445a6 100644
--- a/arch/arm/boot/dts/broadcom/bcm47081-luxul-xwr-1200.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47081-luxul-xwr-1200.dts
@@ -110,13 +110,16 @@ &usb2 {
 	vcc-gpio = <&chipcommon 9 GPIO_ACTIVE_HIGH>;
 };
 
-&gmac2 {
-	status = "okay";
-
+&gmac0 {
 	nvmem-cells = <&et0macaddr 0>;
 	nvmem-cell-names = "mac-address";
 };
 
+&gmac2 {
+	nvmem-cells = <&et0macaddr 5>;
+	nvmem-cell-names = "mac-address";
+};
+
 &spi_nor {
 	status = "okay";
 };
@@ -147,10 +150,6 @@ port@4 {
 			nvmem-cell-names = "mac-address";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm47081-tplink-archer-c5-v2.dts b/arch/arm/boot/dts/broadcom/bcm47081-tplink-archer-c5-v2.dts
index a4aa7544bf02..8deb42164644 100644
--- a/arch/arm/boot/dts/broadcom/bcm47081-tplink-archer-c5-v2.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47081-tplink-archer-c5-v2.dts
@@ -146,7 +146,3 @@ port@8 {
 		};
 	};
 };
-
-&gmac0 {
-	status = "okay";
-};
diff --git a/arch/arm/boot/dts/broadcom/bcm4709-asus-rt-ac3200.dts b/arch/arm/boot/dts/broadcom/bcm4709-asus-rt-ac3200.dts
index 1b285996e422..ddd347401110 100644
--- a/arch/arm/boot/dts/broadcom/bcm4709-asus-rt-ac3200.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4709-asus-rt-ac3200.dts
@@ -76,8 +76,6 @@ led-wps {
 };
 
 &gmac0 {
-	status = "okay";
-
 	nvmem-cells = <&et0macaddr 0>;
 	nvmem-cell-names = "mac-address";
 };
@@ -90,8 +88,6 @@ &gmac1 {
 };
 
 &gmac2 {
-	status = "okay";
-
 	nvmem-cells = <&et0macaddr 2>;
 	nvmem-cell-names = "mac-address";
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm4709-asus-rt-ac87u.dts b/arch/arm/boot/dts/broadcom/bcm4709-asus-rt-ac87u.dts
index 101123158e8b..21b8f12658d0 100644
--- a/arch/arm/boot/dts/broadcom/bcm4709-asus-rt-ac87u.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4709-asus-rt-ac87u.dts
@@ -71,9 +71,12 @@ button-restart {
 	};
 };
 
-&gmac2 {
-	status = "okay";
+&gmac0 {
+	nvmem-cells = <&et1macaddr 1>;
+	nvmem-cell-names = "mac-address";
+};
 
+&gmac2 {
 	nvmem-cells = <&et1macaddr 0>;
 	nvmem-cell-names = "mac-address";
 };
@@ -105,10 +108,6 @@ port@3 {
 			label = "lan3";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm4709-buffalo-wxr-1900dhp.dts b/arch/arm/boot/dts/broadcom/bcm4709-buffalo-wxr-1900dhp.dts
index 8a26fb2fa6dc..7675844a6787 100644
--- a/arch/arm/boot/dts/broadcom/bcm4709-buffalo-wxr-1900dhp.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4709-buffalo-wxr-1900dhp.dts
@@ -165,7 +165,3 @@ port@8 {
 		};
 	};
 };
-
-&gmac0 {
-	status = "okay";
-};
diff --git a/arch/arm/boot/dts/broadcom/bcm4709-linksys-ea9200.dts b/arch/arm/boot/dts/broadcom/bcm4709-linksys-ea9200.dts
index 1fe3de996f40..55ac67f3f63c 100644
--- a/arch/arm/boot/dts/broadcom/bcm4709-linksys-ea9200.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4709-linksys-ea9200.dts
@@ -162,9 +162,12 @@ &usb3 {
 	vcc-gpios = <&chipcommon 14 GPIO_ACTIVE_HIGH>;
 };
 
-&gmac2 {
-	status = "okay";
+&gmac0 {
+	nvmem-cells = <&et2macaddr 1>;
+	nvmem-cell-names = "mac-address";
+};
 
+&gmac2 {
 	nvmem-cells = <&et2macaddr 0>;
 	nvmem-cell-names = "mac-address";
 };
@@ -196,10 +199,6 @@ port@4 {
 			nvmem-cell-names = "mac-address";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm4709-netgear-r7000.dts b/arch/arm/boot/dts/broadcom/bcm4709-netgear-r7000.dts
index dcedd0129e2f..40e177d747ce 100644
--- a/arch/arm/boot/dts/broadcom/bcm4709-netgear-r7000.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4709-netgear-r7000.dts
@@ -114,13 +114,16 @@ &usb3_phy {
 	status = "okay";
 };
 
-&gmac2 {
-	status = "okay";
-
+&gmac0 {
 	nvmem-cells = <&et0macaddr 0>;
 	nvmem-cell-names = "mac-address";
 };
 
+&gmac2 {
+	nvmem-cells = <&et0macaddr 1>;
+	nvmem-cell-names = "mac-address";
+};
+
 &srab {
 	status = "okay";
 
@@ -148,10 +151,6 @@ port@4 {
 			label = "lan4";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm4709-netgear-r8000.dts b/arch/arm/boot/dts/broadcom/bcm4709-netgear-r8000.dts
index 58da050aa20b..3b30867d4128 100644
--- a/arch/arm/boot/dts/broadcom/bcm4709-netgear-r8000.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4709-netgear-r8000.dts
@@ -226,8 +226,6 @@ port@4 {
 		};
 
 		port@5 {
-			status = "disabled";
-
 			fixed-link {
 				speed = <1000>;
 				full-duplex;
@@ -245,6 +243,7 @@ fixed-link {
 	};
 };
 
-&gmac2 {
-	status = "okay";
+&gmac0 {
+	nvmem-cells = <&et2macaddr 1>;
+	nvmem-cell-names = "mac-address";
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac3100.dts b/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac3100.dts
index e6dfda3e00ab..a8869c025c21 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac3100.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac3100.dts
@@ -19,8 +19,6 @@ et0macaddr: et0macaddr {
 };
 
 &gmac0 {
-	status = "okay";
-
 	nvmem-cells = <&et0macaddr 0>;
 	nvmem-cell-names = "mac-address";
 };
@@ -33,8 +31,6 @@ &gmac1 {
 };
 
 &gmac2 {
-	status = "okay";
-
 	nvmem-cells = <&et0macaddr 2>;
 	nvmem-cell-names = "mac-address";
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac5300.dts b/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac5300.dts
index 79b089f1dd26..746f06f84ada 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac5300.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac5300.dts
@@ -82,8 +82,6 @@ led-wps {
 };
 
 &gmac0 {
-	status = "okay";
-
 	nvmem-cells = <&et1macaddr 0>;
 	nvmem-cell-names = "mac-address";
 };
@@ -96,8 +94,6 @@ &gmac1 {
 };
 
 &gmac2 {
-	status = "okay";
-
 	nvmem-cells = <&et1macaddr 2>;
 	nvmem-cell-names = "mac-address";
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac88u.dts b/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac88u.dts
index 284d1807c4d0..dbc9b41fdcc1 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac88u.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac88u.dts
@@ -100,8 +100,6 @@ &gmac1 {
 };
 
 &gmac2 {
-	status = "okay";
-
 	nvmem-cells = <&et1macaddr 1>;
 	nvmem-cell-names = "mac-address";
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-885l.dts b/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-885l.dts
index d1595dbfa58d..47355d9afcdb 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-885l.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-885l.dts
@@ -121,9 +121,12 @@ &usb3 {
 	vcc-gpio = <&chipcommon 18 GPIO_ACTIVE_HIGH>;
 };
 
-&gmac2 {
-	status = "okay";
+&gmac0 {
+	nvmem-cells = <&et2macaddr 3>;
+	nvmem-cell-names = "mac-address";
+};
 
+&gmac2 {
 	nvmem-cells = <&et2macaddr 0>;
 	nvmem-cell-names = "mac-address";
 };
@@ -162,10 +165,6 @@ port@4 {
 			nvmem-cell-names = "mac-address";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-890l.dts b/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-890l.dts
index 234fb73f2320..f189af385119 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-890l.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-890l.dts
@@ -119,16 +119,19 @@ et0macaddr: et0macaddr {
 	};
 };
 
-&gmac2 {
-	status = "okay";
+&gmac0 {
+	nvmem-cells = <&et0macaddr 0>;
+	nvmem-cell-names = "mac-address";
+};
 
+&gmac2 {
 	/*
 	 * The NVRAM curiously does not contain a MAC address
 	 * for et2 so since that is the only ethernet interface
 	 * actually in use on the platform, we use this et0 MAC
 	 * address for et2.
 	 */
-	nvmem-cells = <&et0macaddr 0>;
+	nvmem-cells = <&et0macaddr 1>;
 	nvmem-cell-names = "mac-address";
 };
 
@@ -198,10 +201,6 @@ port@4 {
 			nvmem-cell-names = "mac-address";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts b/arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts
index 62b7c249f0bf..ceaa3ed73969 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-linksys-panamera.dts
@@ -239,8 +239,6 @@ port@4 {
 		};
 
 		port@5 {
-			status = "disabled";
-
 			fixed-link {
 				speed = <1000>;
 				full-duplex;
@@ -301,6 +299,7 @@ partition@5200000 {
 	};
 };
 
-&gmac2 {
-	status = "okay";
+&gmac0 {
+	nvmem-cells = <&et2macaddr 1>;
+	nvmem-cell-names = "mac-address";
 };
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-luxul-abr-4500.dts b/arch/arm/boot/dts/broadcom/bcm47094-luxul-abr-4500.dts
index 7ceb53582eb2..ebbc06d3ec7d 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-luxul-abr-4500.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-luxul-abr-4500.dts
@@ -64,13 +64,16 @@ &usb3 {
 	vcc-gpio = <&chipcommon 18 GPIO_ACTIVE_HIGH>;
 };
 
-&gmac2 {
-	status = "okay";
-
+&gmac0 {
 	nvmem-cells = <&et0macaddr 0>;
 	nvmem-cell-names = "mac-address";
 };
 
+&gmac2 {
+	nvmem-cells = <&et0macaddr 1>;
+	nvmem-cell-names = "mac-address";
+};
+
 &spi_nor {
 	status = "okay";
 };
@@ -105,10 +108,6 @@ port@4 {
 			label = "lan1";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xap-1610.dts b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xap-1610.dts
index 6f9c190bc730..1ffa025e8195 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xap-1610.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xap-1610.dts
@@ -60,8 +60,6 @@ button-restart {
 };
 
 &gmac2 {
-	status = "okay";
-
 	nvmem-cells = <&et0macaddr>;
 	nvmem-cell-names = "mac-address";
 };
@@ -99,10 +97,6 @@ port@1 {
 			label = "lan";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xbr-4500.dts b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xbr-4500.dts
index f6b30cfe93fe..edf967aadf07 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xbr-4500.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xbr-4500.dts
@@ -64,13 +64,16 @@ &usb3 {
 	vcc-gpio = <&chipcommon 18 GPIO_ACTIVE_HIGH>;
 };
 
-&gmac2 {
-	status = "okay";
-
+&gmac0 {
 	nvmem-cells = <&et0macaddr 0>;
 	nvmem-cell-names = "mac-address";
 };
 
+&gmac2 {
+	nvmem-cells = <&et0macaddr 1>;
+	nvmem-cell-names = "mac-address";
+};
+
 &spi_nor {
 	status = "okay";
 };
@@ -105,10 +108,6 @@ port@4 {
 			label = "lan1";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwc-2000.dts b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwc-2000.dts
index 0fc6a46b2bee..af6a51857f3d 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwc-2000.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwc-2000.dts
@@ -56,8 +56,6 @@ &uart1 {
 };
 
 &gmac2 {
-	status = "okay";
-
 	nvmem-cells = <&et0macaddr>;
 	nvmem-cell-names = "mac-address";
 };
@@ -74,10 +72,6 @@ port@0 {
 			label = "lan";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3100.dts b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3100.dts
index 7c9852efe597..1de084cb298d 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3100.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3100.dts
@@ -105,13 +105,16 @@ &usb3 {
 	vcc-gpio = <&chipcommon 18 GPIO_ACTIVE_HIGH>;
 };
 
-&gmac2 {
-	status = "okay";
-
+&gmac0 {
 	nvmem-cells = <&et0macaddr 0>;
 	nvmem-cell-names = "mac-address";
 };
 
+&gmac2 {
+	nvmem-cells = <&et0macaddr 5>;
+	nvmem-cell-names = "mac-address";
+};
+
 &spi_nor {
 	status = "okay";
 };
@@ -146,10 +149,6 @@ port@4 {
 			nvmem-cell-names = "mac-address";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3150-v1.dts b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3150-v1.dts
index b2d4f9198460..1ef73542082b 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3150-v1.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-luxul-xwr-3150-v1.dts
@@ -76,13 +76,16 @@ button-restart {
 	};
 };
 
-&gmac2 {
-	status = "okay";
-
+&gmac0 {
 	nvmem-cells = <&et0macaddr 0>;
 	nvmem-cell-names = "mac-address";
 };
 
+&gmac2 {
+	nvmem-cells = <&et0macaddr 5>;
+	nvmem-cell-names = "mac-address";
+};
+
 &pcie_bridge0 {
 	wifi@0,0 {
 		compatible = "brcm,bcm4366-fmac", "brcm,bcm4329-fmac";
@@ -137,10 +140,6 @@ port@4 {
 			nvmem-cell-names = "mac-address";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-netgear-r8500.dts b/arch/arm/boot/dts/broadcom/bcm47094-netgear-r8500.dts
index dff5891f6c38..71b317c3474d 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-netgear-r8500.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-netgear-r8500.dts
@@ -104,9 +104,12 @@ &usb3_phy {
 	status = "okay";
 };
 
-&gmac2 {
-	status = "okay";
+&gmac0 {
+	nvmem-cells = <&et2macaddr 1>;
+	nvmem-cell-names = "mac-address";
+};
 
+&gmac2 {
 	nvmem-cells = <&et2macaddr 0>;
 	nvmem-cell-names = "mac-address";
 };
@@ -138,10 +141,6 @@ port@4 {
 			label = "lan4";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts b/arch/arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts
index 72138fced325..8d4d54f5a789 100644
--- a/arch/arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts
+++ b/arch/arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts
@@ -47,13 +47,16 @@ &usb3_phy {
 	status = "okay";
 };
 
-&gmac2 {
-	status = "okay";
-
+&gmac0 {
 	nvmem-cells = <&et0macaddr 0>;
 	nvmem-cell-names = "mac-address";
 };
 
+&gmac2 {
+	nvmem-cells = <&et0macaddr 1>;
+	nvmem-cell-names = "mac-address";
+};
+
 &srab {
 	status = "okay";
 
@@ -81,10 +84,6 @@ port@4 {
 			status = "disabled";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm53015-meraki-mr26.dts b/arch/arm/boot/dts/broadcom/bcm53015-meraki-mr26.dts
index ddbaf5b7f362..fba8682aae5f 100644
--- a/arch/arm/boot/dts/broadcom/bcm53015-meraki-mr26.dts
+++ b/arch/arm/boot/dts/broadcom/bcm53015-meraki-mr26.dts
@@ -58,8 +58,6 @@ &uart1 {
 };
 
 &gmac2 {
-	status = "okay";
-
 	nvmem-cells = <&macaddr_board_config_66>;
 	nvmem-cell-names = "mac-address";
 };
@@ -126,10 +124,6 @@ port@0 {
 			label = "poe";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm53016-dlink-dwl-8610ap.dts b/arch/arm/boot/dts/broadcom/bcm53016-dlink-dwl-8610ap.dts
index 6f1e0c77cdef..649e635fe8d0 100644
--- a/arch/arm/boot/dts/broadcom/bcm53016-dlink-dwl-8610ap.dts
+++ b/arch/arm/boot/dts/broadcom/bcm53016-dlink-dwl-8610ap.dts
@@ -80,8 +80,6 @@ et1macaddr: et1macaddr {
 };
 
 &gmac0 {
-	status = "okay";
-
 	nvmem-cells = <&et0macaddr>;
 	nvmem-cell-names = "mac-address";
 };
@@ -93,10 +91,6 @@ &gmac1 {
 	nvmem-cell-names = "mac-address";
 };
 
-&gmac2 {
-	status = "okay";
-};
-
 &spi_nor {
 	/* Serial SPI NOR Flash MX 25L1606E */
 	status = "okay";
diff --git a/arch/arm/boot/dts/broadcom/bcm53016-meraki-mr32.dts b/arch/arm/boot/dts/broadcom/bcm53016-meraki-mr32.dts
index aa156b3b749b..000c489458aa 100644
--- a/arch/arm/boot/dts/broadcom/bcm53016-meraki-mr32.dts
+++ b/arch/arm/boot/dts/broadcom/bcm53016-meraki-mr32.dts
@@ -104,8 +104,6 @@ &uart2 {
 };
 
 &gmac2 {
-	status = "okay";
-
 	nvmem-cell-names = "mac-address";
 	nvmem-cells = <&mac_address>;
 };
@@ -169,10 +167,6 @@ port@0 {
 			label = "poe";
 		};
 
-		port@5 {
-			status = "disabled";
-		};
-
 		port@7 {
 			status = "disabled";
 		};
diff --git a/arch/arm/boot/dts/broadcom/bcm94708.dts b/arch/arm/boot/dts/broadcom/bcm94708.dts
index 0ae0c4bd76ef..d0bd9c94bf32 100644
--- a/arch/arm/boot/dts/broadcom/bcm94708.dts
+++ b/arch/arm/boot/dts/broadcom/bcm94708.dts
@@ -48,14 +48,6 @@ &usb3_phy {
 	status = "okay";
 };
 
-&gmac0 {
-	status = "okay";
-};
-
 &gmac1 {
 	status = "okay";
 };
-
-&gmac2 {
-	status = "okay";
-};
diff --git a/arch/arm/boot/dts/broadcom/bcm94709.dts b/arch/arm/boot/dts/broadcom/bcm94709.dts
index e569cdadebbc..ad81b8de7794 100644
--- a/arch/arm/boot/dts/broadcom/bcm94709.dts
+++ b/arch/arm/boot/dts/broadcom/bcm94709.dts
@@ -48,14 +48,6 @@ &usb3_phy {
 	status = "okay";
 };
 
-&gmac0 {
-	status = "okay";
-};
-
 &gmac1 {
 	status = "okay";
 };
-
-&gmac2 {
-	status = "okay";
-};
diff --git a/arch/arm/boot/dts/broadcom/bcm953012er.dts b/arch/arm/boot/dts/broadcom/bcm953012er.dts
index 449d33e2eb82..8ecd5647cc1f 100644
--- a/arch/arm/boot/dts/broadcom/bcm953012er.dts
+++ b/arch/arm/boot/dts/broadcom/bcm953012er.dts
@@ -65,10 +65,6 @@ &spi_nor {
 	status = "okay";
 };
 
-&gmac0 {
-	status = "okay";
-};
-
 &srab {
 	status = "okay";
 
diff --git a/arch/arm/boot/dts/broadcom/bcm953012hr.dts b/arch/arm/boot/dts/broadcom/bcm953012hr.dts
index 23e54d77ad38..c4b20012ef5e 100644
--- a/arch/arm/boot/dts/broadcom/bcm953012hr.dts
+++ b/arch/arm/boot/dts/broadcom/bcm953012hr.dts
@@ -51,18 +51,10 @@ memory@80000000 {
 	};
 };
 
-&gmac0 {
-	status = "okay";
-};
-
 &gmac1 {
 	status = "okay";
 };
 
-&gmac2 {
-	status = "okay";
-};
-
 &nandcs {
 	partition@0 {
 		label = "nboot";
diff --git a/arch/arm/boot/dts/broadcom/bcm953012k.dts b/arch/arm/boot/dts/broadcom/bcm953012k.dts
index 59ee5aa74498..019cdb4005fd 100644
--- a/arch/arm/boot/dts/broadcom/bcm953012k.dts
+++ b/arch/arm/boot/dts/broadcom/bcm953012k.dts
@@ -118,14 +118,6 @@ &usb3_phy {
 	status = "okay";
 };
 
-&gmac0 {
-	status = "okay";
-};
-
 &gmac1 {
 	status = "okay";
 };
-
-&gmac2 {
-	status = "okay";
-};
-- 
2.56.1


