Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D095606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QS7ggL9J;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C69Za3B1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e32YhxXcBogR8g7IKAHA3OJfSAt14R6VIwGgMNgrtiI=; b=QS7ggL9JK3rnlC
	3S7hi/ycWOkXifQZYZEG8RSR45PjZF344MxNUXTqO6zb8Kszj9v0Jb4ZcH6+ykCy0NzWcIioIANhm
	m/hrEvqGF2AsNVOOxNbHKSLfXEvWbegO7tWbRJKf58S7iwPTN8qkWdemgS1F/HejmAWihfp1Z6k/i
	anE6Ni8D2+Vu0h6RQDauJ4DdW8a+yFE6AiiolH4h/V/3MxrQxZS7yQNekWAdDNkdkyU4OwAHMf2N5
	tEzXXQJxZe9IsM0KEubMPcNwomV4wWud6b+6+Pd6OnhRSU/UVaj4q49KwinNvmxZV0UmI4Kuxo472
	UJjyxLsDrdHCXFW53zrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaB2-000000066Kn-0pJT;
	Mon, 07 Dec 2026 14:58:52 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaB0-000000066K1-1Mjg
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:58:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AD69862230;
	Mon,  7 Dec 2026 14:58:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3539F1F00936;
	Mon,  7 Dec 2026 14:58:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655529;
	bh=e32YhxXcBogR8g7IKAHA3OJfSAt14R6VIwGgMNgrtiI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C69Za3B1URXo83Iml/iTp45V5yiGdBAnvvyv0WT3RUVc30MNNu0Bz0oVcraVthoub
	 +t7OxH9CSOy0rOZjpyqgPCBFg4iGVK24GDHt7YhwmpACI/NP5wn6IoBP8WgfuSkH3B
	 ENQxYamesrhp8ZUhx1KXNn5Xq9xJmJg+uO4DJ8SCVVOZnpiGkc+q4Ro2P8UHLOGbld
	 VYgATnIn2IcabQ5VZcJme7uneg/UN2FWYXDvoShjrngR4gZqode0bQ1dC7dkuc1Loh
	 9UtCN5XPr4XDRxd8P0TLvWTVFOd62GRMzeyoaAfbWeSfmS5Dry72JBNomz3khM9Yzr
	 LWsTkqt0aNvDA==
From: Geert Uytterhoeven <geert@kernel.org>
To: soc@lists.linux.dev
Cc: Magnus Damm <magnus.damm@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [GIT PULL 1/2] Renesas driver updates for v7.5
Date: Mon,  7 Dec 2026 15:58:31 +0100
Message-ID: <cover.1796654057.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796654055.git.geert+renesas@glider.be>
References: <cover.1796654055.git.geert+renesas@glider.be>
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
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Geert Uytterhoeven <geert+renesas@glider.be>

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-devel.git tags/renesas-drivers-for-v7.5-tag1

for you to fetch changes up to b047a1f76087a7ad7279351d3b31707eb0f94ae1:

  soc: renesas: Kconfig: Select POWER_SEQUENCING_RENESAS_PWRRDY for RZ/V2H and RZ/V2N (2026-12-03 17:13:40 +0100)

----------------------------------------------------------------
Renesas driver updates for v7.5

  - Instantiate the power sequencer auxiliary device on RZ/V2H and RZ/V2N,
  - Miscellaneous fixes and improvements.

Thanks for pulling!

----------------------------------------------------------------
Diogo Ivo (1):
      soc: renesas: rz-sysc: Remove SYS_I3C_CFG register

Lad Prabhakar (3):
      soc: renesas: rz-sysc: Make power sequencer auxiliary device name SoC specific
      soc: renesas: r9a09g05[67]-sys: Instantiate power sequencer auxiliary device
      soc: renesas: Kconfig: Select POWER_SEQUENCING_RENESAS_PWRRDY for RZ/V2H and RZ/V2N

 drivers/soc/renesas/Kconfig          | 4 ++++
 drivers/soc/renesas/r9a08g045-sysc.c | 2 --
 drivers/soc/renesas/r9a08g046-sysc.c | 3 +--
 drivers/soc/renesas/r9a09g056-sys.c  | 2 ++
 drivers/soc/renesas/r9a09g057-sys.c  | 2 ++
 drivers/soc/renesas/rz-sysc.c        | 6 ++++--
 drivers/soc/renesas/rz-sysc.h        | 2 ++
 7 files changed, 15 insertions(+), 6 deletions(-)

