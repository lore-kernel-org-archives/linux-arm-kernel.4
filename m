Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1837606A6AB
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wyFl+iCY;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lTKUYyEO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E5c3XFCf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XlnETsFkqpCTz0eo8DdmF+pvKss4AnaD7hNAy4X93kY=; b=wyFl+iCYVjjinn
	z9EGZ1UYru7OHIUZqJLCfE74QAnGu/bz73HTVW4MRhjvuxpTCU86YhfvNEQSxFj+zJd58u31rf1Ti
	5ODmHZzdjn2HuPDWVXzqygyG8zBA0nOv5UpP3NjOTDhI3/9RHM6OYPHjBDd1BgJqHxUaSWaZJBMe2
	HZnBkRNYS58y8vL6fQ1R32OL4n19pG59CUbfPBEQ8a+RMUtsooiZ3W3Zt0bd3UTotJgvw8DVDPPQ3
	wCaKwDZvVJDNj5+t3Lyd5LgDHmxOMjxsDdgmgErxp7rwI+4cdrXWyTpkvSCOkQUrNWuhcDGosu4IF
	PiPvYXoMwH2yFDyj1dww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7R4-00000007uXf-2Wnr;
	Mon, 14 Dec 2026 14:53:54 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7R2-00000007uVg-1adn
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:53:53 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDju7w2297322
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:53:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XlnETsFkqpCTz0eo8DdmF+pvKss4AnaD7hNAy4X93kY=; b=lTKUYyEO23susl4r
	lQ+c2833d2D9UKEwhY7UJpreCY46LIfmXWmXnF+qXAmLbGDpbJwzwqELB/wdBgHZ
	5LaSf8fVp7cjVlMV2zbRwl5/rP8KBcW+tJ6IrhfNs+dIAF2s1PWXeTEavE0WBn9H
	OKNIiX35SjcVsDA0EzXrcoUnnnlXdQ5LrciY326doad0R0BxPHB/n6hYbwWtZtva
	+UTan7BKMKimO00IjEQzfic1Q17MowJkvc1DvtFO392yOKWCHcICsDnToyd2nphZ
	dxykHFoIihIdIe4s8hy+56AtxRuwskbSaaSoP52b1HZeY8Kd52UNdwBA3pcNJJSK
	68Ur8w==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu97g3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:53:51 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so2180965a91.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260030; x=1797864830; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XlnETsFkqpCTz0eo8DdmF+pvKss4AnaD7hNAy4X93kY=;
        b=E5c3XFCf0m0BCVUEN8X4F1ih6tyH2uQzkgQIP/a1zd0dHTfgCKIIjrYeOkJBtmcuxY
         kPo5r42ZZ8cM892okCRm1F2ORbGFz3JFuSiUdLvOXG7sH5zKLQPrDx3xzWjSb+stIk+O
         dWQ3nQ05OXqbgcnexCismLVeT3aDLkupuKYUCC/CiqHJE3cTfCbbBlh5E0wZ8Q3JTwib
         Czex/ZgaSIsR9EHh9f834ApzLo0xRC29l5/6tChDbjN14u0jTnWdUk8KJIlIi5OIRyvW
         NcLOD8P5MTm7xyb2PirZkvnNiIKy3xogOEPTcDMphgYG+U+i5ViMEnW7ONYRLVVST+YQ
         blEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260030; x=1797864830;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XlnETsFkqpCTz0eo8DdmF+pvKss4AnaD7hNAy4X93kY=;
        b=dRC9oY56NdCMth7nBVLww7nktm27OUzRD2RzPam01AB6v5GU++MyC9KvPhkn1mPHZC
         2bE1v4Evh9a8oNQK3HX2pXy6uIygXLMIjHwOOdZiS4RZsVMJXJ4NByfWfvzQA/K+4UDg
         5rEudv4BA5YncTpbQMPBUuoGcrR/Y/UmhXaV8nc+q6PcuAbMSJAbo4TO0RM6zhE0s8RN
         rgft+kgB95sjkHCRgj/NgkE0iaT7tbuSEj5JV11KI4NxZZhuQDesc4PHTdrfIJSplIjx
         A4ADFqP+hUaUUQI8gFJtXhNNWSlRK9IPVdE8w4FDQCKaWO2ztAYgvFjx1T1aHnH+w6m4
         VVQQ==
X-Forwarded-Encrypted: i=1; AL+hErEBggpqWjawvsnVxT6Jna/fyBZbK2QlDqhRuA2H14mfgR/xidyMYYz95/b3zjARZB5pVBEgoMWLtjJ1BHuNRBWt@lists.infradead.org
X-Gm-Message-State: AB4q+uHIFzPn1pZoBzzkYoP3EU9EJvsWlLvrxifGkk5OIiunRMUvHToo
	x5WO5h0Maycd4fSrfJgeN5J50lj0XHmRrBqTimrDjLuC4NTtCf3uzU9bvPLqlX010c3DNz+6hUw
	wYioYtfH2+pNpgR8ja4IfRXHO6o1cRys919ngSx3jZxTtDjo03o53dhJh6Aifmxjx7Tln9jW8lj
	IsVQ==
X-Gm-Gg: AZFdTZcQqMTskNJ6ZxHwjBxiH8dWE+vxao6yqubwC46htyhmhWG5VlHhH3ZMyiuVoob
	m2ZG4sHUfWqfuVTJJs8TnTXHnaO5qQmzbQEg345oRNn223uNk2epmYAGun3zt8yOlyoZvOvIK6z
	KKqdvayOP8E8sfzLeAjXASgoTx4HSZAsjVnuTGvJubEGEGVMh9uEvijmzaL71shFuMxl607FdzI
	hqvFcb119H50QZUpA0/GPihJsYHknm9cxyjmE+6utFDXYjmwDjN40rR9YdG62Mim14/xa19QjnS
	D7r2MqGsAnXFLPNNhwtZ4wu1GsZFoFftQBrkqsQC9KpdpTzutiWrQG5MWr/5jFtT28Siy/RA2/t
	VkLiZrnnCVG3cNtPGPMmwQVbzS2xblK23YIQ8RPXWn0c0lSOyKZ6PgSW+apFHB8wTH0HQQT1gwf
	STqVU=
X-Received: by 2002:a17:90b:3944:b0:3b4:1926:9eb5 with SMTP id 98e67ed59e1d1-3b8e064f30fmr5189316a91.10.1797260030158;
        Mon, 14 Dec 2026 06:53:50 -0800 (PST)
X-Received: by 2002:a17:90b:3944:b0:3b4:1926:9eb5 with SMTP id 98e67ed59e1d1-3b8e064f30fmr5189275a91.10.1797260029543;
        Mon, 14 Dec 2026 06:53:49 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:49 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:10 +0530
Subject: [PATCH net-next v5 03/10] dt-bindings: net: qcom,ethqos: add
 qcom,shikra-ethqos compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-shikra_ethernet-v5-3-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
In-Reply-To: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=4159;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=QDbaADg9LeMsFRaIY35gyIuH3MBmbB25ZG36D0ZKYEM=;
 b=03MEYsQJrRuVlsxo52MaVsySnV3d+TDRmAOOQGqaflL7zSSUcYMgsT0sZEVQQBogGsm/+8S96
 o55cDUKlkBYD8q4DXXsJCeQutciP11UCh/tL1ac/LAKK5uze+6ojkcG
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX4FHP2HeJCPTe
 K/iFV6zSx2Z69f10nDC18MWccAw5FCQO7EgrPWgGKw6VPCUdkRVk0VygcBegtXge3KTp1oFHY9f
 SNP7vtwNmfcsWP9ksZepqpARiq1ncZ0X04MxbXhFFrAxaj/Z7Tl5GcUYxQ+gZzzJ8os6aO6LCAc
 NGwsJjRdByThFxHn+OZ75MnNXIKA6zxIlqMa3R8NfHM3jTyZY3iseCrlAEzn/w7TwfeBgmKC7AS
 UTSzTFUMoDx/Pfb9tJyvycozdr0k0My7OKHU0LwEqTKQb24nnbVfvJYHKjykQWmduCmAQo9jFPS
 mu9s+sVZtCOidpCBsXr3+qrc0zpwxpqcgGKRT8I4n03132ec+OZpH8IQtvEZ4/EFS3QgY7XfMjj
 nMvjo0HcEPR9I/HowV0a2guHD7MehWpycXXL0xmQNr8oywrHFLgmuFUzJ23wloiB1msOfhPY9Zt
 DB7u/11gzyFdMw10t9g==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b2002ff cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=iZY8vWlYZPOy4iMPn4IA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: enX8IKEXowAY2-T97ry0E0bBbaAO1DiN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX5cvTNFRLoyAc
 /H5tXl6SrcBYzrxgbM18Y11o6N86m8YKFYo5VCRYX1nOlFnIoLp1nt7REbvnYKSXCq/cJdfX+EW
 Qhe8pLgG1HDFrX1duggOyxsr3WbiSaA=
X-Proofpoint-GUID: enX8IKEXowAY2-T97ry0E0bBbaAO1DiN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_065352_571481_74547018 
X-CRM114-Status: GOOD (  15.84  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Shikra's EMAC requires two additional clocks for NOC interconnect
access (axi-noc, pcie-tile-axi-noc) beyond the standard four, and an
OPP table with required-opps to vote VDD_CX to SVS when the NOC clocks
are enabled.

The three clocks under the EMAC RCG gate DMA NOC access. They are outside
the interconnect provider's control.

Add qcom,shikra-ethqos to the compatible enum and use an if/else
block to constrain Shikra to exactly six clocks and require
operating-points-v2 and power-domains. Shikra's EMAC supports RGMII only.
Existing compatibles retain their four-clock layout.

Add the relevant compatible to the binding document for snps,dwmac as
well.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: simplify the Shikra clock-name constraints and explain EMAC clock
ownership of the DMA NOC access clocks.

v4: moved operating-points description to the top-level, and added
power-domains as a required property for Shikra.
---
 .../devicetree/bindings/net/qcom,ethqos.yaml       | 44 ++++++++++++++++++++--
 .../devicetree/bindings/net/snps,dwmac.yaml        |  2 +
 2 files changed, 42 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
index ef520f810577..3dd2bda1af51 100644
--- a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
+++ b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
@@ -14,9 +14,6 @@ description:
   dwmmac based Qualcomm ethernet devices which support Gigabit
   ethernet (version v2.3.0 and onwards).
 
-allOf:
-  - $ref: snps,dwmac.yaml#
-
 properties:
   compatible:
     oneOf:
@@ -32,6 +29,7 @@ properties:
           - qcom,qcs404-ethqos
           - qcom,sa8775p-ethqos
           - qcom,sc8280xp-ethqos
+          - qcom,shikra-ethqos
           - qcom,sm8150-ethqos
 
   reg:
@@ -57,9 +55,11 @@ properties:
       - const: sfty
 
   clocks:
-    maxItems: 4
+    minItems: 4
+    maxItems: 6
 
   clock-names:
+    minItems: 4
     items:
       - const: stmmaceth
       - const: pclk
@@ -67,6 +67,8 @@ properties:
       - enum:
           - rgmii
           - phyaux
+      - const: axi-noc
+      - const: pcie-tile-axi-noc
 
   iommus:
     maxItems: 1
@@ -81,6 +83,14 @@ properties:
       - const: cpu-mac
       - const: mac-mem
 
+  operating-points-v2:
+    description: |
+      For Shikra, the OPP table specifies the rates for the NOC access
+      clocks in "stmmaceth", "axi-noc", "pcie-tile-axi-noc" order.
+
+  opp-table:
+    type: object
+
   phys: true
 
   phy-names:
@@ -95,6 +105,32 @@ required:
   - clock-names
   - reg-names
 
+allOf:
+  - $ref: snps,dwmac.yaml#
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,shikra-ethqos
+    then:
+      properties:
+        clocks:
+          minItems: 6
+        clock-names:
+          minItems: 6
+          contains:
+            const: rgmii
+      required:
+        - operating-points-v2
+        - power-domains
+    else:
+      properties:
+        clocks:
+          maxItems: 4
+        clock-names:
+          maxItems: 4
+
 unevaluatedProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/net/snps,dwmac.yaml b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
index 69d88a9b1925..6f52ed99c752 100644
--- a/Documentation/devicetree/bindings/net/snps,dwmac.yaml
+++ b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
@@ -76,6 +76,7 @@ properties:
         - qcom,sa8255p-ethqos
         - qcom,sa8775p-ethqos
         - qcom,sc8280xp-ethqos
+        - qcom,shikra-ethqos
         - qcom,sm8150-ethqos
         - renesas,r9a06g032-gmac
         - renesas,r9a08g046-gbeth
@@ -569,6 +570,7 @@ allOf:
                 - qcom,sa8255p-ethqos
                 - qcom,sa8775p-ethqos
                 - qcom,sc8280xp-ethqos
+                - qcom,shikra-ethqos
                 - qcom,sm8150-ethqos
                 - snps,dwmac-4.00
                 - snps,dwmac-4.10a

-- 
2.34.1


