Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B33A606A684
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 08:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GIQr6+FM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VO1C6y/aQBhSmVZEMAPTckgffX7ym9RrHLbMRe/rb3U=; b=GIQr6+FMnQeQpe
	qMb2X1iIQYditvBe3PqKjO5kiwlgPvmZqW6XyFBK7RI1O0tfqZeu3XSPVYskwjYvlFciBDQYm1Ys3
	d+ZCBusOUhwXaWoqCE5672YzwVHhFdIo5eAW/RoY5bDREG1Ub1405wxCnXSivqhK8vxEZESJpH4bi
	n8IMqH9CT5eTXTgOlzhZSbheuKjYYnsDdlfevF78ONrcmA5qgpFM5CogDwUDFLmy4pCXVyQ9H6FjJ
	iN2Dx6AVTsv3P/1w5qQftHIqnicHIoyGqWWiPXaAONr/YL0QtqQFrNBbOPkH1c+fIKXNHovSo/296
	3N3gta/eW5/d72JEApyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe723-0000000G5sI-3TkZ;
	Thu, 17 Dec 2026 08:40:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe721-0000000G5rd-3lXh
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 08:40:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0F338621C8;
	Thu, 17 Dec 2026 08:40:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C83E71F00936;
	Thu, 17 Dec 2026 08:40:04 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 0/3] PCI: mvebu: Reset Root Ports with PERST#
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Rosen Penev <rosenp@gmail.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Frank Li <Frank.Li@nxp.com>, 
 Rob Herring <robh@kernel.org>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261210234128.373447-1-rosenp@gmail.com>
References: <20261210234128.373447-1-rosenp@gmail.com>
Date: Thu, 17 Dec 2026 14:10:00 +0530
Message-Id: <179749680069.62896.13204547307042785539.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1524;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=9cBWlkpU489wKFiQNQkQfAXekMuwOarVTtKzCrr0Ojc=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrI5/jd3K8NWshWnb5rZp9UP9qwPZwv+iZeRPnq
 C4kSZmP2QCJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCayOf4wAKCRBVnxHm/pHO
 9cGLB/4zfy+eA29o7JMGFDzVbN4/lN3YCsBuvBna9DmVWWUmi5y7Y+/gJ5W9PaV9h57JeOVICO9
 m9a7W9+4hC3FcolVvyx7xf5p9MGdH8D4wYe9+AqSLx5XDO8hgRn5A7fJiyPhpWbLLwBAJuc04+8
 uwqHxpLpI8E0HUbWUBsiJ3KWkNC5PFdknASRD4y43IMRNftv3xRg29skKukP8t9lYwUvc1p1Cqq
 +KUYjOBiKj3odiIHOJireTS3Af17ez61Pai2QaKsd7JVvmqEmmnuaPvus6sgUNA8trBxuWaVzpt
 EL62iyJmKddg2LTEcVX4CIrCZbsGlrsLCe2aPE7Hfs7Bn2cT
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

On 2026-12-10 15:41 -0800, Rosen Penev wrote:
> Some devices don't reset fully on the in-band hot reset that a bus reset
> of a Root Port triggers: the Marvell 88W8864 and 88W8964 Wi-Fi chips
> only return to their boot ROM on PERST# or power-on, so once their
> firmware has run the driver can't be bound to them again until the board
> is rebooted. Patch 3 implements reset_root_port() in pci-mvebu to pulse
> PERST# on ports that have a reset GPIO, and keeps the hot reset on the
> others.
> 

reset_root_port() is not the correct callback for performing the slot/device
reset. This callback is meant to be used to reset the Root Port in a platform
specific way. Even in your callback implementation, you just assert+deassert
PERST# and waiting for Link up, and not doing anything Root Port specific.

But I do agree that there is no proper place to perform platform specific
slot/device reset (using PERST# signal). PERST# and power to the slot were
historically controlled by the host controller drivers and we recently
introduced the pwrctrl framework to control the power. Maybe we should also
integrate PERST# control with it, but that would depend on the GPIO subsystem
allowing more than one consumer to fetch the GPIO line. But this support is not
there yet.

So until then, you can workaround this by asserting/deasserting PERST# inside
the mvebu_pci_bridge_emul_base_conf_write() callback which handles writing to
PCI_BRIDGE_CTL_BUS_RESET register (case PCI_INTERRUPT_LINE).

- Mani



