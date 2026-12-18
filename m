Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D24606A339
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=amM4yR78;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fnRvUK3P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QpA8fptR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PFILVgdKa7cTPxLNngdTQ3xYZJP5FvvW93jGqJUUlEI=; b=amM4yR781qBcu6
	sk3JvcDjkopwBJ9SWetRiqwSuy2NuL+gvYpm0bRMFQzHuwWjAgX2bEBf8UdLHvwTwOD8K2qI4Ybi8
	QpN+w2r6jgCBoTn9PfElMpO+BB9smPQ9lcMBIOnat0+l4hJ0zKhl85wmaYJiRmorfzocfod+osY8e
	GBGDq0wApQFDLt4bzPnjUDUcHFXLjjTsoVl56AYS7uWpvck36KrQRjRkQ9et1J3UJDOYdI5rVjmgg
	zdyVBbmi82gitsQW9fyRFeSrCLKvST1KqFpFZm8Xq2ucexD0V1V3kxR2MgWo5pzci6uaGMT6ikLLB
	oS49pyYDrq/EkE/T2Zsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUi7-00000001ugk-1kG7;
	Fri, 18 Dec 2026 09:57:11 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUhX-00000001uPO-3B1x
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:56:37 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QCaZ480264
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:56:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PFILVgdKa7cTPxLNngdTQ3xYZJP5FvvW93jGqJUUlEI=; b=fnRvUK3PRHdBl4LA
	fFixZ0nI2rB+GA2Jlzb451reA6ttJQkdSBlXD+qHFN51S5wh2GikSI6T9ia5nn2S
	RQ3zoS0z4gQAPdbY7jLb5g7R6atByl9/GFbpAWFg/R9wcpnZAsgymJTTqk2jps8P
	7qCbLuBBjhvDppYu4UsKYVjDszUhePpno6mXkO08MKcD0EVo3rFMp5GSG8mHNRmW
	IDIEkXGLFS9fUBAgyC5qMh0yteLZayLOFGvZyXTUWALLeEtRupwGIpE0tPs+LHm0
	gvSBj1sxUUfRCEdtojbI3qwEAzypg7QzIWHcoF9Kh8iAMe5ukIY/Wc924HoyGqYw
	SO9lHg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb2t5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:56:34 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f52b177bb7so24751185ad.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 01:56:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587793; x=1798192593; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PFILVgdKa7cTPxLNngdTQ3xYZJP5FvvW93jGqJUUlEI=;
        b=QpA8fptRHYuRKckt2TqRBq498NA6pSTDhcD3Q+Xf3XNpY3YdEObHqRj1N6K62D5eHe
         0AKOIGV8JgbCxYu6tBJ/3fmfuLF/Zil8xZ2iUUSaavx05qQEO6Cynw+eCQoIDV86ovyf
         YZh2uXTazN2ld+YXTQUYvk5HtGc+nWDapnGMvlUqVMJEm7oZhMLIowBIqE6Y9HmbqEwL
         kte9+IelC8Gfc+5hSNCm6KdaF6AkiE6KH4BrJ62Fib1YHSeioAVo0dghHjvE4OdTYI8X
         Xp0LfMCPVEcvQD5N0CNMTiewBRC6oGXCRccjJmpuDkA7i5VXt6upltVqd4bwG+cLiuYF
         E5Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587793; x=1798192593;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PFILVgdKa7cTPxLNngdTQ3xYZJP5FvvW93jGqJUUlEI=;
        b=csqy7rQCEzuQPS3aEhRLoZAwMafVzNApTGh2jHtIxqtFJq+X0F5w5Xp9QX66UfUZ+o
         oTgk5tpVAnRLuUDYixyuQ4yVSwi6IiR0HcaWVXD4RYv4u4EYM6KKoV+37mS0GKkTP7CN
         Qzr2NLt8rLa5BuuvzCF/4sCzmlfF5q0e6KvYIsnqhq820rm/1yRq2CQbQ9x2lV1LI+Uu
         GYoaXAeEADJSVOo3KW0twAOHm3ezt0UPW4hw5MaLK1IqdJDBLypOHLZTNK9Kd3D5v9et
         IW1IYJ36TVBIQ2BuYivbVq5crcsBN09cVnKOxQ78IFB1/8GomLUyM2DEeMgy07mZGQan
         p9/g==
X-Forwarded-Encrypted: i=1; AL+hErGajGjfAPuGYXAanOszS5uTUvxceYfVGCbbJbAUZLd38lACxABDihBTr1B2xDTf6rkfv0H2oTMMhBXf3kpycmGo@lists.infradead.org
X-Gm-Message-State: AB4q+uG+Ul2RkLXo1y7Fyq553rYmq0q/Fd2G4unXMWA4xFYmsHqBTTi1
	YZYBGhEqoPnRWiiKnUO7VR/AYwxTRZVhqF4DwGeorHkFeJhE+6TOJiuyRZfrYL9luTuvaYN+9US
	bu2hRv8QNCGyCo1WQXBfLRxhtkpB0ARrdrWDGaz5+HcwKIHkiGZPmhSkZ8RyXqi2ybHiBcFyfiZ
	OIrw==
X-Gm-Gg: AZFdTZfe/i1k71UEHXCV4T83jaTK/2W16cUaheA/ez/sZQ/vs9qVlPIgoamGdI7o4Ay
	6qq60IvXy6BT3P08Fck8A47vb1KKQ77U5uLsHpmc5FyyPrQVrn4LjfUbSaiX17/V1HuJ9R2n9dm
	pQjaZQdurG0j/NJ1KujPRAQHSgZtFvuvPjlplSKz9lhLZbTwIEqZthBMbP4P11L5B2uTxuWw+0/
	n/T2NF2WTfPLZVlY04gYmse4dr4dlRn0a/S40N1lwwuJbh8EKGm2gE9vEndCdbQCpZw+ZSrjn7c
	l3JPIJlGiGVFbtfo0mxhmj2rGZXe8/mkUw/ZFsjh4khNb7yGPnWXZE1f/gsSJbTeNIRhFQKRN9m
	sdZrggrMoLAWyO7c7C4iG7UJfrQzYhI+zZ91+33mBNEoMh+5xqAbhNaGPFUVmXjMTbkGzcCK7nB
	fqjdcb9A8rLEA9
X-Received: by 2002:a17:902:ea06:b0:2f0:5e4a:deeb with SMTP id d9443c01a7336-2f56b687d64mr17493075ad.47.1797587793218;
        Fri, 18 Dec 2026 01:56:33 -0800 (PST)
X-Received: by 2002:a17:902:ea06:b0:2f0:5e4a:deeb with SMTP id d9443c01a7336-2f56b687d64mr17492785ad.47.1797587792573;
        Fri, 18 Dec 2026 01:56:32 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:32 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:46 +0530
Subject: [PATCH net-next v6 03/10] dt-bindings: net: qcom,ethqos: add
 qcom,shikra-ethqos compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-shikra_ethernet-v6-3-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
In-Reply-To: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=4159;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=gB75ff4RcuGKiNW1qSc8qbkyxZYl5ZDNOgNCXYq/JR8=;
 b=m8QeeLSoUVbVu1JzJRNqH8zNzevqcQKK0v4+ZSkuefg9s+vVVymd0nXRWxvKTIYYh6KtRUu8o
 +4n5ntH1XvYBcS7q5Bb2oTMUE2w9N1Qyp/yZpMBBkkIkfx+MHr128Fc
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX8y+jn4mnljN7
 fJhsoArescAjvKAwxFY4T1EYc7pkorSwybNRZbgDj645gh2STqk9fpTuuUTUzQRnVeE7IinWMsI
 3uPjGqD0pObhQEwp5veEHM1TCpYQwekmdj7yhWc4q6r8BtUDnEzdQMjdaMFj1mrllu//1BbvBBt
 6C/umbWa/MXQGnETziCJdyMDKln/Bn1l2/ex52UiWz6cmYaoXXuv1e1m+M3ztR5c7sbvWduyxK5
 Oz5bW4GKPi9v7wKU+Xc+aWa4+a5U1fWIunEYN5BzGKlbMJkSV4c3B9KF8ShzFSaEETfVqgdSihW
 3oYXKo3MUqQfal4Ml/ZuE1KWv58on9b+4FQeDK27wzHbHMpQCZa5zJoDpSkdLTr8DLYNMPAgVuQ
 HQ0PAwXZjq0RuTtKIP5IK2Zvb5ExcPS696QfmnlSNnPLgZjTl9vb2ykCiDFLnZovtTj/hWRiWUh
 2eJoko9cNjACUz+YAtg==
X-Proofpoint-ORIG-GUID: nNIUlJrWjDiZMjGvaLDlC6WG8fQ8lquk
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b250352 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=iZY8vWlYZPOy4iMPn4IA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX3ijaz24aMg49
 felohQHOm2BJXbrLcLjEI/UmNcK99lIzSAKzgsVWfh1ws09FQ6MfF5yDGwrVd/N8GmpX2WYRWT6
 yB0qWmsHNpYI1qk25K3wv71ND7W0i18=
X-Proofpoint-GUID: nNIUlJrWjDiZMjGvaLDlC6WG8fQ8lquk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_015636_375935_7197D06C 
X-CRM114-Status: GOOD (  14.82  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 619c389d8838..88038cd57864 100644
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
@@ -570,6 +571,7 @@ allOf:
                 - qcom,sa8255p-ethqos
                 - qcom,sa8775p-ethqos
                 - qcom,sc8280xp-ethqos
+                - qcom,shikra-ethqos
                 - qcom,sm8150-ethqos
                 - snps,dwmac-4.00
                 - snps,dwmac-4.10a

-- 
2.34.1


