Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A5C606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2w5riHaC;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BZN9qFdI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PU5FZpbW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=; b=2w5riHaCJ7EmNd
	DYAOa45w3iHbxlEx5xm+JdsRkb265JHfYBn2VHADVXjlpF1+2Oa8xu3saGFcKh8yYlx55gPuHPvuo
	gh7T1TFUd/hd3AJwHhNP5XB/5WpGs3LfK1rya62qOMsMVtzs2BodC6byDQeSv6Du4+iS/7qJ4CYOE
	OUnwcYvxq4Ssge1HK25/8DeH6452oCnFx613Soa35oPWMCw8rPzn4eq0dY+LTVwqYheHxQALeoEE0
	etqR1g8Z8grjrWMxMBfpKK89EapefEcsjBtClO1AWLf0zimKEUvryLdR2GtV8d2tS9KkOBZXs6Ct8
	pWe7YNnfcFamt5c8B9wQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8M0-0000000GMnZ-2NSm;
	Thu, 17 Dec 2026 10:04:52 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Lo-0000000GMey-2pCc
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:04:49 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cVXq508786
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:04:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=; b=BZN9qFdIGFYfc6pC
	afxclHmGqnqL72JVT8L8oAVXzYhzOB68dmiKZbcdFOHBPEW1JCustDmLOC4yGKb1
	EQqH8ilR+MiYTc7f/dpyUBpqU3HqGChR6GYt4+H/8PYGJmz51ZIE+WKj4zhCdDht
	8vQ2sJQ2UijiMDlK5fxgX3zB2Vi9jU8GtZf8o+VcbNFPTDn/FtzJOsN1YXId7sR+
	d+9CpYN+HyYZlPWwSb9anuC3ibZBbggARgApgwUCVGODNDl9UBpIrcspKxOp7XFn
	ofjZagxtsO0j3b4U4Nt9FRXSUc7+OMaWjp44Vx6G24+Eui5BMn71Ov0TBKTexykC
	CqlSeQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn32vb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:04:40 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1ba3fb3d7so373690a12.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 02:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501879; x=1798106679; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=;
        b=PU5FZpbWQycKJmWUjz4/sn6YbOkaPyS4waLzZKFvrCrQ2N5KtvTr1M9hB7PBXYbBen
         JwJUAm+ji9E8UKZwQEKLZKeATmJjldRAar1j+nXtCsclwg+ZkHyO4SPSll1eY25+u1Ob
         M6IagUh3mCZZ36KbVRNNRWJOh3K7+IpROVDr9uVoucsQp0U76o7fw/dqbeCi+uXjMDfA
         RCCRRjccHyGYmWfCARDsBJy4WxushYd+BGSN5f93UH5MVJB6pZbpZVz3QvoF3oSXKmdf
         xqeIaLA1TM+7c760j096lKGvfeKuUfI6KJ7BEqe63bcuuUVrw80qpAFWanS3Hhed4Twz
         idYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501879; x=1798106679;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=;
        b=Vd9OjNyUl6Yatw4kIWd4JZRaA8Wkcs775KUXmkob1PxeTDrCj+5DGONBvoQFsHw5tu
         7ewHCAUj1Acu7PP+xV5JZpsU4W5jjVQl27Hs/yS0z5ENFgN1ZddY+GERdCBa3/l73SyO
         o+1yG/+/SOfuzkHlAVI3J6saswdNjkFiERbl5Kq0Lyjwv5NqZOx3BhnKHZj22ivN0Yj/
         bZPKyTcF8JwiswfSN+4lymwj9aupxOXj4mOZDDEIZAgjW6qdHNcSag4QlEbgVBAEJJqu
         9Tsiyc5/uNT/jS2kNUttE1N2Sx84ME07YF0107O2zlyXGbelplCmR5DhAsv9SisvbrOy
         ugTg==
X-Forwarded-Encrypted: i=1; AL+hErFit+B3YAUTO4V1ZjibEW3o9ST7BDXYv2kNfM+9Mw8XvUz3iqrvA5EGf3RoQqkWfTPgxMUfEjP0HJ+9OrnRAQJZ@lists.infradead.org
X-Gm-Message-State: AB4q+uGlgWMP2+01+be72O9MOWu2X3rU1OYVHUdFDWgXiavGL+eKyYe0
	wuLf9ttclO9BPmv4PKulx/G9Z8sBQsruucVpUoy9th1zrUf6+l3l8tmVVVsVbgYCA8kcOU/31BG
	/o5nHLmCFUwku//Afz03JD8pAvqxaYnKLpgyikC6UJ111u3iJNeVafEdIvpps0tqsxUkl42bZbE
	SL8w==
X-Gm-Gg: AZFdTZdZ35EHN2jtp07H4JM468NTPQkn+bWxOMKpAEwYTg15VofLIBoVCZv4jcvr213
	eksfykhjUXWuV1dukpui3elo+xahmfH96d95RBPsVjaMkV6kQ2nkKwFnWjorycVRMR8bVLKyeJE
	paGUpFOgmQO+aTwLROvGjkx6ymlf4A2n72QULcwLf/HK9aARRHbFYrg6sDtQ0X2b6L/hQdPCfEk
	+EAKufjxFMtfi12TJ5BJLLt1r3+w1Nfoh9GjTMXzaa0a1WSGJbpJ3yrsFErHcxoNcP3PbRHvjmm
	KFkCgPnXz9ma9XcpDYvlAToHgp0ZTYQSa1wIpBz0MNIjvC18w+v7LEYZdp3dZr1f2tWRRRzkosL
	jc2VqmaBlmqsxvjx7QDii38qMvk/Jqx0foLmG+lW7EHvL95c7DZflnf5+IbUBaAzqjIO9BVaEKU
	jBaaOuxgg3LOxuOz9zuwjxUyOlbWy7Ws7e3kp18/q/H/gBwiMzYg==
X-Received: by 2002:a17:902:f548:b0:2ef:f392:38b7 with SMTP id d9443c01a7336-2f548fe73camr13485915ad.24.1797501879352;
        Thu, 17 Dec 2026 02:04:39 -0800 (PST)
X-Received: by 2002:a17:902:f548:b0:2ef:f392:38b7 with SMTP id d9443c01a7336-2f548fe73camr13485625ad.24.1797501878865;
        Thu, 17 Dec 2026 02:04:38 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:38 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:29 +0800
Subject: [PATCH v27 6/8] dt-bindings: arm: add an interrupt property for
 Coresight CTCU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-6-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501832; l=1772;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=8YhXJV9nqrtrF/m+xABRa57C6bLZu92kznk5KECYykA=;
 b=GKmFRkTneFs7jAzIKr6neH+mCR0S6Rh499adbv+4m8rqi/+Ioo9vENFl7ZVyjpDwUM910lSQK
 XBWP5dPBR2yArbNJlgr9Aj+6Xu/shZ/478hIf8b7OEp6gm6bCM7csVr
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: mx2fohxcEXOqdH1bBR3fFOD7fwtfpHR9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX97UtOdbAxo0K
 KRNl9jqdaygTCWyImZ2jrVn57XZsYvocbr4Tt1KDDCA0qBdzOsM8FD9PXIreT+wqak6/6TQlOJ5
 uzF4Y+3iy5F4c4JLtAEruxdElneB+EM09ak/MhEBEuwnzprLOzflVp1Cd+3tUJv13QZarP7yMAd
 vdDbRuElng5+H1rxmzSRiOFuWkH8AKYY0RM378oUSX9H26rsqsQiBwdO7uRh3aa0pH987P8DU+r
 ccL+CXSnXzE6pZsKtHvRzvhsKOoE+vHBwOBNX8EtX3wwjCbAMizTExLAtYsj6iUIZiUEt3c23fq
 /zLRX1YQW0+OdBwSgNNxTrHwTLyLTccoZF9mU6rT2T/MN4/AUYxdaFB3BqsgyO/6kOw1uRs/zAV
 +b/3k22vCvOQYHHTr+yy3sLveVfO0314UNArFpqE7ZIrMBBbVcN/djR+nfzvdByPzQVEpLELY/F
 hd3xqQgkluJ14LL0SHw==
X-Proofpoint-GUID: mx2fohxcEXOqdH1bBR3fFOD7fwtfpHR9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX/MqXBQmgBl2J
 7/0LkZcoLMPaZN0tC6PW5LieFKju5B7aT8IaxOPWeX4dEtUk5CxrDx16xNyB5mFeV6C7jKb6xij
 vha2p05yUkucKA2iTCrxXdRYGIrTbqg=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23b3b8 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=gSyxy6DGYGa4b6s9XCEA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_020440_728904_4029FB72 
X-CRM114-Status: GOOD (  13.44  )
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

Add an interrupt property to CTCU device. The interrupt will be triggered
when the data size in the ETR buffer exceeds the threshold of the
BYTECNTRVAL register. Programming a threshold in the BYTECNTRVAL register
of CTCU device will enable the interrupt.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Mike Leach <mike.leach@arm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 .../devicetree/bindings/arm/qcom,coresight-ctcu.yaml          | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
index 335a8e1a5a9e..91fc195c94af 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
@@ -49,6 +49,12 @@ properties:
     items:
       - const: apb
 
+  interrupts:
+    minItems: 1
+    items:
+      - description: Interrupt for the ETR device connected to in-port0.
+      - description: Interrupt for the ETR device connected to in-port1.
+
   label:
     description:
       Description of a coresight device.
@@ -70,6 +76,8 @@ additionalProperties: false
 
 examples:
   - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
     ctcu@1001000 {
         compatible = "qcom,sa8775p-ctcu";
         reg = <0x1001000 0x1000>;
@@ -77,6 +85,9 @@ examples:
         clocks = <&aoss_qmp>;
         clock-names = "apb";
 
+        interrupts = <GIC_SPI 270 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 262 IRQ_TYPE_EDGE_RISING>;
+
         in-ports {
             #address-cells = <1>;
             #size-cells = <0>;

-- 
2.34.1


