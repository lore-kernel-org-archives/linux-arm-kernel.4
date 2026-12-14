Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E076606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GPJSUg9U;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KVYF0MQf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pOG6gc/E6atgcolBU8/54ZvpW88SDe45M3zwvBiKfJ8=; b=GPJSUg9UrLE00Y
	Tqpkod3qDaVMbMj8qCxlcAMVMrTCtYMYOtbFoxmNAyYu63YLewATErXIaZcFsLgiHgH39BJEYhOJ3
	PwJnv15HquypgVr/9CN9A6tSyk2np4SQGShUIWSdGtJC/tXGhUNDqlD3KUkBJYe/p8Az26gveDVs+
	fLMM+jPkhcPteJo4KXx2Ng2T+3nr7CmcppdU15O6xq9za26dVTaHQfo320Fol0qTKu/+U4h+oDIlN
	x5yVTe632s+e9AmXwmc2K27XuKhkk21EYcVbJjpgZ9gybxVZVZbv1P7voXiebfBxFZ12XiTz8eizI
	vGnpzKRik7UOqn5B3EXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCtA-00000008tPP-0xRO;
	Mon, 14 Dec 2026 20:43:16 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCt4-00000008tMq-2E50
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:43:11 +0000
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEJUMbe812371;
	Mon, 14 Dec 2026 20:42:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=pOG6gc/E6atgcolBU
	8/54ZvpW88SDe45M3zwvBiKfJ8=; b=KVYF0MQfbYtyV9hb2lZlXSFl8GCAmohct
	O1w4ijguQu6xHYG++mW4vWYyKN+Mg5oK43DAW8t8KxXi6T+IhB/XF9gjUR/8eLmO
	fnyNzSCLhbFjrGIuO4kupwZtgOf5YiEUGJAF9NLbVYGAnvM/X3vWouiSmPmBTCxw
	71pKqX5hHHyq+QZy1U6FdPO0J80LQDFW/bO6xcHB2PP8o3EHBqj0+hO11VfpGdwD
	e1y3Pz4zXwLXHz51NK6UCEaPiz+iq5gzQpNZ4oXPpgoeaAQQJ1QfR7vD8wd/DJAM
	DZO2qujNKqVQDdkJkuzp0CFFDsVRBrC6qUKkRxZo+JIJhcDUZS+OA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyembhd0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 20:42:59 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEJJbMw2794729;
	Mon, 14 Dec 2026 20:42:58 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhhkjpnsq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 20:42:58 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEKg3J125363036
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 20:42:03 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9AE8B58061;
	Mon, 14 Dec 2026 20:42:56 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6CC025803F;
	Mon, 14 Dec 2026 20:42:56 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 14 Dec 2026 20:42:56 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id 35F45161427; Mon, 14 Dec 2026 21:42:55 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Ard Biesheuvel <ardb@kernel.org>, linux-kernel@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>,
        Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
        Arnd Bergmann <arnd@arndb.de>, linux-s390@vger.kernel.org,
        Sven Schnelle <svens@linux.ibm.com>, devicetree@vger.kernel.org
Subject: [PATCH v3 2/3] dt-bindings: firmware: ibm,sfa: add yaml documentation
Date: Mon, 14 Dec 2026 21:42:45 +0100
Message-ID: <20261214204250.1165227-3-svens@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214204250.1165227-1-svens@linux.ibm.com>
References: <20261214204250.1165227-1-svens@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MSBTYWx0ZWRfXxES6ID41gPxq
 VcCSTcc9gvXxZDCLgNAtQkbyKibyg2VvSqjRjmNVgmwSyBa2kLjFl3nic0NnzVUCXivpXvRyNIn
 nU+Mjfj6Zc049+RXxhLR3o5sIOzUW0g=
X-Proofpoint-GUID: lgwnzWazXXJ6yodKsXPJKuhcOy6MsDYb
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b2054d3 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=gEfo2CItAAAA:8 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8
 a=vpC_0J7dbEeA0dUlcLAA:9 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: lgwnzWazXXJ6yodKsXPJKuhcOy6MsDYb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MSBTYWx0ZWRfX73y0G5vOUgvj
 895VjRzMELY2bycyS4CWfcKQ4xoZKOEFuIKo6hqXL91EwU6BqU3Tg+cSlofL2H+LZN3exl/dcUQ
 TZx842L/NVuaWBdrgsPBG/ixQWWnqzwvb30oZiLLbJ41f75oWYYO8NBhe5Cpq01pZwhjnY+rIrf
 nLPnWsNkVDerNXt1zKRP2BzJ/5l6wizfFZzPS4K4POr086a2kzXD6qwH5HvUTaMi5XLLh/JvJkt
 Qv1f8Q/5mf+uByULXeqijsqDaAUo5x4I9lM5x03ZFZCM4Trz1vQry13hmdpoE2te4jxPhT85GL3
 hQBLuFHgtsQlirVpZzbfozwu46kUxBvP80jbfL7se64riOUz/tWa+RlAJsidgGynq3BvXRt0k/s
 Ihu2Cg/MAN3GnHkX5j4qYJhg5qWCrIXuLDWQEEx5Jg5v1QprMvsd7LNT9P+uhIyoLfMFeFWaSm4
 yK+QxjtMKPfDvqap31A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140081
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_124310_576840_30DC3EFC 
X-CRM114-Status: GOOD (  17.42  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ARM guests on s390 provide a memory region which can be used to
perform cryptographic/compression acceleration. Add the yaml file
describing ibm,sfa. Also add the file to MAINTAINERS.

Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
---
 .../devicetree/bindings/firmware/ibm,sfa.yaml | 37 +++++++++++++++++++
 MAINTAINERS                                   |  6 +++
 2 files changed, 43 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/firmware/ibm,sfa.yaml

diff --git a/Documentation/devicetree/bindings/firmware/ibm,sfa.yaml b/Documentation/devicetree/bindings/firmware/ibm,sfa.yaml
new file mode 100644
index 000000000000..9acb334496a8
--- /dev/null
+++ b/Documentation/devicetree/bindings/firmware/ibm,sfa.yaml
@@ -0,0 +1,37 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/firmware/ibm,sfa.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: IBM Platform acceleration for ARM guests
+
+description:
+  A memory region available on s390 in ARM guests used to perform hardware
+  acceleration functions.
+
+maintainers:
+  - Sven Schnelle <svens@linux.ibm.com>
+
+properties:
+  compatible:
+    enum:
+      - ibm,sfa-v1.0-cpacf
+      - ibm,sfa-v1.0-dfltcc
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    accelerator@0 {
+        compatible = "ibm,sfa-v1.0-cpacf";
+        reg = <0x0 0x10000>;
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 38fdab4554c6..d34cae326141 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24745,6 +24745,12 @@ F:	drivers/cpuidle/cpuidle-s390.c
 F:	drivers/s390/
 F:	drivers/watchdog/diag288_wdt.c
 
+S390 ARM GUEST ACCELERATION DRIVER
+M:	Sven Schnelle <svens@linux.ibm.com>
+L:	linux-s390@vger.kernel.org
+S:	Supported
+F:	Documentation/devicetree/bindings/firmware/ibm,sfa.yaml
+
 S390 COMMON I/O LAYER
 M:	Vineeth Vijayan <vneethv@linux.ibm.com>
 M:	Peter Oberparleiter <oberpar@linux.ibm.com>
-- 
2.56.1


