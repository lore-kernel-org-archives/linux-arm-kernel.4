Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1489606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 05:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i/uRBhHK;
	dkim=pass (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=jtSZiZj8;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=n0SC0rEm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Date:Content-Transfer-Encoding:Message-ID:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JfVEII/U59/3WKcdDmuWT1Vhnth/F1O6gva5Xwrzom8=; b=i/uRBhHK7/czG/hH0zp2RklmXK
	tdXMzgJHLmCTUcO7kLGfOuChY906Yjmg7L3XTCZZ1g4oBtdRgZF0a5FIT1VDGcZ21qijewZST/43U
	3af10SKLvBNaF29GkFLkZrEfkByfDbxNlgYaBu1KNqwBk+VaKE5CKTbcnS+4ZjAbKl6AYlkFu7qj3
	SEglq2R9vsNLiwINn+YndLH0DZCbMoEoTL57nI3NwDIk8pfyB020NKgkMV2oqTz2QiroBvSSB/86n
	t2F9bCrQ7LiwQ3nw9p1rFo9M40BsgPn90psJbG0cH+Lw8+Zhi8P+M/tPkQHEQNZixwn9bz58BavBt
	YXWS8E8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtLH-0000000HLG0-3bbq;
	Fri, 11 Dec 2026 05:38:51 +0000
Received: from a48-51.smtp-out.amazonses.com ([54.240.48.51])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtLF-0000000HLFO-0HuR;
	Fri, 11 Dec 2026 05:38:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1796967527;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=NEadQoifJT7RE0fF+bPJGFonAU4ANp3gs5dTS6d47Q4=;
	b=jtSZiZj8sOex4wB/ln4hxrJTH5CvR4bB6plsj5vY2hDby+83uqSh7TucFWC1lICU
	hVo3wYHjKLwExXT94VNPnobYOuwzZkPIGhjF4TspNTru5wujcvT8G6cO3cx6XOzFRx9
	sdGYCg4btPYpt7VQDvo/43NS+oR6q56aoJ66eLiM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796967527;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=NEadQoifJT7RE0fF+bPJGFonAU4ANp3gs5dTS6d47Q4=;
	b=n0SC0rEmLmLfMAJz6kISRUYVJX51vQiDW16yt04bbXfURM7bBTyiuiTEisoYkbCP
	qE/EJrcQj8zqnRqTMJpa6eyax1oX0CSnmbOdquQoFTyql6iiukEOU+5c3tEQBPLckF4
	N+9+RF//msabb5WpK+DKkyGqRrN7ozj9IqRNiAbM=
X-Mailer: git-send-email 2.56.1.windows.2
From: Aethersailor <me@asailor.org>
To: heiko@sntech.de, devicetree@vger.kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] arm64: dts: rockchip: Add NLnet XiGuaPi V3
Message-ID: <010001a2639c7236-3ae4d8cc-1534-4f3f-b19d-a0ef3c4232f1-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Fri, 11 Dec 2026 05:38:46 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.11-54.240.48.51
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_213849_194397_BD869395 
X-CRM114-Status: UNSURE (   8.37  )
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

Add support for the NLnet XiGuaPi V3, an RK3568 board with eMMC,
microSD, two RTL8211F Gigabit Ethernet PHYs, HDMI and a PWM fan.
The series registers the vendor prefix and board compatible, then
adapts KCrO's earlier board support for mainline.

Changes since v1, all in=
 patch 3, following review by Sashiko:

- Mark the PCIe reference-clock =
supply, vcc3v3_pi6c, as both
  regulator-boot-on and regulator-always-on. =
The three supplies
  sharing GPIO0_D4 now request the same initial enable =
state.
- Enable i2s0_8ch, the CPU DAI referenced by the HDMI sound card.
- Replace regulator-always-on with regulator-boot-on on vcc3v3_sd.
  This keeps card power on at probe and allows the MMC core to
  power-cycle the card during recovery.

The bindings and compiled DTB =
passed schema validation. The existing
U-Boot loaded Linux v7.4-rc6 and the=
 v2 DTB from microSD into an
initramfs. The card ran in 4-bit SD High Speed=
 mode at 50 MHz and
3.3 V. The DTB read from the read-only card matched the=
 build hash.
UHS-I voltage-switch recovery remains untested.

All three shared-enable regulators reported enabled, and the deferred
probe list was empty. The PCIe MT7925 bound to mt7925e and registered
wlan0. The USB modem bound to rndis_host. The Ethernet port used for
the retest negotiated 1 Gbit/s full duplex and served an HTTP status page.
The eMMC negotiated 8-bit HS200 at 200 MHz and 1.8 V, and a 4 KiB read
succeeded with the block device set read-only. In a separate test, the
board owner reported a successful cold boot of Linux v7.4-rc6 from
eMMC with this v2 DTB and the microSD card removed.

The RK3568 HDMI sound card registered with fe400000.i2s as its CPU
DAI. On a second run with the same kernel and DTB, aplay played
48 kHz, 16-bit stereo PCM. The hardware pointer advanced throughout
seven consecutive RUNNING samples. The listener heard all three
segments: a low tone, a higher tone and the two tones together.

Codex assisted with the bindings, DTS changes, patch text and test
data collection.

  dt-bindings: vendor-prefixes: Add NLnet
  dt-bindings: arm: rockchip: Add NLnet XiGuaPi V3
  arm64: dts: rockchip: =
Add NLnet XiGuaPi V3

Link to v1: https://lists.infradead.=
org/pipermail/linux-rockchip/2026-December/082419.html
base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f

