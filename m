Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF82F606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 01:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bl1Kmol5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7+VeqwA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=I2mBzZfvdq8cEvPiVcgxr00FeoEc8XkH7XREmIS49nk=; b=Bl1Kmol5YVSxPChl3W9srxADt4
	sZUW45CUDCbZhpy4ncyqqFBxhbE4DqscpxaCIx9ZBq5i11lSyZq5kshnEHhPzazrwvaq+5q2vXu4k
	wB2NkFcLdi8INyKGtlnEyOCN5TUzHLev4LDAINCr2JP/WL1zGfii+iFVw6yT7Eclvh9TDcA12Xauq
	NH22DKmrd9N8DrDlWKbkmQ8gDVfPi6L79lx4fzD6mblXYM4AQbQ2hZUAn8HP+xJu4ikPwzKayZzDU
	tx8otRZDgbWZh9fgCi7Joq1sSWPiCcG7VI3JpvixnRo3t6rkaLvf9xPL3W6EyQNQ19zO/CDpj/JRT
	8KGZrk9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xej5V-00000003sFv-28pN;
	Sat, 19 Dec 2026 01:18:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xej5A-00000003sDL-1T0R;
	Sat, 19 Dec 2026 01:17:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6331E41220;
	Sat, 19 Dec 2026 01:17:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797643075;
	b=w1o3nXCCUFSZeEyjqW4F4Afggq2Lt3H5+iewQ8DZWnT/OMMmkO/PEcUaWLc+4MQTgiYd
	 yRBpgm8iiC6SbW+fwl5BimGPnenR1ZjfXV/XV5Kavq5JXPs/eSS+n1IKwuCz7Gp2jaKCp
	 OuLBPWdWDgFdD7ckaYBeBxZ9qB9ZrSVjX1hITtAviMj/4pHCSHsrZZavrSII7fB/+1fKD
	 MsIOVsbxvH5uNjWTJfIaQ6jEY3zt+UmByin1LLVhhQtVE+6FU7GbsrMoAV2yM2fGTWSpI
	 5ID55wXL0oKr5J6VKbC7pf80Ouu5DL5v7Edq0Br7u9ywyW0kIUXc9J4Trm5cAPSaLCg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797643075;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=I2mBzZfvdq8cEvPiVcgxr00FeoEc8XkH7XREmIS49nk=;
	b=AFDQMtDuIpYJgGNLrKYQmE9suo7ZnAZebtDuv1RvygEy4BusyUc/15p09wrh4dgtCuQS
	 LierEnKkUZ2hL6kumZcK7SKCDyz03vAaiSFLiGE6y9uXsludN/pjeI4apeDv8C5P+ym92
	 Q8j3L3pyhRpMx+qQD2GloRWsDNqC/Gqdtl3yYvEZHnZ/fzCcC+yUXK1e7Dms745LVN6ZD
	 sSR3HM0UYFEEmpXLg8q1ZGFerlEAwvOcI3JdClBRmUn1rdE5sEYFvWdPX2jcmpTT0xCX0
	 YrqEm4yWCmtV5/7EKr76AdaRQqOOR84Otj4Lk+kJlkcpu5ZOJsUKDKE4GXnCeTlC6ow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B05231F000D9;
	Sat, 19 Dec 2026 01:17:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797643075;
	bh=I2mBzZfvdq8cEvPiVcgxr00FeoEc8XkH7XREmIS49nk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=X7+VeqwAFRDAhRDnzFHifPF/gTcxt3YsBys+5APNT0nKhHaVGcGBjmkg5bU7nORSP
	 Pc4FkxllVDuhu7gAvxlmUj8ea+Hg6I6sAkH3nRoIYQ8VgOLrXK4LSiG6UcUnrNp5pj
	 tecVuqqMBtPIzyas6vpW5jNbn0HCjVP5/+9UCFMComKPatYFsZQojhqR2vzKazSfEW
	 ephPtqqTYMCU3qmZI8uHtKPn26bEVtEiJaWTLgKSyI7NPQuqSQ1MheGxdIykWbdFmv
	 nPkkRHDXIynxGEN0YiGACC66Rd5DFMwX2OAy6CtsnjlgdsKZsnQjdMjwafWUW0pFkY
	 54zjUnZqzhRxQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 43AFD5564D;
	Sat, 19 Dec 2026 01:17:54 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Subject: [PATCH v3 0/2] PCI: meson: Add system suspend/resume support
Date: Sat, 19 Dec 2026 01:17:49 +0000
Message-Id: <20261219-b4-pci-meson-suspend-v3-0-f4496cfb7be6@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XNQQ6CMBCF4auQrh3TaQtYV97DuCh0lEkUSKuNh
 nB3CwtdGZf/S+abSUQKTFHsi0kEShx56HPoTSHazvUXAva5hZKqQkQDjYGxZbhRHHqIjzhS70H
 J2u5c3VhbViKfjoHO/FzZ4yl3x/E+hNf6JeGy/gETgoSGtJfGodbSHNil7TWJRUvqKyjEH4LKQ
 uvN2UljS6PlR5jn+Q0FaM9d9wAAAA==
X-Change-ID: 20261114-b4-pci-meson-suspend-20798a7b9956
To: Yue Wang <yue.wang@Amlogic.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Andrew Murray <amurray@thegoodpenguin.co.uk>
Cc: linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Lucas Tanure <tanure@linux.com>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3414; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=m58dDe77DO1Aasyz9YzsDFxykEE7/ylkmQxHWo1mW4M=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNmqtx2ObA7s1UyX3v1/Zc9J/qmy/+JvH69U9vwufv7l0
 9eMMYpPO0pZGMS4GGTFFFkmHNK4lbHk6l9/D/MHMHNYmUCGMHBxCsBEeGczMhxgC2oM+1mRsSFh
 Xc0nZr6DCnlnzS2O8d7aXXBB8qxL2HJGhmdMp3YxJ/DZtUmFKp4uUfry9VzVsgVsvEt/R7387XT
 nJDcA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: iav@iav.lv
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On SM1 the PCIe controller loses power in system suspend and the driver
has no PM callbacks, so the first config access after resume hangs the
CPU; on ODROID-HC4 s2idle never returns.

Patch 1 moves the PHY power-on and the PHY and controller reset into the
host .init callback and adds a .deinit.  Patch 2 adds noirq
suspend/resume and hibernation callbacks through the DWC helpers.

Tested on ODROID-HC4 (SM1, ASM1061 SATA with an SSD behind the port) on
pci/next 42afe1f0e302 with this series, ASPM at its defaults (L1 on the
Root Port, L0s and L1 on the ASM1061):

  s2idle            10/10
  suspend-to-RAM    30/30 (woken by the VRTC alarm, patched BL301)
  hibernation       10/10 (/sys/power/disk = reboot)

After each cycle the link was back at Gen2 x1 and 64 MiB read from the
SSD.  There was no L2 entry timeout in the log.  The driver was built
in, so it was bound in the kernel that loads the hibernation image; I
have not tested it as a module loaded later.

The test kernel also had:
- N_FTS of the Root Port raised to 255, not posted yet: with the default
  44 the link to the ASM1061 drops after some driver rebinds and resumes
  when L0s and L1 are on, independent of this series
- the RTC interrupt in the HC4 DT and a gpio-shared-proxy fix
- three fixes for hibernation that are not merged yet, for
  irqchip/meson-gpio, meson_uart and the RTL8211F PHY

Not tested on G12A, G12B or AXG.  On AXG both ports share one PHY and
its reset, so .init of one port resets the PHY under the other.  Probe
already does that; resume now repeats it.

Yue, can you confirm that bit 12 of PCIE_CFG0 is apps_pm_xmt_turnoff on
AXG too?

Lucas, patch 2 changed, so I have not carried your Tested-by.  Could you
run v3 on the T7?

Signed-off-by: Igor Velkov <iav@iav.lv>
---
Changes in v3:
- Rebase on pci/next 42afe1f0e302, which removed meson_set_max_payload()
- Set broken_l1ss_resume together with suspend_poweroff, so that nvme
  does not stay in D0 when the link goes down (Sashiko)
- Add a freeze_noirq callback that passes force = true, so that
  restore_noirq programs the controller without a PM domain too
  (Sashiko)
- Read PCIE_CFG0 back between the two writes of the PME_Turn_Off pulse
  (Sashiko)
- Set suspend_poweroff from dev->pm_domain instead of the DT property
  (Sashiko)
- Test with ASPM on, and test hibernation
- Link to v2: https://lore.kernel.org/r/20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv

Changes in v2:
- Rebase on pci/next, which has "PCI: dwc: Skip suspend if the
  'pci->suspended' flag is set"; drop the powered flag (Mani)
- Drop the power-domains check from the PM callbacks; it now only sets
  suspend_poweroff (Mani)
- Pass force = false to dw_pcie_suspend_noirq() and return int from
  .pme_turn_off, as pci/next expects
- Add a Fixes tag to patch 2
- Link to v1: https://lore.kernel.org/r/20261114-b4-pci-meson-suspend-v1-0-be3d04a13304@iav.lv

---
Igor Velkov (2):
      PCI: meson: Power the PHY on and reset the controller in host .init
      PCI: meson: Add system suspend/resume support

 drivers/pci/controller/dwc/pci-meson.c | 111 +++++++++++++++++++++++++++------
 1 file changed, 92 insertions(+), 19 deletions(-)
---
base-commit: 42afe1f0e3020f9235be74e308c649a25470ac51
change-id: 20261114-b4-pci-meson-suspend-20798a7b9956

Best regards,
-- 
Igor Velkov <iav@iav.lv>



