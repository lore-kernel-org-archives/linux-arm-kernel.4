Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ECB8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 05:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MA43vAUo;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mDcD6zn5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ho417dae
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=; b=MA43vAUopqODR/
	oRQzulWROvBRxhV9d+53MMyALAKvEKJxDtj8RqXKanRbVJgAIMCsP14TCPJCsQzhyO9GhNI1YEksH
	SniGi9ZLM41O9sr2x/HdDbsVHm5Bc4IUFPONMzcck4gIP0Bf+R3dkinrlrwNQtBAuacJ2clgBsjqT
	jYnfHG0PpPTT7VH3Upd28YVeM6pzhP1CxLHp2oW6IveAAg4zf1MqfqXED9aNBsDOH2UCe6A7U4kFT
	HDr6iuv6N14cX0lhR2paut7njkxvfqobMY40C75h1q8SeXn5dKtYc7LB9PJs8lnZrkvTcvTlrj6vY
	6wB/WmARJyNdKcDM40KQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhQt-0000000CSRL-0kMS;
	Wed, 16 Dec 2026 05:20:07 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhQm-0000000CSM1-0wyR
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 05:20:01 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bKBm2549616
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 05:20:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=; b=mDcD6zn5B1B4Lw0T
	RHzdI0cEccp6KECYDwYirIZ/IoSsztURolOHocGdnge2o6xdsSR15a2gjjw7iTAX
	rSEiXCQxPmVhn4ffKK+7M47dAx2Z/cm6O+HlsTTkyNZhp+bccyYaXV1biVzBPOUo
	8s6pD+HMV5P4DqUBnEV39Z+NcTnkuGjKVb2fVidt5H37o/ij67GMRJKWKFdrWF/6
	fjy3vllJeAGqc8HWOkyuU64ufk/egrkFUFZCOVsu+c0RL0h2mpdJ3MIVCMohvLx+
	sd7OXt24nOKCWJY9e4qHhQdJPiE2rQ2OQxTHLZOjNotJAH+AMYImupRmQVxBu8dQ
	0Ex0Ew==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh0udm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 05:19:59 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so2017316a91.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 21:19:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398399; x=1798003199; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=;
        b=ho417daezIa4HwV9Oy5rSZ5anEy2t6+bId7u5s5th2EvdnsW/jS9feo38o34CYen2O
         Nwq7eQXbXK5Zi1hQxeLBCHz84D1fPiQ6NfoHomyyr62Oshsvf0UOiBUnHEysUnlcTUGq
         Zy7S9x1w8G0e0FUHpGHStBBzp2OA6WtPotSCAsnSo/As8T/JrSrVPUJVTZlTp5+x7mLp
         bskJCHHrIMZxmFyuuMa+2acM319H8tusiGSwCCUPPxbLy4wsgY2yIE7GfBibR0NS6FnU
         RIsFQbBYS3j4/ur0PQDh42TxN7jA8P6W5tC1Y4ERtZeXzu+EKTFszrPWthxFno6kMJ9g
         Qctg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398399; x=1798003199;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=satL+fytwY1nMzDHN0gvXKFXLpU8tBZImxZbIPE3Vtg=;
        b=pjzSV8l94E9ogIO9TiUMIo7zTm6ovhscJLY0+b4uZx+b58TJsjVnxCfeJHfh6Cf29l
         V31+XNdj6Y6SGX24yCFY8FzGwOvfNszmBx/TPZsvXlWXR7abVyDj72EsX74+j8fVk7gZ
         1VdAIEAO85jI8kYkIe2DhA+GOODHedsGpZ9tS3lKqPUhy4xg6AjiWNKQZ/6WrFZ6P5Fl
         SOVTKYytwFzX+Fmi063x2Pms+1tXvkD5eDXWaSgoqaMH5hQd/liIIdFh3SvTKva9P1FC
         IUw2Ddo5hN35tbwtmWSYnaAHco0jPj0nzp7uYP2zA93BIq0BtKbMX8EdqTTbx3fksBkH
         iWug==
X-Forwarded-Encrypted: i=1; AL+hErGMBXMVPqLO61VWCv8WRXeZg/djaboV993aCxwOQsprRuBsT3FXEQkHsmUYAHrLBd7KTjFuKv6emr6Ln6JvsLTD@lists.infradead.org
X-Gm-Message-State: AB4q+uHgxuLf7iB3L/IUufkc+DyNLLgKKQX1RTH9AQ3QHcuVkMozUbNb
	wbRfBfgDtLHaAJy71p9HnjB90J6ahTJZ/zMAiC2ldfw0s55XyA3d5mqe1q7YyH7fNbbXMbppBon
	03s+mRrfsLoU5RCbmIr2YbjDDYD95XcAMvt40bmTWykStBiD5Iblh8/0usK3m+/fwyEYlKZThVN
	/O+Q==
X-Gm-Gg: AZFdTZeuzNz6ZVNFkq3/A+b4OX0NM9y436pXCrVilzBKUyC/+nBKBF35oeSaXwQ2UuT
	xG7Xpm7zpFO7Nxdd2foXfdxmHW9S16n6ui1SIps6QVfpJQ4z6LanL5VAKaGDY3cR43n/5g1Db15
	yBs5hQgfxSm4HD91CbX9+hES10Xk4Tto4SkcfVpf2QVwNtAzOpi3ZewwBltpWvepNLTMw+rxvWF
	Gp6q7uAfmgDDuyff318CJMTs2L7kroKe2UEFjahp0+hkknHGZ8QsXvhrCMMHLDCp0OfEigpNM2i
	rgKgC6dg9SjUck5Fnmtc1T27hxJEFJBXMLWnEUYf24a8+0dtTtQ4zW1ZXdNTqvRJdQ3++hvvEeF
	Ns+y5cnhto6Ou2AqGLOYprUrJYIZaJSRx4n2wk2QeGgCxiKSvwmUpqRJIzlmNlDO+upuy7QMIT4
	0nGKjlZv/CyHZ6iTsvW3kRKhhlPpoIgfiC0olt0jAJrLnSKuNLuw==
X-Received: by 2002:a17:90a:ec87:b0:3b5:e0e9:21d2 with SMTP id 98e67ed59e1d1-3b94c96dde1mr845985a91.22.1797398399145;
        Tue, 15 Dec 2026 21:19:59 -0800 (PST)
X-Received: by 2002:a17:90a:ec87:b0:3b5:e0e9:21d2 with SMTP id 98e67ed59e1d1-3b94c96dde1mr845957a91.22.1797398398634;
        Tue, 15 Dec 2026 21:19:58 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.19.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:19:58 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:18:56 +0800
Subject: [PATCH v26 6/8] dt-bindings: arm: add an interrupt property for
 Coresight CTCU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-6-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398355; l=1772;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=8YhXJV9nqrtrF/m+xABRa57C6bLZu92kznk5KECYykA=;
 b=Bx/nGHr0cZcIKz8MNRVEsqmGOnucTCBROGR/CkLuUHiMUJLVGR5/sUUBEfqRAVnWkQv3ZYWij
 y6HiWKAz5EYAPZInKvoWY4w3LUoW2tZg1Mfd5WF1m4KpHft/8vELeMr
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: xsCVmfDZotsU4bNFxbXDrqPxmfXKb96F
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b221f7f cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=gSyxy6DGYGa4b6s9XCEA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: xsCVmfDZotsU4bNFxbXDrqPxmfXKb96F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX4/BeXyEyn99U
 ZZyqW6Sap317R6hFRSbhq0wVS1an2aKKjh7bUrhKSVuoSANurP8QjdD9fmtGo59BPsDw8CWEonb
 Lb6u3s9x1j+CKbsA8b22i733FbmKs/Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX8RAOVNvlho1U
 yXA7xNnzgTvKI5Y4dbifzX0zXSkKkL1irOUjTBA+AOImdLby4C1avL2HoeMZT8Z+2MvQbiYjZzB
 mF8lqfyEwVUBlEFlyCzZwjq1FDR07U5tdcaKS3JJ5iMz4UL07dolbHAkB9FxSCOzI1XDOmaMndM
 +igu0p0UMuiGdaJ82g0XpWVYFHuF9cgfrGyrcAx/qn4v8YM8ua8xZ3JOrL5DcvgoMmcAHdnCKJe
 WvNhs+Hc0ulHFSz0RkJO4u8o2s32Q1xeuUbbRhGVlVXGfW/EYPO6FAJaitmn55MAm/lEKYxqc26
 N+amdtEVSIgPg9U23l8e2p/8zPsQ8D56eE00h0/jDsVv4yUNSPa+urZWVc6w16W61oM7Yb6Z4bN
 5S8R01s+WTNCnKY+nBHmtEseXETRGLhybD1ABj5wHhP+VIhcCgEWI3Uh0dPZLR/pBDIfGzeYMAa
 f1O4nEK0M+L0zfQDFpw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160020
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_212000_290389_778A881C 
X-CRM114-Status: GOOD (  14.10  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


