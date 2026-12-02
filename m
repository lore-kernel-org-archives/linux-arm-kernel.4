Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB6BB606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RFqseGN+;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=vhe0pbxc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ff0uyjgywuYxJRkv2G3+lj//vJB80DoueaPjIEdmeJo=; b=RFqseGN+5LZsib3CIr1+VoFcCX
	RLtlH7I6egEhBzoSc4OLd7GlJYwW1Wla31qZwyytm/iY2WhIF2Na4rTHEOYxY51nFcaOMcSosaXfm
	KUkEey0RVLWUwD9PilhEMb5ovpUUBpg0ADVyNv1uMzRyLEi9NWo8+6/3tViqB4RmPpVn7MqzTiV23
	Q34FsuOxPpwGgLEEv1IAKd01uxRl1KsCf88gmYoPY6jSnfeK/7o+XANsbGaa4vtt2a50VKDeM0muL
	yom5GYDR6OFg4AGQjpYMEXSDte2tYi0RSl3MyjtKerbl6wX9o9Lx6pEEoylrKHjQPYIdOfAkM8ejM
	qI74g2TA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhK5-0000000B6YD-1ABt;
	Wed, 02 Dec 2026 10:12:25 +0000
Received: from mail.tipi-net.de ([194.13.80.246])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhJy-0000000B6KO-1oJA;
	Wed, 02 Dec 2026 10:12:22 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D6206A50D1;
	Wed, 02 Dec 2026 11:12:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796206329; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=ff0uyjgywuYxJRkv2G3+lj//vJB80DoueaPjIEdmeJo=;
	b=vhe0pbxcgkn8AEdgkranvkPzT3dkko04USMP9pcR61BREZnXHCFy3oFLFS+Yet8aeKnWN8
	zqhAyGK3hIulsonNym0RCJ/q4ySQ+z7bwp8JfSYSBPmlgf2J98kCnaedcaAoYfiXvMuCtV
	L4O6fLnLbLwVKwm82ftEiwE2RiYttCurf3F/deCi39u7RJCoTxy4QBMDJXSnD1HbC74ALR
	M4RSIBYJQxb8v654L08DisoQ8pXpQe+6XsMPIbaq/k5WeEE16L85ruYhkrpvumFjEVpeu6
	PzV92NOEzcmPViVy6oJ3NL8BaIZmC+cyAqkQqxylT5xQRJyT1q/Q+EFymcAIlg==
From: Nicolai Buchwitz <nb@tipi-net.de>
Subject: [PATCH 0/3] irqchip/bcm2712-mip: Expose all 20 MIP1 outputs
Date: Wed, 02 Dec 2026 11:12:03 +0100
Message-Id: <20261202-nb-bcm2712-mip-msi-ranges-v1-0-eb3db393f2e2@tipi-net.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqEMBAEvyJzdsAEMeJXZA8mjjpComR0WQj+3
 bheGgq6KoFQZBLoigSRviy8hQyqLMAtQ5gJecwMutKNyoPBonVeG6XR845eGOPzEzQ11a5ph9Z
 QBdnfI038+7f7z8ty2pXc8QThum6mMKKyfQAAAA==
X-Change-ID: 20261202-nb-bcm2712-mip-msi-ranges-74e4c68a87e0
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Stanimir Varbanov <svarbanov@suse.de>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Jonathan Bell <jonathan@raspberrypi.com>, Stefan Wahren <wahrenst@gmx.net>, 
 Nicolai Buchwitz <nb@tipi-net.de>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021219_006437_3CAD1758 
X-CRM114-Status: GOOD (  12.66  )
X-Spam-Score: -2.1 (--)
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series makes all 20 outputs of MIP1 (the MSI controller of BCM2712's
pcie1) usable. Previously it was limited to only 8 of them.

The remaining outputs are routed to GIC SPIs which are not contiguous, so
a single msi-ranges entry can't describe them. Jonathan from Raspberry Pi
checked the mapping against the Broadcom documentation they have and
confirmed my measurements [1]. The mapping applies to all revisions of
BCM2712, as every rpi-eeprom release for Pi 5 sets the enable bit on C1
and D0 has it hardwired [1].

Patch 1 extends the binding to allow multiple msi-ranges entries, patch 2
adds support for them to the driver and patch 3 adds the missing outputs
to bcm2712.dtsi. DTs with a single range keep working as before. The
series is based on tip irq/drivers, as it depends on e5cd48011ba4
("irqchip/bcm2712-mip: Fix multi-MSI allocation for non-power-of-two
counts").

Please let me know how the patches should ideally be routed. I guess
Florian will take the DTS patch through the Broadcom tree and the other
two will go through the irq tree?

An earlier version of this patchset has already been merged in the
Raspberry Pi downstream kernel [2] and was also tested there. Additionally
I've tested the series on a Revolution Pi Connect 5 (CM5), which has three
LAN7430 (6 MSI-X vectors each) behind a Diodes PCIe switch. With DPC
enabled the switch ports take another 6 outputs. Vectors per NIC:

                  8 outputs         20 outputs
  --------------------------------------------
  without DPC     6, 2, INTx        6, 6, 6
  with DPC        2, INTx, INTx     6, 6, 2

As the RC MSI interrupt can't be pinned to a certain core, more MIP outputs
are beneficial for our industrial Ethernet applications. Multiple NVMe
drives or custom FPGA designs [3] would benefit from these changes as well.

[1] https://github.com/raspberrypi/linux/pull/7729#issuecomment-6581536952
    https://github.com/raspberrypi/linux/pull/7729#issuecomment-6581999696
[2] https://github.com/raspberrypi/linux/pull/7729
[3] https://forums.raspberrypi.com/viewtopic.php?t=398134

Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
---
Nicolai Buchwitz (3):
      dt-bindings: interrupt-controller: brcm,bcm2712-msix: Allow multiple ranges
      irqchip/bcm2712-mip: Support multiple MSI ranges
      arm64: dts: broadcom: bcm2712: Expose all 20 MIP1 outputs

 .../interrupt-controller/brcm,bcm2712-msix.yaml    |  16 +++-
 arch/arm64/boot/dts/broadcom/bcm2712.dtsi          |  13 ++-
 drivers/irqchip/irq-bcm2712-mip.c                  | 105 ++++++++++++++-------
 3 files changed, 95 insertions(+), 39 deletions(-)
---
base-commit: 21f3995610426ef9c930b49b1e8e21eb771d8568
change-id: 20261202-nb-bcm2712-mip-msi-ranges-74e4c68a87e0

Best regards,
--  
Nicolai Buchwitz <nb@tipi-net.de>


