Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E0E606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v3q+196J;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHn7HVUv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7eykYk+Xw90UuGGQEDXKqHoDPQWH6sx1OfVfSzFqrRI=; b=v3q+196JxNTTw2ZF7gQ6wh0Ya1
	TUOi/kpNysgixg+jAwRcbyISTsq44l+7EwtrS5pW/6ZMKF5JdRBcED2a0Su4YsTVJIt/KF8yFVakx
	y7sPT+z1l0QK6aaCXiL6mpnnWh/NaD0oeUoba9z+JTLisnl+FjVFK62myC0HeZ11wCKktI1ABn3r3
	dPB1T8k6ngrDWphl8BJWNUlcWmdg94FJKvqdAbvSfGILovNEfxZJ7lxq24Mil/toCcqfJaBrkLsP1
	8nqEvnJp04SkhhheUb00F7/TtuufkqwT4rxGv6nr1FoBZta8NcDDh5jY9VciJLcD87cRGMdQSBwME
	8zKGHyIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3rt-00000005BA0-0zfX;
	Mon, 30 Nov 2026 16:04:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3lm-0000000599G-27a5
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:58:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3D42F402F8
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 15:58:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26C8E1F000C1;
	Mon, 30 Nov 2026 15:58:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796054302;
	bh=7eykYk+Xw90UuGGQEDXKqHoDPQWH6sx1OfVfSzFqrRI=;
	h=From:To:Cc:Subject:Date;
	b=QHn7HVUvRKzkiPorTB7xVdYUUFPVBc27IsNCgkeHQ+wyA7y+H6TNOrzUZq2J/VYYD
	 c4IYwSlBUn9D66xWUXK1QLJa+PgQiSzoxWDOa+b9loGnzkQPSldlTeAuVsojgn9W/h
	 BWel+Df0yQdsOTOYHZMnwr6mPCnTa2fBZKHjWV6J3rSlDgzFGcKFnPxb4zWF1ByD6+
	 VRAPzynyiEfYxzJST+I/QaCSo3/UYFc4nlyyEl4gAfwPThNnGaB++LpSHC9Odg/VNE
	 6x0iO2BL1TfUuioM7kQ+9OZo8j8udOdtb6kDuUmP8D7Puq+2tTnvqfOHH0bYGUcF0Z
	 WFMwdr2g5NHdQ==
From: Sudeep Holla <sudeep.holla@kernel.org>
To: SoC Team <soc@lists.linux.dev>,
	ALKML <linux-arm-kernel@lists.infradead.org>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Arnd Bergmann <arnd@kernel.org>
Subject: [GIT PULL] ARM: vexpress: Updates for v7.5
Date: Mon, 30 Nov 2026 15:58:13 +0000
Message-ID: <20261130155815.2036474-1-sudeep.holla@kernel.org>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi ARM SoC Team,

Please pull !

Regards,
Sudeep

-->8
The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/sudeep.holla/linux.git tags/vexpress-updates-7.5

for you to fetch changes up to 0cf1a28963b57305398328250b02625043b5e8c2:

  ARM: vexpress: fix device_node reference leak in tc2_pm_init() (2026-11-25 09:36:51 +0000)

----------------------------------------------------------------
ARM: vexpress: Updates for v7.5

A collection of devicetree cleanups, schema alignments, and platform fixes
for Arm Versatile Express and related legacy Arm reference platforms:

- Device tree schema and binding updates:
  - Adds the "mcc" child node to the vexpress-sysreg binding and relocate
    the "arm,vexpress,config-bus" node from simple-bus under the sysreg node.
  - Drops ineffective "maxItems: 1" constraints on scalar label properties
    in the vexpress-config schema.

- Device tree cleanups:
  - Moves non-MMIO devices (regulators, LEDs, and PMU) out of simple-bus
    nodes to the root/top level.
  - Standardizes node names and unit-address formatting across Versatile
    Express, RealView, Integrator, MPS2, and Versatile boards.
  - Adds missing "#dma-cells" to DMA controller nodes on Versatile and
    Versatile Express.
  - Drops invalid "arm,cortex-a9-gic" fallback compatible from the
    Cortex-A15 GIC on TC1.

- Platform driver fixes:
  - Fix an unmapped I/O memory leak in vexpress SMP preparation by
    saving the mapped SCU pointer and releasing it with iounmap().
  - Fix an early device_node reference leak in tc2_pm_init() using
    __free(device_node).

----------------------------------------------------------------
Rob Herring (Arm) (7):
      dt-bindings: arm: vexpress-sysreg: Add "mcc" child node
      ARM: dts: arm/vexpress: Move "arm,vexpress,config-bus" node into sysreg node
      ARM: dts: arm/vexpress-v2m: Move regulator and led nodes out of bus
      ARM: dts: arm: Use standard node names
      ARM: dts: arm: Add missing "#dma-cells"
      ARM: dts: arm/vexpress: Fix Cortex-A15 GIC compatibles
      ARM: dts: arm-realview-eb-mp: Move "pmu" node to top-level

Sudeep Holla (2):
      dt-bindings: arm: vexpress-config: Drop ineffective label limits
      ARM: vexpress: fix iounmap missing after of_iomap in SMP prepare

Yuho Choi (1):
      ARM: vexpress: fix device_node reference leak in tc2_pm_init()

 .../devicetree/bindings/arm/vexpress-config.yaml   |  15 +-
 .../devicetree/bindings/arm/vexpress-sysreg.yaml   |   8 +
 arch/arm/boot/dts/arm/arm-realview-eb-mp.dtsi      |  20 +-
 arch/arm/boot/dts/arm/arm-realview-eb.dtsi         |   8 +-
 arch/arm/boot/dts/arm/arm-realview-pb1176.dts      |   8 +-
 arch/arm/boot/dts/arm/arm-realview-pb11mp.dts      |   6 +-
 arch/arm/boot/dts/arm/arm-realview-pbx.dtsi        |  10 +-
 arch/arm/boot/dts/arm/integrator.dtsi              |   2 +-
 arch/arm/boot/dts/arm/integratorap-im-pd1.dts      |   2 +-
 arch/arm/boot/dts/arm/integratorap.dts             |   2 +-
 arch/arm/boot/dts/arm/integratorcp.dts             |   4 +-
 arch/arm/boot/dts/arm/mps2-an385.dts               |   2 +-
 arch/arm/boot/dts/arm/mps2-an399.dts               |   2 +-
 arch/arm/boot/dts/arm/mps2.dtsi                    |   4 +-
 arch/arm/boot/dts/arm/versatile-ab.dts             |  11 +-
 arch/arm/boot/dts/arm/versatile-pb.dts             |   4 +-
 arch/arm/boot/dts/arm/vexpress-v2m-rs1.dtsi        | 146 +++++-----
 arch/arm/boot/dts/arm/vexpress-v2m.dtsi            | 322 ++++++++++-----------
 arch/arm/boot/dts/arm/vexpress-v2p-ca15-tc1.dts    |   9 +-
 arch/arm/boot/dts/arm/vexpress-v2p-ca15_a7.dts     |   9 +-
 arch/arm/boot/dts/arm/vexpress-v2p-ca5s.dts        |   4 +-
 arch/arm/boot/dts/arm/vexpress-v2p-ca9.dts         |   2 +-
 arch/arm/mach-versatile/platsmp-vexpress.c         |  10 +-
 arch/arm/mach-versatile/tc2_pm.c                   |   6 +-
 24 files changed, 314 insertions(+), 302 deletions(-)

