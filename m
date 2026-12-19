Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09455606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 14:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wMmbjg5M;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgtPAuKl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3/sF0tsD0E4rhZ/P7uzFkZK2xxmfaGcTcETeZo3kS3g=; b=wMmbjg5Muu9P1eNxurDFnsp/sE
	Q9Y6sL/a2+z5G4c/rxc1pvOOpEOYWs3IjNiV1jmpEx300Exq+2m3w0RVrUDzevoR6M0o7voGNyryM
	IWKxyeQLbw8YMRXUQR+FK6rboW0hqBzyWvUNVdsWe8XzRaBw09hcLxBMN1hKrgLR6rpv4dOWIGQeK
	8jA7oYS7b2Vo3ZOQeIGjgh/IrA7Av297n+u8WTq3Ek860ddFRIe25pIODKQcR4b/HYwhQgsmU/oOZ
	3csG0XVMgpcvKRW6x67Zcrem+gNJLbaonlXr/KB4vA6VpCYqfLur/xMdn+qTNgNjBotNQJ1mp112D
	VcmSFWmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevVj-00000004xgg-3kH5;
	Sat, 19 Dec 2026 14:34:11 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevVi-00000004xgX-1ddP
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 14:34:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BE08240A84;
	Sat, 19 Dec 2026 14:34:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02EAA1F000D9;
	Sat, 19 Dec 2026 14:34:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797690849;
	bh=3/sF0tsD0E4rhZ/P7uzFkZK2xxmfaGcTcETeZo3kS3g=;
	h=From:To:Cc:Subject:Date;
	b=lgtPAuKlJRMFisAHINHCDTYCKxCK+o7Zv7/OkV+ssuuTz9pUUDJGXuQAAVrqvvmsq
	 mprjR9uRBEtLpgdc6lySxdCw9S+zFcCPquUDvQTaHwL7hv3D1KWHJxHDgX8/HI1D22
	 M8b9s+Ymu62JdZm9Ldz6tQfppQFVP+YraJjIui2kqfUCmerpFFT+LZpfjp7jlyrdgc
	 9sy55WbSKf3bEADbDUU4l8rJlXW7FL/ZFYHw3LGlvDuCu24hJFtH7QvHwyF6ocGzJ6
	 deDdXCZApfBP2uZIUGzuJF7VKb5zQC9gDZA1mp4zsjVIHCmYEq7nwmoBEaLmxQJKoC
	 Ab+jE8xnL4OlQ==
From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: soc@kernel.org,
	arm@kernel.org
Cc: nicolas.ferre@microchip.com,
	conor@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	claudiu.beznea@tuxon.dev
Subject: [GIT PULL] Microchip ARM64 device tree updates for v7.5
Date: Sat, 19 Dec 2026 16:34:05 +0200
Message-ID: <20261219143405.223666-1-claudiu.beznea@kernel.org>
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
X-Spam-Status: No, score=-25.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/at91/linux.git tags/microchip-dt64-7.5

for you to fetch changes up to f1ac0d69c4a25dbe4eac162d6114faa5b620fe7f:

  arm64: dts: microchip: lan969x: add fan controller (2026-12-13 15:52:45 +0200)

----------------------------------------------------------------
Microchip ARM64 device tree updates for v7.5

This update includes:
- cleanups for the Microchip SparX-5 device trees
- fan controller support for the Microchip LAN9691 SoC

----------------------------------------------------------------
Rob Herring (Arm) (4):
      arm64: dts: microchip: sparx5: Fix spi-mux mux control
      arm64: dts: microchip: sparx5: Drop SPI "reg-shift"
      arm64: dts: microchip: sparx5: Disable switch nodes by default
      arm64: dts: microchip: sparx5: Correct switch "reg-names" entry "devices"

Robert Marko (1):
      arm64: dts: microchip: lan969x: add fan controller

 arch/arm64/boot/dts/microchip/lan9691.dtsi             | 7 +++++++
 arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts     | 8 +++++++-
 arch/arm64/boot/dts/microchip/sparx5.dtsi              | 5 +++--
 arch/arm64/boot/dts/microchip/sparx5_pcb125.dts        | 2 +-
 arch/arm64/boot/dts/microchip/sparx5_pcb134_board.dtsi | 2 ++
 arch/arm64/boot/dts/microchip/sparx5_pcb135_board.dtsi | 2 ++
 6 files changed, 22 insertions(+), 4 deletions(-)

