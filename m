Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B17A606A681
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Muo42l8M;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZSen3I0/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A5slly94
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=U8oase6s2tT1GrCFPfZ9NLtx/ZdcXNXh8VccdmodAOE=; b=Muo42l8MStbLEw
	IN8vXAzNSXcZ+dSruBSFDja3StSivUjsBxsylb1X9mTi5Pa/JYuhWGuBk9hLeD0H8v1SToBZQX+Va
	IOS0bLvvB+HR4BHKN/R2XWPCYGwpmMeFTCxz52XIZ1iV4RBvw1LbgoiOoNTS6aGihdrC6K+dyVWup
	JF2QbNE3p0Gxr6TjonlXs34PzN7axBDe12Wz7nB4Uslo09Qun4AiUJoJB4UNHYpBPeYr6DAD2v3Lj
	nYD7OkkBxb9MxXWUuCJL1+imj4ECGayY9Hz9Cl32VqSH4UjoUtrS5ghkAKWz9+T9Wtjy3c/4/YSQm
	qCVXxJ5o8GZafV38QMYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeswF-00000004jB2-3vFw;
	Sat, 19 Dec 2026 11:49:24 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesw2-00000004j6I-3YGb
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:49:12 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u7mP427402
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U8oase6s2tT1GrCFPfZ9NLtx/ZdcXNXh8VccdmodAOE=; b=ZSen3I0/GqHlh3ii
	Ldo9kFvLlcGM1t2hpuyEYmZnKwAfkv5gxgW31jrcMsMqUQX+H4IiBoKZY0Q40QhJ
	elzT7rgGai8/gY75AFFlpvVigK4XD7PQu2nOCKe6JQJX/JvhKjxNvLk+c1M6BYSq
	2048USy63mFlI2l7RiAqQx4656dHYRgtARQleKibbHS0MAX62gZJbfF7ypux+dwa
	QDqAT6l+MZZr3Us5XhbUCwGOzraEl7WGYRwRRzAPeoXgi+VrD6i5ux55FysLb9ZS
	iEZAjUYsDk+ymDve6+6hrTmJNLKrws9S0fQWURkMjNWYcMM5VaUgFN2cqnHV660Z
	+s7M/g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrs0vu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9525571f5ccso48193685a.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 03:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680949; x=1798285749; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U8oase6s2tT1GrCFPfZ9NLtx/ZdcXNXh8VccdmodAOE=;
        b=A5slly94EyPs3PSdB7ITPHV3wDti805eGhwXL3IZTFYaTk3TVjlBOoCcTgdEmLqOQ8
         hrEFm7Xv23NV3bE+0AGZXjBCTNWdV2IuHydUFK2xfdazioI2u2fEuwL20dsXpEIjyNmG
         SdpVT6xBjCQ1gAigJoWe0HsYfaHw0mI5gg0eSEddyPoXM0N4gZQrEpIlt2oNYNGa5/5Z
         7zeAmMatvALyNATxb+f0dtiekjV1BeW/9d4QqpQgIn9e/52E5F+y1EKkHHUp7rkRuc2O
         3DwPwF/Nisu3G7v5MtoqOPmdYTVkq/nkukLHFRayjcZAwEqZc3yflN4ynzbeBVgKv1wE
         A5pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680949; x=1798285749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U8oase6s2tT1GrCFPfZ9NLtx/ZdcXNXh8VccdmodAOE=;
        b=LhNRp1mRuDOC7FNTQ/JWoVjubwv9S7+jTkSt3VjwAo5TFq7xIiSMqLdLTyFZ33qnzr
         wbj8dhvyU3XxW8/yToFPVA13RhvYdcSG5Lid76OlEPrQXj3Mjp+xUrmVWCy/Mm4E197S
         K7NEy/yHFh/PVbNn5sL5JbSPH30gpcOcqZI2fHeLP8m/npzvzmDgm0Bkf54bdBjDzBcc
         FjKxLH0cuxcNsrMf+2I9tWJsMRL+fcArN8CU0KSBrj9I0IQu/skiWEEfscA7ONFcau8l
         zFveVW52/OviJ2bPj/J3QEAAWejygS8+d1Zvza3G/atdJNBqt3U1y6EzexKMs2xjEfIH
         Lyqg==
X-Forwarded-Encrypted: i=1; AL+hErG3Lf1ApM/DfCG6TvBvkwL7SzhqzIXVQj1T5RcZmUfZXRK2mGvnZn/cW0UFxcTKW2v1CHQCfxWlHljC9j9ybyBc@lists.infradead.org
X-Gm-Message-State: AB4q+uHr1adccmBokPIjR2mz+IitLlHG/KyGX75tPfx4ePpq6DtBU/zy
	4cJ6mHmVdMCBV0DmPNWcMImS3utIpDvHkhN/cWoW6gxbCuM+rQ4R5Kt45aG5rwAfKEv6zcRUqwn
	9z58IByooQZ8X4GU7LxoQB1ZHD7UBGoftKfLCqKr+8m35euo7tRr/jyeZXJ4t3ljmKYCDIXFBIc
	jCJQ==
X-Gm-Gg: AZFdTZeY48OCtRZ9ZWqx2jTzQa+XEE/5aXqhbGGaWQfJZUSXYk2U/mogZHBIhQWKS8a
	jgwocNtbhVTrDK+N04Cr6KwKjpIUqtVx1FGkP5ajKiAVM35D/hvkTM36PKzLjFd/OUs5iMNpgoN
	MNmeygFTW++myjQN4+FHsHudTn6uDb9ykob4swA64AZFUiLEOhiuoQhSh3/1Tzrj/gl5YGQzAWT
	rhXUgJMu14AMNhqvYxgsvwFwqQ/xVim5JijHOmsCZ+7U/3td7mElnH5/KQ1VWqYQAcL3iKMDIhZ
	T9nNjBlneg4yHK4VWAyVV5m/dNBtZSjl9swJJb5ttZVHUcPyC1rChJXN1eL5ZraSHCJyTtkAAjy
	yVhxK4LYmgyMaYGx5EeqmH5S2NKwFmiF4HruQ4tUv2o/xzhXOAJYmWTtAYZYNPlwywsk43LXrjz
	/4z3YUStYvY/iULNjhd/ROR+0Zwn+nd5Fdk+IKRC/kco8ts5EFS5D6AhsPbcqbzdprQOBhg84s
X-Received: by 2002:a05:620a:4692:b0:94b:890:cca6 with SMTP id af79cd13be357-9520537ecc1mr197594085a.0.1797680949463;
        Sat, 19 Dec 2026 03:49:09 -0800 (PST)
X-Received: by 2002:a05:620a:4692:b0:94b:890:cca6 with SMTP id af79cd13be357-9520537ecc1mr197592085a.0.1797680949062;
        Sat, 19 Dec 2026 03:49:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:48 +0200
Subject: [PATCH v2 01/18] dt-bindings: iommu: qcom,iommu: document the
 MSM8974 IOMMUs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-1-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2379;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=rSb8yo+X/i0kMXI4st1HhQtnucZPeB4bc3almf1yASI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8mgJy1gtN1Sx9tmZ7CQPsul5t/1p3S6OEzm
 5x/uNVyD7OJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvJgAKCRCLPIo+Aiko
 1b2bB/9Ukn1mPuykH26L9OZLdaZ4WnNXemE7evPpp76JGQwgcESzKEAuxceWiRyY3R4pZ70EZeS
 aGN7UMX0MkiDokx54yhNFxu/9JxoA242wGvTjPBFLNsy3CWwSAP92HXOOGyl5yuyjf7bAH06C5S
 v4JXbeONcPBp87asSI7rgD/p8f+TgDUQodl+52I2mYGcQcrIJnyPoSGpqryA8alTMPrshvuwm+c
 jIZv6PnwAluhaZkNguPsx+H2DlH/5BG241bo7N5XW5aw0oM0+oBkUdrrgdI1+trxJIJG6onei8k
 XSe8loKK4FNNuqPv5drc81Vi3T7HsUhKQ3mLb4jR/x+kfZRf
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX0nvhScDWLaTc
 Z0DoqjoBasno8tdM5OPm/pgcEyaRBO+zaZldb/tSYVn2wKwUpKjOA8xnGnamV6SXy3BcQirRDaW
 gT//ka8OEe4eQH3RiQDlN1SWot1sPncl9yYIiz8GPbCI0/HFLqXps7fpzXs2tzlnC/AmGBJvkUC
 MSGFbLb3kr0AtQoKEYXCLs15jzlYqXtIKF16KaxMLcF50ClF3a8kxgbu39bI6RjiSPiMt0GR8Cs
 ZIShrk2DtRXGPHu1e1FXEsGmGK82q3fGTp6/W6czbIxYq1ebIWaOZw1xNL77kQMe7pXMtB68lvD
 v0CEdpPE2SFdaKUGwpmx+qZ7MlPNO963O3vyen4BUIKtDTXTSryrt+BZYAEtxGgJvfyc17mCBws
 3LcOzLnVj3BOMuuBy8o6wZTsII1ItiEJB+fN4TujWLL6bJi5NtgRvutChuuMtI8HPwKdG2GoeLX
 /a61jWRGU+63Ht5MaMQ==
X-Proofpoint-GUID: 5BKtVg3oAWUx3zWsrvGa0ezg_qF8JM0A
X-Proofpoint-ORIG-GUID: 5BKtVg3oAWUx3zWsrvGa0ezg_qF8JM0A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX+sL1C3dH3TUs
 PyEQmfGnhMCVtxjVPeBnLjbiNHQCQIWwQvejrE5d9Aqe6GCYds/w4JZfLJ9g8nfE1Nh1ptc0nhW
 N6iennf1CpDu3X9vqux1J9iacm6Eaqw=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b266f36 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=uH0Z0aBIs3YeuDoxASsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_034910_908118_F36A0454 
X-CRM114-Status: GOOD (  14.78  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MSM8974 has several IOMMU instances, based on ARM SMMU v1 spec.
Nevertheless, the combination of implementation-specific registers and
the way TZ and hypervisor protect those instances make them not
compatible with the normal ARM SMMU programming sequences (nor with the
MSM8916 and later programming interfaces).

Add per-instance compatibles for the display and Venus MSM8974 IOMMU
instances. The per-instance (rather than per-SoC) compatibles let the
driver carry the per-instance prefetch tuning tables, which are not
derivable from the hardware. Document the meaning of reg on these
instances.

The GPU IOMMU is not secured by TZ and is driven by arm-smmu instead.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/iommu/qcom,iommu.yaml       | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml b/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
index 9952b9da9a6a..e028006aa4e8 100644
--- a/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
@@ -31,6 +31,9 @@ properties:
               - qcom,msm8953-iommu
               - qcom,msm8976-iommu
           - const: qcom,msm-iommu-v2
+      - enum:
+          - qcom,msm8974-mdp-iommu
+          - qcom,msm8974-venus-iommu
 
   clocks:
     minItems: 2
@@ -51,6 +54,12 @@ properties:
 
   reg:
     maxItems: 1
+    description:
+      On instances compatible with qcom,msm-iommu-v1 or qcom,msm-iommu-v2,
+      the optional "SMMU local" register region, used for interrupt routing
+      configuration. On instances compatible with one of the MSM8974
+      instance compatibles, the SMMU global register space, used for the
+      implementation-defined halt and prefetch registers.
 
   ranges: true
 
@@ -105,6 +114,18 @@ required:
   - '#size-cells'
   - '#iommu-cells'
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8974-mdp-iommu
+              - qcom,msm8974-venus-iommu
+    then:
+      required:
+        - reg
+
 additionalProperties: false
 
 examples:

-- 
2.47.3


