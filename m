Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AED2606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 15:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gxspNBjL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mmiSZr38
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HiZnn+//AXAxUoJQQPsf4xnswcFFqFhw1lyM81fkPu4=; b=gxspNBjLJxZg+0
	WOhpF66fzGpn4SrGATKCiw5xlazWzxTiwZEA5Z2aQpI24J3eNJM1XqOMiHO1RoNvlq2kwLYi4Qnea
	mtErjDlln1Xvy9MVAEPWQux9t4YEvctpNZgH0XzdQGbVStPhL3W8Wpqork5n2hu9x26Ym/m+2ueeW
	XKGMGD9Cx0km5J7+8K2h9btwJhSeN0BW/W1u8XcGcMgQyKH/Y/tliILlaSjCU7+MsCSxDM25p6jNT
	bz2CWUHJggq2Gf03WYR7C6+p8XatkbYc4DgXJBw0iDlqswQLHtnSUrZsvST0J/Te7fBYYza+8OPsk
	0xYVHkoafNnVML4Jh08A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea6I-00000002xXl-1wdp;
	Fri, 18 Dec 2026 15:42:30 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xea6F-00000002xWa-3dJp
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 15:42:29 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso369423466b.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 07:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797608546; x=1798213346; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HiZnn+//AXAxUoJQQPsf4xnswcFFqFhw1lyM81fkPu4=;
        b=mmiSZr38mFffCz/bNToj85MgKi/it7hm6bUWOW2e43n41VTbiQ5C0llvnykLcFUjQf
         eyK+orzVWDsAL4442WupPyBzzRnYqhB1Cb1KH3qJwzEtYkFxdV+2j3p/eMEvVMi632zT
         WOb0LLN8dtlYxDVrJ93nmOAe8XPiK+eEoOQxbxXHz+6SKLF0LPjf80qjsESP8jWkiQXm
         8Kqh3bddXpZO3I1W1j09tHiXI9IoPJkR1VWDBd4EIWimBi5MYj+i69UMRH0CyS47/Ipb
         KlQZsME1LuKY40BcLKgxBbDaSWjKkq6pW23LC7YKAvKjol+qBnE2sp6vD+EWXRWzROaY
         7oQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608546; x=1798213346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HiZnn+//AXAxUoJQQPsf4xnswcFFqFhw1lyM81fkPu4=;
        b=WgsPRXVn+hbfQOHOK8i0FLKigA8ZGD8HRbtToUi6X7TANPC9TQ5F0qpmDiUXPaczOK
         YcBpFMFqJRbVHbUsWn0MEk8kvIG3KxTnD8Xt4W6b8lapXsB2UG2sTDqnSRgEccorRPR1
         kwRxTWzyIqmb8VzuMMCRjFqatVQdWQUzDd6gTw0ZwQ4k7KHv7N/8PG3/OGtTbIV7k/tY
         mPuONH8tJ8hGgzNpCslAoy1IOW6D19BEXyIQX9o2La15sADEVoWAUh3w/LTMAT7E4f9Z
         xMPpt659L7PWoFL8zkgH0N+sDfUB8SqNYzySs5tMJ5b6qx1hxQ9OzW4WxDZ76l2bRFGX
         WmzQ==
X-Forwarded-Encrypted: i=1; AL+hErGdbbwS36zuEfhG4zz5UyM49cgNnGpItGJoGYo2Al2LKFPscfNOY3WdnHtuMdSb+2H1icp8I3jdglMweH+IOZxO@lists.infradead.org
X-Gm-Message-State: AB4q+uHRKvNRg8eACVUNX2P85FewjefOmCuv2EBXIsQ5zwKtmlr5rO8J
	XSdBXJoei2UBlTuVhYWqeOqhJkaLfsqLZqt87Mybrz9JJioX5f4q/s71
X-Gm-Gg: AZFdTZfZ3dY92d6Xpao9pGm4L1gqL6sBUZHWLzj2j3j/Z82yWAVlO69HXc2IFkU+APT
	UmqDjZcTYBg7YWB3M/63S5CvKzCxxWpQUyxiEpEevSgXZlXZPFcq2eFsCa9ZCPRrUFz5lgZP16S
	yfQKePZRLpECPHf6hqJydV+aoFsQ3ZhsnLIzMCODFyH52FRHuldsaYRa3f5AXcRK6ieiGbiAAUc
	h0XwoFzSKlFNZS7+emdKfKCsWVczSUYF8b223zCeXYcwLvGgkZoo8XrPnxh1aRB9X3ksUAFCXBs
	UP3bYT1TygCrV/jePANRtnzygwyivQ0WDU3BMquqNRTI9pcfk1YcWr1wcM9n/0NLwvQ5YeTpvSR
	mlCckrUkkSJTlSUMiF9CUiPvccYgA6YULkfmfKQHvoj3CMoHldea80JWUM8f18EJrnXm3x3ltOJ
	OgpC8ygJ4GVAkiaEgKYk6O+Ag+Mfgm8ioRNBc3AJIEUhcEX0lJ24AHz5OnINcq6RVPVNhf05S56
	Tta9kgqXw87X/D+74QlQiB4IgflmSOgVroQhfoqWd1nnOZcJmTqGvI5l3rp0gn1M0B1BytRp1J+
	oolYWlyrCogh26/K+8Xg5rwhqN7bRh2Ll9gV0msn9h/DSIzTRTYd+arihV30GsGSW2USivxH6+y
	Z
X-Received: by 2002:a17:907:8e88:b0:c55:5eb6:7ee8 with SMTP id a640c23a62f3a-c56a37692fbmr468749566b.42.1797608545699;
        Fri, 18 Dec 2026 07:42:25 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm47778066b.32.2026.12.18.07.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:42:25 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: broadcom: bcmbca: bcm4908: Add DT for TP-Link Archer AX11000 v1
Date: Fri, 18 Dec 2026 16:42:17 +0100
Message-ID: <20261218154217.559880-3-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218154217.559880-1-kudzo51@gmail.com>
References: <20261218154217.559880-1-kudzo51@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_074228_314963_496B8E90 
X-CRM114-Status: GOOD (  15.94  )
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

The TP-Link Archer AX11000 v1 is a router based on the BCM4908, with 1 GiB
of RAM and 512 MiB of NAND. Describe its buttons, its USB ports, the four
LAN sockets on the SoC's switch, and the bootloader and firmware
partitions of its NAND.

As on the Archer AX6000 v1, the case numbers these LAN sockets in the
opposite order to the switch ports: socket 1 is port 3.

Port 7 of the switch is left out for the same reason as on the
AX6000 v1: the crossbar can connect it to the SerDes, which leads to the
2.5G WAN PHY, or to the RGMII pins of the BCM53134, and bcm_sf2 cannot
route the SerDes yet.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 arch/arm64/boot/dts/broadcom/bcmbca/Makefile  |   1 +
 .../bcm4908-tplink-archer-ax11000-v1.dts      | 113 ++++++++++++++++++
 2 files changed, 114 insertions(+)
 create mode 100644 arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax11000-v1.dts

diff --git a/arch/arm64/boot/dts/broadcom/bcmbca/Makefile b/arch/arm64/boot/dts/broadcom/bcmbca/Makefile
index 2fe00776b59f..44baa7023e97 100644
--- a/arch/arm64/boot/dts/broadcom/bcmbca/Makefile
+++ b/arch/arm64/boot/dts/broadcom/bcmbca/Makefile
@@ -5,6 +5,7 @@ dtb-$(CONFIG_ARCH_BCMBCA) += \
 				bcm4906-zyxel-ex3510b.dtb \
 				bcm4908-asus-gt-ac5300.dtb \
 				bcm4908-netgear-raxe500.dtb \
+				bcm4908-tplink-archer-ax11000-v1.dtb \
 				bcm4908-tplink-archer-ax6000-v1.dtb \
 				bcm94908.dtb \
 				bcm4912-asus-gt-ax6000.dtb \
diff --git a/arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax11000-v1.dts b/arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax11000-v1.dts
new file mode 100644
index 000000000000..98d51737f918
--- /dev/null
+++ b/arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax11000-v1.dts
@@ -0,0 +1,113 @@
+// SPDX-License-Identifier: GPL-2.0-or-later OR MIT
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+
+#include "bcm4908.dtsi"
+
+/ {
+	compatible = "tplink,archer-ax11000-v1", "brcm,bcm4908", "brcm,bcmbca";
+	model = "TP-Link Archer AX11000 v1";
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x00 0x00 0x00 0x40000000>;
+	};
+
+	gpio-keys-polled {
+		compatible = "gpio-keys-polled";
+		poll-interval = <100>;
+
+		key-led {
+			label = "LED";
+			linux,code = <KEY_LIGHTS_TOGGLE>;
+			gpios = <&gpio0 22 GPIO_ACTIVE_LOW>;
+		};
+
+		key-wps {
+			label = "WPS";
+			linux,code = <KEY_WPS_BUTTON>;
+			gpios = <&gpio0 23 GPIO_ACTIVE_LOW>;
+		};
+
+		key-restart {
+			label = "Reset";
+			linux,code = <KEY_RESTART>;
+			gpios = <&gpio0 26 GPIO_ACTIVE_LOW>;
+		};
+
+		key-wifi {
+			label = "WiFi";
+			linux,code = <KEY_RFKILL>;
+			gpios = <&gpio0 30 GPIO_ACTIVE_LOW>;
+		};
+	};
+};
+
+&usb_phy {
+	brcm,ioc = <1>;
+	brcm,ipp = <1>;
+	status = "okay";
+};
+
+&ehci {
+	status = "okay";
+};
+
+&ohci {
+	status = "okay";
+};
+
+&xhci {
+	status = "okay";
+};
+
+&ports {
+	port@0 {
+		label = "lan4";
+	};
+
+	port@1 {
+		label = "lan3";
+	};
+
+	port@2 {
+		label = "lan2";
+	};
+
+	port@3 {
+		label = "lan1";
+	};
+};
+
+&nand_controller {
+	status = "okay";
+};
+
+&nandcs {
+	nand-ecc-strength = <4>;
+	nand-ecc-step-size = <512>;
+	nand-on-flash-bbt;
+
+	partitions {
+		compatible = "brcm,bcm4908-partitions";
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		partition@0 {
+			label = "cferom";
+			reg = <0x0 0x100000>;
+			read-only;
+		};
+
+		partition@100000 {
+			compatible = "brcm,bcm4908-firmware";
+			reg = <0x100000 0xf900000>;
+		};
+
+		partition@fa00000 {
+			compatible = "brcm,bcm4908-firmware";
+			reg = <0xfa00000 0xf900000>;
+		};
+	};
+};
-- 
2.56.1


