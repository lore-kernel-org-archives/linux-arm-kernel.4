Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FB8606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MxWOBQCC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATaJZmdS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nWylTqHr0WC7eSrL7AzWXr8UaTCXOBJrKrc7eqGPmUk=; b=MxWOBQCCfv5Xbt
	CZ6gdyji8s/lFjj5ejNq1Tja2bgDw3xWeXRyuLmE7OvbJx4XYBMYjJp+xQVNaivZ3ekqQkOH4SkJD
	hmFLC2gyJ8VqlGj0AaCoG4+Bb8lvd4jBVY4Gv7OJuTKEgyOor2x6UAPcffa6rwau1q+oESSVAOTU+
	P6L3t1OHycnUxbxjtDSNO/3j0ApefTqqt4sUdic2xRzuabkQ27sBDHjCFpXp2vOrQaPdqmv5wZFis
	NvD2RME3K8DBysRD3d3wstBGUb4EqoecWsswpcOPqtMJy50wswbK4IuyGvtq9cWOKJgjFPBJvDG8N
	nQk0ar38WiOg0c3/w2rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUwX-00000000i6a-0Qkd;
	Fri, 04 Dec 2026 15:11:25 +0000
Received: from mail-ed1-f50.google.com ([209.85.208.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUwI-00000000hzX-3WVb
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 15:11:23 +0000
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so1479073a12.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 07:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397068; x=1797001868; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nWylTqHr0WC7eSrL7AzWXr8UaTCXOBJrKrc7eqGPmUk=;
        b=ATaJZmdSLTOyMcRJF5FFUTeypjfVKbNzBzq32ZbycsT2Gr1Sm/wt8ZSzwtlYAE30VU
         6ERkxD7mImcr/g6cVIX0b4zNd4C8pQJCgqj8fBYU8fuQqD/8JZAPXoy3sfriQSq3Bx/5
         GUrvFjjTQQFk/IjpAM1BA2JIQ2BHXe+4zm+tTKlC0zI6X+Lp0ERmQk6nVs+jT8fs500I
         CBAu8SyzJL2QWPhQSVUQxzUEn0xHmJY4uWvc2h/9qO4djOTqqKg7kBtzNxRe8BFSc3pt
         X1QviCHnsnzfUR7L3ZCO5TVbbxUjCRncCuUPO/bFjuEUB1nwPouKTNnfGquwXQEQxcH0
         eX4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397068; x=1797001868;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nWylTqHr0WC7eSrL7AzWXr8UaTCXOBJrKrc7eqGPmUk=;
        b=lzsITCOXM7GQ3BhFPdzDxNPClrUvetb3sjWn4GJJc8+NQWj8Oz62FXovtHz0i1b6ke
         r/lD4EERNogRj9JLmo51nx2kTkbExkI9LtBf7B/gf5PR7JCm3yTeaF2dVst/coJta3Gx
         DIl/Df423jE5BOFOog1S0TKJIFkuQKcPCXDqsYe3kAE+mAeLbLi10Mvw7l40PH89zUYt
         92K3OPmjmJmQ7gVz0K2T+6XtgDS0PECpw6hStRfV7s8sQiVjBHqgdfL/Dv6LuJxSKhEf
         MKtDUtDVLMB6O/25TF9o3KqwCdvkQF6bR2g6lN01Pa1KY+Chg2CRF6Gi5mdvVbgSOB/6
         SfeQ==
X-Gm-Message-State: APuU4Z8P9WdPBCyIl2LGpjd6C/RVkC6ppZ05TcpF2ThIOqHHuihmlin4
	9gX+Efgfg9p8EGoLSe+8wZErE7/iUrDnNMXSYQpePUsLzEM1+nf4jCyUBNzKnyjO
X-Gm-Gg: AZFdTZdkxelbzGiXi3c05YIj0POBrgobSzhA5mTPh3DQXOOR94tfZX9rUswawHyXqQu
	hCpHq8Xxm7WPBJGtAmK3yUWPz/xaCrYdsfI6sW24XtQD5r5S0GQAsMWg+eJhX/X+gJiwezGc7SM
	9huBfgx13nqGvcWEcXMYlFkr7296eYf2n6BEcCqSnRwu9+9PtVd7uQMFfjOgA2jWZFru4jzYQSx
	JzzieNXSoEqzgVrhJfUagrheZ+igxwO/jljb2Kax3zF5Mu8P1pYEeC/rEqJonJZ+dfNYBctJhi8
	1kUd6+oMuE28cjYHhVjIlvm7a6X+2RftC1A+uEC4MH/lMQRw8enXvq2eNKiQJbVsW51+uUaK5/I
	tmWo3FSzNOGYoBKCSKqhkixuF3ITgJD0BSCSDXHQ+bFQFGomcKpZwmJSLL3uPqjj7DUr4u2Pc3G
	tn0Y1sDHHrAXpeZadP3oxsLV0ABAvmmRTL4j5rOj6J4y60lxG7b7cZaFsXTW2ASe84jqZ2Aq3Wi
	NF0+Fu+bnxDa9FUoHs6Vx9uuJvMae6YiMAh+g1SSDDq1pgxGsCioZKa2vdEYxEL3fORqEWxn3c9
	CQPovx6oFNTuhEA0CF2bDB7eZHM5
X-Received: by 2002:a05:6402:5d2:b0:6bc:48c8:e065 with SMTP id 4fb4d7f45d1cf-6bcc1837d03mr1555476a12.17.1796397068248;
        Fri, 04 Dec 2026 07:11:08 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbf9dec5sm943468a12.8.2026.12.04.07.11.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:11:07 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 6/6] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Fri,  4 Dec 2026 16:10:52 +0100
Message-ID: <20261204151052.393800-7-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204151052.393800-1-wafgo01@gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_071118_368058_31192DD7 
X-CRM114-Status: GOOD (  15.93  )
X-Spam-Score: -1.8 (-)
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

BCM6755, 512 MiB RAM, 256 MiB NAND, CFE bootloader.

Working: serial, 4 CPUs, watchdog, reboot, NAND (read-only, stock
layout) and the WAN port.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 124 ++++++++++++++++++
 2 files changed, 125 insertions(+)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts

diff --git a/arch/arm/boot/dts/broadcom/Makefile b/arch/arm/boot/dts/broadcom/Makefile
index 2552e11b5..c41ea0b50 100644
--- a/arch/arm/boot/dts/broadcom/Makefile
+++ b/arch/arm/boot/dts/broadcom/Makefile
@@ -40,6 +40,7 @@ dtb-$(CONFIG_ARCH_BCM2835) += \
 dtb-$(CONFIG_ARCH_BCMBCA) += \
 	bcm6846-genexis-xg6846b.dtb \
 	bcm947622.dtb \
+	bcm6755-asus-rt-ax56u.dtb \
 	bcm963138.dtb \
 	bcm963138dvt.dtb \
 	bcm963148.dtb \
diff --git a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
new file mode 100644
index 000000000..999270e94
--- /dev/null
+++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
@@ -0,0 +1,124 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * ASUS RT-AX56U (BCM6755, BCM47622 family)
+ *
+ * Stock CFE has no PSCI, so brcm,bca-smp is used for the secondary CPUs.
+ */
+
+/dts-v1/;
+
+#include "bcm47622.dtsi"
+
+/delete-node/ &{/psci};
+
+/ {
+	model = "ASUS RT-AX56U";
+	compatible = "asus,rt-ax56u", "brcm,bcm47622", "brcm,bcmbca";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x0 0x20000000>;
+	};
+};
+
+&CA7_0 {
+	/delete-property/ enable-method;
+};
+
+&CA7_1 {
+	enable-method = "brcm,bca-smp";
+};
+
+&CA7_2 {
+	enable-method = "brcm,bca-smp";
+};
+
+&CA7_3 {
+	enable-method = "brcm,bca-smp";
+};
+
+&uart0 {
+	status = "okay";
+};
+
+&mdio {
+	status = "okay";
+
+	wan_phy: ethernet-phy@8 {
+		reg = <8>;
+	};
+};
+
+/* WAN, internal GPHY */
+&sysport0 {
+	phy-handle = <&wan_phy>;
+	phy-mode = "internal";
+	local-mac-address = [7c 10 c9 e2 3a b0];
+	status = "okay";
+};
+
+&nand_controller {
+	brcm,wp-not-connected;
+	status = "okay";
+};
+
+&nandcs {
+	brcm,nand-ecc-use-strap;
+
+	/* stock layout */
+	partitions {
+		compatible = "fixed-partitions";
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
+			label = "image";
+			reg = <0x100000 0x5f00000>;
+			read-only;
+		};
+
+		partition@6000000 {
+			label = "image_update";
+			reg = <0x6000000 0x5f00000>;
+			read-only;
+		};
+
+		partition@bf00000 {
+			label = "misc1";
+			reg = <0xbf00000 0x800000>;
+			read-only;
+		};
+
+		partition@c700000 {
+			label = "misc2";
+			reg = <0xc700000 0x2f00000>;
+			read-only;
+		};
+
+		partition@f600000 {
+			label = "misc3";
+			reg = <0xf600000 0x100000>;
+			read-only;
+		};
+
+		partition@f700000 {
+			label = "data";
+			reg = <0xf700000 0x800000>;
+			read-only;
+		};
+	};
+};
-- 
2.56.1


