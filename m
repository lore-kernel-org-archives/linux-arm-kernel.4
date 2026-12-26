Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CB7606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 15:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dPTRD4bI;
	dkim=pass (1024-bit key) header.d=lineageos.org header.i=@lineageos.org header.a=rsa-sha256 header.s=fe-2eefaa527c header.b=p+UXpxxy;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=BfAaLbpe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4cVwWSkU2LQ5tdwxq3onVvCE8CEGJpA/rjtKc2s0jBQ=; b=dPTRD4bIVMRsVy
	zIzYBmw/Lw8iluwiKWAJ+RJFkVFJgnlwxrYoE8FL7gk2MbC4CfOdRGQNwqqDEvA5w40D1CE4Q0lE6
	WELchyPaMd9D1mSL3y7k9MX8WJ7M+NRy2D17bkuq4x0ZLaLsbWBGu1P/3IZzEZ7z/VOCPtEFLz1UJ
	rU/cmDGYX9SG/S40ZEDClaO6yXSXdkgGSpvARThMx7ZD6+IaA6swCMnqWDnDRGBPOsJgqNaQtymte
	5HSaq6Lar9rB3PlMqPo2l4vbOo/lsGGrMvoatAZ62iV9K2Zk9fiRbIvyfMQnRr//VDJTH5omQBxhz
	bNr7hZInGrZu2aW5Tqjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhU7k-0000000HYjr-18tX;
	Sat, 26 Dec 2026 15:56:01 +0000
Received: from smtp.forwardemail.net ([121.127.44.66])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhU7P-0000000HYfh-3yqO
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 15:55:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lineageos.org;
 h=Cc: To: In-Reply-To: References: Message-Id: Content-Transfer-Encoding:
 Content-Type: MIME-Version: Subject: Date: From: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-2eefaa527c; t=1798300538;
 bh=4cVwWSkU2LQ5tdwxq3onVvCE8CEGJpA/rjtKc2s0jBQ=;
 b=p+UXpxxySoZrZNtRDPNKY+IqpRk8v+do184zhOKdFYBdR/kilAgdhM437gIM0tSPPOJdE9ult
 i0dieNXz0qUKwBX0zHB1MCpy7GUz0f03XVUdIWTDaqUbpc4TCAKc1YFPfywD87k/E3ovzJ078+O
 0lEhFwwV4GaeX+QRUPla9XY=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Cc: To: In-Reply-To: References: Message-Id: Content-Transfer-Encoding:
 Content-Type: MIME-Version: Subject: Date: From: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1798300538;
 bh=4cVwWSkU2LQ5tdwxq3onVvCE8CEGJpA/rjtKc2s0jBQ=;
 b=BfAaLbpeHuRI8rit6f7E0oWyyO5MRNfroAM7o5ayYdYa6PG580abLNEXUUCG8nwQ2VjAteB0y
 zCt3pbxHJvcnBM3IzZaV1V0Vk3bFN8ZIxdy4NFISfNd93rnVGR4LutaRVAAAg+4RhP3T2bCXTIs
 QUJVU31pUrvgClI5Cxnu+Os=
CFBL-Feedback-ID: 6b2fe37965b735d581923784:c7654e2605363cf63754206abaa61226
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b2fe37965b735d581923784
X-Forward-Email-Sender: rfc822; niclimcy@lineageos.org,
 smtp.forwardemail.net, 121.127.44.66
X-Forward-Email-Version: 2.19.56
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Nicholas Lim <niclimcy@lineageos.org>
Date: Sat, 26 Dec 2026 23:55:12 +0800
Subject: [PATCH 3/3] ARM: dts: samsung: exynos4210-i9100: Turn off VARM,
 VINT and G3D in sleep
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-i9100-suspend-v1-3-47d9e9d9a361@lineageos.org>
References: <20261226-i9100-suspend-v1-0-47d9e9d9a361@lineageos.org>
In-Reply-To: <20261226-i9100-suspend-v1-0-47d9e9d9a361@lineageos.org>
To: Russell King <linux@armlinux.org.uk>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 Nicholas Lim <niclimcy@lineageos.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_075540_042320_2A88121C 
X-CRM114-Status: GOOD (  11.07  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nothing needs these supplies in sleep.
The L2 cache loses its contents with them,
so this needs the L2 invalidate on resume.

Signed-off-by: Nicholas Lim <niclimcy@lineageos.org>
---
Depends on patch 1: the phone does not wake up without it.

Tested with a kernel based on the Android Common Kernel (6.18.70) and its
own device tree: 3 of 3 suspend cycles resume. That kernel also restores the
enable bits in max8997-regulator.c on resume. This should not be needed
here, as PWREN keeps the supplies on while awake. Power saving not measured.
---
 arch/arm/boot/dts/samsung/exynos4210-i9100.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm/boot/dts/samsung/exynos4210-i9100.dts b/arch/arm/boot/dts/samsung/exynos4210-i9100.dts
index 85e4d334a..d19e52d04 100644
--- a/arch/arm/boot/dts/samsung/exynos4210-i9100.dts
+++ b/arch/arm/boot/dts/samsung/exynos4210-i9100.dts
@@ -630,6 +630,10 @@ varm_breg: BUCK1 {
 				regulator-min-microvolt = <65000>;
 				regulator-max-microvolt = <2225000>;
 				regulator-always-on;
+
+				regulator-state-mem {
+					regulator-off-in-suspend;
+				};
 			};
 
 			vint_breg: BUCK2 {
@@ -637,6 +641,10 @@ vint_breg: BUCK2 {
 				regulator-min-microvolt = <65000>;
 				regulator-max-microvolt = <2225000>;
 				regulator-always-on;
+
+				regulator-state-mem {
+					regulator-off-in-suspend;
+				};
 			};
 
 			vg3d_breg: BUCK3 {
@@ -645,6 +653,10 @@ vg3d_breg: BUCK3 {
 				regulator-max-microvolt = <1200000>;
 				regulator-microvolt-offset = <50000>;
 				regulator-always-on;
+
+				regulator-state-mem {
+					regulator-off-in-suspend;
+				};
 			};
 
 			camisp_breg: BUCK4 {

-- 
2.98.0


