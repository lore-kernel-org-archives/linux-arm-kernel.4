Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BBD606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 14:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dR5ic6bd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfaVxGue
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qHI4PVjD+1laP8+0diCPCofmtqm8831Rba2H9FmLA+0=; b=dR5ic6bdnu1TgmEoYvf+JMMot9
	umoik9LIy2eVj77zlhkl9M9CftQuwJegyJX5EhEogQytUCPFqunRAyr1xI/DmaLrDyCYUZUni8Txg
	TNr0kApABhfOp5Ov5u2jQyBJoDQpHq9Q7Ystn2nRoZWlRbfZRkXzkE38/iJzE4h1ae9RAYdAoIdEa
	0ZWdpS5/2HL23fxqRbZmEkHmKfThDbu9SDUjVAIgkdHp6+BVfnVnSMdGFMGc42zZkyFyApCILDA0B
	W7uVptLSxPAkApP7PQUTJimD/rvGuaeLrhS0nEpoLiyhzmxNCH+O7EhTCAoyAingAgz7dX8eiaK8a
	bSMX93wQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevTe-00000004xXy-2ZJn;
	Sat, 19 Dec 2026 14:32:02 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevTd-00000004xXn-0Lh4
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 14:32:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3691160D17;
	Sat, 19 Dec 2026 14:32:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5928E1F000D9;
	Sat, 19 Dec 2026 14:31:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797690719;
	bh=qHI4PVjD+1laP8+0diCPCofmtqm8831Rba2H9FmLA+0=;
	h=From:To:Cc:Subject:Date;
	b=OfaVxGuetO299MOPvPR9tOdRmf0E38WwnmL2IJboblXv+W6gu+RyATnIMJgByxp5a
	 DhGe9XV3TgJDFTG4lxmmfCeNVDsRVK8xLf5JI0AVDqEURH1+2NeOl/ngvZ05XClCWK
	 lfZtrX+06G16L9qne2Cf9Ba9ra7DepkO6c5/dD/9dg9wSOSPZepQ1LPxYEPhH7+Myu
	 +4rdR68NWG94KDEAWshJGtgJvQuYzUnzsSNqFxIIgbEF3K05O9zRj8kIp24acCm8Yh
	 PXWG1OxVTHkCgLPZJ8ipZubM72qXGRjBipcS0nmNZVsLfFqhPfoD+3re+3X1MOSybH
	 OlNVVpa+7AqPw==
From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: soc@kernel.org,
	arm@kernel.org
Cc: nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	linux-arm-kernel@lists.infradead.org,
	claudiu.beznea@tuxon.dev
Subject: [GIT PULL] Microchip AT91 device tree updates for v7.5
Date: Sat, 19 Dec 2026 16:31:56 +0200
Message-ID: <20261219143156.222901-1-claudiu.beznea@kernel.org>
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

  https://git.kernel.org/pub/scm/linux/kernel/git/at91/linux.git tags/at91-dt-7.5

for you to fetch changes up to 215ba6848b4d564da38460779db7d754090a2356:

  ARM: dts: microchip: at91-kizbox3-hs: consolidate gpio-keys pinctrl (2026-11-15 22:10:16 +0200)

----------------------------------------------------------------
Microchip AT91 device tree updates for v7.5

This update includes:
- a cleanup for the Microchip AT91 Kizbox3 board that merges all pinctrl
  phandles into a single pinctrl-0 property

----------------------------------------------------------------
Kendall Willis (1):
      ARM: dts: microchip: at91-kizbox3-hs: consolidate gpio-keys pinctrl

 arch/arm/boot/dts/microchip/at91-kizbox3-hs.dts | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

