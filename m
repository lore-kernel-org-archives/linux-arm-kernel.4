Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E89F606A332
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 09:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4ftsYC4Q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=v5P4BB3t;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mv5MzdZg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RPLTj+kMJjXqdEjXFm/h90UR5kkrg67+z0RcaYH67wY=; b=4ftsYC4QyVAOql
	jL/ZPF9OKDRDoYgQtGKQc04wSyMg4EYjC6xvKibXd8AR7iaHrBLxGigtMrLosJu1sNBIr0xlZLKqW
	xV9DtMZkMeGMaqY/DkE8wDI4YyRhTnCnqW7W4G+EGfQtXZoBjdm1hqX3r6tG445MxlX7umU/uhKii
	UHHqhktmAcwGaI3n8+wVVGTRU9UL+5LGNFNz/+Y+7R06bhGmzDRIk/pXvoPeP/NHVDWtYTajxbWAa
	k1ywBLk4Aw2NleF1V3beRIC+il6xNA+oA1NNqGpZG0SlKMmK/09bqsigFuPNgJRgKgZhmFeIeWhob
	Duo9xNiSFTNY8hw70QIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZVA-00000007Z4b-2KCx;
	Mon, 21 Dec 2026 09:16:16 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUq-00000007Ykr-3xSH
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 21 Dec 2026 09:15:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=RPLTj+kMJjXqdEjXFm/h90UR5kkrg67+z0RcaYH67wY=; b=v5P4BB3tpi+0bJvuQUQxgT64wE
	u44sQjev9CC59PEmMuMfMHwtuj8iHY5e07T0DGi5/uF6+NBgCIn5Cl0j3y2d71h/eAxrG95/KVTxN
	1I7tFZiE3IBmK0IrUtLbcxemH/rbe+0HLa//fu4lh2R5wyPnvDISM1Y2b0riIaQTkFK+nxHQxXzb4
	b3Bc24/hKi4E9Fu/ojw8clXp1AYDIapqTF5SFRlgQPGwlnJBn32pH9jN2x3jdOffw7D/U1XPpsFK2
	Huqhvu0IfUk3zJCC1pvp248WMDyN9moVKzV+UA0a19OrqTUVk2WBgbb//sUuONJNr0otDXRYJTQ+B
	OMsWFPgQ==;
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUo-00000009yPJ-03ms
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 09:15:55 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso12221635e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 01:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844552; x=1798449352; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RPLTj+kMJjXqdEjXFm/h90UR5kkrg67+z0RcaYH67wY=;
        b=Mv5MzdZguXzirCflas7nMt1zETKP2EEOebUKsi/z5TV7k7qiBRQlMSILtU283E/5hH
         J8Qq2VtXhDryVum38bMuoQBsNeXW/n5tcH0B0ZEr496G/Xx2+OLK8yfUy+JqrZMvQJ0P
         4g+emk3FtY1pcYa0UJWjmywbcxUrVSu6jQcoyoHk9nOOKUZW6LL8V+j0Ff4MPfbfeZsX
         eNn6z1eKPQCPycZPg8DVoMcLiuluAPwNjaYIvtVeSL4mFsdSwF+N6jIvtNYRlGFwqpce
         7VpIKjoYewt+jspAKu866X9Lrrl7DeE2nYxhMtKXXiIpjiXW3yyZlTRLw2yEtzBvugRb
         9pLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844552; x=1798449352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RPLTj+kMJjXqdEjXFm/h90UR5kkrg67+z0RcaYH67wY=;
        b=CXaXfyYRJo8nYzePosH8MEWxWNBHWmP/bV0jdjPphhQU0umiveGLewMqKksFIGYGJv
         2+nXGWd8nSwR4HOW70740yL26B7D4nseXWpBvuLdMZi/7gAsA6hkJZb/UHYhHh/EmGeK
         5DuHP12DIuHeTKh97z29Z+H0QvTwpvOA8DxZKGjrFdFk4kGl2sVfudNo3hOXUj0rfaNy
         L/EIw5QVk3fvjiHzoT4aEOLrzA4SERimngOOeNtCtGl0SNY0bdJY60E1SBKPLrvxoY7R
         JIi6Wyz+xD+xucxL0fbKW7KrFS9yu7ERR8MxiIMJjaddmMKzgByisDgx9HDKeGAxC1zm
         W2eg==
X-Forwarded-Encrypted: i=1; AL+hErEn9OzgddzHsVlqB2CIJdfgLNma9gbL9Cf4UGtjfkV9PiUlAGBgygQrnjjG8GgtwRDS1zjV4SkXcHzMK8Q3mwG1@lists.infradead.org
X-Gm-Message-State: AB4q+uEF7E1pRdM8pcY9cS60koIFoJwVewivK3ZYWHYgJHIpk+wYpW07
	8ZEJyOWoKblJw1NtSaz1h9ZXlc8JjSc6elguRqQmrIh/hYuMyyNtPMqR
X-Gm-Gg: AZFdTZe0/moY7A4kkpBbSpYCyFbhMYE/2NGXzus9rG5PYUQ/DjW/wifw2SoUF0UYl2E
	L8/3RHcZJ4kX4iM95y4RZu4DOo2O9+0hV/5GAjjjCx7AqUZO/k+LYVIPJ5jg+sQ16FvvSeLM0xB
	78zsNPWjfeoMgDXwWAz0al5WGwLKjBi2JP8K2WkYR2OuFDlssCkuBztqjyG96LX5f2zboXXvXuc
	5UByoTu48O3GTrhZe9gm269RUEiQ3IJnGYfgot0LU/BZQF9Wl/scNOZn9VPJQmNHRNYT0Ckh17t
	LYR6NRELZPkwynza35ufXI2OiXl99HkecAdpAfenoIMEUW6W5/CcEXWcsFJjS29vAUi+/gr7w/6
	9xJmSA7DS1p90SeZIkAlq+6haburWJopj6fW5PJad7r0JffDel1FnJ9vUBcBDbls9246S7BlQal
	Wb7nms6+W4+kRSRPs8UnhHl+2CSGG458IKhXZYArHqSlQK5LQGiTkJoEHHg8MnnA7sJbMe/6rDV
	fhkFpfJlsay7G4V0ux0oVU4PX9AxSNRu3JoBfzdF96ukmZy9z5NnkqZWKjGPkr+lY/Unwuf4srw
	ZxxuNot2V8stLFKc6vl1YIER+4cl7A5DFvWdeh1NeCfcwM6Xwrhce7ujQLrruES3D0rjXMnPOvd
	BfCZo9K+E/8ycIeTbhmMR0Z7MDz8aKeHruNvxDDNBVQ==
X-Received: by 2002:a05:600c:3b97:b0:4bd:c852:6e57 with SMTP id 5b1f17b1804b1-4bdc8526f7bmr12117955e9.6.1797844551830;
        Mon, 21 Dec 2026 01:15:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:51 -0800 (PST)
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
Subject: [PATCH v10 02/05] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Mon, 21 Dec 2026 10:15:46 +0100
Message-Id: <20261221091549.17221-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091549.17221-1-midgy971@gmail.com>
References: <20261221091549.17221-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_091554_097463_B0043B18 
X-CRM114-Status: GOOD (  12.56  )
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
---
 arch/arm64/boot/dts/rockchip/rk3568.dtsi      | 31 +++++++++++++++++++
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 10 ++++++
 2 files changed, 41 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 2f42bf26f..7d16dbb27 100644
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
index 1a4562df2..0cff4f920 100644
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
@@ -572,6 +581,6 @@ power-domain@RK3568_PD_RKVENC {
 		};
 	};
 
 	gpu: gpu@fde60000 {
 		compatible = "rockchip,rk3568-mali", "arm,mali-bifrost";
 		reg = <0x0 0xfde60000 0x0 0x4000>;
-- 
2.39.5


