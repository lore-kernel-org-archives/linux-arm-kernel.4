Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB1E606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 06:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s1QdF+TB;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=hbVxzOlI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xWrIqzBL8kd8HU+xXX4FLxBQnAciTwSqClFxpjzhd/k=; b=s1QdF+TBKi2EwWl/GnWCOPza2P
	8aGdGtaRVvSGWukcJqANpYS797JgE69ORWs1WfknppSbRtJAcH7cYSHenw9xt/rHCex3iHtD1zH42
	l9Wbo8ow9Stis2r6JBng2yvbTZ4NLGQuJQUB3uVT8BNASyPRj+s5SnEu5R6bAKhSRMrAMErD1H6l6
	Sg76/sW9NAFNZ1Z85xNFVPDOAfcfRUNQOzo9hcc4U7nI+iizGSOPhGj5+BgjX9VKR/owKQPGBshsO
	uecIs5kx2d5bPEOrNOb2VDebqfob2vsstXKrxbGf0xZLGjJN4PzgqrkXuTb8z9zfAPNhc0sc4uk2F
	NhZt6EHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtp4-0000000HNUo-0R9T;
	Fri, 11 Dec 2026 06:09:38 +0000
Received: from mx0b-0016f401.pphosted.com ([67.231.156.173])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtp1-0000000HNTX-2pc4
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 06:09:37 +0000
Received: from pps.filterd (m0431383.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uikF2193067;
	Thu, 10 Dec 2026 22:09:28 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pfpt0220; bh=xWrIqzBL8kd8HU+xXX4FLxB
	QnAciTwSqClFxpjzhd/k=; b=hbVxzOlIaLdZvrBHTYaXE6CYcp10kpqc4thvlfw
	czz9tOx12si8AK6XUKJM6fIe8Sap0hm2ek07dSwqq1nvJrjJPN6TBhahQ+rFudro
	W/o3SIrCa6FgfqtnUSbk7GBpqYzvCBl6IO1WxYgz2ffSp+cwG0luGZUjxlwearEW
	plT0Jtkw5TjgQ5hGpEfVMrQV10iUSPJ/8A5cu9f0OY5hM+/iIn38I7iTDTxkwDOR
	k3PsdK72txkAZ3wYAFPv0E9YXSLyQJdk2pwZ4ds7gof+S+nOzwm1YVn1ew77IgDs
	arl9B9C9wEEMibTp9nddWSKEk60eiMMvzbgPonXxLc9goUQ==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jg65q1c39-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 22:09:28 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 22:09:28 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 22:09:27 -0800
Received: from sjc4ccscust-vm06.sclab.marvell.com (unknown [10.110.24.76])
	by maili.marvell.com (Postfix) with ESMTP id 9E3AB3F7091;
	Thu, 10 Dec 2026 22:09:27 -0800 (PST)
From: Shailesh Rokade <srokade@marvell.com>
To: <linux-pci@vger.kernel.org>
CC: <dingwei@marvell.com>, <salee@marvell.com>, <srokade@marvell.com>,
        "Andrew
 Lunn" <andrew@lunn.ch>, Bjorn Helgaas <bhelgaas@google.com>,
        Conor Dooley
	<conor+dt@kernel.org>, <devicetree@vger.kernel.org>,
        Gregory Clement
	<gregory.clement@bootlin.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        =?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        <linux-arm-kernel@lists.infradead.org>,
        Lorenzo Pieralisi
	<lpieralisi@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Rob Herring
	<robh@kernel.org>,
        Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
        Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: [PATCH 0/6] PCI: armada8k: Add device/MAC reset and Root Port reset on link down
Date: Fri, 11 Dec 2026 06:09:17 +0000
Message-ID: <20261211060925.1324058-1-srokade@marvell.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Proofpoint-GUID: IGplaRoKmYNeZyGgzHvXVL4IeLx6T4M2
X-Proofpoint-ORIG-GUID: IGplaRoKmYNeZyGgzHvXVL4IeLx6T4M2
X-Authority-Analysis: v=2.4 cv=ce9HPXDM c=1 sm=1 tr=0 ts=6b1b9398 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=qit2iCtTFQkLgVSMPQTB:22 a=zj27bP4nqbqatonuOe0A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX+D1DVFAheymL
 Q0s7JzXQyDh/CDyvlOcqj8Zy5fz4LzhaV6CRljUWvlOU+6p5fPS/ZMPizFHH12LhbTinpegntsx
 XLswLzu/4x+2JTgWV7nt1Skarp0jlsrcQ/3ui0VpK/FZ166lgPAvKnWuQY2V3fDllK/sEd2OFdD
 npRCSftzYD6fyJn/CNvRj8FQPEoLbRbMcbNH6GbuqEum8QjiSKICH9nKN0eRn2W/dsT5HGHE8Zy
 Y6d3Zm3SlFBJIqCTXYK4Asb3RKWokSfdJOdlz9ESB3e48XZtSOMs67aP0ouoFm/h0UmwC8rT1vK
 d9sBlInPYP623zIq+40hYPJb3kxEckjYkMhyn6AmHTLGjYIz1dBErIcCj49h0ZPhGyFVM/mOp88
 p3NL1pYvxypa2/RRGOMNYS5j1pD0/LRsgY09+mQeqUS2KTCXNFOBwIoYsC6tEuLEjKPXSO/KiH5
 kJFDP9qHQ9JytVbDNyA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfXznwzIJ848+LZ
 8RHnmfEbhX9vJiAc2BLcWlDfArOh8evyS7SvGuWEmvgpMT1BVUHXx8eYCKBmynlzXit6bpxT0cO
 rKXStw8eU02HxK8i5pJocPRsFfQCPZg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_220935_834195_5F004E53 
X-CRM114-Status: GOOD (  11.37  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


This series adds reset support to the Armada 8K PCIe controller driver:
device and MAC reset through a syscon, and a Root Port reset when the
link goes down. It builds on pci_host_handle_link_down(), merged in v7.3.

Patches:
 1: dt-bindings: add marvell,system-controller
 2: cn9131-db: fix PCI reset-gpios
 3-4: device reset and MAC reset
 5: cp11x: add the syscon property to the PCIe nodes
 6: Root Port reset on link down

Testing: SONiC-adapted versions of these patches were tested on
Linux 6.12.41 on target hardware. These exact patches build on
v7.4-rc6 (the driver object and cn9131-db.dtb) but have not been tested
on mainline hardware. dtbs_check has not been run.


Shailesh Rokade (6):
  dt-bindings: PCI: marvell,armada8k-pcie: Add marvell,system-controller
  arm64: dts: marvell: cn9131-db: Fix PCI reset-gpios property
  PCI: armada8k: Add support for device reset
  PCI: armada8k: Add support for MAC reset
  arm64: dts: marvell: cp11x: Add syscon property to PCIe nodes
  PCI: armada8k: Add support to reset Root Port upon link down event

 .../bindings/pci/marvell,armada8k-pcie.yaml   |   5 +
 arch/arm64/boot/dts/marvell/armada-cp11x.dtsi |   3 +
 arch/arm64/boot/dts/marvell/cn9131-db.dtsi    |   2 +-
 drivers/pci/controller/dwc/Kconfig            |   1 +
 drivers/pci/controller/dwc/pcie-armada8k.c    | 200 +++++++++++++++++-
 5 files changed, 207 insertions(+), 4 deletions(-)

-- 
2.25.1


