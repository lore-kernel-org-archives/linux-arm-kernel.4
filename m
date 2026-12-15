Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCE9606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 11:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s7aewPGm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mT5TgE/y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=zzkxlp2L4iTjtLRA2DmkG0fPjrCC77J6RXiQlgtOm20=; b=s7aewPGm7tGk+2CiK2FMGQCED2
	+nLxNR7UVDbLkpA7DMbJgSTFeggIuVjzVdqc402tQQ/A7I3t5BbkMoUC6EkvOEkXoiT5TpJaWel46
	MfdAo9ECj/iNZ2JPrwjZpzt8IkR2N4bc8Q4WbLtZLIqeoKau9tGL41GheJGBAVXIm4Nle9gJMER7F
	4sGVpskzvQx1ciPlQwHXUB1OLuzy0KjZZ1cYGG0xLH0N9MZxp4XHlnhJWfDMZQjtcSTOsFyAlirnH
	tdjbV/fE7mqre3GHYg+uCf3uhuHEN0haGjjZw336d5vG8nrDpWq5gPKMzMexuApE5kDm2U5179QPI
	n5thQHVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdR4e-0000000AMrC-1cIj;
	Tue, 15 Dec 2026 11:52:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdR4Z-0000000AMnR-3XuK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 11:51:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 73D7940499;
	Tue, 15 Dec 2026 11:51:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797335519;
	b=Ha/PLEJUIheJ4q4rXJrYb/q4jUQbb5cmGoAFZzsOE7NJkaoSVM6JSKxakM/nJiYvrH8l
	 OpA2Yiu9HMkDT/OOxLrL6DA3H0kU1l+n1lTnMsR4KVOg4Iyiumr0aWrthc6JD0P67JLA8
	 xyJLdeRRianJj90IxuyhheZZoKyKUigNcGVpBg58psrAfa4LKnJBtSIPjQFVgNunGzQyx
	 DBSR2YAhMUj6ItG2e+eT2ocyaqBAVVjnxWqYq2f9r8MijEuq+6Kzcnb4BM4aFtkrYQlsh
	 zyGiiEBsSIEXAiHIZ5JrYc3gMoFgI0I2pzgwuISXuOydzhTzUXVCryQqPpV0Uu2q2kQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797335519;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=zzkxlp2L4iTjtLRA2DmkG0fPjrCC77J6RXiQlgtOm20=;
	b=AsknbUohKX5hpR2EBp24J+FmRY1/Z9Cn3QyXSg0lOJSw4etY3TvI9Uvt6w6tMKj0ttqp
	 V55DKgOcREl36tFQIC+WJUwiXwoMH1FDzrD9/E2tMyEF+t4AXsL12vVYhy6uCSULjjZZT
	 29TajbokjPHkx8AcvyUNmqVQ1830D6BRoYAoFfm6uPZ+md+84cAfLgalQwDxXLidWCCaA
	 zVdyru98rQxRIy++e6ASkUuD1y+0FUObm6UOlNknotCyKK35CJLczjNwAQHqUcKQNjJQS
	 rdUGIM6eoY0xKYbbfCYlcVciCcehLvH20to3ZbZV7U/GQTm3v5YGwWB5/qavnitQALA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 83DD71F00936;
	Tue, 15 Dec 2026 11:51:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335519;
	bh=zzkxlp2L4iTjtLRA2DmkG0fPjrCC77J6RXiQlgtOm20=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=mT5TgE/y/dkJhAbiA7lqyzTws1mnCirt+6CvjNkacAD+S7Vvi0Bd8Reok7K40j8iU
	 D0lnCgO58RPm4p5aeaVaZlzjfHY5F7rVVyuLJKLYD0vwXrpTjpZsfRiEx2T2ZtbyVY
	 7R88WvZfHvGWul+qTQXY0vwZ5K9b1lpWoI1Su0aa0dz/62+IXeM7HdJUrfg5wCCyxT
	 8fGW9VPRLBpCffZvU1EPvUghzD32RbE9qmwzY81nme5utCNbkpNYLq/TGealY60J5V
	 Nv/rHJXKDupdt7OEPZGJE+gJh0VxS0yOyjU5OsLsE03Bmx40D6fylcbiv7HAex3KCi
	 UpksMc/qJoV+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DC2A0540EC;
	Tue, 15 Dec 2026 11:51:57 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Subject: [PATCH v3 0/7] irqchip: Add NXP S32N79 MRU MSI controller
Date: Tue, 15 Dec 2026 13:51:39 +0200
Message-Id: <20261215-b4-s32n79-mru-msi-v3-0-6a6aa759cdff@oss.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMspIWsC/22QzW7EIAyEXyXiXFZAEgg59T2qHsDYXSrlZyGJt
 lrtu5ckl1ba41jjb8Z+sIwpYmZ99WAJt5jjNBZRv1UMrm78Qh5D0UwJpaVUmvuG51qNxvIhrXz
 IkTeoWy8IDNmOlb05IcX7wfz4PHVe/TfCsoN2xzXmZUo/R+gmd9/JV6J5wd8kFxy1JutFIGfs+
 5TzZbzPF5gGtids6g9DilcMVRjSaadNsFZA95/xPGsmvK3lA8vZnc1ugWu5v6+kU8bbDuoGZAe
 eQoveElmwum6FacuorbU7zvcuIy/UIS59JYiMCaBIYRBWIEowAYUE5cvbOmobTZqCKRWevzet5
 n6MAQAA
X-Change-ID: 20261126-b4-s32n79-mru-msi-4e65b0fc7f98
To: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, Thomas Gleixner <tglx@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>
Cc: echanude@redhat.com, imx@lists.linux.dev, devicetree@vger.kernel.org, 
 NXP S32 Linux Team <s32@nxp.com>, eballetb@redhat.com, 
 Fabio Estevam <festevam@gmail.com>, clizzi@redhat.com, 
 linux-arm-kernel@lists.infradead.org, ghennadi.procopciuc@oss.nxp.com, 
 Radu Rendec <radu@rendec.net>, linux-kernel@vger.kernel.org, 
 aruizrui@redhat.com, Pengutronix Kernel Team <kernel@pengutronix.de>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797335516; l=7960;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=jV23AIvi7xX0Q2eL0uMb/53jJQJSTzWbUN+yMFLREiI=;
 b=GyjNvq7jCByYinZlpHYCP7plImUMKPNM165nVXu9cTiTZVL7eFt3OakcU8GYTpcHT/Ea2mCi8
 22Oh6vIt8MkBIGYGog0bT8kmGms8f7q+7xncxf2QQBOeNxsRdRcz6uu
X-Developer-Key: i=ghennadi.procopciuc@oss.nxp.com; a=ed25519;
 pk=hNLk4ZpONFOVJg3NdDWRU2LtaL+HBg4W2I1KU0+XBmo=
X-Endpoint-Received: by B4 Relay for
 ghennadi.procopciuc@oss.nxp.com/20261113 with auth_id=1509
X-Original-From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: ghennadi.procopciuc@oss.nxp.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On S32N79, a hardware erratum prevents the MSI and MSI-X writes of the
integrated NETC endpoints from being translated by the GIC ITS, so their
interrupts never fire. The PCIe controllers of the SoC are not affected
and keep using the ITS.

This series uses the Message Receive Unit (MRU) blocks as the MSI
controller for the NETC endpoints instead. An MRU instance has three
channels, each with its own 64 KiB mailbox page. A write to the first
mailbox of a channel raises the channel interrupt, and the channel
interrupts of an instance are ORed into one GIC SPI.

The MRU instances used as MSI frames are children of one
nxp,s32n79-mru-msi node, because they have to form one MSI domain. An
MRU has three channels and every vector takes a channel of its own, so
that the IOMMU can keep the functions apart. One PCI function, the NETC
PF, uses one vector per Rx ring, up to the number of CPUs, plus one. The
children reuse the nxp,s32n79-mru compatible and the parent gives them
their role. As a result the mailbox binding cannot require #mbox-cells.
If a separate compatible for the frames is preferred, for example
nxp,s32n79-mru-msi-frame, I will change it in the next version.

The driver creates one MSI parent domain over all the instances:

 - Each vector gets a channel of its own, so PCI functions that are
   isolated by the IOMMU cannot write to each other's mailboxes.
 - The channels of all the instances are handed out channel index first,
   so consecutive vectors land on different MRUs and different SPIs.
 - When the endpoint sits behind an IOMMU, the mailbox page is mapped
   with iommu_dma_prepare_msi(). That helper is not exported, so the
   driver can only be built in.

Patch 1 is meant for the mailbox tree, patches 2-4 for the irqchip tree
and patches 5-7 for the i.MX/S32 DT tree. Patch 2 references the schema
of patch 1.

The series is based on tip irq/drivers, the tree of the irqchip
patches.

Patch 7 also depends on commit 821b90b0e9cb ("arm64: dts: s32n79: add
NETC IEP18 ECAM node for ENETC PPM ports"), which is only in net-next for
now. It is listed as a prerequisite below. Patch 7 can only be applied to
the i.MX/S32 DT tree once that commit has reached mainline.

Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
---
Changes in v3:
- Rebase on tip irq/drivers. v2 was based on net-next/main.
- irqchip: replace the chained handler with a regular handler requested
  with IRQF_NO_THREAD. (Thomas)
- irqchip: request the SPIs from the init callback of the domain, before
  the domain is published. (Thomas)
- irqchip: read back the status clear in mru_msi_clear(), so it reaches
  the MRU before the vector is handled. Drop the read-back at the end of
  the handler. (Sashiko)
- irqchip: dispose the SPI mapping of an MRU instance when the probe
  fails. (Sashiko)
- irqchip: hold cpus_read_lock() while the SPIs are spread. (Sashiko)
- irqchip: spread the SPIs over the online CPUs of the default IRQ
  affinity, instead of cpumask_local_spread(), which ignores the
  default affinity.
- irqchip: clear a message for a channel without a mapping, so that it
  does not keep the SPI asserted, as described in the documentation of
  generic_handle_demux_domain_irq(). (Thomas)
- irqchip: name each SPI after its MRU instance.
- irqchip: use the 100 column limit and drop the needless line breaks.
  (Thomas)
- irqchip: make the hwirq and mailbox address helpers static inline.
  (Thomas)
- irqchip: reword the mask comment. The mask applies to the MRU channel,
  not to the MSI/MSI-X entry of the device. (Thomas)
- irqchip: use the reverse fir tree order in mru_msi_init_frame() and
  mru_msi_handler(). (Thomas)
- irqchip: shorten two messages, so that the if bodies fit on one line.
  (Thomas)
- dt-bindings: mailbox: use an MRU instance outside the MSI controller in
  the example. (Sashiko)
- dt-bindings, dts: list clocks and clock-names before interrupts.
  (Sashiko)
- Add the Tested-by of Enric on patches 5-7. Drop it from patch 3, which
  changed in this version.
- Link to v2: https://patch.msgid.link/20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com

Changes in v2:
- dt-bindings: add the binding of the MRU itself, nxp,s32n79-mru, as
  patch 1. The MSI binding refers to it for its child nodes.
- dt-bindings: describe one MRU instance per child node of the MSI
  controller node, with its own reg, interrupt and clock, instead of the
  reg and interrupts arrays. (Sashiko)
- dt-bindings: put the example properties in the usual order. (Sashiko)
- irqchip: parse the MRU child nodes and enable their clocks. All the
  instances still form one MSI parent domain, with one vector per
  channel, handed out channel index first.
- irqchip: mask a vector by clearing the interrupt enable of its channel,
  with MSI_FLAG_PCI_MSI_MASK_PARENT. A message that comes in while the
  vector is masked stays pending. The mailbox is enabled when the vector
  is allocated and disabled when it is freed. This replaces the empty ack
  and the enable of the channel at allocation. (Thomas, Sashiko)
- irqchip: reset the channels at probe.
- irqchip: ack a vector by clearing its mailbox status, from
  irq_pre_redirect() on SMP and from irq_ack() otherwise. (Thomas)
- irqchip: clear the mailbox status when a vector is freed, so the next
  user does not see a stale message. (Sashiko)
- irqchip: a channel without a vector has its mailbox and its interrupt
  disabled, so it cannot store a message or raise the SPI. The handler
  only dispatches channels with an unmasked vector, and the message for
  a channel without a vector is gone. (Thomas, Sashiko)
- irqchip: read back the status once after the dispatch, so the clears
  reach the MRU before the SPI is deactivated. (Sashiko)
- irqchip: set IRQCHIP_AFFINITY_PRE_STARTUP, so the redirection target
  is known before a vector is unmasked. (Sashiko)
- irqchip: spread the SPI affinity only on SMP. (Sashiko)
- irqchip: tip style for the structs. (Thomas)
- irqchip: use devm_kzalloc_flex() and add the blank line after the
  header comment. (Frank)
- irqchip: guard_chained_irq() is not in the base of this series, so the
  handler still uses chained_irq_enter() and chained_irq_exit(). It can
  be converted once the guard is merged. (Thomas)
- MAINTAINERS: add the MRU binding.
- dts: rename aps-bus to bus@40a00000. (Sashiko)
- dts: describe the eight MRU instances as children of the MSI
  controller node, each with its clock.
- Link to v1: https://patch.msgid.link/20261204-b4-s32n79-mru-msi-v1-0-e66f9b0dfa79@oss.nxp.com

---
Ghennadi Procopciuc (7):
      dt-bindings: mailbox: Add NXP S32N79 MRU
      dt-bindings: interrupt-controller: Add NXP S32N79 MRU MSI controller
      irqchip: Add NXP S32N79 MRU MSI controller driver
      MAINTAINERS: Add entry for NXP S32N79 MRU MSI controller driver
      arm64: dts: s32n79: add the MRU MSI controller
      arm64: dts: s32n79-rdb: enable the MRU MSI controller
      arm64: dts: s32n79: route the NETC IEP18 MSIs to the MRU

 .../interrupt-controller/nxp,s32n79-mru-msi.yaml   | 103 ++++
 .../bindings/mailbox/nxp,s32n79-mru.yaml           |  70 +++
 MAINTAINERS                                        |  10 +
 arch/arm64/boot/dts/freescale/s32n79-rdb.dts       |  36 ++
 arch/arm64/boot/dts/freescale/s32n79.dtsi          |  99 +++-
 drivers/irqchip/Kconfig                            |  21 +
 drivers/irqchip/Makefile                           |   1 +
 drivers/irqchip/irq-mru-msi.c                      | 525 +++++++++++++++++++++
 8 files changed, 864 insertions(+), 1 deletion(-)
---
base-commit: 0ff77dc2f2ed090ee1c7de01c2b4e68f546f6fd7
change-id: 20261126-b4-s32n79-mru-msi-4e65b0fc7f98
prerequisite-patch-id: 1a27b98c34c18cbfd5eb9ff9c9635075cbf536a8

Best regards,
--  
Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>



