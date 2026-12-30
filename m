Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C709606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:58:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WBe+37T6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+VTrzbgCnfPWwNKHfbkO0JFbV8K0lH+pASfNjWllsTs=; b=WBe+37T6SUlYXvX67DFxV85BLj
	egd4qU4g+RQinxT9GB1v86Sff7bcVFBkYNaDwt7wWWeIR2wxn0Tl4Fa+1uu/1up09zCLI3p5pmwio
	WEyMtr8cHLiAFX6VmIcYLTKVbcHoIOp9xL9bNkd6M+epoK/rzNWuXb/Q5psZ59SybKwv2wdXCmrs6
	bElf+rNd+QKmEAGyBrNEtJ5uWCiuDc35azs37/SocgeGWpwkgm/KATn/5wznp+3D5UhCf9YrCZcxx
	pasuV9jUGM+OGHTYVV/ky/dGEP4x9M0xvHgeomJr8mfg3MhD4DtVsQyj+GWPmcBoEg5A+0h9ZsldS
	N4++ZkAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirNS-00000005UAR-121E;
	Wed, 30 Dec 2026 10:57:54 +0000
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net ([162.243.164.118])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirNP-00000005U8w-3Xii
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:57:53 +0000
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
	by hzbj-icmmx-7 (Coremail) with UTF8SMTP id AQAAfwB337mn4zRrv74BAA--.2602S2;
	Wed, 30 Dec 2026 18:57:43 +0800 (CST)
Received: from localhost.localdomain (unknown [218.76.62.144])
	by mail (Coremail) with SMTP id AQAAf8DwS3Km4zRrDwYQAQ--.50S2;
	Wed, 30 Dec 2026 18:57:43 +0800 (CST)
From: Cui Chao <cuichao1753@phytium.com.cn>
To: Will Deacon <will@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Wang Yinfeng <wangyinfeng@phytium.com.cn>
Subject: [PATCH 0/3] Allow reusing PCI domain numbers in DT
Date: Wed, 30 Dec 2026 18:57:39 +0800
Message-Id: <cover.1798627369.git.cuichao1753@phytium.com.cn>
X-Mailer: git-send-email 2.33.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: AQAAf8DwS3Km4zRrDwYQAQ--.50S2
X-CM-SenderInfo: pfxlux1drrlkut6sx5pwlxzhxfrphubq/1tbiAQAFAGs0CkoFAAAAse
Authentication-Results: hzbj-icmmx-7; spf=neutral smtp.mail=cuichao175
	3@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjvdXoWrtrW8ZFWkZr4kGrWfKr1fXrb_yoW3Wwb_Z3
	WrZa4DZFWUAF13JFyxtr4xCa45u39xWFyqgFZYqayvkay7urykG3s7ur9xX3WxCF4fCrZ8
	C3s7XrWkWw15ujkaLaAFLSUrUUUUbb8apTn2vfkv8UJUUUU8wcxFpf9Il3svdxBIdaVrnU
	Uv73VFW2AGmfu7jjvjm3AaLaJ3UjIYCTnIWjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRUUUUU
	UUUU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_025752_012398_76ABB49F 
X-CRM114-Status: UNSURE (   4.91  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series allows multiple PCIe host bridges to reuse the same software
domain number in Device Tree (DT), provided their resources are disjoint.
Allow PCI domain reuse only for host bridges matched by a vendor-specific
compatible whose DT resources are guaranteed to be disjoint.

Cui Chao (3):
  dt-bindings: vendor-prefixes: Add Phytium
  dt-bindings: PCI: Add Phytium PS PCIe ECAM compatible
  PCI: ecam: Allow reusing PCI domains for Phytium host bridges

 .../bindings/pci/host-generic-pci.yaml        | 24 ++++++++++++++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 ++
 drivers/pci/controller/pci-host-generic.c     |  3 ++
 drivers/pci/ecam.c                            | 32 +++++++++++++++++++
 include/linux/pci-ecam.h                      |  3 ++
 5 files changed, 64 insertions(+)

-- 
2.33.0


