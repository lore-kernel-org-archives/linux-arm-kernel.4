Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E5E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eknuoqZ8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DAB+yanX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iSMd/S/AO4+J9xkqwhtUSXfKW/Wf5cixmT6Jx+X5Bwk=; b=eknuoqZ8b7qI1M1MT+chxQzx4p
	tkw6yrKkDjK/h0uDfSbJJg4UfY8iy9pHd+ki5UWFgIdcyZwwVG/kMSSDUHp6r1GoG86Yiu9/XzFTB
	NEggCxnd50O1hM14pl0x57lNGxSDe+h7MGhIb1tS+nKskQ8b7NzWX5KYc15/4820dedo02a6xu3ay
	nUn/0z/5CsRZRi8oj4WwptR2Rz6oupijJ4he3DeITibL/IIhgg3P9NmhK7eLulQKbE1Ni65gsjKVM
	x211bzrD+13qXMCbtJ2UCFq7pS8tTRPtzUKoMpxbqgPfrJGNZKf2lzeM+JyeTLJEOgrKU/D6HSMZo
	5nv3hgiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdli7-0000000DDoL-2dQS;
	Wed, 16 Dec 2026 09:54:11 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhj-0000000DDMN-1KTp
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:53:51 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so11821675e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414825; x=1798019625; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iSMd/S/AO4+J9xkqwhtUSXfKW/Wf5cixmT6Jx+X5Bwk=;
        b=DAB+yanXnsJe8IpkV3AevVcuX/FDYnQAUwGHeREj+2oNREXaZ1e93PDniIkA8kpwlR
         KxtbGMDV2wKtPR5x3FzQTxWcSob0d4VlGbYw+J4d9PJMZlqLnVD6nBG0kA6QgULfkk9+
         MupqtEHe25TGrEdS59FEndVlLF1BTDG4yAv9rrRi9qKY71EPmid4LBt5xCI0PLVJ5IyY
         cUuzFwBc2LGhlWpkqORPgrQrYFKS5q/AnWG4RM2obGLy2Cx3Qndc8EopZNdxvHjBJbul
         NSZpourniqgiIHEggTK7JInRorIi5G4u11+5idEx+oIMmnHN374PY3JtA9QB/l6uaZ51
         Bshw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414825; x=1798019625;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iSMd/S/AO4+J9xkqwhtUSXfKW/Wf5cixmT6Jx+X5Bwk=;
        b=datJENg+jk0ECzXkI+8J/rkMoQnNhD6OsRbMyoS83iaL/+RPeym4uLHl8TNICeMhA9
         KPC2e5HN9KEAMmuMR25YbOhKXDuTUd49Pu9ltgYlv8l5AEjFuISIb/woCvjn7Pp0myYp
         MhydOy5BDv+IFq4GmAukdwaGimL97UBAxAQR8v1qoBCEn1M8+Kxjt4NK7gIOFc3Ain+M
         f3Tup3w1xE9EGOEZXbBPYQyhCUy7QJ8BuP4k1GGQIr6ClKC3M2d/dGPKh8oQRvP61pja
         CLOyCTmY7oZq9ILqjrNAm/xdCaJ2+Anulp5aHFT1BWTsjte4efpMiTT1W5A7B2j49/Pk
         wBmw==
X-Forwarded-Encrypted: i=1; AL+hErFdmn/L9/CX5ybIxjiJMGnSXgV/46shbHWFM6Q3C7nZW0P/9EhU2OeWjzE5HqruzStrjzjhCzP+Yp2s4mIIxa4s@lists.infradead.org
X-Gm-Message-State: AB4q+uH28Wsx0Ytwd6FIXzqfq5RAoyg2MI+waTaGLssJ1UMEANzQj9Sg
	uE5COdGSUNNxSzHslMDbglcxgycxWMjCoPcWFPK+P9powCF1fMhax9Pa
X-Gm-Gg: AZFdTZdI6U+qpy5B7G5eURpbdaf88cXfeK2aYHGb7wVb2tVOCmx010JRHBlE1enyqSv
	XAgHJvl+g3kbHOh6bD8h56xoS1aj/jtZFjjX2bmDFa957WC6lTFJDwr6jYhxAvnFk2fQkFioulu
	dxwOys365eSooKSKfQQmhP90of2MNCmuWKkGJeFmA5B9avWWwwFS559fw+d5oqkLxSyI91++lzb
	eD3S7Ob5sOR9DHb+mRIzRZQUJl/tabbHMGqtxqMo6pQi1bq5BQ0tb1PDKMuha0d8vCSoAJekTJW
	ezg7gAowbib1Yp8EePqcBDXsyE3GkNPdbEBTiSPxUuJRU2l4cYhr9wbOsxMIcQpR38r9xXmnquw
	3a4Cf1OJRJKA6PbYI9PJ9VrL2lDcENTT3+9D0fy79LB7W9Vf3dFmttYbHFTxfFVkTeKFcgxb/RK
	78zI/CaNelyJt8CvnYbnKRqgzhll1071++zUQtvPgi1sK4/QTROh7yP8Z1n/FGqk6yBCKm6ZQEu
	InmrMA+zoOWKs6c2VGFDXmQeutGNnIF5lX+1vcJ0/l9jVKKRpKIhP4aUljwgBD1Q3ozf+hTmQ+8
	6NEhhhz91e/1SYJ8q8JdJJImR8NVRc7t8VVeC5fPyEHcChbEugGADAggfOJvl0GQP0Wk6amidA0
	MYPn6sm++fH6Gzv/KcQEM
X-Received: by 2002:a05:600c:c16e:b0:4bc:2e67:cad4 with SMTP id 5b1f17b1804b1-4bd936d7c77mr29412275e9.33.1797414825399;
        Wed, 16 Dec 2026 01:53:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:45 -0800 (PST)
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
Subject: [PATCH 02/13] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Wed, 16 Dec 2026 10:53:32 +0100
Message-Id: <20261216095343.2504526-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015347_365766_F1722BE3 
X-CRM114-Status: GOOD (  11.58  )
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
default (ACLK_NPU_PRE/ACLK_NPU are pure gates fed by CLK_NPU).

The power-domain deliberately carries no pm_qos: qos_npu sits behind
the NPU NoC, which is gated until the NPU is brought up, so a genpd
power-off QoS save would fault reading it.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 1a4562df2..c366f9cd1 100644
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
+		assigned-clocks = <&scmi_clk SCMI_CLK_NPU>, <&cru CLK_NPU>;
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


