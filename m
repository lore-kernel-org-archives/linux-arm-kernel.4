Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F55606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CYNB6LYI;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QIPUVNI6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WsiplFV9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e9XzHS3s35YW3R4w84PlLEUy4Dd3kchl/YOkfGPOWTM=; b=CYNB6LYIw+fNOU
	qyvjSEaZ2B9wAKtlJIjwP3HBdU4HZAB2mzSWH3oLAWtHwXXIIBG02YQH9xmpTdHbGORygM7sx1bB8
	YYqUtJuSdAC1rpINpWS6z1h55BRr7yPDymXAVZzZqzNbacKiQETBpVWgOEqujPQzV0qkp19yDiTJn
	y31Sq0C/cf2HwftI8nscpTm3KfCvP5n2DZGCB21wscyUv4mNZZGFdQwbnKFpLqNNahJg7aWI+20yn
	TNWkuZlghyZIDSiP7w0gjx54857AV3niN2nrSexbeGRYMxhQo/8Kfrn/JZSJObCfdMUrrKXXWSy3q
	ygADVTXOXcBvqhFy0+FQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Un-00000007wBS-48aQ;
	Mon, 14 Dec 2026 14:57:45 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Uk-00000007wAG-0TF7
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:57:44 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjx4i1132270
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:57:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e9XzHS3s35YW3R4w84PlLEUy4Dd3kchl/YOkfGPOWTM=; b=QIPUVNI61C8nEmqi
	J6DmdKP1P7SFednA7p2Wt/r1gDMvUvVH/AdNbJKwPYwibsoUvUdIV83swMJC/3qu
	M4GpLlj2VlE13W945ibKQbrwIBJ+2lCy4lBUGGYxxKVHc7aD+s9R1HIP7KCQut5r
	P2zeIKny089A1Vbb5S0GTz8o1yeVjPAbCXnHqM/GnM9GbwnBDqRae9w5O3/Yi7JR
	UWXz+uTbK/Q+qJRA5bm2ROpvrO276Y4W0Q3W4cDyN9X9rsguNS+V8L12hSH3+VU7
	uGOZqIL8gP3y3wMgB1WVm7+kuAD6BL+uMABXBA6Ac51U840P2g7DLMLD2bp0NfmZ
	YgniPQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxphcs4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:57:41 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so2102126a91.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260260; x=1797865060; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9XzHS3s35YW3R4w84PlLEUy4Dd3kchl/YOkfGPOWTM=;
        b=WsiplFV9ggwHQxT/16cPOCz6iwrxBL2XuxUWx+kKSGm3yCLPga/vVoc4JWYKm6WBLR
         sWr9wOIZbTwdpYF8pZSXZmCWfI8WrWL6QSzUfj31af0v3fLT25BOQoelTF3D6aqaBGnQ
         gKRb80GKIojVYjfxtZgDB3h/HduUe1+xoxR0Uv+UC6dVz8fePiypYj4g4Rzk6gzJpgTm
         BWFAZl++35omkopadZigkK6sFfbHL4dzz+ssgyaRtBiVrTR5R9a+1MKCYSjagWqgSlbc
         L1gcqYFWb9ADMC4Zr40lAn2OkHCxiZ+1WZiGLevqPdsimMCSZqJdAsRfz3RycvgcIBcE
         iQdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260260; x=1797865060;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e9XzHS3s35YW3R4w84PlLEUy4Dd3kchl/YOkfGPOWTM=;
        b=Njv87Ph/Brc4BApEViY/y2NUbl+rfLrcyn6n7VPVEj5XZup35Lf+gWeFJ3+0GL0uoC
         lQZRUpCPyn8IxUizZ8OEHFAc6SjxllMOkC/Lkdd+Cki3hfdL3MOhBVaH+2TF9MLUSytn
         zJ/2CNjE8zjFPn/vP/11lwfknp6zjSVFIrTSsaQLDxRToMqvFmp32SFgdB97Lh20/oho
         cBVv71v2O6GnZrSIxrfZ6kuI+vql1XsWNdGRRK1MYvTt8hWDj69fL0jVENX4OHt7/OEl
         BIxgX3TldJwY0jqNljboxI5z7mZIuQGJvLe48Syvo2w8WraLeuPqMop9dIOwQkwUpkgg
         F/HA==
X-Forwarded-Encrypted: i=1; AL+hErE9jB7nnkFnmDlXKvSUMgX5gZI2JpVhUYJeTVHErnPGYBC1CAnp/yF4+v92ZzTDcgve4nwCoReJSlfAaJ5EdN+D@lists.infradead.org
X-Gm-Message-State: AB4q+uHs5oXnummY/wVoJRunbChJEcr2asevbbTxMh3ZA98aw7p7DmBL
	tpkik/AkFstG6jr4m4EsO6WTEZF5L/lEcs9xWRspwxywlUer0qqhaU0MaGWPrL6IO6owxUyQgL1
	PezzjTjlOM9vbnVT9eovC18h+UdzfL3I14K1DGwKyhFAVxjC6kevdqH3IgdsfDeT3aZXzSj9zRH
	mFFQ==
X-Gm-Gg: AZFdTZdMkISs6jviQA/DlDx5vkqZSAkGYhwDJ9rPLC890Xeldmu7NPPk/uDPXDaByVO
	3eDz1ZaWj302M3hIYGGVFi/52VwhsiCKe/t4z/1Hf35GJU2zu0rdQRjXbNT3K5cNIIF3GLifDjC
	uJbf1gJIxSDT4i8r9aFCJ+VScxq7P9vtF5Q9nFDJnCgUnCFDlhVMBE539Kz6xEZzGM/VrH1znC0
	bpVjWkLVplUZWnymNXVJzyljtHqzXfyeLpR/yAcPX61EzPtkMJhvnd1pMbrG3YdEM4PHxAS3aiw
	Ed1AnA/ZEeI0d8F4LKqANXJ9YWvZ2i6TwVAl82yaVVpnzs67m94efEFur+ADqoRc/nUNRUIcXzO
	3npMF8VMy6eesv9QS3c9BuXbwAU9l4iH7Dn5X1/zLxYnDnlz4njIOmjU3TCeSjfi36OU7q6UA1w
	hPF9XahreOOCySaiuM+ImP6w22JfKUzgXF
X-Received: by 2002:a17:90a:c2c7:b0:3b8:e0a6:2046 with SMTP id 98e67ed59e1d1-3b8ea025b24mr4685898a91.32.1797260260118;
        Mon, 14 Dec 2026 06:57:40 -0800 (PST)
X-Received: by 2002:a17:90a:c2c7:b0:3b8:e0a6:2046 with SMTP id 98e67ed59e1d1-3b8ea025b24mr4685855a91.32.1797260259527;
        Mon, 14 Dec 2026 06:57:39 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:57:39 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:29 +0800
Subject: [PATCH v6 1/6] dt-bindings: arm: Add MPAM MSC binding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-1-d66399ede171@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260232; l=3721;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=b83QZ87lvDW7cVqZFQ78BzpHRgeIAf3mNUnBNSqgzMY=;
 b=LCXQcIJT92QGtwN7uDBMhIJaMHTqi2OhziuHld3nId6p0MrIUaDzLDcwfJvShk0Etc4a+YJXp
 RHXKNenT8DXBiS0sAa5VgQFBkKfbahvTtDLl4pea/PjFyAdI5C+a3i6
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX2ODMjTCk0Lqw
 v7RtVGCxPe7/ob1simo5jNrjji6vTi73r4AO77aPBC5TL8QAOVvSo348MeVAQX8jIDtuE8JaYsC
 0x57hEwQ12yNg++cD1AW6CCCewIomx71e1DL6EpwbP/LcMzTwSpMix52VVhEhjn0wvbEViZEZ77
 6hGGjZlvEBz3ROC2wOyVyhkwJQTCGemwEjQLo2H55ASS/4ukWXmbJ4CpoT4m6bIB/St8G6YMo7R
 3+rY5lAlsxmiokBnM3p7wvoHPXwv5iHL+kEasHbsk0doLScfK+n0flVAm9I9ZU4aoTHSJ1dYVv9
 laXaRA2YgMmTg20G7OLWMJesiwoUuydfK5l/X7bHKkmKrBxYBnVCcK2aasj45la4rfCVtjgRCqu
 H7nLAUm/CPy0UtqWOeQnoz1lENYqgF6iJFJUQk2H2PTXjcSh2y5nfAEOO2wTIdiTNXXBXn9Hu+G
 NddgLmaQ7K1dJddTQgQ==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b2003e5 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=gEfo2CItAAAA:8 a=7CQSdrXTAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=UiIo4169r_Lw2UoxLg4A:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=sptkURWiP4Gy88Gu7hUp:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: TCS7Re4wTO7KOzghhBIjzDlJrQGYbY6u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX4CqlHGDKnV+1
 vUpt0XRwvx4OqduY3lMsBEl1lFql8cd0ohOJ4XzECUoYXepEdFpVu8uibWefTs2Qq08jd/6M5mq
 e1KZJzboHyODPLBNVj1dJfHkbpGf/yw=
X-Proofpoint-GUID: TCS7Re4wTO7KOzghhBIjzDlJrQGYbY6u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_065742_271355_8F88F43B 
X-CRM114-Status: GOOD (  19.26  )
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

From: Rob Herring <robh@kernel.org>

The binding is designed around the assumption that an MSC will usually
be a sub-block of something else such as a memory controller or cache
controller. A memory-controller MSC may also stand on its own as a
top-level node, without being nested under a dedicated controller
node.

A key part of MPAM is we need to know about all of the MSCs in the system
before it can be enabled. This drives the need for the genericish
'arm,mpam-msc' compatible. Though we can't assume an MSC is accessible
until a h/w specific driver potentially enables the h/w.

This binding covers only the properties currently used in practice; it
can be extended as additional features are needed.

Cc: James Morse <james.morse@arm.com>
Signed-off-by: Rob Herring <robh@kernel.org>
Signed-off-by: James Morse <james.morse@arm.com>
[ Yin Li and Huang Yiwei: use oneOf for the compatible to allow both
  standalone arm,mpam-msc and the two-item combination; fix schema
  field order and yamllint spacing; reduce to minimal binding covering
  only properties in current use, dropping RIS child nodes, the
  explicit arm,mpam-device phandle form, cpus and interrupt-names;
  replace the memory-controller example with a new top-level one,
  showing the MSC as a direct child of the root node ]
Co-developed-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
---
 .../devicetree/bindings/arm/arm,mpam-msc.yaml      | 66 ++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
new file mode 100644
index 000000000000..c703cb87c3f4
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
@@ -0,0 +1,66 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/arm,mpam-msc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Arm Memory System Resource Partitioning and Monitoring (MPAM)
+
+maintainers:
+  - Rob Herring <robh@kernel.org>
+
+description: |
+  The Arm MPAM specification can be found here:
+
+  https://developer.arm.com/documentation/ddi0598/latest
+
+properties:
+  compatible:
+    oneOf:
+      - const: arm,mpam-msc                   # Further details are discoverable
+      - items:
+          - const: arm,mpam-memory-controller-msc
+          - const: arm,mpam-msc
+
+  reg:
+    maxItems: 1
+    description: A memory region containing registers as defined in the MPAM
+      specification.
+
+  arm,not-ready-us:
+    description: The maximum time in microseconds for monitoring data to be
+      accurate after a settings change. For more information, see the
+      Not-Ready (NRDY) bit description in the MPAM specification.
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    cache-controller@30000000 {
+        compatible = "foo,a-l3-cache", "cache";
+        reg = <0x30000000 0x2000>;
+        ranges = <0x0 0x30000000 0x2000>;
+        cache-level = <3>;
+        cache-unified;
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        msc@0 {
+            compatible = "arm,mpam-msc";
+            reg = <0x0 0x2000>;
+            arm,not-ready-us = <1>;
+            /* CPU affinity implied by parent cache node  */
+        };
+    };
+
+    msc@40000000 {
+        compatible = "arm,mpam-memory-controller-msc", "arm,mpam-msc";
+        reg = <0x40000000 0x1000>;
+        arm,not-ready-us = <10>;
+    };
+
+...

-- 
2.34.1


