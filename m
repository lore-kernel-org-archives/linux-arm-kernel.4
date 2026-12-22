Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AD1606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 13:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MFFn3jPx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9ZxIO5x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hZT98k1q5WjvEKxFogVWUqoWmF2wNPm5DtB0WheQBtY=; b=MFFn3jPxbQQZGc
	hX0Kyu2oTAD2Y4Pt1YQtyd0FR5sl9yWKTGD7fZfJ/ACGZdAhs+WYmosrOUAg0ajMFvZg+GrZNWcbh
	L7b0oIIWSFFYnUYOx/MUl4VZSD3XyTPpHGPCVmcvp56qhsjrJUg51Zv8doQQnqXlQPLOh9KwmM5JK
	SBmsHjs6wpVmFOfjczWwgw+rahiudxoVxYlUbqt9/CWgwL/Xt7aS6DRgA8M5dK1onWXy3ZcqiJp6z
	8RDuozj+Pkdpi7iZaIyb2rX3RTIuRwC/Be5a1aHuLxA933mYuHbMEt1OOaPTVrW9ytLwxiMLiQReG
	ygK+vzHdW8mPVDfsVQVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0Az-0000000AnDq-1vrH;
	Tue, 22 Dec 2026 13:45:13 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0AZ-0000000Amfp-2JXs
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 13:44:48 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso642952f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 05:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947086; x=1798551886; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hZT98k1q5WjvEKxFogVWUqoWmF2wNPm5DtB0WheQBtY=;
        b=E9ZxIO5xF/oQ37FoXZeymSPPLmzppO7I0NWzAQejfrnIz5XifdojHRYOctZy9OnPBQ
         m8jCjiEX10N6K2TPxB87MKsNd7wHaJB8udHhuQRYI1owhzqCl4Wy+pKCXTlEthpS22BQ
         81loRiUNrTxHGXlsP2gvAFF9gF4jc1T5PVJtvIYoEFci1fo3+jlswabm8HGw8vSuKGJu
         vNPLMzxrq4kikSo0E5+X48+0ZgHu9bVWI7O23vDIlpPPcMSuwqV2STtp64b5NVAMF9F5
         5hqKZuq3ZdlRevCVVwPBwHSjp1ovkncwQoS+M0Sx4cbWs5ycQxcJipnX2zDK3KOo38P+
         wtNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947086; x=1798551886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hZT98k1q5WjvEKxFogVWUqoWmF2wNPm5DtB0WheQBtY=;
        b=J/eqp+fzyrzPnINHjK4dHbwi2N7UJbOetl789Plw3i+jD9DSTzN9DA7lpHep4In5Y5
         3QNa14JtRk9Mb6eOdnjQVhLdiI3e45Gm4ZVr0MVoJQdbIbHorJM9GudjLcZYVmuRKmcL
         De85d7pFFrIp5Kr9h61iq5PQok3EoxASykvHXvCI2mzNZc8oVGeHdE7iHHoGFlVN1TwY
         xYwbn71NhVlcaVW8DIasdWpkrC6/6/tfvyHbBrDVhqNskZFgQSriyJt9gzA2jCqm6a+J
         GjutGA2Qm1R0ayoDkHY2GgucjkfQnPAUWyCKIORMmgzEWqyto6sHZpAtpMtu3FwgkKmw
         9roA==
X-Forwarded-Encrypted: i=1; AL+hErFKwga2XYI7zBVCYVSObW0w8hU0HrtAwQqzhKu66lAdPeIj9ZPcGflprgku8nP12KJX3ZJtJ2scASOO2P4nAC6+@lists.infradead.org
X-Gm-Message-State: AB4q+uF9ib0s93wL+HNDGMBEZQxU+dci9SYqWVEGHuLorGXm1SPSohhZ
	iPORVmEynnPqVpzS7EC0KYsydxgBJO0ZQFWJq0D5CYegLPlwgiz5Bl/3
X-Gm-Gg: AZFdTZfRFlw6zX3Mz+r+9BYAukILhQEvj6rIPKaU23NSMytkeSTDInd9zGCr8Qcx/1Y
	1ORxA6gUPEFwiFXEfpqFEIY/LHotcYov3mE8Hrp40Ocgz4EwLdfEtPDADbUVW7JSPCYwMSpj69e
	Gvc34yzRIv6FSVuO44fzCeLXTvGpl+uOwRqQhK63mKp7v/FG+/sPtf112a4tACJjadiCVNcJ/wD
	QA/cHfteOHbt/5muRGg2ksIVdz5oBjuBm8eKQZylMi3qCgbuwJDqDOXvWmv27cheouwKc0m2/wm
	dGasEl64NBBvgJDHEX/GR73teRN2xRb4cB5nZzUroFlCXdbXGS0WnPv/7P/sdXysTx1TFuGFcXL
	IN+Buf9lgNyf+6Y+giLWr0ag6PuhQVARjeUO4w/C7kxPHBVMF3oMqBcyomBPJLAumPqlt1Wcl26
	whiiDOnrbdaliyyRi4e2VWrDuwDzMgOJ/obw2xDHGv6HF5TGYX0dBBjV3HEQjqRV9g4htRMkizp
	MrHnQ3tGas8coWuhetUfVX+0gNCU7S9aBu7WJGbG/p5aM0d79VlVl03mVseBJZ30ZSiug3Sj2aX
	YCjyRnb4yJGloqT1fWtHO9OUHsTPraicCgIaXk3j8x71kXWjujf+z2Vt1oaN9xuACllZ9uA60pa
	BuOzXQ/AwiRo2Y4W1Vi2C
X-Received: by 2002:a05:6000:4a12:b0:4f1:3640:a85b with SMTP id ffacd0b85a97d-4f13640a991mr2784325f8f.39.1797947085867;
        Tue, 22 Dec 2026 05:44:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:45 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v13 02/05] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Tue, 22 Dec 2026 14:44:40 +0100
Message-Id: <20261222134443.120120-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134443.120120-1-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_054447_667828_5E0D56D9 
X-CRM114-Status: GOOD (  16.82  )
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

The RK3568 has an NVDLA-derived NPU at fde40000 with its own IOMMU at
fde4b000. Add both nodes (disabled by default) and the NPU power-domain
child under the PMU power-controller, in its own VD_NPU group.

The nodes live in rk3568.dtsi rather than rk356x-base.dtsi. The RK3566
has an NPU too and works with this driver (verified by Jiaxing Hu on a
TaishanPi 1M), but its MMU is a v2 revision using the generic
rockchip,rk3568-iommu compatible, while the RK3568 NPU MMU is an
earlier v1 revision with 32-bit DTE/PT fetch (the NPU-specific
compatible added later in this series); keeping the nodes here avoids
giving the other SoCs sharing rk356x-base.dtsi an NPU node wired to the
wrong MMU. (rk3562.dtsi does not include rk356x-base.dtsi.)

pd_npu also gets PCLK_NPU_PRE: PD_NPU contains an APB NIU
(SRST_P_NPU_NIU) that needs this gateable non-critical clock.

Besides the SCMI compute clock, assign the CRU CLK_NPU to 200 MHz so the
NPU AXI bus clock comes up at 200 MHz rather than the 12 MHz boot
default (ACLK_NPU_PRE/ACLK_NPU are pure gates fed by CLK_NPU).  CLK_NPU
is listed BEFORE SCMI_CLK_NPU on purpose: __set_clk_rates() applies
assigned-clock-rates in order, and CLK_NPU is a writable mux, so
writing it after the SCMI clock could reparent it away from its
PVTPLL parent and clobber the firmware's clock configuration.

The power-domain deliberately carries no pm_qos: qos_npu sits behind
the NPU NoC, which is gated until the domain powers up.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568.dtsi      | 45 +++++++++++++++++++
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi |  9 ++++
 2 files changed, 54 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 2f42bf26f..185595250 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -8,6 +8,51 @@
 / {
 	compatible = "rockchip,rk3568";
 
+	/*
+	 * NPU and its dedicated MMU. The RK3566 has an NPU too and works
+	 * with this driver, but its MMU is a v2 revision using the generic
+	 * rockchip,rk3568-iommu compatible; the RK3568 NPU MMU is an
+	 * earlier v1 revision with 32-bit DTE/PT fetch (see the
+	 * rockchip,rk3568-npu-iommu compatible), so these nodes stay in
+	 * rk3568.dtsi and must not move to the shared rk356x-base.dtsi.
+	 */
+	rknn_core_0: npu@fde40000 {
+		compatible = "rockchip,rk3568-rknn-core";
+		reg = <0x0 0xfde40000 0x0 0x1000>,
+		      <0x0 0xfde41000 0x0 0x1000>,
+		      <0x0 0xfde43000 0x0 0x1000>;
+		reg-names = "pc", "cna", "core";
+		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
+		clocks = <&cru ACLK_NPU>, <&cru HCLK_NPU>,
+			 <&scmi_clk SCMI_CLK_NPU>, <&cru PCLK_NPU_PRE>;
+		clock-names = "aclk", "hclk", "npu", "pclk";
+		/*
+		 * Only the CRU clock is assigned here: the PVTPLL compute
+		 * clock is SCMI/TF-A managed and must only be programmed while
+		 * PD_NPU is powered on, but of_clk_set_defaults() runs before
+		 * the PM domain is attached at probe.  The rocket driver sets
+		 * it in its runtime resume callback instead.
+		 */
+		assigned-clocks = <&cru CLK_NPU>;
+		assigned-clock-rates = <200000000>;
+		resets = <&cru SRST_A_NPU>, <&cru SRST_H_NPU>;
+		reset-names = "srst_a", "srst_h";
+		power-domains = <&power RK3568_PD_NPU>;
+		iommus = <&rknn_mmu_0>;
+		status = "disabled";
+	};
+
+	rknn_mmu_0: iommu@fde4b000 {
+		compatible = "rockchip,iommu";
+		reg = <0x0 0xfde4b000 0x0 0x40>;
+		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
+		clock-names = "aclk", "iface";
+		clocks = <&cru ACLK_NPU>, <&cru HCLK_NPU>;
+		power-domains = <&power RK3568_PD_NPU>;
+		#iommu-cells = <0>;
+		status = "disabled";
+	};
+
 	cpu0_opp_table: opp-table-0 {
 		compatible = "operating-points-v2";
 		opp-shared;
diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 1a4562df2..76ffb110b 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -512,6 +512,15 @@ power-domain@RK3568_PD_GPU {
 				#power-domain-cells = <0>;
 			};
 
+			/* These power domains are grouped by VD_NPU */
+			pd_npu: power-domain@RK3568_PD_NPU {
+				reg = <RK3568_PD_NPU>;
+				clocks = <&cru ACLK_NPU_PRE>,
+					 <&cru HCLK_NPU_PRE>,
+					 <&cru PCLK_NPU_PRE>;
+				#power-domain-cells = <0>;
+			};
+
 			/* These power domains are grouped by VD_LOGIC */
 			power-domain@RK3568_PD_VI {
 				reg = <RK3568_PD_VI>;
-- 
2.39.5


