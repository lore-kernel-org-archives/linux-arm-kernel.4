Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94BBE606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 13:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h09IdYkb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0h/6h2A/b9nX4i8vozlGQwo7JUlj0+r6sEO8dVxTLds=; b=h09IdYkbxjHFEt
	y+TQkV3AmYyYnkX6f+My36wy60gdkCCFTzm3BI0Sz3ae5ex1m6wdD1qJpq1+orDcVLrU07e6XdFi2
	vu0T17NBlawQD9ibOtk9is5NxF1q5ox5kfmeZEwOZCF90Zzy0FFJIxcFs/wNl15t+Yo4yxn8M2xvX
	ZQsOupZJq8X4CkRZmkU57Lbtqes420htfu07sTB7nEEmRDDwvgX6bR9qMlGvFxIiJoJDCWdtq+MEk
	lDiHWKh5qSeDaxHqvbGPlVydA/4Rb/YmWW/TZXHaV98Sf4491cl+4PYzut6Imth0tfgRswLBK+I17
	5MWgRc28lcPeIKSn3/+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBf7-0000000Gty5-0DKj;
	Thu, 17 Dec 2026 13:36:49 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBf5-0000000Gtxz-1EUE
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 13:36:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 50C366122A;
	Thu, 17 Dec 2026 13:36:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00CD21F00936;
	Thu, 17 Dec 2026 13:36:40 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 0/6] PCI: armada8k: Add device/MAC reset and Root Port
 reset on link down
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Shailesh Rokade <srokade@marvell.com>
Cc: linux-pci@vger.kernel.org, dingwei@marvell.com, salee@marvell.com, 
 Andrew Lunn <andrew@lunn.ch>, Bjorn Helgaas <bhelgaas@google.com>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
 Gregory Clement <gregory.clement@bootlin.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
In-Reply-To: <20261211060925.1324058-1-srokade@marvell.com>
References: <20261211060925.1324058-1-srokade@marvell.com>
Date: Thu, 17 Dec 2026 19:06:37 +0530
Message-Id: <179751459730.62896.15227275256706455707.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=974;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=Cji9H22TShTK5xpxEpmGDpVrtwDExcQOWxbzlNRKe48=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrI+VofA82uUPlUOHkXemg8Qpdh1XH0zjGUXpYY
 enUVCaLokeJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCayPlaAAKCRBVnxHm/pHO
 9SgvCAChHRHNoU3jixMmr4TL1LtQevFLlL/wX+55FcHxnt3UolRQIKh3iNkbu2LvrWtwY/oawDY
 M2CvGr6yFJkO26zMSAHSxr0Os13UuP3PHbG2wqDJSI1U3jJ9JLqICpV2q+Z3Kwvv91Ea7COANS2
 gGan1XtV2FP47J0R/vkQ1HFeqN6I3vCI0uAvum6J+qm43vPFQiyZYfwR8+jE69sANGSmoHhbgfP
 NO90ez00goVRKDlkl8RLxb/Vd24r3NsS6rE3pjTkYFWMZ/i84/GWkOMF5vrrdHwJaIFsk7c/jze
 Ll1mp6eUOnDMJCVVhif2yG9CdaSmazKcpIXHW5kycsMlgjgn
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-11 06:09 +0000, Shailesh Rokade wrote:
> 
> This series adds reset support to the Armada 8K PCIe controller driver:
> device and MAC reset through a syscon, and a Root Port reset when the
> link goes down. It builds on pci_host_handle_link_down(), merged in v7.3.
> 
> Patches:
>  1: dt-bindings: add marvell,system-controller
>  2: cn9131-db: fix PCI reset-gpios
>  3-4: device reset and MAC reset
>  5: cp11x: add the syscon property to the PCIe nodes
>  6: Root Port reset on link down
> 
> Testing: SONiC-adapted versions of these patches were tested on
> Linux 6.12.41 on target hardware. These exact patches build on
> v7.4-rc6 (the driver object and cn9131-db.dtb) but have not been tested
> on mainline hardware. dtbs_check has not been run.
>  

'reset-gpios' is a Root Port specific property and also PHY. You should move
these properties to Root Port node (check Qcom, Spacemit) and parse them in the
controller driver.

- Mani



