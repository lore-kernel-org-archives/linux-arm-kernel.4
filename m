Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A13606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KBHtu8Wv;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mXhFECa0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TjEwDUSJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0zKCaSZrOIjhBlDdeCFAzL66ah+g/cfGo0s2SeNwLaM=; b=KBHtu8Wva9JOOU
	fvFH5NurQ7r8zP0vcxtPzF6duvC+CjlsmLu47fUik4Tj99uoZK5cX0wEDmgh9h+uHdE6HE372fOJq
	ryvmXOIKNxOPtA7Xs5NbBTlljGhpkJLus9JU2sNckO5fb2hX8s8vWVv/OZyBhAIshGO6fLd130zCC
	kiWJCNvAAOTILl7NSwXAZv2eyAhVsZxv+vcVNobtaAosXklAfWvc/YS+BV1QAd1vyjB5fuiqhg8nt
	c7TEO7wzW6B+chDxVbh5YI9tdzxP9C11sKgR/aUkyfot4XCDNbFxW2oXehNE1OdjGiaFs1aLIpuPI
	FLy8kZtmE/EcdsVFdn8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA2r-0000000BonU-3Md0;
	Wed, 23 Dec 2026 00:17:29 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA2p-0000000Boma-1awr
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 00:17:28 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKZwDE366903
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:17:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0zKCaSZrOIjhBlDdeCFAzL66ah+g/cfGo0s2SeNwLaM=; b=mXhFECa0NByaEX5V
	sLQdTdjPcGgDnB0uUWTtEwAqiLz2FfQEc3ySdZYJ29YVzFBwJNt0AM4IWOHWiJTv
	CJ8N4ZqFzaBCkcbon6N+0fCVxefX5EmeBte7o76zZN25Mm0zYV7NJhmuyHgvn2bT
	62UCpmLec+1vt6DUIZxkmoY1ljH+vc3msl7lSMdtLTEHZG8p1MxVvGwoQ/Ribd1g
	jwfqvw2FeKBMPLlQiUL//ajYOPwWsb/KRx3k2gUJiPVKaLOyH66joFP2aSJ+3K3a
	BiaN5lpU1ISGxdENAVkJpAsVb6zGk9px/l76UcAtTd0rW0lpamPLTxkiHP1F5Rqy
	QvHBKQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bg8jv2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:17:25 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9545d18b186so350235885a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 16:17:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985045; x=1798589845; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0zKCaSZrOIjhBlDdeCFAzL66ah+g/cfGo0s2SeNwLaM=;
        b=TjEwDUSJNdZk2/RGk+D9nyH35kthzRkqrcvNnyjtut6czIh+71ngkd1+ThRGhq++lK
         VMAoh0ZphHERPLxW7zlAVkyvOBvxNkZqDw/xFGoKGq/Mwxnd8LUxpDfa16CnAjB9hYb4
         SW0zzDbdz7CV6GuOnO4ayz/dw+eLWYeAa9+JK8X5RP0zdbxDXJ9uyuHm+n+R+eQdQYhi
         Jq769w3NjRU9Yb0XjpyUof4ST4op45SVOYoVgtHMo6XLKyrn2o17h4Q6KHUnr5T043Pd
         kCMiqwtpsKCfkCzrxjY0y8hUrgjiLiMA57b7fyd/Zhf3mckcBvbVhPI3KvJPM6Z1WGcU
         ymAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985045; x=1798589845;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0zKCaSZrOIjhBlDdeCFAzL66ah+g/cfGo0s2SeNwLaM=;
        b=pD0ImAtJB6QBCsy6X4TqrvYZ3JGQnyVZ/YnIltyNtGzrHxEV8iY5iz28TgPIfIH5tr
         dcNCVXD8urNPssm0QPPSUVC/aMvWyh1lfyNVHw+cViNkJuHjYiGeBEMLZ+KRaN/y1mDm
         aM2z3OSVGKlIP4YdIBjm7EPpAzhZfTWwnknO/QTjkcGtZekqx1BRIftu9PU5RMeY/BhT
         0bMhNwhmG9OMREYWMNh+Vca78E2mWIw16xvH4Lhr3zI525gzJDN7DBDZgglLb40m9QcE
         XB8EojDSr5qpMmfxlYo2TyHXdyxC8AZ68itrBnG9SZyddIeGlVWifPUu+/lIfQuQb+pi
         trdg==
X-Forwarded-Encrypted: i=1; AL+hErES6a9Yy42O7seuSGAY04vYDERxyBP3YmpdHxUzGnys/o4496Po3wb0LBlM0O6TbBSpnoeXfOXVD2toQ6DGEuKu@lists.infradead.org
X-Gm-Message-State: AB4q+uEeHba6x0BsMzYg28UU0WKAPtypPqrtchdeyuobU2/09+rYU2Uv
	0XvuKZek+SxXI0f3az4w/eflND5/UDIbn8I9MxULB2Dm0HxMAw2kPnnIyDILTPh9epEDg39YoUj
	HP6vsZS+gJ/deHw+5t0n/HheRvGYWUFqYkCf0vbIGFUz3J2hycHBB3PltMziB1YPLB+xUq+PRjh
	n5XA==
X-Gm-Gg: AZFdTZf2mJjupCKjDBpuYTYv8rv0mWacGtWpG897hTz9cL96dU5qx+c0U1vLZA+52wh
	lsIEXNbAPnp2jsslENN+iF7eCD2aiYFaAAA5oLsvOo7QmLBqpFltfoMuNOim1/YQI9gAfG0BcHT
	WYkEXbxlbKa96CPXcSTHBSmA9ZLttf4grAiunwW9fO85gDSKB76x/N0+t+HJhSY8CFkGIWqqNJd
	a3ELzuFZMrjHqV70tADL+HJxkoSnA7GgyeCgd6nOEUnB4ROyYhq/dPgtgqlQWL+lGU9hbGos+RQ
	cZrTmViDsPCW+g3Yr4oabYOq3uGisbZe0iNDJOah2mFTD7IwSlT4mVCqBNVM4iNs0j2VK+OJjNN
	JXs5v1LW84HGrv+Vw1XWVeTs6MXBki9fz2srM0n8DIl2n+U4uYU1bzokEUXjmW8RztFYwXRhojp
	+9Eofh+BUJ+dG0GOQ7CESLDH/hU8Z+yzB4IP8E2ucd6VCe82iMOrbdCuD0iwnq7UjNSBmo23+o
X-Received: by 2002:a05:620a:40ce:b0:952:e017:3829 with SMTP id af79cd13be357-9562a7bdf1dmr647609385a.25.1797985045291;
        Tue, 22 Dec 2026 16:17:25 -0800 (PST)
X-Received: by 2002:a05:620a:40ce:b0:952:e017:3829 with SMTP id af79cd13be357-9562a7bdf1dmr647604385a.25.1797985044838;
        Tue, 22 Dec 2026 16:17:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:16:55 +0200
Subject: [PATCH v3 01/19] dt-bindings: iommu: qcom,iommu: document the
 MSM8974 IOMMUs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-1-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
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
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3078;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=BvV3K9xdGP3rp5T1LPHf/KTbU6k+lfLry6noou0nzjA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxL8mY25mNJRgTlTjsGrfF+aJfWqwAWXC8n3S
 nO3QKCvTcWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysS/AAKCRCLPIo+Aiko
 1SVnCACG2tbfRk2xOj11cdKdAqeO76bBo5TjIFm69x7y2hIliU4bxiBsZdr+aDAIlQg3NuWgSdr
 Ix7y/VHl/TYHegaOsOy/T/vIbwHeCGa1RqzQpsB1esfj/toxBqOEiSp7Y2Adj+bC37vTVhRyXya
 lZ8UYQMlQHVsP7ZcY0goRA/l8Y7yZq2O654vvl9lnPmfyYIXTPhIhpe0z/4uvkdy021L3D3bxwu
 6Z95UDCy2UMuQ6M1u3WkcUd2FAhaNcGFP5zJjfykOc2GYEuezJm8n3czJTCkTrm7XFpnI7xu/ZD
 KOu48NQsjzDIMS7VoRUnsqJEXqqGmg8Jb3JNdcAmhX/cKnyQ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: F0NTwOlzQ1j0oHU_pXc4VqCb6sILQ72k
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b1315 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=lSNQYDhmAAWO3Gl03_0A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: F0NTwOlzQ1j0oHU_pXc4VqCb6sILQ72k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXz+NuMulgQBdP
 e5vaPm0OvzajCvff1wbyYHe0AQ4FrsbVrxG3lLN7baocNqNhR/zeW6gAuwvu5fPlBg1rgPEHW4h
 fj3gsOPw+VVcl4Mn23hR5MLKz2hEbik=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX5WDY+yWSg/Qj
 JK/Gr1oOXQihMV37bH75YeyO9aA6ljZRFfiLoi/F8nGwj4bCRDlJW9FUAxbHqY6F+i7N5ffElhR
 1V8wDyDnfM/Wk0V5BUvT1/qf3v38IpIAZ6kvGLnNCgQxLrenif+NRDHKteM9i7P0EabKoi4BH41
 ViPsEKH+NoBfgweOUE9kfBTW8EYfM4nwz4X7lESSEcufNBjELtR+UQjPw6ItXxM6PJyYj1IGwZy
 HPKlWrpcBCdFxiBXympDvWOz5p3je0BzAbt9xpF0W122ncZaVR9bRWMS62MplN8NkUZUFYzO9m8
 Lyeo0la0k1tlzrKaRByeYW6FAy5wOA1MaGwFEQ35oSRi/N5pPvuV1+L9Do7LjZPENZrofL6EbTj
 18GqYH3r6tcFyLlO0GBQzsNzxnGv5R7ZleED0JiTAPq3UisL9RAwpacfu4cemeInGr4HNLALEGb
 oWiX1F4T9XGrruIeACQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_161727_547582_50542AE2 
X-CRM114-Status: GOOD (  17.53  )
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

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/iommu/qcom,iommu.yaml      | 29 +++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml b/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
index 9952b9da9a6a..39bfdb5035dc 100644
--- a/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
@@ -11,9 +11,11 @@ maintainers:
 
 description: |
   Qualcomm "B" family devices which are not compatible with arm-smmu have
-  a similar looking IOMMU, but without access to the global register space
-  and optionally requiring additional configuration to route context IRQs
-  to non-secure vs secure interrupt line.
+  a similar looking IOMMU. The qcom,msm-iommu-v1 and qcom,msm-iommu-v2
+  instances have no access to the global register space and optionally
+  require additional configuration to route context IRQs to non-secure vs
+  secure interrupt line. The MSM8974 instances give access to the
+  implementation-defined part of the global register space.
 
 properties:
   compatible:
@@ -31,6 +33,9 @@ properties:
               - qcom,msm8953-iommu
               - qcom,msm8976-iommu
           - const: qcom,msm-iommu-v2
+      - enum:
+          - qcom,msm8974-mdp-iommu
+          - qcom,msm8974-venus-iommu
 
   clocks:
     minItems: 2
@@ -51,6 +56,12 @@ properties:
 
   reg:
     maxItems: 1
+    description:
+      On instances compatible with qcom,msm-iommu-v1 or qcom,msm-iommu-v2,
+      the optional "SMMU local" register region, used for interrupt routing
+      configuration. On instances compatible with one of the MSM8974
+      instance compatibles, the SMMU global register space, used for the
+      implementation-defined halt and prefetch registers.
 
   ranges: true
 
@@ -105,6 +116,18 @@ required:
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


