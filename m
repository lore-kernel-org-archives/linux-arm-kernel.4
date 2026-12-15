Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E80606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sqOenBAl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=f4D8K6Hm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHo8NNaO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AdXEpKQ2gpUccgFdNRb7k6wGaFpT/viJ5uHSUS7CMqs=; b=sqOenBAlUf0dAl
	aRhG+aV4DRdpMrvYuhqRed+2vfBBbpb5JzqLEfQL3xiZtLyqsgCbafPV8paiO6BdSXXZAuNXoJ93I
	WNVas7D5nu7iIqtN0EAIiUhQIEzZeLqaZJldWAOCYAh74mVISiSuJUlcJv16GcqNrwaHlD+rZAGS+
	z4KXG/jgdR38XzpC/TX/4ddr+MCDXbwoeL6DFPZ57/eBAZZQJILVvsXul/9ixJizlTU2PlmVltVBq
	zdBLbxc1IWktSAn3X5fIgUmKpbr3V0EMIYe2E4AhYHptUw7fKQfdI3908eP15CCPKFAsOtKx3vhQu
	h1RJHw6Hd+iFet1Ld49Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0k-0000000ACwJ-05PW;
	Tue, 15 Dec 2026 10:43:58 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0a-0000000ACcc-2AiT
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 15 Dec 2026 10:43:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=AdXEpKQ2gpUccgFdNRb7k6wGaFpT/viJ5uHSUS7CMqs=; b=f4D8K6HmygL3JoolofXifAN6aW
	B/PAQjasXzfqmMM0UkMyn2DLghO45aI8nGpZwle8Dxa8dOKRWcWatfJEGSBtOhbQFIOzZcx7GOBpa
	Niz9k77RB5uxe9JRuHnj3ag4zOWhz3JC6pXNSzmkkgBvBRdRJqxHlpuj6qoa4ih2qYPWGClSGu0ot
	8o3d4QxywT8S5M4z5rEGCkSa4GXJTVSr1Phj36yyUPZVFgKAnIPNkmaWEcA8/vbeWI9zVwC4x5XIb
	NbZMj/lBnnHQ+5ZwEa/FDluzxp7qJyHIMLgdwHwIcBloOhDvxrB9IRDH9mzvb8Z2ZAmSrRxeAB+mC
	lub4BihQ==;
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0U-00000005VX0-0jBN
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:44 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4a358881793so358872f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331419; x=1797936219; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AdXEpKQ2gpUccgFdNRb7k6wGaFpT/viJ5uHSUS7CMqs=;
        b=iHo8NNaOZoUb60DWXlFEezlwhejH5WTKPdFjQJehdpMsXpJxJiDs3tYBc1QyJBj9Jl
         K2DWlpeeQ5w5uTDZx704EvqkUUPMr7XTjQNa8QRZWpBNT9/nR4oivsIxsXVhelMCVnyc
         uDb+Nvy0O2SLRZ1JRcajYxD2tSBR47cVv1FKwgR+36wI1uzjeALABa8zoL5SI2yTZH68
         mNyB537At8JBvnULl5fh2abi4Cakza8Zy/W5oOGneiH4SRbF4l5eybe1H9xVB5PPV0Cp
         kYzaKOHe+hVkldEFVvDd1iAsOeH5b+XANIs3n6IMMxJFrsX6OCYuk2nRbjNVrDNq28JR
         7Ziw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331419; x=1797936219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AdXEpKQ2gpUccgFdNRb7k6wGaFpT/viJ5uHSUS7CMqs=;
        b=mvk2LhalG6cML8GyU5CmDtnxJwmYKGU+35fbWPp690rGIrVkm3O5Eyq3yV2cuz47zr
         Fp/bVH7kgPaVppT+XEBaVPta7tk22gt0WxZkyhCmGpACIfFdZYSGpC62cL69q5N8c2Xp
         oI1Fy2Dx5sr1MKK1vYF9ymBF9LGZULAEID+HejdFDCshQPHPKrFGgS2SZ58Pxi7/Rg1o
         pftMMJP+ijX8bFgIgDG1+nhzPOFapNrmAeIF27Sy1/CV9vig0OJZE8FO9Ls4d1AT5kjz
         x6IKprmQjisiaMRU4whxRtmfBbYGrtRv9ogSTGA0sXrUauNQUawyEDmC5u6h+csI5hyj
         0AEQ==
X-Forwarded-Encrypted: i=1; AL+hErFpIrfSPxIlqsf4VGyzlv9ZUfovWr18u61HejQB8x4fhHT3nd7ONFt6UPNGxevmmqVrV2qTVgSggfSwELczPsGh@lists.infradead.org
X-Gm-Message-State: AB4q+uGg8yPfQn/xQZdb9XI9XOxSL6FcTd6CA4sy0v8oDjZ7fd4lJlPw
	jeXcRDEcqJibzLnDl++kyXU4wiRAhxtj+ShdHBJdfg7pw8zyWZsqF6DQ
X-Gm-Gg: AZFdTZd5LHKKVJbkAejA3sRHkch3v0Yu5zDgXjYLskSzqkFfeBqu5vCPFkwSlzahFfa
	WTAEqcaqSveAw/Yfkf0MbhjRSX7Pnij9GG61hy0YtjUZEANw7rs+FYpqeS/XZND+dVlMt9cET1Y
	2HFRM5JnnQs/8Ri4NU2nGHeQadRegPw66GfSjouke0BEWiGTB6XbFht6ORRG2QgR40+yBKmjKyc
	mAiYcKeAXxgN7SXZi3SfrZ39MwvudLNUtsmxcxBGbjvc537i3ufWf38A1hm3DvOrgVwE5OUeEor
	1F/oEd8Fx/oAQYM75nFQQpIcOjNEbW19jJbIeBbN2oZ0R0WYB/BCb42l7Ml07E/uN83R1zaFmzU
	/dyhV7ARQL1NHE88ST+3+fjy8JFDbGzehCT8qsTmt2+d2R2unFpjbqxAREqsAzV1uhzTg8sq2ud
	DNpSqfhK7iGzan4Gk3Kp0DC4sY1V/AzUpnYhzsJ7mxeVuD6WHBSmclCHOmZkbsuhc6v/OcEWu4J
	FCP3PhQxTDnMhMg747vx+9y6Y8Y1boEkhhvp1f3iWJGpn48nEaz/5b/o2wA4hRCTQ0Y3d1HUzba
	AQeWLc2OxWykQ+e2dX3FqtYaCdv2eXizpTnrwqP05ms6wbsgDBhrXk9ea7x1X5R+Ltv9Fqws1yk
	=
X-Received: by 2002:a05:6000:4205:b0:49a:9499:7909 with SMTP id ffacd0b85a97d-4e9240c863fmr2760122f8f.35.1797331419370;
        Tue, 15 Dec 2026 02:43:39 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:39 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 07/15] arm64: dts: rockchip: rk356x: Add the NPU and
Date: Tue, 15 Dec 2026 11:43:24 +0100
Message-Id: <20261215104332.1959585-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_104342_542300_A8EE3E4D 
X-CRM114-Status: GOOD (  12.89  )
X-Spam-Score: 0.1 (/)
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

From: Midgy BALON <midgy971@gmail.com>

 its IOMMU

The RK3568 has an NVDLA-derived NPU at fde40000 with its own IOMMU at
fde4b000. Add both nodes (disabled by default) and the NPU power-domain
child under the PMU power-controller, and point rockchip,pmu at the PMU
syscon that controls the NPU NoC bus-idle.

Besides the SCMI compute clock, assign the CRU CLK_NPU so the NPU AXI
bus clock comes up at 200 MHz rather than the 12 MHz boot default.

The power-domain deliberately carries no pm_qos: qos_npu sits behind the
NPU NoC, which is gated until the NPU is brought up, so a genpd power-off
QoS save would fault reading it.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 1a4562df2..d10934c47 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -512,6 +512,13 @@ power-domain@RK3568_PD_GPU {
 				#power-domain-cells = <0>;
 			};
 
+			pd_npu: power-domain@RK3568_PD_NPU {
+				reg = <RK3568_PD_NPU>;
+				clocks = <&cru ACLK_NPU_PRE>,
+					 <&cru HCLK_NPU_PRE>;
+				#power-domain-cells = <0>;
+			};
+
 			/* These power domains are grouped by VD_LOGIC */
 			power-domain@RK3568_PD_VI {
 				reg = <RK3568_PD_VI>;
@@ -572,6 +579,37 @@ power-domain@RK3568_PD_RKVENC {
 		};
 	};
 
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
+		assigned-clocks = <&scmi_clk SCMI_CLK_NPU>, <&cru CLK_NPU>;
+		assigned-clock-rates = <200000000>, <600000000>;
+		resets = <&cru SRST_A_NPU>, <&cru SRST_H_NPU>;
+		reset-names = "srst_a", "srst_h";
+		power-domains = <&power RK3568_PD_NPU>;
+		rockchip,pmu = <&pmu>;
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
 	gpu: gpu@fde60000 {
 		compatible = "rockchip,rk3568-mali", "arm,mali-bifrost";
 		reg = <0x0 0xfde60000 0x0 0x4000>;
-- 
2.39.5


