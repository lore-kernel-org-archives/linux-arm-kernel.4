Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E07F606A336
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:17:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y4DiLUGv;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FKpGXPbT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E05gP7oB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=so3uczXm4RJGfQdD6uPSM3CkII/rSMcTEl9A+IlBMpc=; b=Y4DiLUGvNuMrpC
	6Ue28mzQC/r5HIbN5rlTpdr3El8wUmyLU/AYrpvIwNmNbDSVRCwOPIp9/NAwne0XhEZUP+DUOF/s9
	r7xmqBh06T5IbjVE20VEpQgGbDuIXoofVlmg531aJ/F37sIXho2PcnAzOx582gX2eRvbP/1a+NEIZ
	MSw4Z/igRlR59jp3j5JGV6i8WcBS6jvrjg8Qy0HRgaZ8II9ssBDGHhnKrwPJoHc6UTKU9Wl9Ry2qP
	GqoR/TOaZ3yR00uR6panxdkWtfijGYYSmhNHQtnB6geUwfPIyAStDmwXSPNApPw1G9q9QwYTCMB+J
	ap6TKccj/BBQFQP04THg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA30-0000000BoqZ-3msn;
	Wed, 23 Dec 2026 00:17:38 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA2r-0000000BonT-3Xhg
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 00:17:31 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaCja367538
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:17:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	so3uczXm4RJGfQdD6uPSM3CkII/rSMcTEl9A+IlBMpc=; b=FKpGXPbTp/YUhecZ
	ieOiY5ZTrpzIr8EzvYRimHWzPlNCBi+qSWOjegpWvElyG2hElFRFFn9IL8XfOp+O
	IJ6PiDoDWouiGv3Msy06+dBZbDSuAXlhJRo9/qzNU9lrQrkYnzRft2Cc6O417pp/
	1tjmG8WwfX0uzeO0ioTFe7nQMX7sQIqAsc3huNcKPlmD3OdCE2DAyjwJ2AwlF/iq
	74cbey1K7AzJOW6O4z/qm3e1rIaoEWUJIeTTGW2nw8pPZTXO8XyEu08sRRp2CNvo
	4jnoiALrWJ50dbghnz/0/H1fNzi1GX2GZ3GNQyHgp9E6VldiTAlLHN8kpTtU38es
	36B6Rw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bg8jvb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:17:28 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f37c94ceeso269898385a.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 16:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985048; x=1798589848; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=so3uczXm4RJGfQdD6uPSM3CkII/rSMcTEl9A+IlBMpc=;
        b=E05gP7oB6/vCwuRYIZbTrESikaChRuzXjDDlgazbC9vqnAzNRKX8uI3PPaqggBi9N2
         vZhMxjuH1qz3eWZ+xsTM75VDBQeAm9+banuLKHCudsmjmueUHJ5sp19WmkF/MPdPIhFG
         wkyh+0IIqvnwUzte9I+m8rTsmcpxudTjKhSf2hTXA8Fx9+3CRnzqrTWluTc1/ZG5oWu1
         zYfhuVYGWryqEuyRgw+oGkQLE16rhENbAFj/9IKGnSQx5kv17KerndRLChHgjdCKfw9n
         mIkhKEBPzY3fC2hGg/lFofDpb7MFtlyKrde9QV+iE3JA70TeFwRUmJ89qN5vZHcqbgBy
         QeqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985048; x=1798589848;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=so3uczXm4RJGfQdD6uPSM3CkII/rSMcTEl9A+IlBMpc=;
        b=ZLEQ+7X+ooEe3DxmRfqQGl/u6xigWVwUAIvH/5W3zviyhgYAP+n4a0N08tRreWBRUm
         UobCFZU6PDuc+toFqGQHhcH98zMGNIKV+YOKaWjRA6bNj2jiVMmmPwc2Ge7R9yLwsF30
         FBvR1X7MWETY5XdOGyRP0VRrCZAsUSBb/t8Z19E5V5YIG7HSAqXOhoRSGy+hN2eo6q94
         IsOOlz5PC/lW6MOwzO8jZ+3qsjV2ydWrHVPiTZ2eFywwUs53CxG7UPZwfvHddNj1DB31
         oDH/VadG+ITsrBjpxSana9e++0KZ2Pl0jk6gVMTGRG/mMqYxEGTszOzXMtLHhSTSqUUF
         bECA==
X-Forwarded-Encrypted: i=1; AL+hErH4EwabGJLyjyuaD06rxmh87P2TZxN7n/dBEUqsKpjLRJjzf8S44USfdPeegYgphPjmRDHs4WvmAZgXBxGSDatt@lists.infradead.org
X-Gm-Message-State: AB4q+uGB8xw07jwnFCBFSKDNxZK0xLQMpSfyibl3J6bh1iTk+khoh4hB
	kuf6Co/S0MykAFMai5wqgeqNatXfoehzWFrR9/OxR7zNxe/8/Uw/07bI3ADw9Hu3Jclkop8TMlQ
	NRasKsjS5bU/Xz2MKnsdwAGvaBgg/nWcL4Ql1E0I3Yi/oREaIj/HXULX7VjTOHvNL7TJ6GgF0Jy
	rlKw==
X-Gm-Gg: AZFdTZcgC7myc6oVcPWE6WIW4upboRtEGLFe9d0IYbbBTEHiwJhnV0GjbtSWxb1w+eT
	0rtXVLj6JtEX3lZfRBXL2jSe/4Ojn2IohqqC0mCxYS5IMv4U9HOvRhKL63bivMqbqqU9BAEUtvD
	xkgu/8XfhS4E3Y2CRLTIpvpEzYlpHHp2GBxE9C02fhtRSdryZS65ArdCa56s8lkcXwbZ1YZFvGm
	BfvpQ/pMjHszna8io2xIZcSk3heyt4Rp4T/CSORi61d8UO5HuxFL8T6CzeM7pydMR6YR0I01UeD
	li7/qKEdaTfDW8qyAbLMldWuRpi9DHUJQ2Gh+T2NyhjEqc5PmV8EybFXyG0vreFqiRIlDUC/Hdo
	gTnKP+00ceoqwjXvGX+XUNSjZeZggrI7JoZqAaeliz8PExjESm9cI5zqpby8wggmv/qU639VA9l
	gV9fOy2iHEk55iB7uFkaL6f8iFerVwEYSSl/LBgHMouwIq8QujnUMaVIVQgFqX9+BCrDoDrLa0
X-Received: by 2002:a05:620a:44c5:b0:94a:7620:2b7d with SMTP id af79cd13be357-955a29245d4mr870370685a.33.1797985048282;
        Tue, 22 Dec 2026 16:17:28 -0800 (PST)
X-Received: by 2002:a05:620a:44c5:b0:94a:7620:2b7d with SMTP id af79cd13be357-955a29245d4mr870364985a.33.1797985047681;
        Tue, 22 Dec 2026 16:17:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:16:56 +0200
Subject: [PATCH v3 02/19] dt-bindings: iommu: arm,smmu: document the
 MSM8974 GPU SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-2-4a3c5e71e61f@oss.qualcomm.com>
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
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2577;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=1q0nZRii/C9Q/yDl5qe3H8jMSDrYCd2Zca/AzcnNKWs=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7a20F+3bJdVeRM3fk2w89dNWCOuHOfi6n1hTYV7W/Zru
 8wfuTM6GY1ZGBi5GGTFFFl8ClqmxmxKDvuwY2o9zCBWJpApDFycAjCRg5IcDPPlk5KZPhYsjZaK
 UNT3ntK6+rKYn+cCS4UbeiYn2p++M+LyX1F/qEI8QeevDMdkWeP1SYtebGh8aLHk/LsfKS/Vb59
 8eTb8nkV0Y5VlGcPj9jnHv6juT7xZbTlz+7qd9RtMeLj866dUn3J0efJP/FuE41NGtvduUw5/Yo
 rac+zvvVMu0fy8RkHiLjOafNSqT7Qn3XjzavuzRRWCa7ZyXxP3Z7mX6/ho4ufbnROOsltMlc6eV
 R68QMYuo11xnaJ0RK92ZuWZkETJ8uXmXMWizEK8lcKv1k7ZuXqiY/zFBClxI7sDXsWZM+57Rieb
 nfcq5GC10L4Wm2eq9m/dNB6JPQfnLNtv1akT+lVkH/smAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: bGODHwXr3LlA__-JT0f62Oag14hF4gBK
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b1318 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=-la5uaanGVsnxGgjJXMA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: bGODHwXr3LlA__-JT0f62Oag14hF4gBK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXy8X5aXLTzOVz
 PLDFm6AYmGbr53Hxzd+yiJd2i8+n355M2xfXVrqwnpzvXZ/SwK5JvZagZ/X/fGrYbQuUN/l6VlB
 K/JkODPgQCPN2+q7LPAPAm5+tHUiAoA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX6Kkz419bHLtf
 ltKzjh1TV6dK03kIY9egJTFMp+/ewil+YAIaf1RlSjrDtnss3Sv3/fAGttbWRVD/sS5GGuIirQN
 AqpEBluelgBRKDVv99q8Ec4JiycbeGnDmX2xh+1WeZ7+rse7XmBZ4JV1dTmiaUqgpvxrILDvJbN
 2vfh8p1n9e5CoSlYDgXB54vAQWHC1R7+b6CmIxnLpQEp02Gutbb70gDsrhrNf8F7TtPwYaAGRnX
 v2eQPoq4kD6ZE5mLpn8mGcAOtlXM1Fo46uXFb4etWhAqRHxpY7C0bfm0uky/vwmUfk7EXabetqN
 +y1g/X7w49tVWHbNdameeqJlEs5msrBBn+N37e9HtjFYA32ZhwL8eGQZb/4FWpYy/hsxpArLDlC
 VtAQ2d5cBm9OsZsaiw5nzKWxPcI2OghJ9EV7UZ/JRpVlibcJtqO0vdgqFe+lkfdACMSQ2sANcja
 5fU3Nr3Qfmfc32HzbSA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_161730_026790_A41A89F5 
X-CRM114-Status: GOOD (  15.72  )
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

The MSM8974 GPU SMMU is an SMMU v1 implementation that, unlike the other
MSM8974 IOMMU instances, is not secured by TZ: the OS owns its global
register space, so it can be driven by the generic arm-smmu driver.

Add a compatible for it. The hardware raises context faults on context
interrupt index 1, so the context interrupt list has to cover that
index. List clock-names before clocks, as the other entries in this
file do.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/iommu/arm,smmu.yaml        | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index e486d369c760..3799e46d0fe7 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -169,6 +169,10 @@ properties:
       - items:
           - const: arm,mmu-500
           - const: arm,smmu-v2
+      - description: Qcom SoCs implementing "arm,smmu-v1"
+        items:
+          - const: qcom,msm8974-gpu-smmu
+          - const: arm,smmu-v1
       - items:
           - enum:
               - arm,mmu-400
@@ -394,6 +398,42 @@ allOf:
                 - description: bus clock required for downstream bus access
                 - description: bus clock required for the smmu ptw
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,msm8974-gpu-smmu
+    then:
+      properties:
+        clock-names:
+          items:
+            - const: iface
+            - const: bus
+            - const: tbu
+
+        clocks:
+          items:
+            - description: Clock required for SMMU register group access
+            - description: Clock required for underlying bus access
+            - description: Clock required for Translation Buffer Unit access
+
+        '#global-interrupts':
+          const: 2
+
+        interrupts:
+          items:
+            - description: non-secure configuration access fault
+            - description: non-secure client access fault
+            - description: context interrupt index 0
+            - description:
+                context interrupt index 1, the one the hardware signals
+                context faults on; the same line as index 0
+
+      required:
+        - clocks
+        - clock-names
+        - power-domains
+
   - if:
       properties:
         compatible:

-- 
2.47.3


