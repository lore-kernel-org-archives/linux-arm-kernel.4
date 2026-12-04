Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C7B606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UMmmhhCD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOhHbUoe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YkR7rY3RJKlUMhLns3kQHCOb6Hqqddr/VHkyKCC57j4=; b=UMmmhhCDnaOFKy
	poYxvm6apeQ91F/dXHvNnLpFLF0OQaC+o+sX7+EvM4ybD7UfPG+t9LLYfLjmkxY9SS3/Rj9/9Ppyt
	mgtJjux8N1QQdblRg64G7QRQ7Bv0ZRh7uoR2AZVYwkJ9x7UjlkEmmG0epv3tD41/U7otTLgjbiuv2
	jTsGxZ7hPJeM0fvcip+7sF6PoOUcSrdAJsmPpAOnwtrBpn6EEkbP+QDZm/SeZW9eyavJlBKYCjU3g
	EcywNjKokZQEozyKvsiHaEIF3xFRMq2YTDI3zkGpBPBRs8Z72m1D8uYsgnoFEkepqUnM2XsMLLkJa
	IKtcKLevftS8Xwdo0rqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUJG-00000000bEB-0NyK;
	Fri, 04 Dec 2026 14:30:50 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUHs-00000000aJu-0ZF0
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 14:29:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 943F56275A
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 14:29:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 088CB1F00936;
	Fri,  4 Dec 2026 14:29:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394563;
	bh=YkR7rY3RJKlUMhLns3kQHCOb6Hqqddr/VHkyKCC57j4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EOhHbUoekTC0uKyirLRUoN2pJdS4t1HgJ0BTFh9smHTyTWP6XarsybYLxS++SXcWs
	 /UE2qCF5rrIMdPduT+kv78RGhmsX1IKcQ7XF2bHXcB6tB+Dw49R2K3v+VZFTZ6a3Gf
	 30JdztMwpAipIrNWX6Mii1QLNtGgUtWypBJ+Rcpy+nlzt9ldjor5UsiN0HuNL1cxsl
	 +eh9Jl5HCnFgLbojeue8TLcl4523XDHUHsFKxIGXyKcjtSB3OzJLu+ejrV+DkgoV2M
	 IpaGGbxkhY4LHANDWK36MW7uruTA9MTniDDpKBvdOrF7xjIWfOmr1Ml/mD7m7l2SDB
	 fjSqsJB41yqKA==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:29:03 +0100
Subject: [PATCH v2 19/20] ARM: dts: ux500: Move addressless devices out of
 the simple bus
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-19-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PMU, power-domain provider and static CoreSight replicator have
no register resources. Move them to the root, preserving the PMU
interrupt parent and the existing power-domain links.

Fixes: b557457f638b ("ARM: ux500: add CoreSight blocks to DTS file")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-dbx5x0.dtsi | 111 ++++++++++++++++++-----------------
 1 file changed, 56 insertions(+), 55 deletions(-)

diff --git a/arch/arm/boot/dts/st/ste-dbx5x0.dtsi b/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
index a8e91fb26fe1..0ea34968fd6c 100644
--- a/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
+++ b/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
@@ -107,6 +107,62 @@ map0 {
 		};
 	};
 
+	pmu {
+		compatible = "arm,cortex-a9-pmu";
+		interrupt-parent = <&intc>;
+		interrupts = <GIC_SPI 7 IRQ_TYPE_LEVEL_HIGH>;
+	};
+
+	pm_domains: power-controller {
+		compatible = "stericsson,ux500-pm-domains";
+		#power-domain-cells = <1>;
+		power-domains = <&pm_domains DOMAIN_VAPE>,
+				<&pm_domains DOMAIN_VAPE>,
+				<&pm_domains DOMAIN_VAPE>,
+				<&pm_domains DOMAIN_VAPE>,
+				<&pm_domains DOMAIN_VAPE>,
+				<&pm_domains DOMAIN_VAPE>;
+		power-domains-child-ids = <DOMAIN_SVA_MMDSP>,
+					 <DOMAIN_SVA_PIPE>,
+					 <DOMAIN_SIA_MMDSP>,
+					 <DOMAIN_SIA_PIPE>,
+					 <DOMAIN_SGA>,
+					 <DOMAIN_B2R2_MCDE>;
+	};
+
+	replicator {
+		compatible = "arm,coresight-static-replicator";
+		clocks = <&prcmu_clk PRCMU_APEATCLK>;
+		clock-names = "atclk";
+		power-domains = <&pm_domains DOMAIN_VARM>;
+
+		out-ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+				replicator_out_port0: endpoint {
+					remote-endpoint = <&tpiu_in_port>;
+				};
+			};
+			port@1 {
+				reg = <1>;
+				replicator_out_port1: endpoint {
+					remote-endpoint = <&etb_in_port>;
+				};
+			};
+		};
+
+		in-ports {
+			port {
+				replicator_in_port0: endpoint {
+					remote-endpoint = <&funnel_out_port>;
+				};
+			};
+		};
+	};
+
 	soc {
 		#address-cells = <1>;
 		#size-cells = <1>;
@@ -251,39 +307,6 @@ funnel_in_port1: endpoint {
 			};
 		};
 
-		replicator {
-			compatible = "arm,coresight-static-replicator";
-			clocks = <&prcmu_clk PRCMU_APEATCLK>;
-			clock-names = "atclk";
-			power-domains = <&pm_domains DOMAIN_VARM>;
-
-			out-ports {
-				#address-cells = <1>;
-				#size-cells = <0>;
-
-				port@0 {
-					reg = <0>;
-					replicator_out_port0: endpoint {
-						remote-endpoint = <&tpiu_in_port>;
-					};
-				};
-				port@1 {
-					reg = <1>;
-					replicator_out_port1: endpoint {
-						remote-endpoint = <&etb_in_port>;
-					};
-				};
-			};
-
-			in-ports {
-				port {
-					replicator_in_port0: endpoint {
-						remote-endpoint = <&funnel_out_port>;
-					};
-				};
-			};
-		};
-
 		tpiu@80190000 {
 			compatible = "arm,coresight-tpiu", "arm,primecell";
 			reg = <0x80190000 0x1000>;
@@ -349,28 +372,6 @@ L2: cache-controller@a0412000 {
 			cache-level = <2>;
 		};
 
-		pmu {
-			compatible = "arm,cortex-a9-pmu";
-			interrupts = <GIC_SPI 7 IRQ_TYPE_LEVEL_HIGH>;
-		};
-
-		pm_domains: power-controller {
-			compatible = "stericsson,ux500-pm-domains";
-			#power-domain-cells = <1>;
-			power-domains = <&pm_domains DOMAIN_VAPE>,
-					<&pm_domains DOMAIN_VAPE>,
-					<&pm_domains DOMAIN_VAPE>,
-					<&pm_domains DOMAIN_VAPE>,
-					<&pm_domains DOMAIN_VAPE>,
-					<&pm_domains DOMAIN_VAPE>;
-			power-domains-child-ids = <DOMAIN_SVA_MMDSP>,
-						 <DOMAIN_SVA_PIPE>,
-						 <DOMAIN_SIA_MMDSP>,
-						 <DOMAIN_SIA_PIPE>,
-						 <DOMAIN_SGA>,
-						 <DOMAIN_B2R2_MCDE>;
-		};
-
 		clocks@8012f000 {
 			compatible = "stericsson,u8500-clks";
 			/*

-- 
2.56.1


