Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F69606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZKkqUQMo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pLToKZQk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=p340duWlEgTkTTKST537EoKDjHhyim70S+KZk7gYEHE=; b=ZKkqUQMom0cBDG
	186IaqPKPQEqpl4oAMyZjAlKBw+0watYnNyuNNJZdPWgwRv4a8+jGr3wVarN1uHDZ3nqUZRb1toyO
	adgNfHSOY3ol7D5/DfUZVe86TiZRsvbnpuGrvBeHA0hsbTNx022a0roUN3x/cwBMGL9RzKc+cDOqf
	/JQgAgtgihBufREwzOEeaF4kuc4FfNOH+xYOv3Ejco2HrBAZOzPM0uFdiNrOxKLwq2y7NkxpsAfUC
	JbK0WQKzLsl+j1uQmzt4rxEz3Fbgm5kYU7Lo9Dcjfns1Zc0EXUjV+7RNvEK9yO/ky8MuXUkAXwtpo
	0t8MOCCpcuwNQavZZIaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz4S-0000000Ae4F-3Xjg;
	Tue, 22 Dec 2026 12:34:24 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz42-0000000AdQ7-2nx0
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 12:34:01 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so7253265e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 04:33:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942837; x=1798547637; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p340duWlEgTkTTKST537EoKDjHhyim70S+KZk7gYEHE=;
        b=pLToKZQk6b5qtNFH8JuHXFpg1OxENS1bddetYWhHJlz0gN4MtFNzhO7lNl3A3NkQhv
         6xwkpAVfd4JwF5vWRvXvc+moq9XeZCsl5s9Su6vinhZRIRR6fHqOIPxH0DkborMzk9kq
         zxqECRhkU/vlTlmZVAPmQy1J3/fpTIyUnMOxPqaSo3MoFytpSHsDUyFSfx7Akp620w/k
         iJcYydiinVOwpcl/JmMIX1gaahcBG4QDCASFtNzD5AG6dT0Rpjx+eUYHzdXWXqfDRG4u
         H2EM3WqQFIZyATrjoZQ7L6HVSqexbaUazvg0XPA4toOTD8pkXvYYrmUldpzIwkDD+su3
         j7BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942837; x=1798547637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p340duWlEgTkTTKST537EoKDjHhyim70S+KZk7gYEHE=;
        b=cLhuuXlfSUcbL8TEa9XxDrR20Jq6x0yTslBmsE0KpXCcQbYmA5drvRovnLmybH0BDR
         KWMV2A4Gzwi2Mq4/NwYB1VUCsnFNAkKNZrtPxTAPQfeCn9oijvpKLlPwdxBz/psnJNLS
         RTBAjUcqwWGqj1p0fdDq54YOI/I8Es54fla7pWwdsteivdROCjOdG8rthWTbqfa+JK6z
         TEDirweKxRc6nKFIbuq9trE9N/vWKg+lD1hbeLypwN2KmjBkdxe9ZiLsg7kXHC+bd77I
         5COsc9dArrAWmIQpBgVAuzXr1iJFrzg3lg9eSMvwARAt5L2z1Di7whvLwZMJE+phIZgT
         Preg==
X-Forwarded-Encrypted: i=1; AL+hErEW970wBF1uordZIe7pZXmHsJfnhgHqm9WOlNiat2MZork58+hGAsYMlIiwefxKAnP1T8kOc8nZ5WudIlddkJAy@lists.infradead.org
X-Gm-Message-State: AB4q+uFNn7EvF3+ipdH9KqNXgBvr0MxsgF9Kn0pcEc1Vq+Qx2bVcS3M3
	yWxCFqoV6PSVrPBdX/rThAg51fFF56AbFnYWt2gBSxwqhXeAIxVRHf/i
X-Gm-Gg: AZFdTZdiGH1Ep06FoJN13cEPPK6/2bflzid7LirlE2N6Z1gE7stLICXKC78e8Vf7bO3
	Q0ZLpPGPByfgU0UzsDJogmEL8fjVYCUX78yRc80oX6eHS5bXvoMgcBLU1aCrXL2qOzRkH0zkDVQ
	4eyHcLDYJ4NilSanMeaQsh8+fQqWyCV6B9QYEUJmDNnrJDkBRxJTS1rKk1GbE3kgKEntYjWThua
	yPfRVLM1it2NoO6LbJqLE1msthNGtMCTVmWQ3lm6xSB74FIOkQPBj1kKvvmivlir4wV4rBpWnAq
	/G0+grdnU7comziN20bgG2DNzwxq9pGIVGsAJEa4DqEttWqH8qet+ZIIaGbAmxyBhPPnJop5p9c
	67b08fMgyxZzAir2i60j9kzqHAu6epAMT6DqaWQAhBVbsPn200cney0cvuIKrntUVpxajXClNYj
	vyMasDT1AIc8AnvOBVOIE7+iSPaFuWAFshwtYTtdiHJ1kh7kF/DKn/w0mU9GHPjxjuDn/ksiWoc
	JRglidDUEnN40PcBHP0HGkZQQ0CLj5QcquwZ78PCi4Ll4SJQCdizp2vv+Q+cczc/1I5UqJDCdIM
	yuSxS+CHwKXeOsal/2xXS8/Dl1AWbCa6bERfYvjETmNw5gJAqiN0kJDBzzZI95t34dAW6xngKNd
	0vQN7pKxacFKRuQQkWNEJ
X-Received: by 2002:a05:600c:c106:b0:4bd:bb06:c60a with SMTP id 5b1f17b1804b1-4bdcf8b93bemr28055865e9.7.1797942836695;
        Tue, 22 Dec 2026 04:33:56 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:56 -0800 (PST)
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
Subject: [PATCH v12 02/05] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Tue, 22 Dec 2026 13:33:51 +0100
Message-Id: <20261222123354.89289-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123354.89289-1-midgy971@gmail.com>
References: <20261222123354.89289-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043359_576888_2B4FC48D 
X-CRM114-Status: GOOD (  15.83  )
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
 arch/arm64/boot/dts/rockchip/rk3568.dtsi      | 38 +++++++++++++++++++
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi |  9 +++++
 2 files changed, 47 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 2f42bf26f..94ee0c6f7 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -8,6 +8,44 @@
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


