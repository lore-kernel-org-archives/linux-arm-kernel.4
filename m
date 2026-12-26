Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0105E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 00:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hzlNwj+b;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=co9XcLeK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Gj6SeFKbSAaoTZ+I/0d+nMPsG1Jib210mvFA2LlaqMA=; b=hzlNwj+btFIh++QHFCJvzoQ+Jk
	ZO7SPgdN2Xkx5YO28Nt0AlI0tpIAM6J03wC8aT3Xm5V1LoKXNbMps6eNGeCA18W12eiV1UmWTzCNE
	ivJvMN0kACiLl/Cll+D9GJAH9mxYb1HbBxYx28D/FHw6EsvkXn0APAQTVWqt1q9z1QhIsya/bW/Dm
	sWk82EWDdolTnZ5warJgAjDw1co442KWHFOlqYLPXDgZZLmIc4stae5ApJFiCd1LeEziCjlqDCg6k
	pZWL9sCtQ+SyOSio1JqO9QO4dOOLjFHndfWHekCxGlweb20ioQcSX5uAutL4OZd4Qj3iNIYuhxAwR
	9Jrkj6nQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFi6-0000000Gri9-2rTR;
	Sat, 26 Dec 2026 00:32:34 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFi3-0000000GrfY-2NuL
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 00:32:33 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c56b64846dbso702867066b.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 16:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245149; x=1798849949; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gj6SeFKbSAaoTZ+I/0d+nMPsG1Jib210mvFA2LlaqMA=;
        b=co9XcLeKcP8kxCU3EeLMKkFePM25wF5fXsXsM3QBPlDzWj8jZrY4799qJwlfB6e5fy
         Imnq/TJS3KsRAUY64jyAP3lhj/RRyvjUG+DICrWrIEc41EcRNjtg3w25bfyskFNhroQ+
         o2NKDCPrEwzq0f2qYVsX5y6rM+lb3LK+YbKRWgsWrHjRBVU2kOP5m1so64bIhXC5t+gi
         2LPDZYK+X0F6+LnWUHVcuaWAuRVVa/FeoF+VWFQNLSWujvKKUbTGJ++KzBxccBDGp0K3
         deby0BWL/Aa6VFd8Ml/6WaRPUWNBLUUNRZhYUmvaTb9l4GIKSjSSHPhf//12Dd+TUFP7
         Sbrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245149; x=1798849949;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gj6SeFKbSAaoTZ+I/0d+nMPsG1Jib210mvFA2LlaqMA=;
        b=JVEEG/qOndIamQ0oOgXGQhbQddB6oPLKYf4bJxKv9Es/Q/4Q1igJtHj3TgHZhyQN7Z
         NlrQcP9MHNTAV67dLyHdD74cDj6gPTVShi+pyfs7/gmTpH6/+U1WuV7Le+gi3BQwGmbW
         79gRSYUQYLBlsJEQP39xvmgF1nWtPF/Rt0/vzd7zTDEOzCojRja6Sl+6sD26AKLvD66m
         pX9QyxtIKHiS+5INSPogbrsVFIRw8Gzm+YLfopADJbWRsY4bwYVggMOZBpq+VDCh05bR
         bX0lVHXyu99wXiumnSBzHFzsVdkKbeD4qo7+RUYAY4muR9RAK3dEaid8V5YxQcpp7Wog
         Bjhg==
X-Forwarded-Encrypted: i=1; AL+hErEyH/dh4rwy9P2QTYjK2d4on6odxIiJ3jcSwV+uB7t0NJnmei83A6p+6ZEwcDOQd8qvYFj9wAyx89bjauUrFVxM@lists.infradead.org
X-Gm-Message-State: AB4q+uHwNWvLAzEmN3sZ8EuukVI9H+VygL4Y0JF93ZIKgkjQ8eVA8h4Y
	cIaaLwXlnHoANL3nj5WVi7ZhJUabDzzpEgLdnOABjI+21NGTW/cDewA1
X-Gm-Gg: AZFdTZe6qCcKmUe7H53JA6nN7deTUSZMHLErer3gzZ0Zgj8S1M2gfqk1JaHK1xaP/9D
	lkPge+cWiy8pQ5AnuT4uPpTEDxmpDN3i47NJ74rhl+CMJSTc/soKVL98sbWLuk5D7h1jUMGwqFQ
	vuhL2nsZi7CuuMt/dZ9SBWH8fr9/1AB3ryrVp3rhy7ZrEHLcjTWEhGxxMRVe9SC1+g5Ktoez3Z5
	X2in+mOQvssNAk0Ak0Wo/gcuUJMXag6yCquFObcpQ2328e2rrPt9njSuQn/mE6yzeGoAy08di13
	ljlaGpXZ+6LNzGvL/mF9qORHSQdFgUNMZjkOc303WkWgkyv/Z08cfcCYzMomrkheb3LUvhrfL6m
	V3DWWfBEG84hlbVoX+UwkGavuOiPvw9kQ5kyR84nLHy5Nvzxb23ApmsUP7rLSz86Uex/VX6h1CM
	d4W+jF4fZ/JMiYS9FDRdbVA7Y3oDIp99PZOeCFqcaiPm0ZSPPOcqlv/TZaC/vK2UlV7pR3F4E3Y
	LGxe3/UV8VcIvtpBtrwZ6kV7j2ioeyO6dG4tj+zzNf401qbq6streqsTTseYiwNjPuo6Azx7Ow4
	Sx7Z3Eb9/VgQImJHG7WD1AEBiBVYWsjPzuJAoUHV5G4mUFp7AjuDoCMhyDRLkaC9BNPFaqafQkz
	Z
X-Received: by 2002:a17:907:d0b:b0:c56:387:ad01 with SMTP id a640c23a62f3a-c59e12bf5e1mr834379066b.12.1798245149024;
        Fri, 25 Dec 2026 16:32:29 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36dba61c4sm3414853a12.10.2026.12.25.16.32.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:32:28 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Jim Quinlan <jim2101024@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Anatoliy Shulika <shulikaa@icloud.com>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-pci@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 0/2] PCI: brcmstb: Make DMA and MSIs work on BCM4908
Date: Sat, 26 Dec 2026 01:32:24 +0100
Message-ID: <20261226003226.2560732-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_163231_619507_C5E49482 
X-CRM114-Status: GOOD (  22.56  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver has supported BCM4908 since commit 0cdfaceb9889 ("PCI: brcmstb:
support BCM4908 with external PERST# signal controller"). The link comes
up and the card behind it is found, but the card cannot use DMA and its
MSIs do not reach the CPU. Each of the two patches fixes one of these.

Jim, patch 1 changes the same condition as patch 13 of your series [1].
Your patch writes the UBUS remap registers only for the SoCs that use
brcm_pcie_get_ib_wins(). BCM4908 does not use it there, so it would have
to be added. I can rebase on your next version.

Tested on a TP-Link Archer AX6000 v1, which has a BCM43684 Wi-Fi card on
two of its three PCIe cores:

- Without the patches, the firmware of the cards does not answer the
  driver. The MSI of each card is latched in the MSI block and pending in
  CPU_INTR1, where it is masked.
- With patch 1 only, there is still no interrupt.
- With patch 2 only, the interrupts arrive, but the firmware reads
  0xdeaddead instead of the messages of the driver. Of three such runs,
  two ended in a reboot. The console of one of them shows a synchronous
  external abort when brcmfmac reads the memory of the card after the
  failed start.
- With both patches, both cards start within a second, a scan on the
  2.4 GHz card works and the interrupt counters go up. Unloading and
  loading the PCIe driver works, too.

These runs used the current MAX_BURST_SIZE of 2, which patch 11 of the
same series calls illegal on this chip. With 0, as in that patch, both
cards start and the scan works, too.

The test kernel was OpenWrt's 6.18.67 with my PCIe nodes, with the
pcie-brcmstb.c of pci/next and with brcmfmac from my BCM43684 RFC [2]. It
also has a change to bcm-pmb that I have not sent yet. On 6.12 without
that change, 1 of 23 boots died at the first register read of a PCIe
controller. On pci/next itself, the two patches are only build-tested.

There are no PCIe nodes in bcm4908.dtsi yet, so nothing changes for the
boards in the tree, and I have not added Fixes tags. I am going to send
the nodes separately, with a reg of 0xa000 bytes: CPU_INTR1 is at 0x9400,
and the example in the binding ends at 0x9310.

An OpenWrt pull request for the TP-Link Archer C2300 v1, which has the
smaller BCM4906, does the same two things and unmasks INTx, too [3]. We
found them independently of each other. I have added its author, Anatoliy
Shulika, to Cc.

One question about patch 2: CPU_INTR1 has the register layout that
irq-brcmstb-l2 knows as brcm,bcm7271-l2-intc, so it could also be an
interrupt controller of its own in the device tree. Then INTx could work,
too, and the interrupt-map that the binding requires would have a target.
I have put the one write into the PCIe driver because CPU_INTR1 is part of
the PCIe core and is reset together with it. Please tell me if you prefer
the other way.

[1] https://lore.kernel.org/linux-pci/20260911233541.1650895-1-james.quinlan@broadcom.com/
[2] https://lore.kernel.org/linux-wireless/20261222160816.946121-1-kudzo51@gmail.com/
[3] https://github.com/openwrt/openwrt/pull/24902

Kordian Chmielewski (2):
  PCI: brcmstb: Enable the inbound windows on BCM4908
  PCI: brcmstb: Unmask the MSIs in CPU_INTR1 on BCM4908

 drivers/pci/controller/pcie-brcmstb.c | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)


base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.98.0


