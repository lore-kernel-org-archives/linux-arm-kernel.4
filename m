Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B0E606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 07:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v0Wmcp54;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YYN8moFF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pc2Zrhmf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jUT6NJkSlv6SX7wxyKGJLaHlFolIDzg8PRipgUJJPqQ=; b=v0Wmcp5446iHx8
	5wibclwC1VbxfrzwWkbecn3Sodl0XGf1VVpn4nCLA/3KKj4frOeKB4ahOW97HaocyfWQ8CoxQsVOw
	sn0kgCy+W/iUP197iDG2BleuRNvoDW/AQ+mGVAzIxWJ9VF8kQiXJbjItH7ON7SB+DM985QpfkvqXw
	jE+kOvMMTw87gBSmSBZTVzA9WJst9q4sufavUygXFR46F4UcxfO1/0nF+rJiAVpgsGEkmuLxRbmzf
	vN8SQC1bA+dSgbqtCeH5JsAcDyJZGCEXRUguZxHdj2thfw9ou96z1rDrEOOcO+85T1E4M0r0HYxcw
	4myfSIum2gB8EPxmkOkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvZu-00000003WxT-1UD3;
	Mon, 30 Nov 2026 07:13:34 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvZ6-00000003WnJ-3ha2
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 07:12:47 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GU1t1298876
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:12:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jUT6NJkSlv6SX7wxyKGJLaHlFolIDzg8PRipgUJJPqQ=; b=YYN8moFFGnjY/I2i
	D757YUQqnvhCxB6EOhbhIvYypCjcs92uPRYQ368X4UaCYC67T4Tw9GLAd4MaGbHn
	1Vj3QBRwXOgKa/mCyKNeBvPa4118aud/i+PF6Llnt0e5mIzfWQxyYjUDH1hhL0c5
	52IoW1IC/a9p2JRa3vldfd4uRrg+hCECxQ7hI2cabTBkXv4K+DIsufkBtJ/a07X9
	J+8OBsvqtjKLmHecLtwStZ8Kmtrdg5aIJlpFcr74gJOS/1AIvntdpdrwoVstFAkT
	AEjPQd+rBhtnDL1dN5yLgHRpsRmrm18emKE7g/YYfS4oKCCmil6pMhmrFmKby6k4
	ijkEug==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7d32m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:12:43 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so8095287a12.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 23:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022763; x=1796627563; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jUT6NJkSlv6SX7wxyKGJLaHlFolIDzg8PRipgUJJPqQ=;
        b=Pc2ZrhmfeyiwdIeI+hKhlclrukKjdvhgZ05qJ7nwwhziYGZzu+kuDp0lbK7FDAVcKD
         BoBEv5VsLE3xY8bcQc+g+hSxjZ9s0brRiG5xdp/H5HwZZ/mQcM118WVXdEgkSQRZ5tRN
         Ixc/0umOwDIdhCcm/DssSZFC970iuWkLqp7SV7TOQirNDz5qcOq8U+n8FEIToamHs1Ff
         ilN4+vakNJk47PaP43yE6U5y7t03+xfydRBaWedmSFz/984KUy0uLCVWIHxXH8pWUeUF
         z4RW4TjDxLW1g3WyiBeDe1SoN+EvM6nykRfzgiCblxk3Qvof2Pd/tIkM6/8iICk91Imt
         djxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022763; x=1796627563;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jUT6NJkSlv6SX7wxyKGJLaHlFolIDzg8PRipgUJJPqQ=;
        b=MT7XDu3xhgU86H7y/lVhtnKrUAMCaZxW5tXIzdt8ITc4PXRUnHqTpLEV/NeIHkRLX+
         KurOJvkcpk7cnWT2EBnc7ia8k1wEqI327OwjcZtlVZm+RUOSXKt1MdYlDX24xDuCSG/v
         nCqUOmEmfGvn2lb/3zMiEwXoUj9IBAJq6ao86U+5PdoXDWlpWc/I7F/g/d+6tRnDZlAr
         qLjX5dQu+Nwh32v7tYzOQkur1es/U/QhXLyciu+r+O6K9A9595AkHrlEodVD7cnmfIkT
         Gy6/IbsFOVC4dG/W49askLm7GKMPTbX2bCzoY5XFsowx7Hp+X3llvHy5Al9jQz8n/8l3
         j9+w==
X-Forwarded-Encrypted: i=1; AL+hErEpHQC7XSwhnxjhapLNUSMUjCdt1VxZfFYzM3jb9JNbCvNkdhN164uJ0ZKasXTGRflymiOZs2nftheggTQXMEcu@lists.infradead.org
X-Gm-Message-State: APuU4Z/ryplOlb8wA8Iw5ZcjMcx8H6OciXaVv171jQM4+Z0CFilACs+4
	+p8hlC0+pMnoJtTPgCO/GX1/croZ7/RmFGAFHVOuHK7LjU3QvOTvPaK5Yib1W/9FOpOXL8q3/Ol
	uxfkJ19h2K20AXJWX5d62da/dEHnxkKqfytddQeAczKys/6Tq8KJR4H29GgSp+aLDPhfgvPdP5b
	EpZg==
X-Gm-Gg: AZFdTZcyuwYdoF3vJOy7AKgSty80MFTx33W/xK5Z+RvTZqCh0Qsm/Y4g1iOgci6DvZV
	GsSoOB0+Qbwmnio35TrNFjqGLqa3ozqsM1yYtLROyATS3y6wBuPklXVV1kSROKPpOlIY+/P0LHc
	RKyqyak36qyuZeUaRSpfwBdYzYelJYNfOkFpojhqvE9ZUBiqixd+VubtxqotHiLkVNHxRHafwto
	jXQeIMHn65ysol04/Z/28aX19IIf90D9FA5922f9xNPkrlgU3HiZW4ATL2JtHMnWTztrLkhhbAz
	yKstJdTPqzRPhV9Ar+73ux6Vs05qASrQpyyTVePGnnnIzkjiv15U+ovaI/ZpEKMBvna5u89HoKV
	dyuQojsyXZ0N92+HI8Mzao2RSivBoGl4Caym3W13dxNgKDoVMA873jvv+dn1nPhXX+FLQW2QiEx
	kOcm1M7fqfyzEl/VdL8OURAB2rFX4raJjbbz4=
X-Received: by 2002:a05:6a20:6a21:b0:401:350e:c451 with SMTP id adf61e73a8af0-4014b65c5a8mr38378833637.23.1796022762849;
        Sun, 29 Nov 2026 23:12:42 -0800 (PST)
X-Received: by 2002:a05:6a20:6a21:b0:401:350e:c451 with SMTP id adf61e73a8af0-4014b65c5a8mr38378802637.23.1796022762371;
        Sun, 29 Nov 2026 23:12:42 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm17842394b3a.36.2026.11.29.23.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:12:41 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:11:33 +0800
Subject: [PATCH v2 5/8] dt-bindings: arm: qcom: add QECP owned CoreSight
 STM
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-introduce-qcom-qecp-feature-v2-5-dff9ae87327b@oss.qualcomm.com>
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
In-Reply-To: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022726; l=3463;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=ZEnpVL/GgFx0FtJvfFuWgYw2uVeP2HxKQ7TN+wCTOus=;
 b=aX9zJBw5wK8E77T18PGv4fkMqcrQCSbATBPft9MmO6aDWEVIgTDedPtISt4qaKaH9H+yJsjAZ
 6YuWKKfMFStDxzKOmWvmIOvqLVKNT6N3IwTIXD2mkuEnbAsZkjXGUgq
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: QTraLVIXMa_ZeeDXwtNgEHx7A4_aPISa
X-Proofpoint-GUID: QTraLVIXMa_ZeeDXwtNgEHx7A4_aPISa
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d21eb cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=bvj_MyEvAZR4VjOIp38A:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX4lFbSUHH2C+t
 7SKyRbaJnB9x0n2MzR7JqvS9VFmb7QMtEygRSMdYocjR0x7nyLswzVL4GeX5pOfZWqD0yA+jv7D
 3kd1Z4gyVyamuIk40YRa2To52AschOo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX5icOe709+l13
 fARpza8HPz9Z5caLYLuSjG7oSSoU8dGkQAk4ZrRm+TTotw/Q08MQlruJqotKvPqpO2J5e9eE8x0
 Eok+xRHZ4knhytnCzDquzo0SFTgIGFo10qNxChBN7r2zFdvXyYE1J00sdMD/IlQAw36gI6Owy8I
 ufBu4OeqMZV1cOwBFeWpBlHVQuQc5q9BCIzJlfnNy0BbMhLEE+V7yu4UD808Dm+6BdeG+rWu+aQ
 GJUh0gA9O2DWPdzm8FPR41ujGiBxcfMXYPEnwCWTuVRTa7GAecNiFWkWOpHkdMNflBypwMPNja4
 R4V9TXbUz2Jzmf62fG97vlFzXY6fxKG6XC/sOoSPihMWcoUD/LqHqF41xdn0My6snTboYYxjL2W
 ghEDfJy9iNa+AroDZNVmd5sj5Pv+LlFwMptM3sHFN6gfQfzoO0jNFIlPhx4qdM9XoPu1RfqTdnF
 XFyzLNUKhtS0boci6kw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300028
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_231245_796757_959D0943 
X-CRM114-Status: GOOD (  20.86  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the Qualcomm Hawi and Maili SoCs, a CoreSight System Trace Macrocell
(STM) is owned by the Qualcomm Embedded Co-Processor (QECP). Its control
registers are only accessible from the QECP, which configures, enables
and disables the STM on request of the operating system. The stimulus
ports remain accessible to the operating system for writing trace data.

Add a binding for this STM. Both the control register region and the
stimulus port region are described, as for the generic CoreSight STM.
The control registers are only accessible from the QECP, whose firmware
identifies the STM by their base address. The firmware service used to
control the STM is fixed for each SoC, so it is implied by the SoC
specific compatible rather than described in the devicetree.

The Maili STM is compatible with the Hawi one and uses the Hawi
compatible as fallback.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 .../bindings/arm/qcom,coresight-qecp-stm.yaml      | 76 ++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml
new file mode 100644
index 000000000000..1461ee294739
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml
@@ -0,0 +1,76 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/qcom,coresight-qecp-stm.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm QECP owned CoreSight STM
+
+maintainers:
+  - Jie Gan <jie.gan@oss.qualcomm.com>
+
+description: |
+  The System Trace Macrocell (STM) is a CoreSight trace source for software
+  instrumentation, made up of memory mapped writes to its stimulus ports.
+
+  On some Qualcomm SoCs the STM is owned by the Qualcomm Embedded
+  Co-Processor (QECP). Its control registers are only accessible from the
+  QECP, which configures, enables and disables the STM on request of the
+  operating system. The stimulus ports remain accessible to the operating
+  system for writing trace data.
+
+properties:
+  compatible:
+    oneOf:
+      - const: qcom,hawi-qecp-stm
+      - items:
+          - enum:
+              - qcom,maili-qecp-stm
+          - const: qcom,hawi-qecp-stm
+
+  reg:
+    items:
+      - description:
+          STM control register region. The registers are only accessible
+          from the QECP.
+      - description: STM stimulus port region.
+
+  reg-names:
+    items:
+      - const: stm-base
+      - const: stm-stimulus-base
+
+  out-ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+    additionalProperties: false
+
+    properties:
+      port:
+        description: Output connection to the CoreSight trace bus.
+        $ref: /schemas/graph.yaml#/properties/port
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - out-ports
+
+additionalProperties: false
+
+examples:
+  - |
+    stm@10002000 {
+        compatible = "qcom,hawi-qecp-stm";
+        reg = <0x10002000 0x1000>,
+              <0x16280000 0x180000>;
+        reg-names = "stm-base", "stm-stimulus-base";
+
+        out-ports {
+            port {
+                endpoint {
+                    remote-endpoint = <&etr_in_stm>;
+                };
+            };
+        };
+    };
+...

-- 
2.34.1


