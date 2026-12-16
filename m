Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8784060A260A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3TWovL3B;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OihanOz2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pbIxzJfw92An5/leUdpAtI+TonJvMqe+tRlH2PC2ZsE=; b=3TWovL3BX0bB76
	jom8tMarOrc6AymAgI3HE3+Plb89OpxiRLoxwXl4Gn6C6kS7f8m+A7gtGTXNhwAx/FrGSLhkZJHWt
	XO75uJAcSxmupmHIhZXy+Ktm91yDs+7fKKUjKzGnXBL/YdtzH2VYTrzI2SipJbfvTQUBMNTrHsG82
	s8YTTcUypmhyhxxIBbhBU+G5iFZNpCqvDEbbiRLP/BlCyVHHsVBhDp0yo9g+a4f2Wo8dybfqHd/5X
	yKPXErrVsPZ7MG2alPvDqiklxqnA8czBTHlllYGVGgZDgstoMINGNW4usx4DHGNNq1ZiF2f2ewo9m
	nZ7h9pRE/QuvKB/tLlhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7D-0000000Cu35-3HJc;
	Wed, 16 Dec 2026 08:11:59 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk72-0000000CtpR-3XAx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:11:50 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1409341f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408707; x=1798013507; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pbIxzJfw92An5/leUdpAtI+TonJvMqe+tRlH2PC2ZsE=;
        b=OihanOz2wOA7MIWPO6XfJm7CKsk2yu2ZIx2MWCOYLUhzdP8tB0wq8WEKHSpiWE0WD4
         gDzg0jdI+esYgaEKyRrTXBXYry3tk9OwDiJEvIJThKecdECdQ4NbAPAhzJ5NFikQHKrZ
         aYAmjnvCdoBwpolsZ274RZd4inGPChFUovcaNXS1ZY4nlgrY9R6vrdrzYSTQJ8mrLcg/
         fh2wDpx0UAzn8tXyBgVis/53IvWrFRiXLPL3wG9OsLROQRnitKFdfRE3HIc8NRIMHPsr
         PH6jWuIupuO1O98DnxuRAKPbk47B3EM5eAc+GcenZxTG8tX1y5jUJz2uehcqm59ZKFPA
         npYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408707; x=1798013507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pbIxzJfw92An5/leUdpAtI+TonJvMqe+tRlH2PC2ZsE=;
        b=C5lt42nc/yBia6cctEF8WetKNrx9XYet7gIkr0L3thPMwlnH0lSoJSUfQ9PO9pRNt3
         imxa+50a5xDqoXR1vC5OQANcZr7WmIoiyE4/XuWQ8YKvVECBXPIMv8YzZsDkf+0i+tIg
         22J69W42xFelOx1oHp406O3LwoaVRv+EiHWP7S6lAaPTOo1E2MhrpFjkx9owNynOrBli
         zxcp1yQLzMD09lQllSo3HWpKqO+J63bXr1yBICG7mg1KqZDXS8hJ7MyeinW2vJzvWHxC
         zVomIQV9QyyjALHidN2BDrt2b40E9Xe8YTvKeDl/bcv0kXBbIS+iermtOh8TrTWiPBiy
         24wA==
X-Forwarded-Encrypted: i=1; AL+hErFw8VOhTWHq4nvDFNElTf5BdLvH8sWoh81dnuCkSgEr+ah8TVF5hlEOw0VF+uPU7fJ0/41QEPE9A+LboTN1qIMo@lists.infradead.org
X-Gm-Message-State: AB4q+uEBkZj+NRq5qDVZtmH9aGdwBj9fNkiRaaGimTTa2KHWChqlHofK
	pNjHKQ09YW/A0njGNS0HgGXoQtZQkpv1ZaGBwbQR109haeqcSeLZlzJm
X-Gm-Gg: AZFdTZdK7JrTZ+qaV49jWHUq3S9xps4rifMnlxRoCEEL3w7n2JLtQJuSUpWEPUpzE3T
	USk6/zjCzY048jQLE9v2kRV0XgsfesTAKQYIiUaWJrx59wpZ0sSZlUamdTC6UnG+zKmm6oB7NrX
	RhdVfhDmWYmJNycHrjY3rDXWtGxDJ0AV114pW+u4FFro0PerE8aqady7RVOMhXnFMMKwiBC2BoP
	Og251xtiBfA3biWnqITjiuGUlOJ3DD1CJNJa8nk78U31TAW1zLMqLxpMkL03bvBjhfMM80zl6hC
	wTqKLqISQmCPII8iToVAja4ajUvd8v/r7sXiA3+f5+84rxPG8KF2EJP/A2h2zdjM6JhCtKefiNP
	Wmk2YBgJhBqyydPB4j3xyF/h9LOgdAmjfvuS/FBPkUcOT+LWTOlQTlQg+bvmYnzyYMiOUA7mZWt
	vGbE3XZ75zvsd8WDAv5I5UCFXPWv0IMMMLoIXv70HgfuOFufiJA1JvJsf1/8RQxBxivtuiBC8OE
	C4J0U47tZbsnNHBvO8njdgxW5+3yiW+74kGsmAYHHRG1r+Ri14C7oQ74atTeHcJg6LzI8juKbMf
	K8AOVT8WeNkt7nc6fZBKZ6jC8/w6Um2BiPT2MRQSw5EMptpnriXrXT54+la6O3Qx4+ugLC5TtHp
	6fna/inM+PU+WLwH2axzp
X-Received: by 2002:a5d:5d0a:0:b0:491:6a7:b4ac with SMTP id ffacd0b85a97d-4ea5cea918fmr3326621f8f.56.1797408706835;
        Wed, 16 Dec 2026 00:11:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:46 -0800 (PST)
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
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 02/13] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Wed, 16 Dec 2026 09:11:32 +0100
Message-Id: <20261216081143.2332759-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001149_085252_69248758 
X-CRM114-Status: GOOD (  11.73  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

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


