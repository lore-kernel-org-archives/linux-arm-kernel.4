Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2853606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 00:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UusmxCxx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JL6QI5ba
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yUXLpBoidYc0wlCt0KaS9TQ8wh6Nkdh/l8mKCac+Cdg=; b=UusmxCxxa9HG2W
	h9M/iFa6vyGFRz7IWslzwo7WuBEc/9/vnZ/3cO34poe3nSc8zrt9MVmFs37wrmUwqptJpctjYt8Zq
	iMFC6ef7tNV3JfI7AT5KGknDsUPDYGLiCUWTjfqCllDzSmU2/s5ET9o3FdoesDq7shysnw23MYRKg
	X4XKxL8vJzjKPbifFgJOUINhs1pOc7BThFo2sPphxrUvShhFjfuuULuVNdY1JW3jIJ8bunJyHOxf1
	KYnf1AZgadG8Bsi3FMGbCktIcBlmAIS3mXbJs6pUF1J0H9wjTQFXYofbaBN6LY+QwbGgd4khlhZsw
	jUZ5+BYnanlgaOjoMiRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBn-0000000FNNn-3szm;
	Thu, 17 Dec 2026 00:17:43 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBl-0000000FNKh-1HMh
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 00:17:42 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so1967605e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 16:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466659; x=1798071459; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yUXLpBoidYc0wlCt0KaS9TQ8wh6Nkdh/l8mKCac+Cdg=;
        b=JL6QI5bakhLhMF1wAd/3Yu+gVTDoWLK+9kmi5EWNw98yEAXzB9gRfq86507uqkIQIR
         uany6XThdXBsi9D9p0/EqgwUunNRQzQW1xRFzw2bzH6AAOZWhH+oWgaRYc1NlHLjMJDN
         ub6s5MroXPUsR/rS8tUMMoiJCWGi9hPdIeD8rs5PpONoA3jUw3W9VLBFNNSSEO9d1ZtP
         RmLUt83alml5u4O5FLZNu+nv1dJAikdSdbLmOId9eZEtgYTA1OVAKiqPCqGJADVZLpz+
         OS1TIWHFuYhkbdKDtn5IJnJyUh50NjdUte0aSBGsjpyHViD4mDIx34VJbEGUMKXx0wiN
         pIoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466659; x=1798071459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yUXLpBoidYc0wlCt0KaS9TQ8wh6Nkdh/l8mKCac+Cdg=;
        b=Y1RblXYpM1uvQUFttfKw+Qsuhfp67xYPdsimNmmRgj0xNViFSIjHJiIyucXzeJoIow
         4/KYoCbW/msK2PAA1T67XffSMf8CMRegK4DXuntA08SLiqSnaH8812apJzKXy3wwXWmV
         VwIfCWMLZj9hmD71xrklbTeVSSHyeeGXMfknKqCL6OcHtL8xLtseGIbucmothfoFQfRT
         clK2MgXgYx5fu7flXX9Pp44xLf5fkiRz6Yz9OxyNhKsl70NSuAC/VaBDVOOz0PX1JrQs
         i51ebfj6tB6UfKshMNNbbw7HdCEUfDv+cB2PL59Ha6cULVC1UtHeapJ2yUZNFgTqKqO9
         sjAg==
X-Forwarded-Encrypted: i=1; AL+hErGfL3rTtCn2X4IKNJo7XrwpHyVv39jNENGOQhPeccXqzQqWhGlNKoSQHJnkRA1a9hIukpIMgcO34Jp2B+byL6VT@lists.infradead.org
X-Gm-Message-State: AB4q+uFh6p+faEbd3xxdLVnh4cHTdehb0VxQyTwTp0KfHN+toYavJgdW
	YNP0BCPeYqXpVUT+iwMDsxvQ983bLPmlg/o+gTB5IIxpwoOdOwvXR+Yn
X-Gm-Gg: AZFdTZc5b5KqAX2AlfXDjI/50FVxbDnbGzdUdu1RF6zNoYVqGfRjZAXIJtbDW257nNW
	NasJllnjg3T82TkLWcUPh1vc5vXtKF7ugRVOuYp+jIIMBPtCuTLosNf6jFJvBTakRhGYwxUlVsE
	LQg0MUKfYyt9EhAXH9BvYUf0Q7OJ4nw4Tm/Qy93zO9wQAKKcAjzuy6Be6pILeGTeqmimTUTQlN9
	zbYfLL/pLBGphTJfUOwWQ1MifnYmG0akAHUJXETWXF04QXCmclMQWxfOrI7DBwaUndbvIrp8Khd
	8DFoM5tWhhUB6Ezopxtph+Oews5OVcgOU0PSpi3/wi7TXcdk8gDByKH0m2TKbcxsaR5y7asB4w+
	maxWUEF9awA84LK85sWGZh57hco7Vf1nsn4WCBk7WXL+f54JKaG3uNYZbI5Dt81DiLsVtl0QIHW
	xxZDTZJpzjL33/Vad29W2wRyStT9+ly6/dYOUFbaLt7F/1oRpM/N5yurTA51JQNyrYT4BFrSq8b
	GLYywy3U6Xod3O5wBNKyMZp2nRhT7ZM6B5bramvEBG8GmzQFXureLonkkIrqCgkRE0CFIki7V5d
	V0N5J3hSHFiKhUjnBZQFaKox+6HtVUEXFq0oMYAmYKpAQjLjkgcxCVK8LEB9pXs4/sOAXme6YvF
	D8baQC5TURtNSl4yGbbt4DFRVAw==
X-Received: by 2002:a05:6000:45ca:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4ec1e6125cbmr119966f8f.9.1797466659342;
        Wed, 16 Dec 2026 16:17:39 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:38 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 02/13] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Thu, 17 Dec 2026 01:17:24 +0100
Message-Id: <20261217001735.3242899-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_161741_388595_12CB36CC 
X-CRM114-Status: GOOD (  11.99  )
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
the NPU NoC, which is gated until the NPU is brought up, so a genpd
power-off QoS save would fault reading it.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 1a4562df2..99d297167 100644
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
@@ -572,6 +581,36 @@ power-domain@RK3568_PD_RKVENC {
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
+		assigned-clocks = <&cru CLK_NPU>, <&scmi_clk SCMI_CLK_NPU>;
+		assigned-clock-rates = <200000000>, <200000000>;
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
 	gpu: gpu@fde60000 {
 		compatible = "rockchip,rk3568-mali", "arm,mali-bifrost";
 		reg = <0x0 0xfde60000 0x0 0x4000>;
-- 
2.39.5


