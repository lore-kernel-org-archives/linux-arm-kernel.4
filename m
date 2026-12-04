Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B319606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PcOcqjHk;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=geEYbrV4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Yy864a3OA+ddvWlrinZ/jpt0+5c2Oo5PL5blfQcklqY=; b=PcOcqjHkaf73s8
	7mNqS7cTVg4CAyKY3iXsQL/ZXw8+Q1/L/wzuy5fn8glnv0tADAxPc03DNrKTiFPc8v0xV+faulqcj
	QePp7Nun18NqDmv/iEfcaM+2eOkDnZ+Ssj7j4H34uqhX6XVVr6oGE1ZDU98xwRP3Kd5S/v4iE7v2n
	ZtF6CkMoIdYCRCNiR5Q54uNbMESwlcVPa62Wy+KkjKVMk+XTi8EkRquMl4pkPr3PISFfaCslZbPsJ
	tbS2VJW/zCGXLi3IxYUfoMPR2FT5FRwoY5HNcJ7xoXH35igYPEv6hFd5irv3vXsr9n9gGAe6IAQBQ
	Fth4KpMdR5lYLQqXRM6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUZN-00000000f5S-0jxq;
	Fri, 04 Dec 2026 14:47:29 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUZE-00000000f10-2M3L
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 14:47:24 +0000
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EZKHA1103971;
	Fri, 4 Dec 2026 14:47:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Yy864a3OA+ddvWlri
	nZ/jpt0+5c2Oo5PL5blfQcklqY=; b=geEYbrV4+GgaFZSWOri/Xg3SfdK7IJZR3
	h4KL+Wn1wn/jba2F/ucn/tDIuaOid+Ek1k1eKho6xpCCv1p0me2t3AoUJeaIsDoa
	IKcPdckiko2m8fmcoY6BDnJ3NYlXVFNCiSRSGz1Ozb2VG6Gk6mQSSQx1Bge+6V6n
	xw3PqyP23SlNjWzrd7Xvs22LEGTQ/5EspI/iKcXtac1hD0EZi3Paq5wV8S7N7xTm
	0jc8wMV9RAzljOiSSbJBG7wv2TWe2jJOuKMDvxMmVWIM949MkBjgWAJfO5DE7Xll
	1/GUzaERHEgsYPldx9Ue05CitVFI8gKlabb18JlE5LJbbjVFkUedg==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqght7rq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:47:07 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYVnZ1530417;
	Fri, 4 Dec 2026 14:47:06 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajske2v-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:47:06 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4El5Or29098528
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 14:47:05 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 102DC58060;
	Fri,  4 Dec 2026 14:47:05 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D6AAC5805A;
	Fri,  4 Dec 2026 14:47:04 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 14:47:04 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id 9EFB0161121; Fri, 04 Dec 2026 15:47:03 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Ard Biesheuvel <ardb@kernel.org>, linux-kernel@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>,
        Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
        Arnd Bergmann <arnd@arndb.de>, linux-s390@vger.kernel.org
Subject: [PATCH 2/3] dt-bindings: firmware: platform-accel: add yaml documentation
Date: Fri,  4 Dec 2026 15:45:28 +0100
Message-ID: <20261204144529.960326-3-svens@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204144529.960326-1-svens@linux.ibm.com>
References: <20261204144529.960326-1-svens@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=eYyo7LEH c=1 sm=1 tr=0 ts=6b12d26b cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=gEfo2CItAAAA:8 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8
 a=_3NRQE7rWrhf5IRpoukA:9 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX2A1jfAOQnzLY
 rxmHBKGQ+l37XWOOMaE0Ge6M2kihEyuXaH8lmlxam2bHzPMIJBkjTYse8Aq8oXGvSmBfvlTGBTo
 fJbZi7dFLx8n97YPLRSXQbw9UXVSyoo=
X-Proofpoint-ORIG-GUID: cnGPnKJUApRN4WBJk--QWvRcmavELQta
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX/4VPThbJrOma
 88GYsbGlwkwnJPFFc80i12I8cKhsAQnW07SpJwL9O4ZbpjHS440GPLpRee8kQp32hQQ+G3UpT4q
 FVulXj+/bdbSQjBzPIRQk6S0c1P3tahnX1u0EKr8yJ+gR1L3Hkt+DgIlNGfTVtwxPjzTJmUUAej
 NEVTri/qwDVle9MuLSaMJxvDI9Fk3UMEuTblbWy6SRrpTVjlRAeUOaqECyHc5LEVvDtBrL0kIQN
 a9it9wDSvdf/gwhTtykOwestmHN6RWvnC0DLu0yjpLGf6LkIuXzPWmGuLYa4GCvkZjpDmsSebZe
 0UwheWil7ft4fhVQg20Cl1oe/riGUDUdEOaMd423O/0yo8Qh9H4hJ0FH+cQ49WHQKWUjJmzITo9
 zzCFJDhUzcPXs9DlaLiYknW1/mtEes9CUJu2M7iyO01S4cdClFxFZP8oMMQC9x90bAY/UYCK7aN
 bX7t6GFKkyWqbsOJOEA==
X-Proofpoint-GUID: cnGPnKJUApRN4WBJk--QWvRcmavELQta
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_064722_113803_754A6603 
X-CRM114-Status: GOOD (  16.98  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the yaml file describing platform-accel. Also add the file to
MAINTAINERS.

Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
---
 .../bindings/firmware/platform-accel.yaml     | 37 +++++++++++++++++++
 MAINTAINERS                                   |  7 ++++
 2 files changed, 44 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/firmware/platform-accel.yaml

diff --git a/Documentation/devicetree/bindings/firmware/platform-accel.yaml b/Documentation/devicetree/bindings/firmware/platform-accel.yaml
new file mode 100644
index 000000000000..056a62b05a7c
--- /dev/null
+++ b/Documentation/devicetree/bindings/firmware/platform-accel.yaml
@@ -0,0 +1,37 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/firmware/platform-accel.yaml#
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
+      - ibm,platform-accel-v1.0-cpacf
+      - ibm,platform-accel-v1.0-dfltcc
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
+    platform-accel@0 {
+        compatible = "ibm,platform-accel-v1.0-cpacf";
+        reg = <0x0 0x10000>;
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 02ac35ecda70..139ef5d1ebe4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24755,6 +24755,13 @@ F:	drivers/cpuidle/cpuidle-s390.c
 F:	drivers/s390/
 F:	drivers/watchdog/diag288_wdt.c
 
+S390 ARM GUEST ACCELERATION DRIVER
+M:	Sven Schnelle <svens@linux.ibm.com>
+L:	linux-s390@vger.kernel.org
+S:	Supported
+F:	Documentation/devicetree/bindings/firmware/platform-accel.yaml
+F:	drivers/firmware/platform-accel.c
+
 S390 COMMON I/O LAYER
 M:	Vineeth Vijayan <vneethv@linux.ibm.com>
 M:	Peter Oberparleiter <oberpar@linux.ibm.com>
-- 
2.56.1


