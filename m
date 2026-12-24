Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B5D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 09:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kn0UrjoB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=kfLNncw0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8tHs+vW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vOulaZuOsMteaTRJUUF+TN/mVhPj75CTaBLLaSnmMOU=; b=kn0UrjoBHd2KgC
	JDXWRTIaFN4oUsF3Wx/uEuqQNenAL2LRz8HpstS2sBYo2IKSUBxyaKu9nHs0JXS7EZt57KksxEw9r
	m73sKjXsqVmKovqUHDgKm+D1tL4xXDgCvPdU25gBSiDCek4IACglJMfd7LPV6mfNMBNz/gbeyx0vh
	iw7SASXUsxuwd0sQBPcrGUG2thiXtfOquIR8e/q5teMSdGqRA2hwGU9DOUhI4PerzgAU0I1LZ5LpX
	k8B1QtI0ZPY13yCHBLjGRML41YorepP530dxQZ79hFccXkDMVz/pZeLIk6oQqeJfHOa4tBT4TStPS
	d3WR9tUEvREQBxius5Rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5y-0000000EmFa-3xTC;
	Thu, 24 Dec 2026 09:26:46 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5j-0000000ElyP-1iQf
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 24 Dec 2026 09:26:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=vOulaZuOsMteaTRJUUF+TN/mVhPj75CTaBLLaSnmMOU=; b=kfLNncw0bnukNBD6hxqxdMNo0F
	78vrWt3BK+Kg944K2IajgKWYhuou/1d1OO9WnJO3vP/OtGJQdFNGbrtiRPBvsxlU2gKE0PqZgUrhj
	vu4JxvX+8jx5I19aik3LWvCaUBYHeiq8jSS+AuIYNmPMR4nx/MX8BAHns2mQX148/5h6CL3qxTdWQ
	ayl98/MMUpaldHDN2TgL2cxVSO83MkvpfCzdrUF6/xuNGfvGMTwCxq+XgIKGm8rDwhPOA5aGhlark
	xdZpFc1TppbRu94tZn99ScTY5oNVSaGV5WOKXWBX+t0XPNmwFvUlTrr+K8WdlF1shZeFspQT1uEO3
	0V5D0NsA==;
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5f-0000000CryA-0vBF
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 09:26:29 +0000
Received: by mail-pj1-x1033.google.com with SMTP id 98e67ed59e1d1-3bb7a9e2d1bso419396a91.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 01:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104384; x=1798709184; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vOulaZuOsMteaTRJUUF+TN/mVhPj75CTaBLLaSnmMOU=;
        b=W8tHs+vWzsmSB73+LZ7YunlYy+lTO11i6OIHT4BvF8S0B+WFF5cmr0UdkWAM2bfTdT
         VUcb7wTNR+97yr0YlNfhlUax9bGuMjI1qy5gzb60qRoIh72TyxbobRzU0aAQfMgXW9BZ
         pWaCi1NaL8EQ/BRyq4GfwUiLf/HEEW3aYEvgBXMM6DYfNGmeeSdVYD1XNmR/pG+OjzwI
         SHiocThuKSAGV9HNR1t4cdE+YJnPj0fus6zEEHD+4jN//FKiGogihkXB6ntEbmhY38uY
         kW7Ky7BQ0fNdQ2EYpeI+QMmvZ+DQwtwpsNn30mV+A+Vaaym82umpolRFvq8/CguC01rS
         Ck+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104384; x=1798709184;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vOulaZuOsMteaTRJUUF+TN/mVhPj75CTaBLLaSnmMOU=;
        b=VPYzE1V8zt9642cXYpKDDzaIw9jvlHWCL78RCpFQ38RK87tLd3eaTPIirN3N0+nNJM
         Xqv/QXqVlVFpMmdL21u7Jqi2NplojH9yrPKTk4/L5HcbuWuAcQyHHnwps/pL4pMlq/I3
         gVE0jnXiHk0ynFv7SvWsD60cW3B8E19iPzz0fSxbmj3ZDFVRqywoy5t1sLUAp6IPgYHs
         NUt1z7wxvyOV8PgXXR4h/UMTLODHGP7UGr8m0aCRXkn4WFuzxrhbtpVlTbF2/eOPWkw7
         r0OYYHjh1tJc6b3XEwXQI2m4Bhxb+nwOPEVk4cH9Z1CvKM3T9/74jzO5NTUPYcd3omCB
         lkZg==
X-Forwarded-Encrypted: i=1; AL+hErExIlMtcvCv1sxOiIokp7A8/KTCOX5BBi5NxkxPblwJZo3Go0tfNnnJ8aoL9VjV72IOym4b+H2Bxc/7UKyxkT+C@lists.infradead.org
X-Gm-Message-State: AB4q+uHVNSbBWww03FYhn4vJm1/oeASL+nAVYILa9w+UaHVJIKmsh7JU
	r2FWQ/QhQwT9vM9pRh5mbvqyls254wHcOwRUWy8Sl50pYN2LCCKyI+eR
X-Gm-Gg: AZFdTZdiTlmG2EmVXFChasvwpKPRcIAKVqMEeQP9hR0ghoPqeuD6YIV4diTD5JasHzs
	rP/xISB2xJ2wXLP64ak4B9TA2sErQR8elZK6SoiFATkkMleQLXLsRtdYC/XwBXacprFRodesrHc
	/aSkYGa6txvNW6GLbAnRoAn3MWOURVT2XxmMShZWDsTZRsScEmdPi7aDn56XddVBKjc54rHWWI+
	hg2vUCiBkhRrVHHL+q+zDqA4G1PdjbeQ744TtfDdG5B8441VMgdYz7WRBcgChiDfgrBRegdy7jr
	eT5gWtlh/BQ74cXCrd2AVgurtRx3MBqwCCm7+yJ4cNSDeDNJtliGxufhR7g7yzYtpWQDtFz7tE+
	gOP7TlLE7KdasNnyzNOaJAsu49uqv/3dSoFKjMxCxypWLXj139aJHMXI3qmiRh/NQGyjkpm5Tab
	CCqP7cNNgMrPsaqm+TZzto7x0zSPE6pvOzOD8TI85rE32zZZl60vmkfCgAnHFXASxezHcuVFtNV
	6H/MY0wrF07WIyJbc2othAOROdhIIp9wAO8pGtnlWRlbMAGX4P+1IiP15nwa9Jh0lLfEYrFrXBe
	+TYTmHb95PKvJRdKqmO0DY1r6wFnYQQVxVqbmgQRZgQQ8qWp7HJdR//KtTfpBVTY2vC72bx+DCe
	UU2lomcba8JYIShJV3okuoXHVTJ2Kwsj2rlluAyAmMQ==
X-Received: by 2002:a17:90b:1c8b:b0:3b7:e55c:187a with SMTP id 98e67ed59e1d1-3bbbaf08868mr11825336a91.2.1798104383925;
        Thu, 24 Dec 2026 01:26:23 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.26.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:26:23 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:15 +0800
Subject: [PATCH v10 10/10] arm64: dts: rockchip: add the dcphy mipi csi-2
 receiver nodes to rk3588
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-dcphy-rx-v1-v10-10-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
In-Reply-To: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Guochun Huang <hero.huang@rock-chips.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Michael Riesch <michael.riesch@collabora.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jason Yang <jason98166@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=3669;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=mCbGI7nDQ5u5THa2yjsMAlYB/JPN49k162MTCmRiFmc=;
 b=E3q+a+j/wk1bWuMo5eMkMeLp6jB8A2UwWIw+fbdJLs/Jgue6cWEtN9JIGd5oWAv87ef/Aub4G
 7gKzXbgquvvBW5SLsjn5f0CxgVbhgICSADf/1nfDTZOyUIcK1cfHTYA
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_092628_076488_EFF0A27A 
X-CRM114-Status: GOOD (  12.78  )
X-Spam-Score: 3.6 (+++)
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

The MIPI0 and MIPI1 receiver units are connected to MIPI DCPHY0 and
MIPI DCPHY1, whose receiver side is now supported. Add the two nodes and
wire them to the VICAP ports.

The csi nodes select the PHY receiver with the new PHY_DIRECTION_RX from
the dt-bindings header. The phy nodes need no phy-type: the DSI host and
the CSI-2 host both run the block in D-PHY mode, the default.

PHY_DIRECTION_RX is an ABI change: an older kernel takes any cell value
as the mode of the block. The csi nodes are disabled, so an older kernel
is not affected until a board enables csi0 or csi1.

Before v7.0, there is no CSI-2 host driver, so enabling csi0 or csi1
changes nothing. Since v7.0, a CSI-2 host driver probes the enabled csi
nodes. An older PHY driver then gives the CSI-2 host the PHY transmitter
that drives the display. The camera gets no frames, and the display can
stop working as well.

Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
Tested-by: Sebastian Reichel <sebastian.reichel@collabora.com> # RK3588 EVB1
---
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi | 68 +++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
index aa69fd3793fd..c7174c2f15c3 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
@@ -1516,10 +1516,18 @@ vicap_dvp: port@0 {
 
 			vicap_mipi0: port@1 {
 				reg = <0x1>;
+
+				vicap_mipi0_input: endpoint {
+					remote-endpoint = <&csi0_output>;
+				};
 			};
 
 			vicap_mipi1: port@2 {
 				reg = <0x2>;
+
+				vicap_mipi1_input: endpoint {
+					remote-endpoint = <&csi1_output>;
+				};
 			};
 
 			vicap_mipi2: port@3 {
@@ -1568,6 +1576,66 @@ vicap_mmu: iommu@fdce0800 {
 		status = "disabled";
 	};
 
+	csi0: csi@fdd10000 {
+		compatible = "rockchip,rk3588-mipi-csi2", "rockchip,rk3568-mipi-csi2";
+		reg = <0x0 0xfdd10000 0x0 0x10000>;
+		interrupts = <GIC_SPI 143 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 144 IRQ_TYPE_LEVEL_HIGH 0>;
+		interrupt-names = "err1", "err2";
+		clocks = <&cru PCLK_CSI_HOST_0>;
+		phys = <&mipidcphy0 PHY_DIRECTION_RX>;
+		power-domains = <&power RK3588_PD_VI>;
+		resets = <&cru SRST_P_CSI_HOST_0>;
+		status = "disabled";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			csi0_in: port@0 {
+				reg = <0>;
+			};
+
+			csi0_out: port@1 {
+				reg = <1>;
+
+				csi0_output: endpoint {
+					remote-endpoint = <&vicap_mipi0_input>;
+				};
+			};
+		};
+	};
+
+	csi1: csi@fdd20000 {
+		compatible = "rockchip,rk3588-mipi-csi2", "rockchip,rk3568-mipi-csi2";
+		reg = <0x0 0xfdd20000 0x0 0x10000>;
+		interrupts = <GIC_SPI 145 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_SPI 146 IRQ_TYPE_LEVEL_HIGH 0>;
+		interrupt-names = "err1", "err2";
+		clocks = <&cru PCLK_CSI_HOST_1>;
+		phys = <&mipidcphy1 PHY_DIRECTION_RX>;
+		power-domains = <&power RK3588_PD_VI>;
+		resets = <&cru SRST_P_CSI_HOST_1>;
+		status = "disabled";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			csi1_in: port@0 {
+				reg = <0>;
+			};
+
+			csi1_out: port@1 {
+				reg = <1>;
+
+				csi1_output: endpoint {
+					remote-endpoint = <&vicap_mipi1_input>;
+				};
+			};
+		};
+	};
+
 	csi2: csi@fdd30000 {
 		compatible = "rockchip,rk3588-mipi-csi2", "rockchip,rk3568-mipi-csi2";
 		reg = <0x0 0xfdd30000 0x0 0x10000>;

-- 
2.56.1


