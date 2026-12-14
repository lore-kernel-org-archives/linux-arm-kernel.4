Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3CEA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZQcAdCpD;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRP1c97h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UmsHYpcx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B4skF7POMpdcEcCtKvxTQER2k6KNKRe1fQyWMFBTg80=; b=ZQcAdCpDNIKMLk
	KFmKaQFzH+bv32qwZI07buyxNSQ7RuaeGF0b7Je38lvemJ5yUuEfnQQNAfHj9EFyIDtgIDKN4uNln
	aE0VDYgy/LxeNU0wYADgGpXnBDtpQq7SWVrLj2OC5mVheFqN1fZI9SXBUU927MZm10op0uKgs2hW1
	I/cMs0gRpiA9e8139+t5FCvP0pqQJGTrA0eDQdhpER5+xsDufiPB5Selbrxw2dSCDHiNw2Q1RmmUe
	0+6UCCLYZiH0WbtTZvTp7AawsCTzeGimtYmp0XBf9z37RffpwOiW/IvXzIMCb6fmkjZ7SoBYfBHVU
	eE/do8UQevURU6ZIPkyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7W0-00000007wf7-3JxE;
	Mon, 14 Dec 2026 14:59:00 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Vy-00000007wdv-1k8V
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:58:59 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjvH03637110
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:58:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B4skF7POMpdcEcCtKvxTQER2k6KNKRe1fQyWMFBTg80=; b=TRP1c97hEfgaIrtZ
	k5BVNHEtR2WxQrlyR/dRsHd97q2OQC9E9e9GdCOqS9r/cI/DNs2+IMcdHZOavXV5
	9BPK88fPg6OlGDDqem9i1g/Nzu9rxhajJosCtCZ5zA3GWEDXrO7HgqJW2PVVMYIl
	p1QYChBrdazfQrGfFc7bp2rb+zezrA4y2ZyyMrExUyiw4G4BuyZQfuKCWz9tgCpv
	AbpWlANB0B9N8rxAe3OUE5Z5+Aqrb5lknwMgRaXiMMz7IfDcp4V8jhUCd9IMyBrX
	f4VFCElpMKzHUuAGS2B2xk1DdvYlLkgYEWVoBHEvSLVtJpRNNoyofP4q9cok8HxP
	NZrB+A==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd99atd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:58:57 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb91e288d7so3036136a12.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:58:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260337; x=1797865137; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B4skF7POMpdcEcCtKvxTQER2k6KNKRe1fQyWMFBTg80=;
        b=UmsHYpcx6JImkHCBz7+GAl0PQ24sbg0wGB0+X5AC/qBn03WJp7J8O/RfFhQYOarXM9
         V9BeRs/9U3q6mZL0B5+zomQc1454hsXLu8J7QtWwBTRLWDZurHUKSL5a7owcDGpnaWmU
         2XiFha0TWjjaZ93ImelTyvBnocYBKYUs2z78Pl71jySlyCGUWFXXQlhP/GrHDAhDkUuD
         nE1QFQHpDDIdLoaO5GKfb8oW6TsqU+TfBYunx0YcaCvhnZBjjZWp1dWwU6ue9VLvKw69
         bMStO++VC5OslUb3GbGZZHC4lFQgEwNHzbk3kqXtbxMfz6FcFFIsOKphc7LNs/KWQNXO
         uX0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260337; x=1797865137;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4skF7POMpdcEcCtKvxTQER2k6KNKRe1fQyWMFBTg80=;
        b=u5RQjUE2UJ3BzZuBTjB+0PmpXRBwSO56cLwWbOMWsF3gaUc5aMdkRagN1/HZdxeLU4
         L0lBjWBgfc9dVIxBFQNpdn8FJod6T9BdJn9AfU7oOTwPIiVQyRRVSH70LrLGW25GltPG
         iecA6pmXTWqPl0932EAaebSVW823TQcM4jjQjNz7IYHA9BV8E1ZZfUTIpF0WaYu8nQkM
         lXoen4bywZKZgeaZQeatXMFp7RnNgv7iZbw5obmBJ68vcAmpa676LZiTzZJp5UuWgp/F
         k4X8bF8V8chOlQvg3rN+UfyDHJcg2CksiZcm3r2MNdMDcgMH8GbLhY3hHT3QyOVoyh+t
         rVYw==
X-Forwarded-Encrypted: i=1; AL+hErG9S2z9Cfwgy0gQlaJLX/RuNMHYvv51HupiPds7RrWWMMmx69sOphB7nDDVUlRFdN8PA2L27qeXPi42ZiSarmtL@lists.infradead.org
X-Gm-Message-State: AB4q+uGrNZRoMCJMwdwjP0E2EwNMJJ7DgP4xgd51941ybxaAJ4jb07Wh
	8yEzuaTIGZSDy2IEYkdFLkrziw9GOT+QH/TLMPBWo8NMZ+a1act3vnjrM2MxOxgT4K/jpAK0Dbs
	168nzZJwc5cGEtwNPwmNKdTj5Yf4yRYgX6THus9rxIMHWrwTe7f+4kuQp+jOLvYQvy+5xplZugz
	iQrw==
X-Gm-Gg: AZFdTZfloEf0MR+f/I34Cr3hGGHQ9TuiLnRgn2VLKPPQthDAqEftPs9QyE9rPR53JtN
	rBOwYty/CpgZG3o4b6ZX20gl0SH/V2nBmOY8NsmAeDbUQyxZHlg8VD2H0DCCZY/7Hi4um/4Paxk
	e/eBhm+7EdFmYlZRdI+GJWYakhBmXpMjE/D3LclPmJEqbLWObZWvkUrZkJb5aTljeNj3V9O4hTV
	STtxG9fvj2VPgO3/XUG+fMN1wxVkTd3pBNdMe/Asuy1s5ZoLwn7ve3kfcC+q5DISMn+zI/hyIVr
	nEDh5Nme/MGlQsgPrm7HOesI4KR0sFsSw/6xeysOORRSxeOTfrMI3iB7M/1IFqJjmaJfMAErExX
	CnH3m2xcc1ITXv1VKY9S/yY+EazLVLTzY7SmE5T6Qj4G0RzukyPI7sUqybYEcdnF3fT/aoD3XfL
	jtruca+oZbqFcOWfG6bnqrJ9rgGf5BHs8r
X-Received: by 2002:a17:90b:1cc8:b0:3a8:59d3:5317 with SMTP id 98e67ed59e1d1-3b8ea0028a5mr4961185a91.32.1797260336917;
        Mon, 14 Dec 2026 06:58:56 -0800 (PST)
X-Received: by 2002:a17:90b:1cc8:b0:3a8:59d3:5317 with SMTP id 98e67ed59e1d1-3b8ea0028a5mr4961141a91.32.1797260336412;
        Mon, 14 Dec 2026 06:58:56 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.58.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:58:56 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:33 +0800
Subject: [PATCH v6 5/6] dt-bindings: cache: Add qcom,nord-l2-cache binding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-5-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260236; l=2833;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=AY9n6Si+XRz7CE1qb+zV3ZhcdOU9RLJ7dL6t999LmTQ=;
 b=kqnaOV6QStrfVAUWc/GvRwaMLV4wBvZtMGpsxH++FoD95cKsHQjPgPBXos9ld7rRVE5yV46bB
 GP1mcIRG28DDUOXn2Zu3rTS/S/C+vaF+ymHpCO4cbCpeAdCnp3Cvy7E
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b200431 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=WeSgxEC_AlvYBYuHqRYA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: K8H41ftalJgsFYwjp3bow5nkVsXtxVLq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXyN3BZ+RylmvH
 1xK4uwJ6z7g+ZLxrZeeUB7xXiL860RTvqpUS/n9G67NQh10NHfan+jUcVWToKwkMD/sIAIaXhsJ
 mq59Wp6SpbhOJhgj29KulGC/dRZvVBqUIT/y43/UgTP2zGdYT97WtpfiDqX1UwocZLQjdyNrfLP
 fk3qAYkZ4DuggACI5uWBZdSBAGinOgXTQZ5brL9Tn2VFX+2KsWUbI7ikzDXMzAvEHy6jsOfFXs9
 VrIA5jA5iwxvXntDcr394zkQI2MOEfE6kS7J/XTl/7ALy+dc0fwlkdQFyQV45z5klXtTvqmBuRf
 JeOV10AER11vbR6c1YMzKHc72cn5Nc/RR5hvuKxvrgKXyJGJXbQ9tt+PklGX6Y2TeqPohg1bxht
 sPXGouYSM9qKZmzdkKfrh3KUsCy2A3Y0xxR45IZ4HpSMLRUW6XVhjqQGYdfECkSLUpm7p3ina/F
 Nyh5NObFbWNGbGoYp0g==
X-Proofpoint-ORIG-GUID: K8H41ftalJgsFYwjp3bow5nkVsXtxVLq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX8BUzsQSdAfht
 ZMxdw5V+q4UPLgb9V7fQADBr8vR8F3VQZJym/lyEF8sts96aUMSXTfC0yAUgsdmBqbuEbVn4KJr
 uIS73mWCYcpOIpejzulDFNEYTTjhlOI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_065858_465199_068A0CFC 
X-CRM114-Status: GOOD (  15.41  )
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

The Qualcomm Nord L2 cache has an MMIO register window that hosts an
Arm MPAM MSC, described as a child node of the cache. The generic
'cache' binding does not allow a reg, ranges or child nodes, so add a
Nord-specific schema that extends cache-controller.yaml with these
properties and references arm,mpam-msc.yaml for the MSC child.

Co-developed-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
---
 .../bindings/cache/qcom,nord-l2-cache.yaml         | 87 ++++++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/Documentation/devicetree/bindings/cache/qcom,nord-l2-cache.yaml b/Documentation/devicetree/bindings/cache/qcom,nord-l2-cache.yaml
new file mode 100644
index 000000000000..0b38455e89ec
--- /dev/null
+++ b/Documentation/devicetree/bindings/cache/qcom,nord-l2-cache.yaml
@@ -0,0 +1,87 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/cache/qcom,nord-l2-cache.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Nord L2 Cache with MPAM
+
+maintainers:
+  - Yin Li <yin.li@oss.qualcomm.com>
+
+description: |
+  The Qualcomm Nord L2 cache can be controlled and monitored by an Arm
+  MPAM Memory System Component (MSC). The MSC is described as a child
+  of the cache it controls, with its register address translated by
+  the cache node's ranges property.
+
+select:
+  properties:
+    compatible:
+      contains:
+        const: qcom,nord-l2-cache
+  required:
+    - compatible
+
+allOf:
+  - $ref: /schemas/cache-controller.yaml#
+
+properties:
+  compatible:
+    items:
+      - const: qcom,nord-l2-cache
+      - const: cache
+
+  reg:
+    maxItems: 1
+    description: MMIO window containing the MSC registers.
+
+  ranges: true
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+  cache-level:
+    const: 2
+
+  cache-unified: true
+
+  cache-size: true
+
+  msc@0:
+    $ref: /schemas/arm/arm,mpam-msc.yaml#
+
+required:
+  - compatible
+  - reg
+  - ranges
+  - "#address-cells"
+  - "#size-cells"
+  - cache-level
+  - cache-unified
+  - msc@0
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    cache@19870000 {
+        compatible = "qcom,nord-l2-cache", "cache";
+        reg = <0x19870000 0x2000>;
+        ranges = <0x0 0x19870000 0x2000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        cache-level = <2>;
+        cache-unified;
+        cache-size = <0xc00000>;
+
+        msc@0 {
+            compatible = "arm,mpam-msc";
+            reg = <0x0 0x2000>;
+            arm,not-ready-us = <1>;
+        };
+    };
+...

-- 
2.34.1


