Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B462D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 04:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2zSmNDqj;
	dkim=pass (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=EMe1K+2n;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=JasJ62WA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Date:Content-Transfer-Encoding:Message-ID:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IrxstbRDb9cMVKVT2e+Lc6AxCzk9ROUUGBhQft83l2w=; b=2zSmNDqjt3+WDmPy2pPyaWiTgb
	kU7mrCxB0noImGlloKoRlAY1OuRLRkcS2wZaI/wVw1xqBuEUIIFcQsr870qGTpWeK1iq9bS9sVh3g
	sFno9DjIHfbl8xnDaIeZ5VnIy03Bz02KfvIvErvEdqkl2Ida0O8FoywmBh3eh0yHOUcXZDP+KBc9o
	iZssjL0Mq10AaXsxStL0wCEFoBSwsJqOEOqTG2mViy4hY8dTpb1jCrvwc4iC5wMTVnO+mxUlM6ST3
	fsPNIi4T6gp+mTsqB/jRJodq1z7jKahz8micH/gAULOCpyDc7y25hsXo5E1HCQ1/LvXB3zNPUXnJ2
	JaRH1nNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsIP-0000000HGj6-3M45;
	Fri, 11 Dec 2026 04:31:49 +0000
Received: from a11-139.smtp-out.amazonses.com ([54.240.11.139])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsIN-0000000HGiN-1Trj;
	Fri, 11 Dec 2026 04:31:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1796963505;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=Ticu56Kdzpv1trLuqU/pyzG4Dl0E4JJOezONofwlfxI=;
	b=EMe1K+2n7hU98kg8Q6hOjPf35xxgAa/WWEp7RGwhe4xEzYoefQq9YXTTd8/DP5BY
	630Kdb2gZmf/4xW0nqyQz5KDRWsQ/j1cp67pNjNdZFOEdDg81WOzW3HKUDyHWshHUwy
	QbmSCewEZcJ1dItnVIhrKIHnw+YM2SitV7pJnhEM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796963505;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=Ticu56Kdzpv1trLuqU/pyzG4Dl0E4JJOezONofwlfxI=;
	b=JasJ62WAU/x/TZ7Mx7YcOEr43p7kHE2UE7rze6rySdashMr1Tqg/mNmMVkC/TRFN
	jpra0M37Vei4ZVwsGKq2l4+evZgV4ABrPihosceXgfdIgRRHEZhHuEfqCCH2W4tCO3v
	9j5Loa7JpXv4C68DfSRsD6Vb8Fx8vYp9zBCFcHC8=
X-Mailer: git-send-email 2.56.1.windows.2
From: Aethersailor <me@asailor.org>
To: heiko@sntech.de, devicetree@vger.kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] arm64: dts: rockchip: Add NLnet XiGuaPi V3
Message-ID: <010001a2635f1257-8c41961d-106e-416b-ad92-44090471db29-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Fri, 11 Dec 2026 04:31:44 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.11-54.240.11.139
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_203147_556032_E740AC6D 
X-CRM114-Status: UNSURE (   7.34  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the NLnet XiGuaPi V3, a Rockchip RK3568 board with
eMMC, a microSD slot, two RTL8211F Gigabit Ethernet PHYs and a PWM fan.

The first two patches register the vendor prefix and board compatible.
The third adapts KCrO's earlier board support for mainline. The carrier
schematic shows that the PCIe reference-clock, Wi-Fi and WWAN supplies
share an enable on GPIO0_D4. The DTS describes those supplies and adds
four fan cooling maps alongside the SoC's CPU cooling map.

The bindings and compiled DTB passed schema validation. Using the
existing U-Boot, the board booted Linux v7.4-rc6 from microSD into an
initramfs in two runs with the same DTB. Each Ethernet port negotiated
1 Gbit/s full duplex and served an HTTP status page when tested in turn.
Linux registered the ADC keys, four fan cooling bindings and a CPU
frequency cooling binding.

In the second run, with the shared GPIO proxy built in, all three
regulators reported enabled. The MT7925 PCIe device bound to mt7925e
and registered wlan0. The USB modem bound to rndis_host. The eMMC
negotiated 8-bit HS200 at 200 MHz and 1.8 V. A 4 KiB read succeeded
with the block device set read-only.

In a separate test, the board owner reported that Linux v7.4-rc6
cold-booted from eMMC with this DTB and the microSD card removed.

Codex assisted with the binding entries, the DTS adaptation, drafting
the patch text and collecting the validation results.

  dt-bindings: vendor-prefixes: Add NLnet
  dt-bindings: arm: rockchip: Add NLnet XiGuaPi V3
  arm64: dts: rockchip: Add NLnet XiGuaPi V3

base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f

