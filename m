Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CB3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 06:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ECqdwBFh;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=VQbphmT0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EMhdiNXrNlIvuD3PfKZoCyK6+Zw6SVwLO+8sf14lJ68=; b=ECqdwBFhSE6NdTVcF0g6rezkjK
	YbUvgqv4HqUkqJoH0KeJ1MQzACq6P1PyvCigU/k5hYgN+oZy+/iTFfMV5e2sSiznwOz0kEyOHR+kj
	MCNJjSkg5YlYYhAP602Ebt/Z9B7azV7g6ehD98xlY227F5iiOgGWkmcVjCSZVYWmA/ohxXYzV4MlV
	7AAJwhJ5xV8YOspyZ880jZFpCA3wozvUyy+2JzdOGcXKJ3axCdwfIAt11/svhfA4BDacVG8tncb/t
	DzpzRC9avsQmovCIOaHpjXpLerRJba4m+88+tLB5YV4VIxzL+l9hJekDKaxGM+vVwhWkM/uZ9pJ1H
	1uiNucqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtp8-0000000HNWZ-0tQT;
	Fri, 11 Dec 2026 06:09:42 +0000
Received: from mx0a-0016f401.pphosted.com ([67.231.148.174] helo=mx0b-0016f401.pphosted.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtp3-0000000HNUB-00JF
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 06:09:38 +0000
Received: from pps.filterd (m0045849.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4v8Zp1814903;
	Thu, 10 Dec 2026 22:09:31 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=E
	MhdiNXrNlIvuD3PfKZoCyK6+Zw6SVwLO+8sf14lJ68=; b=VQbphmT0tzrF6oLQj
	8WUbE1hlgDBB8tIZa5w+UoiMYzrXlkSamfEumOPjoymykgBwPhCmTlUOVb+Cz60f
	ZfO2nyz2Mh962KdU+ohP6UjsBBNgMcG0mzALO6jLYnwFScU682ICWbsNoF73+t4C
	3Ak4ilvINzaJsaG3aRkTrPvYgr41VTpxU98wwxggs4EeyPhgRwQ1HEj34pCe3qSN
	O357y2pUxATWa3Fok1TivHY3YjjSaMSrXPro174N/em9D5qWVulmkthgGZRgqZTE
	hplhSH7YZi1oZLm4eiRXvlznnWt60+K5dm2Pgyh2SQFDxBN2spsYC1V/nfElvcaB
	uJwew==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jfrujnsgu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 22:09:30 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 22:09:30 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 22:09:30 -0800
Received: from sjc4ccscust-vm06.sclab.marvell.com (unknown [10.110.24.76])
	by maili.marvell.com (Postfix) with ESMTP id 0759A3F7091;
	Thu, 10 Dec 2026 22:09:30 -0800 (PST)
From: Shailesh Rokade <srokade@marvell.com>
To: <linux-pci@vger.kernel.org>
CC: <dingwei@marvell.com>, <salee@marvell.com>, <srokade@marvell.com>,
        "Thomas
 Petazzoni" <thomas.petazzoni@bootlin.com>,
        Lorenzo Pieralisi
	<lpieralisi@kernel.org>,
        =?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=
	<kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "Rob
 Herring" <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>
Subject: [PATCH 1/6] dt-bindings: PCI: marvell,armada8k-pcie: Add marvell,system-controller
Date: Fri, 11 Dec 2026 06:09:18 +0000
Message-ID: <20261211060925.1324058-2-srokade@marvell.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211060925.1324058-1-srokade@marvell.com>
References: <20261211060925.1324058-1-srokade@marvell.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfXzhI9Xzq/NnOT
 Lnp3DGK0RAH6CquYK8N+kkrZqLonVdXULNcebvll3Uw0fkpOvwejXldpmFvcMIfyWo567k6o+vy
 c4r/8EibBSPSTNknxBAvq+UCnf83eWih/IfffzR+VFRMzXvIBplYMT3jNkD4sld8DTt/PmjCj7x
 pejZIKNQU0CDSCJOz3u+vwHnBhPU49Y0SEw5qCmEL6TSgsRAsQhh05UXUEzO8+Z8xI+eFuIlI1X
 kzw06Pf7uYk64PTMZgjEZY57T2x+gVcusmnoGYHoMy4UJ0HihecI9NH0sqzGMBZCZeBro0Ytv7k
 Pykj8l2Faj/jVGiEhMLUil/6C40VJ8mV542cn6MGUe4qVnY46zBJCEhewWVJlzNT5wZIO2IRgYL
 4UbNyw//X8keRl77XMK9WL0ihTAKHRZh+CPsOa7jmcIwyBLsu27uX2e6ydwgpe6SJLHHw5EdDsY
 4ziLzmhuj6QjuvUxhMg==
X-Proofpoint-ORIG-GUID: PAGwsPqoSa_eujAtEL8HkJ6hfDDOoqwQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX0ITHhdtq2Q83
 rjC4tGoyV7dM1/fAXwHXqTjhp1zPfYME/LOEOCKKBoTgdOBZxretLXVQikJYypKUlRBu/Idww5K
 dQZ3U9XOhoVNVRKZJqHZ8mhjYzNfM8k=
X-Authority-Analysis: v=2.4 cv=Y+RtIReN c=1 sm=1 tr=0 ts=6b1b939a cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=EAYMVhzMl8SCOHhVQcBL:22 a=M5GUcnROAAAA:8 a=nCGG1HoudC_hL8ZTEhgA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: PAGwsPqoSa_eujAtEL8HkJ6hfDDOoqwQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_220937_047658_3EEEF25D 
X-CRM114-Status: UNSURE (   9.09  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the optional "marvell,system-controller" phandle. The
pcie-armada8k driver uses it to reset the PCIe MAC through the system
controller's soft reset register.

Signed-off-by: Shailesh Rokade <srokade@marvell.com>
---
 .../devicetree/bindings/pci/marvell,armada8k-pcie.yaml       | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/pci/marvell,armada8k-pcie.yaml b/Documentation/devicetree/bindings/pci/marvell,armada8k-pcie.yaml
index f3ba9230ce2a..e76e6854101f 100644
--- a/Documentation/devicetree/bindings/pci/marvell,armada8k-pcie.yaml
+++ b/Documentation/devicetree/bindings/pci/marvell,armada8k-pcie.yaml
@@ -66,6 +66,11 @@ properties:
     maxItems: 1
     deprecated: true
 
+  marvell,system-controller:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the system controller node, used to reset the PCIe MAC.
+
 required:
   - interrupt-map
   - clocks
-- 
2.25.1


