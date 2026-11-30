Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BFA606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 07:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MNniEZBm;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e8eu6keT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T6o3Ic9a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ck1jCIJm5CMwZVepbzmRIj5ELaHI8Prz9Bq+ie/aEaE=; b=MNniEZBmehpP1i
	x9VOVmjaOzmOMXpAn+NLBiw8gMIC7lXlTf0vVKLD8Gd1XCKr4H6mvof/ylUXCF2sN4KS103XCIJwp
	jyI96j6rgMsNYpn6Af9XiWryX/y9yeZ0QdqHU99UOmGzmTQeBvNREuTBJ71uNLgQ2n1bqJVgpvZAo
	M3EqNXmcEGsQLnaRQnha+3eNzupxLjHjEkobw/f2ixZiGgkHCefoKXU1ftBOOpz5V4msx2MSrf/bQ
	Yx7DbLgOeYUyPu7DoFo8HCYBneXBGN2acrbA6hjY+yy6OeHPmoo6e1Vh+80WcMBqMXb1CBEP8pDnz
	zZH8HPPkRVSYO0dGEOvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvZu-00000003WyU-2inI;
	Mon, 30 Nov 2026 07:13:34 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvZH-00000003WqQ-2ZPM
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 07:12:57 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GhOZ787192
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:12:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ck1jCIJm5CMwZVepbzmRIj5ELaHI8Prz9Bq+ie/aEaE=; b=e8eu6keTaf2Piz0A
	bGcZo3z0Y8ZQHaa9X+Owr6rtBCwyB5I3X5xrD8gv5F6TJlcbNL2lZqnWRQ24WN55
	vKjd8M1IMb0p0ijQK7V4ahvA09wTYos7elTczF1aPz7N30h/fIeJRUvbyaPEjXtA
	a9qXK3u5DfcFLrsaNVfV0C0J0mCRsLN8djMdPKoFZEMxtzvPQNxOKp+Sxrc341Rk
	uhfpKT8HL8t/M9YJL/la90hlyN8Qo7NoZ9PbewTpa08hwqyv6zkK/0Fq1cgJli1L
	ggQ+RPsOr+SuBvgIp3uHFCsq9O62JVuL42b8o9rAt/Z5SJ2FRN6VZnJqooO/FYY3
	IGoLGg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89cxs6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 07:12:55 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8a065e2933fso2086663b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 23:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022774; x=1796627574; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ck1jCIJm5CMwZVepbzmRIj5ELaHI8Prz9Bq+ie/aEaE=;
        b=T6o3Ic9aSOMbZF+JosnvtBbahXTcCf5tGQBlaeBd7Takw4T61w9A9CVER3mNPka7lm
         PltQBpI7M6P7sYLr9cnWEeAb4jU4YQPGzpDyLDdMe+tayW8hYNZpafJt20aLOL/qYSg5
         XPhv6GYLOzST4rKfMp/yu7/1suQgdOTGP+ZlJswLxBy2JdeUxPFOmM3eK9Ab7vhnSmBk
         vQ0XBgZm6yZ/Y752NPLCs29XSJl6GSy7R6iKlUe8hbsPfXPrsE3eeYDDXnXcLJJetw/t
         OPYOZ+1ynmHX/v4r48TGZVBjF7M8sEKDmIHApqXYydumQekzD91nUuYotmLo8H+TZ6T0
         ukGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022774; x=1796627574;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ck1jCIJm5CMwZVepbzmRIj5ELaHI8Prz9Bq+ie/aEaE=;
        b=GJgOFpFV0n3eGJH+ow6BhYkIqxz/7C6uIHqTj3PyMCkSoS9+UhA7JmYZ2PBa4F2ekV
         QF8ZIDoocUm1+oCCgVD0c/aFfguXWMdY1KlvXNeOEsbZZLiZLfOxCCYEqbEK5wfaNfjF
         BX8oKxBuykzNhZKfq+1JnXnqJM+NBQHUGubji03ylwPkkNBmUMVM4/BXpzu2Eul3lgwV
         nchkyJZv+RkIGXmzBl+OY5fLaPdcUHG38vnQVCUHv2NuBE4SO8R+rzlLmHB7DBz53IRg
         VAY3L+Tjba5uTlhxFwKM5/Xu93eetDBSLCxtpYXHX3+NjllTeiIVo3XEfIMkxTQMLOJu
         cP4w==
X-Forwarded-Encrypted: i=1; AL+hErFIkN32CR6z5Tm6Q8GpyLuz8NSTmMKtpIJavJnpUXdC/475uikN07HKqWXZfNG1+e4l2GdbDWw21yF+vbojs8Ku@lists.infradead.org
X-Gm-Message-State: APuU4Z+gzyVVWWH+bew2Cn0+UcfWHjSm2wFqokeUuQTvfYJE8Elchkv8
	+04FpOQghR+oUEK7dtEF5BP+prdW3AzTEcaiHdo4mAW1HEwLmBWE3VShkBdJ6WQjfo3LiSMpU5P
	NIiGyc0P2FTo5SCpkRZT4TU208mLzwVs91A/6/jMPg7SJ+1XVEwA01ZJawCpEPt8VPu15kL4X8s
	Xr0g==
X-Gm-Gg: AZFdTZdsB/rBn26UbIiGWjKQfF6OrrtIAExLaJBCiRGSEKBuXYqY6vnXoD1zm+79err
	t1PFGDW8rU7jV9SNXfI330t1/ZYFNIEKLDxyzLbKgtXkiG+B4AkB/MSElK/8zuIcqPDXiuDJVd0
	8JxDOg0gzcD2hMupuxNUI7AADtUhx2Xm0XJArJ9OEt9ZQ6dO4JSLD0v2WH26NvmRIeLV4zZeQe7
	piIKGWOyHoRvQptorrxrfHEjXpfJe3U9McNbU/b4M7qO+J6KhDNe+b+bBSMpYmRGkCpjexNritW
	YrbmLQyUpm6UT19L+5/aTzT09IQJ8yVaGuft2PoMgFYcgkIANrYgw0aBp85E/poVSLDSwyPpK0c
	GpFRo4vtSBjRCb6ek4o4Gx6CH4ZSGqUXwf6awwWLLZr6T0ftvvK3nvj9wJDxUhI8RqPATkT6NOq
	C+1bg+ebh2DlKpd895BDIngGcO3c7I1frhpqc=
X-Received: by 2002:a05:6a00:4605:b0:878:3783:8a88 with SMTP id d2e1a72fcca58-8c87d22886dmr35427181b3a.52.1796022774342;
        Sun, 29 Nov 2026 23:12:54 -0800 (PST)
X-Received: by 2002:a05:6a00:4605:b0:878:3783:8a88 with SMTP id d2e1a72fcca58-8c87d22886dmr35427140b3a.52.1796022773870;
        Sun, 29 Nov 2026 23:12:53 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm17842394b3a.36.2026.11.29.23.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:12:53 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:11:35 +0800
Subject: [PATCH v2 7/8] dt-bindings: arm: qcom: add QECP owned CoreSight
 TMC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-introduce-qcom-qecp-feature-v2-7-dff9ae87327b@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022726; l=3555;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=3Dbjt7EfI5JzYI4V7ByN0JNLLffpRkpr7zKmk31co7I=;
 b=mJMtZA+3gRYgnq89yr1w/W3fWOYaO8OYW6eewdmBgZ/sBaYzGoI1FreaW/BWwy88IJ1KD+VNM
 iPNN7g5iozQC+t2yv97Tcu1AINhmfijksaaeXvpKqvAOiQ4pgpxVMH5
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: UwD6pjntvfxgqMnsMoD9NXuzBrhOvNT3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX+A0xb3QdytRA
 OxEpGbo/uyNxWQObcIESbP2e5EqJ5NEBtmi9A6nol9WAwHKkQNOCFD3EnvPh1QkKQxaLE2vRWLH
 JbIgSuKc3+uSAPHVTM+c/gDrapLjseA=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d21f7 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=6XebOVJaorZo1CJDsBwA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX84Cyx1Wdtogq
 P00OnGKVh62b6JYE1V0znzmuLJp7DgVZcK/j8tzSLN0durXNiVnxUM4whfTvUNdWrqVahq1qrav
 QdVmds/KuOjCRoN3In2ZdMfDvUwNHHNli8Kbncw2YczY8Q48fg8puEW4PPNIi0o2BH2vZhnKDFM
 MA8LyIvROsQGzv9aavFo/D5eHELPIX1RF5k7C5tG96PI0r+lXaQDl86Ea7t+Az0sfkTkb3eQdl/
 Ztd7MqKMJ30SRIzSy6VRZdg3yVtUqPEyGF1m43pOhONrBJ/g9vd36/GnbKAPaaCc3d3oERiQnAs
 ZGAQhENngyK3dyeb6qOAUCJrAGkChGZWcHPGUnKkh3skghYJCk41pKUDEW4FudeBMsyCmRUOUr5
 ElHvSkRas/EF83vTbGCQYFwrJ0jvZnTaNwAXgyr1I5t0JrJAC1Se3QnfzVjPOR6SOBCT5hMBB4T
 adlbLXNSbBnBXGIQaUA==
X-Proofpoint-GUID: UwD6pjntvfxgqMnsMoD9NXuzBrhOvNT3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300028
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_231255_661964_5EE31B9D 
X-CRM114-Status: GOOD (  22.56  )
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

On the Qualcomm Hawi and Maili SoCs, a CoreSight TMC is owned by the
Qualcomm Embedded Co-Processor (QECP). Its registers are only accessible
from the QECP, which configures, enables and disables the TMC on request
of the operating system. For a TMC configured as an ETR, the trace
buffer is provided by the operating system.

Add a binding for this TMC. The register region is described as for any
other TMC, even though it is only accessible from the QECP, whose
firmware identifies the TMC by its base address. The firmware service
used to control the TMC is fixed for each SoC, so it is implied by the
SoC specific compatible rather than described in the devicetree.

The Maili TMC is compatible with the Hawi one and uses the Hawi
compatible as fallback.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 .../bindings/arm/qcom,coresight-qecp-tmc.yaml      | 83 ++++++++++++++++++++++
 1 file changed, 83 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-tmc.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-tmc.yaml
new file mode 100644
index 000000000000..4d353c6cbaee
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-tmc.yaml
@@ -0,0 +1,83 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/qcom,coresight-qecp-tmc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm QECP owned CoreSight TMC
+
+maintainers:
+  - Jie Gan <jie.gan@oss.qualcomm.com>
+
+description: |
+  The CoreSight Trace Memory Controller (TMC) can be configured as an
+  Embedded Trace Router (ETR), writing trace data into a buffer in system
+  memory, or as an Embedded Trace FIFO (ETF) or Buffer (ETB).
+
+  On some Qualcomm SoCs a TMC is owned by the Qualcomm Embedded
+  Co-Processor (QECP). Its registers are only accessible from the QECP,
+  which configures, enables and disables the TMC on request of the
+  operating system. For an ETR, the trace buffer is provided by the
+  operating system.
+
+properties:
+  compatible:
+    oneOf:
+      - const: qcom,hawi-qecp-tmc
+      - items:
+          - enum:
+              - qcom,maili-qecp-tmc
+          - const: qcom,hawi-qecp-tmc
+
+  reg:
+    description:
+      TMC register region. The registers are only accessible from the QECP.
+    maxItems: 1
+
+  iommus:
+    maxItems: 1
+
+  arm,buffer-size:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description:
+      Size of the contiguous buffer space for a TMC configured as an ETR,
+      in bytes.
+
+  arm,scatter-gather:
+    type: boolean
+    description:
+      The TMC ETR can safely use its scatter-gather mode on this system.
+
+  in-ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+    additionalProperties: false
+
+    properties:
+      port:
+        description: Input connection from the CoreSight trace bus.
+        $ref: /schemas/graph.yaml#/properties/port
+
+required:
+  - compatible
+  - reg
+  - in-ports
+
+additionalProperties: false
+
+examples:
+  - |
+    etr@10048000 {
+        compatible = "qcom,hawi-qecp-tmc";
+        reg = <0x10048000 0x1000>;
+        iommus = <&apps_smmu 0x04c0 0x0>;
+        arm,scatter-gather;
+
+        in-ports {
+            port {
+                endpoint {
+                    remote-endpoint = <&stm_out_etr>;
+                };
+            };
+        };
+    };
+...

-- 
2.34.1


