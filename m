Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245BF606A686
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oNVxr5IE;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=c+3lGf0r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jJVmd+NvgXJPT5Zgl+k0X9XkBQg/foUNIpcoMCY9KCQ=; b=oNVxr5IEX5+3of9zf+nnFauSg0
	8a7ePGHaqwkYKXkoQg3EeTL3LTqliOvDkaJuTY8fAVHFcR/Fk2XkvlnlGQapQnIhf5q3im5ndpso5
	+EZPoS9tfq4+GQ+3chgaCn8gMbNp3Nyj+o3svcFp84Ij9LvAHEH3ul0EZ6Kezfpydo4WaIBaJrqZj
	lrMvtbbfs0s5T82OX8w0tAjA7Cxdk3nviArVguqNufXjyEoSKtQ4BGQgnmNgXKnppcb2xhemzKRtr
	+mI0qGS7AAq64WWjVkjuRYTU+S061MsQbiS7HSYNO8UMa1rm8WZwtpsLWTqz61jKiySlIdxvhaeb7
	bJrHqaFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1zT-000000013Ax-0wxW;
	Fri, 11 Dec 2026 14:52:55 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1zR-000000013AJ-02si
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 14:52:54 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 309F91A1A4E;
	Fri, 11 Dec 2026 14:52:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F361060223;
	Fri, 11 Dec 2026 14:52:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A16A911ED014D;
	Fri, 11 Dec 2026 15:52:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797000766; h=from:subject:date:message-id:to:cc:mime-version:content-type;
	bh=jJVmd+NvgXJPT5Zgl+k0X9XkBQg/foUNIpcoMCY9KCQ=;
	b=c+3lGf0rQhhctBUdAMi6fWzqzDhJpBxW5+Z+y6LimnPFgCUkBSk1P9VYVvX/rrf73v8NRo
	RACIVN6CwYSyybFccc29NoYOlfSPZqzc6+RwF9xVy73dC3P1vlvJ2GjiKUzKpSjIVWV08r
	ZZg2U086YsxF1QJnhCXFTXkL/DniOgoJdi3ObzL+gbVsldop7EQxV6G9yC14OBeK9QWdKV
	KsWvwbS7q2wE4mkmP+dcBxvY+A2j3IxY2qXszjdfEgoeExLTUhu0fuqLWEQYz3KrlzoWB/
	9Yo2/sZIHePyyAN6aMKDZzPTkY0v/PPhdY2al+mD2jpIYtj4FBY0UKkjedDdiA==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: Arnd Bergmann <arnd@arndb.de>,  <arm@kernel.org>, soc@kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Sebastian Hesselbarth
 <sebastian.hesselbarth@gmail.com>, <linux-arm-kernel@lists.infradead.org>
Subject: [GIT PULL] ARM: mvebu: dt64 for v7.5 (#1)
Date: Fri, 11 Dec 2026 15:52:44 +0100
Message-ID: <87a4mb3m4j.fsf@BLaptop.bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_065253_186007_A05405FA 
X-CRM114-Status: UNSURE (   9.11  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Here is the first pull request for dt64 for mvebu for v7.5.

Gregory

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/gclement/mvebu.git tags/mvebu-dt64-7.5-1

for you to fetch changes up to 0b91a91769c046f67ac2a4dd86e7a4a7faee10d0:

  arm64: dts: marvell: ac5-98dx25xx: Rework 'behind-32bit-controller' bus (2026-11-27 16:28:11 +0100)

----------------------------------------------------------------
mvebu dt64 for 7.5 (part 1)

- Add AP806/CP110 system controller schema and compatibles

- Various DT warning fixes for Armada 8K, CN913x, AC5 and 3720 boards

- Replace the denx.de links with the official location in turris-mox

----------------------------------------------------------------
Quentin Schulz (1):
      arm64: dts: turris-mox: replace denx.de links with official location

Rob Herring (Arm) (9):
      dt-bindings: mfd: Add Marvell AP806/CP110 system controller schema
      arm64: dts: marvell: Add AP806/CP110 syscon compatibles
      arm64: dts: marvell: Drop SPI max frequency
      arm64: dts: marvell: armada-8040: Fix node names
      arm64: dts: marvell: Fix w25q32 compatible strings
      arm64: dts: marvell: Drop unused USB 'phy-names'
      arm64: dts: marvell: cn9131-cf-solidwan: Drop st,m41t80 reset-gpios
      arm64: dts: marvell: armada-3720-gl-mv1000: Add switch fixed-link
      arm64: dts: marvell: ac5-98dx25xx: Rework 'behind-32bit-controller' bus

 .../mfd/marvell,ap806-cp110-system-controller.yaml |  59 ++++++++++++
 arch/arm64/boot/dts/marvell/ac5-98dx25xx.dtsi      | 101 +++++++++------------
 .../boot/dts/marvell/armada-3720-gl-mv1000.dts     |   6 ++
 .../boot/dts/marvell/armada-3720-turris-mox.dts    |   8 +-
 .../dts/marvell/armada-8040-clearfog-gt-8k.dts     |   4 +-
 arch/arm64/boot/dts/marvell/armada-8040-mcbin.dtsi |   2 +-
 .../boot/dts/marvell/armada-8040-puzzle-m801.dts   |  10 +-
 arch/arm64/boot/dts/marvell/armada-ap80x.dtsi      |   6 +-
 arch/arm64/boot/dts/marvell/armada-cp11x.dtsi      |   6 +-
 arch/arm64/boot/dts/marvell/cn9130-crb-A.dts       |   2 -
 arch/arm64/boot/dts/marvell/cn9130-sr-som.dtsi     |   2 -
 arch/arm64/boot/dts/marvell/cn9131-cf-solidwan.dts |   1 -
 .../boot/dts/marvell/cn9131-db-comexpress.dtsi     |   4 +-
 13 files changed, 131 insertions(+), 80 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/marvell,ap806-cp110-system-controller.yaml

