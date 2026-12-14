Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5553360A2639
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xPzgKQTc;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PDTvjMIY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TGRg89BX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tBpilLduGmKWuZIcWoFGh3oRU6G+tnaV5vhyAjtxcwA=; b=xPzgKQTcn98k38
	AHiqCv2A5hx2MnqccR2QL+J0HFUAKYsaeNRwZl+lgOHe1+ds+xJFO+GtHVTqD4YAGeGEzZ2aYyLXZ
	C+IRu6c8YH5zmxztuKwxzXMf9HPCV/jQNo8ZNPhM/G7gxeTG1tG2LdVdGSng6BHDHyLugGrzzYpzY
	AAPFaetmjNtmIL57Q5ZBVUWZ7rr3SeptS2v+mIq5DcpZuVhlKLw5cNJgAbnEKbmczuXGLZ/P2r6/M
	O0wQzJCB6rPw6ORFCMZmej8TCDOPr/3lVP9XlyeJQjZeEvGfKmRsMDXLks9K5TfZ1ZLN6RJM1xJPj
	a19GWT1tN0Q93R80vyFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3Zf-00000007A22-0bz9;
	Mon, 14 Dec 2026 10:46:31 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3ZX-000000079wZ-2eMH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:46:26 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh6dh726443
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:46:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tBpilLduGmKWuZIcWoFGh3oRU6G+tnaV5vhyAjtxcwA=; b=PDTvjMIYwli83eWD
	kr1bWQ7BEo1lhcYyY1GOhHv219cjjLfAW5KgSVi0Ti7TrPCBf10+SqgrUlR8OgVF
	YsZkmBlCsIenkLC97CyRe+Qmo1NVoVOEWOWs1WRyZ5YmHG6exrMcN9911wvNtEZF
	bIsypBgBX7ek1sSun7rpLQPOCNHPm6nsC379OniTNahy3zAjdLTtSa1gO5zcfats
	2K6N/QnvZAMuhEQpH8ZI1kT0M8XeG7SRzy1Flug2phZFjacDC/FSNOTA+WT3WdaP
	BoXaOOaGJMjjfBZoPbTq9/mYDL0oOVjTLoK7crMRwJ0cMnEuLVOjapaO2gSRKwlc
	U73vGA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpggn1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 10:46:22 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1a8a7930cso926512a12.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 02:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245182; x=1797849982; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tBpilLduGmKWuZIcWoFGh3oRU6G+tnaV5vhyAjtxcwA=;
        b=TGRg89BXfIcLdy73x7mV8dgaqO7KQDeG+JO+8V9nPqPrgDfMjUwapi9AOHUC+BbLID
         F22bk1WdfjkDOunQfDXmjjCP9ngYp1gMct5rGEv/Jd7tefzhF+jTx2JLawSgmjbKTRVG
         XcPrOafcE7h1l/OVTAsb7lWU5MusQF7toehH77bUaCCzkwMDwsJVitmo+VNQCpuAi5q0
         mXbMIBznZ+vOr9zmKjkRZezWPVydjodDopr88AHAZh2Ukd4haWRnEvuwwjnsn1774tXW
         K/Mts+9Cg4IYGZVCjDFHZOmPiuNyIB106ERfl75oxtpgDBcBUmeW7HtiJn/bvPGNwb4/
         wy8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245182; x=1797849982;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tBpilLduGmKWuZIcWoFGh3oRU6G+tnaV5vhyAjtxcwA=;
        b=w771HflxfgqEr0pr4BW046b4JX+BPNdSAzs0kLJaOihZa1mKKpSA2ftB4eNSVJcNmT
         nW0Tj2IWu/ak0vA+NF4iKFi2ufEsEfM2glBk2zZ8RS6Am+faxhCDtHxsaO3f700T7+dJ
         wSc1NiBC9qhpejxHjcBTDrHNoIOv7vqU40aEbUJ3Tw/ml58FpNFtOcL5LkjEf9daEOLS
         aihrJwHZJwG1VlSglGSxUjkL6P/HIlKaBA2bMWwZZzeQ1p6RABhHEO/OxNOq7O0TJYxB
         FBHZq76te0kKeHyowOzMatnyzFtgiTGL4S4R3xv1HIsB/Gp3Iv7k/CFs/R2ehmq79ARn
         gUpw==
X-Forwarded-Encrypted: i=1; AL+hErFExdY1DJkScO3dM9pexwUYN3zZmO9o0s2AOzY4SdG+xKbgUeht8GsRStN4ELLfZYtne++til/bbtxWkjDa0rzc@lists.infradead.org
X-Gm-Message-State: APuU4Z9qP38eE4maGqJABYG0b74GqJZpL3Pl9Vr/OAKNLMD8whgP/VQ0
	reUYsJAMU3xBrsSVgunZasjTqsru6nBWqNfjDphuTZr7BdPi1Ij1DBXUeVNpkAJGnMZ0JanF/c9
	PLJiEeLgpLyKzNwvZvOHkOM8Nbas7xReeeZBRSpSrQMoqdsRDyl4tr9EJSNJvA62CNIpbsOQwce
	T8Ag==
X-Gm-Gg: AZFdTZfOYP7imj27DJGLg9Tl7KiXtCAoGorYaHT0TLRsWQFMYenKA8GhHbH3lcsTF6e
	r3E/TFdCBWKygw1ana5enCYY5UcdxgIoxJBCJ9/94iOE/LEoNGuYrZrFskBHP56GdvBql76LyRi
	HCzQb2jxRKETuYekQAHvCW3Z2pf7C3H7NcbeThJUVaDhNPfbq26fpeTKvCmFUVwikSiqIryWkFV
	k20GmyxZBE1rko9ScomD81W2Y4qRk+fWLpF6E/LH0MnWVhSX8tzOCUVun3HCjBLQ4yVzXS8hHzU
	cTBuf/uIYByHyUVhknbF7TGHOTt4JdMoMLDin1DAZne9WMUnBjFPH63sRBJU3EA/uXELriHT/OY
	UQTD53zkx6vpS7Lv3c15eDxmbp7U1fh5YeJFbfGTY0yfXYhgoZ0Z7rEZr3g6MxoaZ5plSsUdIFt
	phjHJitJa40j4izDkohGa4EfVVKxO8kXDmRUK3JaVl0vanbm/14g==
X-Received: by 2002:a05:6a20:c895:b0:424:21f6:9730 with SMTP id adf61e73a8af0-42421f69f1dmr3546883637.2.1797245181701;
        Mon, 14 Dec 2026 02:46:21 -0800 (PST)
X-Received: by 2002:a05:6a20:c895:b0:424:21f6:9730 with SMTP id adf61e73a8af0-42421f69f1dmr3546853637.2.1797245181207;
        Mon, 14 Dec 2026 02:46:21 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd84fsm3237735a12.7.2026.12.14.02.46.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:46:20 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:45:32 +0800
Subject: [PATCH v25 6/8] dt-bindings: arm: add an interrupt property for
 Coresight CTCU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-enable-byte-cntr-for-ctcu-v25-6-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797245141; l=1754;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=icbknvjFK2vf4oKtSEHbsU4cH2Y3pwIOC3H2EHr7Svw=;
 b=+ZSbj0/U4Mbhk1Te5XHD9uIy7hW+hkU0hTLBys4QuSFe053kF/68j+L1KV4SqMXEGgTjg19J+
 xXjWm3wzoqrCF9iWSZtHFtFLBD0LV56ZTLj4q7qTdkronrp1/mQMG5v
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX9uZMTzDfs6P3
 xYk5CJkxNgeFVQyTGzxW5PeHLR+flmhGQrlUzl8NK0T3HB3iHUXohqedj+5EwBiaSdgoPzXtnFc
 7JZjGbGXQhG24c4QPZ0QHGGus1uSX32XgZxGa2bfYkIJQ92ZanVZBSn+I7yayNMbIRnCimqNzHN
 CUnh6CGRdJV/I6mprt3yS6nz/XNzDWPDI21MCpw4nWH2Y5kfOw9yPQO+f4W58Tln2Sahm1j1SFx
 xg7n2XEH/myONUrfN+ZFKItmmSU57yiWilzeX2GFAfI4n7+syXnsYb5kq3C7c2gtn3kZt10jg47
 d+gsfO3uEGjHj7RLuj8PKkxaGc+Tf2i0jOHwfVuoIZpkYnggOjEslO2m6EIHvZWqy/PqnBBEz/O
 cxpjbxhf+iMLydA/m+j/SzFR9KENXaupy52yOrn439hPWQMQeMyKAX821OyJGTIMKx1wRzo+AIQ
 3Nap/xtzAcBtgh92/7Q==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b1fc8fe cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=gSyxy6DGYGa4b6s9XCEA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: JHvMLeOmtro6Gfe50hnPtPagOJNo839V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX8wbvzDlFA5ZB
 C5W7w0QSpBLZOqe8oZoRhf33fVlNxtNfXlPjys0vv4id0YlN77SnltwU3k761a3i8s9cEa4Ntxu
 Z4/TobfLjkuB2/d68OK/pNKjyehRpeQ=
X-Proofpoint-GUID: JHvMLeOmtro6Gfe50hnPtPagOJNo839V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_024623_807737_C068FD53 
X-CRM114-Status: GOOD (  13.98  )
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
 Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
index 335a8e1a5a9e..decb404e2ab1 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
@@ -49,6 +49,11 @@ properties:
     items:
       - const: apb
 
+  interrupts:
+    items:
+      - description: Interrupt for the ETR device connected to in-port0.
+      - description: Interrupt for the ETR device connected to in-port1.
+
   label:
     description:
       Description of a coresight device.
@@ -70,6 +75,8 @@ additionalProperties: false
 
 examples:
   - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
     ctcu@1001000 {
         compatible = "qcom,sa8775p-ctcu";
         reg = <0x1001000 0x1000>;
@@ -77,6 +84,9 @@ examples:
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


