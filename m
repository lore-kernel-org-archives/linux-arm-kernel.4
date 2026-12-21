Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2133606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qTfAOGt2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OOa5wA/c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8QTA8o/4dXPM+rhXJH2h0fJp7cpr8GX0nsyrKdI4jOc=; b=qTfAOGt2CA827R
	aigqTRChnFSD687Zw4gPzU4yTsD5yBL4vIPxHMbVDuMa9JPjT4CLrBQ/S++9U6zen8fSMd7Ly4DxJ
	/65InP3AbaRwL3K7nptooOjG9Shsx79T3LGt5wflMxv8QFPsfwMYa6epzMOSsu/lCsCHUui9uluNV
	f5lFgcINsjeWR3vq0t71pv4kWQKrPCDp9XrgVGe4Z9JTdV/7KoJRynRATn2olfANmfinz/XJiWrbM
	oiB/OUH6Q4CpKIUDlRvrsRCX+TllD/tf/l0+YT23xE1tJPgm919PPEzRnQ6IOK7lUTwh30XRQS0q2
	iuNPeGQbiTDEwekI1ofQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc2I-00000007uQ3-30Lv;
	Mon, 21 Dec 2026 11:58:38 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc11-00000007t8m-2Wmi
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:23 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso26021135e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 03:57:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854238; x=1798459038; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8QTA8o/4dXPM+rhXJH2h0fJp7cpr8GX0nsyrKdI4jOc=;
        b=OOa5wA/cR8sCdrrUnCnsd7Pb6des9qCK1HZLINHNP8JMTyelp2NqeEdQnEFeZIsYS2
         kcRhqw8zqBS6625D1HPYp/kislXkVf2/H7zBPCOXPOq5pPL6mduTM8VznG/qfwHpJIGu
         awfnzUqEs9s+09gm75ZTHwD9pwqiMBFfIHqh6ZyFWo9+GFYGRBl80qUfxUzJN2UafUaa
         DW0BwGyRfCOm0Rw+kfwd2kD94vfWOIljSV/dzJ1VpaIMurrBIcohXO6PnHSDH/ncRHRV
         +yKJuQSjws6gMeXXQOIm0nQUhDMah/yTfEXHrZvZtbbRTgVT8Ty6WCaGdVyZ8ujVbQbL
         ZjfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854238; x=1798459038;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8QTA8o/4dXPM+rhXJH2h0fJp7cpr8GX0nsyrKdI4jOc=;
        b=EE0wwUVOIZWV0bxI4dBv+StLMfZaWZZdb9UFAgCJzS0vIGcA1cPsKXwNOQZUd9Lhph
         LtJGYaGdiahGRxxEOKTADr2TA2PGQLDQ4gqdWTm6JqWW+eZcWqLiNaePiAtKmDiZvYrZ
         SBM/SWulAnnnkqEWWt1w4lp4yPhgAr5KD4CbVXN02JxW5HIvL1jKU1Wu+CxxPQcybFrl
         QBem+3aTSWePPhqrXmX7iDHWRuMyyaWDZQWEXXO//R/TrHYLpDx8MB4ign565vsLp2gx
         53YUWQ/ziB5slipH1Ox4pxc81g/deA0toFleM/OHVEwR3PJGhB1Vfw3DG8JKJA9P5Cqx
         Iiqw==
X-Forwarded-Encrypted: i=1; AL+hErE4Spznw4jhJTwGgr4bgcExwN3MYnXh8LZfjnvR2EMtNvex/y2FHdplUt5p5QSqj3Ke/vhQ8vdVq3m5tu57kMTW@lists.infradead.org
X-Gm-Message-State: AB4q+uHxRbdgW7BGxPEMismHz5hVS/VBjRXTfavuQABlQ0PJWdCDte7Y
	RhXonYEfUoKEL5M5t5719OC3EIEWS1iWl4dl8sdhS0uYUnVT7zkAB/3B
X-Gm-Gg: AZFdTZdDEXTUemzSklseHp5J3c/4sWCyCpy96w6r3+x495GeT4bsk8Rr37UiWQsO/ar
	qkKtWmyScUXy+xBbLAyW8/Bdna4dQxk9IzQ+FC66UlZY+ZqAm0IzzFFHLSrHOlFP37BtAz8jnmV
	o5inPSI4kxPgaIfizlYdfcmLD+GnYW/oYdesFbfkdJkMk8oznPpQYlyEQMcJmI+4VaS5AQ2jojI
	/uFibyv34eTuQgBLUdEqKLr/FM3dxXEfdqRbRPG8FQF/4aWDIfL4sqPymPPaE+GGINnGFdK49lG
	CmZKKIzJaNUgipcFh/RezXf7czmr+xj72ye5LmzJrNAYAeS5ORBSyKSGdyQVo4K195k+KYkEzLn
	yhBk3xd6xrsluBstt+IB5s+Qk6EMOBUKfqcFuAF/ui9R8o5KwHLZ977j6TNas5ibc0oqfdID+Ym
	PDsRIj8Gx4c2dI7ZLXejtZH4CUUYvGMrCNuv/EZT5W9hGmfXcfAHmN7+ttDz8sd+0QckESBYKvu
	6cvpasvoCgveK7aHVk9hMC4qf6+fgdKXCJOttm9/kqysBjowLpl87/QFgZ45/jGuhzBKt5mT8M9
	tmzbbExYRj+DbsnPh8W9UB+DapJaIX8FDM7ni4DV4Ts/yS7cS4hAEleEYSgWrrYfYKyBgLGwFDy
	1lx8jS2K8HXQthLJxRJrn
X-Received: by 2002:a05:600c:3b8c:b0:4bd:93dc:56cd with SMTP id 5b1f17b1804b1-4bdb28b6323mr107972465e9.13.1797854237809;
        Mon, 21 Dec 2026 03:57:17 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:17 -0800 (PST)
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
Subject: [PATCH v11 02/05] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Mon, 21 Dec 2026 12:57:11 +0100
Message-Id: <20261221115714.99826-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115714.99826-1-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_035719_675078_D0D0BC31 
X-CRM114-Status: GOOD (  11.26  )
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

The nodes live in rk3568.dtsi rather than rk356x-base.dtsi: the other
SoCs sharing that base (RK3562/RK3566/RK3566t) have no NPU, and would
otherwise inherit the (disabled) nodes.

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
diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 2f42bf26f..1801202f9 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -8,6 +8,36 @@
 / {
 	compatible = "rockchip,rk3568";
 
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


