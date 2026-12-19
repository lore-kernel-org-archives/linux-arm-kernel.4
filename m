Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD2E606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IE4kHpQc;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Frws6p+m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X4zt9fTC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RnBX/fbTb1tdlRsT0GBdIZHv8CfFQXkzUH744rUmJT4=; b=IE4kHpQcUqLInz
	hVj49SlER8NbadserZRt6ecmlk4rxlbL3wxanVC9E64vX7WhD0i4EO8VnbmC6WLecy4oZQPeFGT1t
	aArGQjden3pl0Bh/+fj/lsK2ht5M7meCztb0u2tCUEIvxKxgDUYul3e0UPQqRCi1dxGV+GNdKqEnh
	lJdiQosSRNuQI2VUzrIElFUc7eECxrbetsaVhaeVuImpKwdQREsaeJyFu4orNhWLpwGYTt4c9kjGs
	aU4OjeBW8Q8t8meEdPqCGCEywej9r9VYkZc+uBYPboP3xKwnujF4yenR0hkIJnXtn0XtLH/SnpC3N
	WhnXwkZ8eUDeqFkiXmKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeswG-00000004jBH-0huu;
	Sat, 19 Dec 2026 11:49:24 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesw5-00000004j79-3sBO
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:49:15 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6vt0M2722310
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RnBX/fbTb1tdlRsT0GBdIZHv8CfFQXkzUH744rUmJT4=; b=Frws6p+mZ8xOOsgx
	fLmmYxIWiVAVYpm+Wb31AIcs+EoZX91bfLcFtdCWCfwHRTNUQucGY8TXg8DHLA+3
	9BjZylP2YgGVjJQQNUAlOaj1Jma6R2EJXcVSQU2+InGUuMCnFN3lbMLCkZzBjIxA
	0o6mQxrpwf3DSCVpPogHW+Bb6MznEFlshAnK2q8kr5Uix7e9XOsf8/UTxFtBk+mP
	16g9ze+701irunAQ9s/FQYlFFzRSE6lUKMY2nPRMe9ZDY77HZJhMNUcJE39D5aaE
	TEhTcXFK0M432ABDAH8/C0IOugqtrRr/f5jq1M+KOYJUOy5y9kLC80GPub+nk4Ty
	7Ye0QQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf8qn3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:13 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e82c0d587so508891685a.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 03:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680952; x=1798285752; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RnBX/fbTb1tdlRsT0GBdIZHv8CfFQXkzUH744rUmJT4=;
        b=X4zt9fTCxVei2dc46yhX2bj6gjdfpjYOMojna3Xqrg6iUGrPvgLzz4gjCVYcuS8JnO
         ABMrE72mBexmZAztl9MuK7IUUpcWwIQrj9U3clfpAC4oGgsZuEjaOSG9otSMdkHKICsX
         9fUpTqnAlmX8R5Es37aD/iyLBUZCS6MOOBMv7FbTQ4bSuQiNEzz/3c99w9DzwElFxecl
         v9BUMGLzypLkEwSz4yrDIF68Vr7Q7EJ4PFD3YbLTzIaqyKHEdsm1KalRKpJLsGKBGbwL
         NBOkHOSQjVPAkh9LMLmW85oBor3E8dzB+DaZQ3lupTNPRVmjSvkiCMzGc9GJOZOJPETl
         0p5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680952; x=1798285752;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RnBX/fbTb1tdlRsT0GBdIZHv8CfFQXkzUH744rUmJT4=;
        b=RaVB5uBq58A+XsGVaSaLLRSxRAPG4mu/7gKs8mJPSBlzqi9WbyT/La7xfxd4ya/kpg
         XPlESXktgZfAej2aKEj99vzbTrAGd/hJQ6N2+VukQyjFbzRRsjKRHpzjOymvxo6Dio8H
         KwB1LXFQvUaY5qD0cVtlfuRqiSSCDO/3UGWefupxCPt+7YnOB2XHqLJwnHDGC/n0Mpeg
         vcsHmXzjbd7jz9BE5aBfFh8LqlCFrHBUFTQioOBIdBrCmFYT9RwmPleOgudQuIRPk/a/
         sDjRTf0jlHl9/alD1zXI4Zb3+rwMAOL+DKSfzVjMV4NKv0AsOBngtp1oaADbhPAC9DF1
         UCOg==
X-Forwarded-Encrypted: i=1; AL+hErGiqWeUOfXJd3UKoRsQqVaE06G9y6F6qXmdhqUVEprpmdzlPUhs/LdBjeGVvXN9wMB3ylYPe6do7nlB/VpYfDJ3@lists.infradead.org
X-Gm-Message-State: AB4q+uHbGhCA1PLnMuc3XDsp7BdautKY+8J+1p6VS8Dh0U1w750odnIr
	XRlRnaPaMWNIWNEoHDwFSUGeLqFvDceV2T19/EHsHTeGaThZvxEBeNNbJGnoJDFhXQJWwNP4wEv
	uI1kacgJaZz794aT+1lO/QUBe6twM6/+eehebAkInyFpohKBQSBQFnlL10um/HTbDnxfrMtzJHE
	KLP8F7S4P+Rg==
X-Gm-Gg: AZFdTZchBxuo4nLGo1LlfdmvoBuCuZVnMqPtq6xGVu2fghmugVDn488G0Bx5wLVCcyZ
	6WoJQ41kSp6jUcaZGsRdDk1KI1jwCPpiN77dt3jehen/mzPIWf72MA1xFM+LQq/4WnfdrhEm7M6
	qrmF4W08M3sls0Tu3pW75fsnw7MhDDrevaJJC2BSXzpxqv2WqL24zTinctBFPcRb9YB8S17KtXw
	/D3bzdiP63MRSHKfX3Z26vyd14d/tZmkYYu1fVw28LhvnlSQxTcJ8G91IAjh/vueaBCqLpXKGRU
	zQj8JNcD1FMoz8y3vqPGVUG0taHc1ayTemZ9YwA7KIE2JYHw6K8uln20TJ/+kVgQvPu+XgIcfI3
	KsWNdsY5X+ljqsD3F5uLcPfOG55qpWZOYL7K9HjGvbOjkTUlfSzJ/j7W2/UH621/XzI4ZAI4IoX
	Y/jZBtJunm2HcqPUVBAdCOxX2u2sWy0VqH8v+HArpvgt0HoxoI1LGPHm1w0kHv+qy1fRcEyRTV
X-Received: by 2002:a05:620a:2946:b0:94c:e893:69dd with SMTP id af79cd13be357-951dcfe165fmr259571185a.35.1797680952133;
        Sat, 19 Dec 2026 03:49:12 -0800 (PST)
X-Received: by 2002:a05:620a:2946:b0:94c:e893:69dd with SMTP id af79cd13be357-951dcfe165fmr259567785a.35.1797680951671;
        Sat, 19 Dec 2026 03:49:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:09 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:49 +0200
Subject: [PATCH v2 02/18] dt-bindings: iommu: arm,smmu: document the
 MSM8974 GPU SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-2-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2368;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=I1YLOBzLdgVonKrta+9aY08vP+zj7umnENANrz7QXJc=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGsmbyejwtk00MVindu9eSVdy+upx/Et3VbhaCpcpYhlpMCKR
 YkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrJm8nAAoJEIs8ij4CKSjVQ0gIAI3c
 wLwrGsGzI1WNyyBdpV14xWCE5YOCZCnTgDs3u7jkC4v/wniMJJjHaqEaMMXD5E8Lj5KNuMawXz1
 NMTihYkHncK1NY53Ra/me2WrgyBw5AchbUeLaokKxkqJ7QEJmr4GbtPDzP0P/GUsdVfz+4NbqCy
 0aDLqdsu7KmRVG17nUj1m0AmPwNGwJDxr8oRJ/kDIWnFFgQCbqYIIHpHnSAw3BWH4yqQlwo3lz3
 4Wlo2snwbapI6X8WP3yqts0zthAjIHaFlo8/V8HvCZochid7vxxLDgpoRpu6C0QaLsiZxRCnyV6
 V3XUUxRoFc3N70oB25AxP4m1DwObeSCz9o9g7AE=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 4t0iASVUaHHyoeGUOl13axrH6v-pmVh8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXx3Tw+D8IdHZe
 eD7t26jPM9NnB9QuEZps4oCF/ZJ3O0IpfrY50gJmEaf9XFWWE93JEs2m3B71ItXLJmF1yh+C6gB
 GZDpbC6nrUPjg7OqUkEPLyADqYkVR0Y=
X-Proofpoint-GUID: 4t0iASVUaHHyoeGUOl13axrH6v-pmVh8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX6l7BaZQVQ7ta
 Ez5Spppx5xfUUPzqld0ZkSzHnQzvq+TepE5Iv3iDMsBQvkg/DU1ARAoSJxUCxCFgqUJ14Rzk+bt
 6e37CUsAemRooQIfvUcxGMXWA96oAwkAhRwwiI/a7KBpSz7fVymVA/i3V68Hh5HPVvqYiIt1oPO
 zao9XKxPFOE5pERG07TfKe7L1GNErwOxAvte30bEh2lPy1xbitWIFfoRMFwTfhjPVpQO65UId2V
 M5vPwYSiVupLpjABXLG+qqKNw0vlMBdrFZ7XNaVjPDYzZQTX2y2fxo9fGAtvwTH8JxtAHkaVvbs
 f5y5TASG+boFU7CseUwZ6+EzN/y8656ky1eduC1oSODSXYXP+qcZJz41SM2GZt8XyAy3I8r7mNA
 caX48OARaObfG5WOF54pZFVGspQeNbtUDiyptpXpw8RR1cD/0H+pNyoxZe5K+ZtLs+BG9nsybWL
 UByGhksJhwI3n+eNXjw==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b266f39 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=-la5uaanGVsnxGgjJXMA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_034914_081561_9F9B72DB 
X-CRM114-Status: GOOD (  14.91  )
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
index.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/iommu/arm,smmu.yaml        | 35 ++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index e486d369c760..a746a0c9cc15 100644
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
@@ -394,6 +398,37 @@ allOf:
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
+        interrupts:
+          description:
+            The two non-secure global interrupts, followed by two context
+            interrupts. The hardware signals context faults on context
+            interrupt index 1, so both context entries describe the same
+            interrupt line.
+          minItems: 4
+          maxItems: 4
+
+      required:
+        - power-domains
+
   - if:
       properties:
         compatible:

-- 
2.47.3


