Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D62606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 23:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eeF3/omK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hiH89O86
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NOZI56aJ0LweIVRNO0SbCsYqYIYvO6MeX9mBTS1opas=; b=eeF3/omKZXF0IrYdNBl9T8F0qg
	KHmXkCw6n+8sOXIGkivDd+Oh2gy/iyuwnlIoFLhEKTxYwF3lSdKpAgUxE07YLVMr20/BvsQ8DsH2z
	axvwhTZ3nY8oBW1vNIV+0toyPvKK+o+kQZUc4RSW/F5qAvG0/y/N5TEsZijrNR8gUJBb1tIAk7SzP
	F69Iz5081oU8cEbWaISbyl+CkGGnsM6ppK5sS/xNKLIhMDpvQ/zR/45Jrp9jD13PUeNpzFtPatkOT
	+fxrD1HjcIST9AlDIQesB06i23N9TTqXT85/hWT7WochOfYj1nKxaH2vBJL7CZy+uvAom8TXr5Ztb
	s6kcA9pQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnld-0000000GrzU-1xSo;
	Thu, 10 Dec 2026 23:41:41 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnla-0000000Gryb-2oba
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 23:41:40 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-33fb4680717so610415eec.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946097; x=1797550897; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NOZI56aJ0LweIVRNO0SbCsYqYIYvO6MeX9mBTS1opas=;
        b=hiH89O86kWH6cm9kCx7bAMmRX0+8tvKFuFR3IadIZ9jyBONcRpwLqjn+wjraYwVAAO
         Vmdx7Rp75Hd0B+466/o4ThfXdrK0p0LwkXHRyG2LTGBevyFP1KFg8jM2HZ35+Vgcv+Mg
         6p0LnzeTV9iWGIaIAQ77SvgH5rKkbW7Li/VtdyijaARRmNxDKskL1E6vrRzWyStrdZPc
         EtkM+GponyTEFJ56wMYkXL7s0yQufBqwNx3sez+SR7wENMbQ2GBLOZCYawAnjfZrOGFx
         IjQMB6vLiW+60z5OGhuo0XvO+QkMSNTPO+P486sX50ED7cVAZh5H5R2eEuQCagyq8SsO
         2Ksw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946097; x=1797550897;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NOZI56aJ0LweIVRNO0SbCsYqYIYvO6MeX9mBTS1opas=;
        b=dhc8C/jjmC1LwTJlHRPgbWotcX7rvBbUBjYD/eOej+l3kHVJau7hWj6O1eccByXF10
         wN0qtSXPuDGNJETDNg1YC8bpjqJbBUz3vvm8VfSJWShMN6jEsWjGlPeqfCzHZ0adFpyX
         2T6k3eYaTU9te2bCQ90lEqLIPVHcphjKdEHqBmceblOSHnsk+ZCF+20V3JEO2oV20ZOP
         ZeavGMSoCoN/etZXVSy2DEv7vD2pJnvXcMmI4Ynize+IrDlLQ7rv6cNjBQs/Fb/9pTYV
         CWV9soG+feC7qxM1zKQbKUAWKxIDRwTEsA5cSX/2ZtFI6vHk3stn2KuNN8oOTaKqPhdi
         h32Q==
X-Forwarded-Encrypted: i=1; AL+hErGzU8M+m95JdiSzUHIkZBomp1uKOnrFPXK316iHKbHlT9ScvNJbEu1QP8A4pMGknyxix3uwd6Rv5BbogUdxfPyt@lists.infradead.org
X-Gm-Message-State: AB4q+uEuvb+Lwu4lEElyBj0A7DIMcoEqrKwpXIVyQ7YhobdjXuRE4d65
	Gko9HW7aiKsqZXXP8z5pNVgZm0VKA+sLbEdrhOJ+6QQwqreTrUNhgwBt
X-Gm-Gg: AZFdTZdiLW/57vJ9NjEEfcxjaEmRJCSUUQjIOagQpz6SgmHOsDPgmhO4qI41U08U6Ke
	xqs+QowJem0ywFRCFfphpwblLHcZZh9GXLgVmpV7eM8H6QnMnm1GJVG0C6AzUzPWrTCxrWcZkXe
	JkLqFcd2qPuw+BQBMi8GJ+UAYCCYi4ud/DlHAPsZEkSaeiVHY2GYQORAdJ05a6TT5NvDNItNUd4
	fCAvegFezJMqXc/FPawPFdhbeywOh6ywPHtZn1vEJ6S3Ji/jQimxYd/vaD6oD8P3DPZlCwDvnXr
	jvZdWiMwUZtm2dWbTyOXEfKIJ7lGNs5uD+FapAnMvmBnGgvfb2ptjCBS8xAzMAV0uUl12LfNALh
	5zL0HpNK85hrICjRIRYPZ7zlqGT9/pgT1ARn5B8vmxDypdAejlAGxsprAkA/+7NWWq/G2yswHhe
	d6+/QVGmt4oAY7/TrFqGbR55J0AkxnJ5qfbHEOUqY61Scp0leMeImmfh/BIj2lae6D2HIePUsfg
	jTnlmDZkbHGVIWuXDkADZmPJMYN0h6vaWathyAjNwOiwpChw3sUxa1xaYBF7PJTK7pGUz4ry/Es
	ou79MtABQ5w9rGIBIYo1PUM5yLNYiYQy98yi1L7kdae18AwgTYI3mwtmuOw37WEQ2QfkiWfiGfo
	vDaoPfkRDm9UE9B8IgndAaXnb3WLOmvdKHmMv9XbAGiSDh/v/coyOW4/5+Kd59LYbuRls3Y3mUT
	6wNLxr6NKAAwUdUZ9cP3OgzFDDwe6E4+ujoREwjQ==
X-Received: by 2002:a05:7300:e619:b0:387:48ee:d9e with SMTP id 5a478bee46e88-389e35bb1b0mr761989eec.6.1796946096842;
        Thu, 10 Dec 2026 15:41:36 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46e4ba6sm1014192eec.23.2026.12.10.15.41.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:41:36 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Frank Li <Frank.Li@nxp.com>
Cc: Rob Herring <robh@kernel.org>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 0/3] PCI: mvebu: Reset Root Ports with PERST#
Date: Thu, 10 Dec 2026 15:41:19 -0800
Message-ID: <20261210234128.373447-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_154138_712644_2871A44A 
X-CRM114-Status: GOOD (  13.31  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some devices don't reset fully on the in-band hot reset that a bus reset
of a Root Port triggers: the Marvell 88W8864 and 88W8964 Wi-Fi chips
only return to their boot ROM on PERST# or power-on, so once their
firmware has run the driver can't be bound to them again until the board
is rebooted. Patch 3 implements reset_root_port() in pci-mvebu to pulse
PERST# on ports that have a reset GPIO, and keeps the hot reset on the
others.

Patch 1 fixes the core side: pcibios_reset_secondary_bus() restores the
Root Port's config space after reset_root_port() without saving it
first, so it restores the state saved at enumeration, with memory
decoding and bus mastering off. Patch 2 exports
pci_reset_secondary_bus() for pci-mvebu's fallback, as the driver can be
a module.

Tested on a Linksys WRT3200ACM (two 88W8964 radios): unbinding and
binding mwlwifi again reloads the firmware of either radio. That test
was on v1; the changes since are compile-tested only (arm,
mvebu_v7_defconfig with PCI_MVEBU=m, W=1).

Changes in v3:
- Patch 1: drop PCI_ROOT_PORT_RESET_FAILED and always save the Root
  Port's state before reset_root_port(). The flag only protected this
  path (PM suspend saves the state regardless), stayed set when the port
  recovered without another reset, and then made a later reset restore
  stale state, e.g. with AER interrupts disabled after aer_root_reset()
  (review).
- Patch 3: return 0 when the link doesn't come up after PERST#, like
  qcom and rockchip do, so that the Root Port's config space is still
  restored (an empty slot has no link either); the device's readiness is
  checked by pci_bridge_wait_for_secondary_bus(). Downgrade the message
  to dev_dbg() (review).
- v2: https://lore.kernel.org/linux-pci/20261206094043.971494-1-rosenp@gmail.com/

Changes in v2:
- Patch 1: don't save the Root Port's state again after a failed
  reset_root_port(), so a retry restores the state from before the
  failure instead of reset defaults, and doesn't read the config space
  of a controller left with its clocks off (review).
- New patch 2: export pci_reset_secondary_bus(), which pci-mvebu calls
  and which broke the PCI_MVEBU=m build (review).
- Patch 3: explain the state save/restore in the commit message.
- v1 of patch 1: https://lore.kernel.org/linux-pci/20261204060150.1239223-1-rosenp@gmail.com/
- v1 of patch 3: https://lore.kernel.org/linux-pci/20261204060752.1243189-1-rosenp@gmail.com/

Rosen Penev (3):
  PCI: Save Root Port state before resetting it with reset_root_port()
  PCI: Export pci_reset_secondary_bus()
  PCI: mvebu: Reset Root Ports with PERST#

 drivers/pci/controller/pci-mvebu.c | 59 +++++++++++++++++++++++++++---
 drivers/pci/pci.c                  |  7 ++++
 2 files changed, 60 insertions(+), 6 deletions(-)


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.56.1


