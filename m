Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70E29606A338
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 19:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rVBz1+M/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CP2ZIN1R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WhgSEm+IABiIaqRQjL8g6O3dZ1ljnqkTTwYp08fWaEU=; b=rVBz1+M/irg4ezTx5ZlPwr3jt5
	jHcjILLCDjbi1/8I0EV/1hn+D5DeTH8bQ2Gw7V7Dn3kPnfjRDelPC82Bww6kIyumFIHtGGyth6P3w
	HemzsieQlCUpvVnDnfk421MsFjHKA/QoqRxdWDNR/McKiTAvjsDjkKvmKFMjqVMXPgCwyPU5jiTe5
	/N632bY6UI7Xvp42ln0nD0wWgU5OA8KYcwtZirKwqvOshwA5PesR1nwGOcYUDW3sIKwN55jBizW9d
	mhVjcCJ8AsHMMxmrTflDotO/iI/jNOV4EPXvGoen9HaVn1jHFWaa1e39/1odKdM7zJwLmFl38wCs5
	8pLxC2nQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6Ql-00000001pQI-2xfI;
	Fri, 11 Dec 2026 19:37:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6Qj-00000001pPX-3cUL;
	Fri, 11 Dec 2026 19:37:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 605A04567F;
	Fri, 11 Dec 2026 19:37:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797017841;
	b=of46ed/gGJqByzod0clKziqlrOdr/3eKHQyNxiInKQooKfK/n8TCdKNSOHE3Dc5iZfua
	 GRAP/r/76VkXrduDSmHDWQTDaPZ9YyNo58uam4Z7aXWcAIqmAKkXmfa5i+srfJhq6fsDD
	 GimB+gUpyPDMvmU0Kr5sS7s9zlpI94zWppQkoKTW4tdZe06XJd+CLp+gbaO2N0nwURJe5
	 aGTSo9Ri+K/+ySMUzv4MlnKY13UN0F0DlcCbmclSrVwee609w9BOkfOSZX/I2Uy7u2Kr2
	 NBZf641IL2FjffBuHbnL+N2gJm+ZziUJTHh/QMmXsTpzstz3Jsd9gGfZqqUvbfij24w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797017841;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WhgSEm+IABiIaqRQjL8g6O3dZ1ljnqkTTwYp08fWaEU=;
	b=23izM4J2jlHxbH/nqiVSOsQBVvcvwagHRIByRKYs37yTNlA7JvSu3pBu+lAEv6+ZNH0t
	 OVQgBroKvYDdUbtYbGWRmoflXGRuAbtL6hI0zQnAVy5PfnNnP12d+RS+Vp+lT7bnf6CPo
	 2QyE5m0XiHo9GCc46zT80jptkVm40Sljfk1XRpfni939efSx8nuAwXVu1k8pIJxP+aPOH
	 uX3F3R91GKV+6E1+o/gSZA1PxMvMj1u4UFll0/fdZ9kl+8mTLGSRIqxgysnJlSndyDd9D
	 zF00OprMYlA10iSYTv+yMFwXROop9AM6+67jp+M6NfGmcIiMqGNbn7bwMtEUvX9/t3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF3291F01563;
	Fri, 11 Dec 2026 19:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017841;
	bh=WhgSEm+IABiIaqRQjL8g6O3dZ1ljnqkTTwYp08fWaEU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=CP2ZIN1R5pCUfcggex1iyx3uP6uE0sF85FDiaB6ZwFgulDFWgl5Owb32+W1M53Vkm
	 nLKatP6EPihwGfFP/gWDaopr78KCOVjwrSVLePmgnaE692l91Juk7lOjIGclrlorhi
	 BBgxKXYxBnQuTPMMY/dFE0UctznVFvLjvsT7XWHeJn4Wy/+2aksQtnpbDfL/CL2fbh
	 4KBcBmRFTSwbJh6KtbEWTon/g2NBFtAWxNQ4JIgoihlDDHRHWzK2TYyg7Vlco72shO
	 M6gkJE1sD2uBK6DN+AYXTbsBrKRGIMwj+T5PbamqTQbaLIPnRqQ2bWMLJF+UJHeOST
	 YxkZ750a08vBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 514CA529DB;
	Fri, 11 Dec 2026 19:37:20 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Subject: [PATCH v2 0/2] PCI: meson: Add system suspend/resume support
Date: Fri, 11 Dec 2026 19:37:15 +0000
Message-Id: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0Jm7Zi2VBBX3sOwaGGUSbQlHW00h
 LtbuYDL95L//gJCiUngVC2QKLNwDAXMroJhcuFGyGNhMMo0WmuL3uI8MD5IYkB5yUxhRKPa7uh
 a33WHBsp0TnTl95a99IUnlmdMn+0l65/9E8waFXqqR2Wdrmtlz+zy/p6hX9f1C2RwM0u1AAAA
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
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1982; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=AyASR3s1dPsgCRRYUUJjzBqHxUZA3uS+1RXyMdLxpIk=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNkyAe/mLAubHTGlVKR31ZejJqdjX+6Pn6NTkvAn8vKK+
 9NXO7Ye7ShlYRDjYpAVU2SZcEjjVsaSq3/9PcwfwMxhZQIZwsDFKQATubyMkeF70f+muekaLacO
 uXzatDJ40XKf1mSt+wteec+cvPr64XJvhv8xayKe+Av4bD1y0fGCB8Pp83aZwtprFm/+fWZxTmz
 lxxp+AA==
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On SM1 the PCIe controller loses power in system suspend and the driver
has no PM callbacks, so the first config access after resume hangs the
CPU; on ODROID-HC4 s2idle never returns.

Patch 1 moves the PHY power-on and the resets into the host .init
callback and adds a .deinit.  Patch 2 adds noirq suspend/resume through
the DWC helpers.

Tested on ODROID-HC4 (SM1, ASM1061 SATA with one disk behind the port)
on pci/next 403f34154288 with this series: 120 suspend-to-RAM and 10
s2idle cycles, the link back at Gen2 x1 after each and the disk
readable after all but one: once, a read right after resume got "LBA
out of range" from the SSD, and the next cycle was fine.  Suspend-to-RAM
woke on the VRTC alarm via a patched BL301; the stock firmware has no
timer wake on this board.

ASPM was disabled on the link.  With L0s and L1 enabled the link to the
ASM1061 drops after some resumes, with v1 of this series as well; I will
handle that separately.

Not tested on G12A, G12B or AXG.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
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

 drivers/pci/controller/dwc/pci-meson.c | 92 +++++++++++++++++++++++++++-------
 1 file changed, 73 insertions(+), 19 deletions(-)
---
base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
change-id: 20261114-b4-pci-meson-suspend-20798a7b9956

Best regards,
-- 
Igor Velkov <iav@iav.lv>



