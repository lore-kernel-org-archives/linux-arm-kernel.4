Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D97D4606A326
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZfTz9x1Q;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dujr9n2T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=54RupgLvTPSf+7mcRZqnwEvkDRyERnW2Wo4RRoy3U4s=; b=ZfTz9x1Q+ILYtL
	3JISpRL8OTrSZU0tlYBAIi/akFF7+2Zo5u48NhBoVQ8QcMRFhiG/BFXH9Bie9UKrXxlZrK2ZEmNYG
	MXTyzn+BlHAt5SD7X4Jdnmpip6ck0iWTj+2cLH6JLVuBJgGO7F9FXSqY6wahV2zQZNTh3+99GrleH
	b000w7WY/QpFRPSeWjY1QtT3nu/yMhMkf4ZySWn9r8F26ueRDY4GYwXTQPzCku3INC4I31JEpsf4l
	An6ZshhBxd2yI6q5XN4J5tTZ7ZmmRzcZMTnbX1uGN1L/CMhhBWd/MpaNdlWmZ8AqbM7JXBtA1ZbP5
	r2NWZpsNZwC3ijmrfT7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYVA-00000005knR-3zs8;
	Mon, 07 Dec 2026 13:11:32 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYVA-00000005kn4-084e
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:11:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 737D260D52;
	Mon,  7 Dec 2026 13:11:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 923391F00A07;
	Mon,  7 Dec 2026 13:11:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649091;
	bh=54RupgLvTPSf+7mcRZqnwEvkDRyERnW2Wo4RRoy3U4s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dujr9n2Ts5Jevy+DBT8290OPB6GllId1+eWidSYaNnEZ5gSL5vJMZ44EN2W/Pgk03
	 /SOCig8E2q5NhKsZOH6xdQIvcsT1CoVbEI9R+uL3+c5puI/hsntogLSUGMIWMaM04/
	 XMg8Y+cpP73pd6IQ7L6z7YDH5etOhaoD85NhV25sPsBWNSOGtbnMHDKm8JiwHZ/A3K
	 j1pGBtA6NEfuky9VjB5mOUbLvZzFU4RSK2zyUxD555w1cML7Lrn2etmx8zbUKV5AQn
	 x87AruunMXBvMD6ZpFgyseYma71oVk20wMrMeFU8Eu6H0/gM70m3sPmMK86vNpqOQy
	 G2/fth53a9aDg==
From: Thierry Reding <thierry.reding@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 4/7] firmware: tegra: Changes for v7.5-rc1
Date: Mon,  7 Dec 2026 14:11:15 +0100
Message-ID: <20261207131120.1407443-4-thierry.reding@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207131120.1407443-1-thierry.reding@kernel.org>
References: <20261207131120.1407443-1-thierry.reding@kernel.org>
Content-Type: text/plain; charset="utf-8"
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Thierry Reding <thierry.reding@gmail.com>

Hi ARM SoC maintainers,

The following changes since commit d7f941a094a46f0e1a6da345055d227a2b36d116:

  dt-bindings: firmware: tegra186-bpmp: Add Tegra238 BPMP (2026-11-27 15:18:43 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/tegra-for-7.5-firmware

for you to fetch changes up to cf747c0738cf704adaec5cefb3a5027c166f20f9:

  firmware: tegra: bpmp: Make atomic_tx_lock a raw_spinlock (2026-12-07 01:07:01 +0100)

Thanks,
Thierry

----------------------------------------------------------------
firmware: tegra: Changes for v7.5-rc1

Tegra238 BPMP support is added along with a fix to make the EMC clock
uncached since it's controlled internally by the BPMP. This also
contains a conversion of a spinlock to a raw spinlock in an atomic
context to fix an issue with PREEMPT_RT.

----------------------------------------------------------------
Johnny Liu (2):
      firmware: tegra: bpmp: Add per-SoC EMC clock ID
      firmware: tegra: bpmp: Add Tegra238 support

Thierry Reding (1):
      Merge branch 'for-7.5/dt-bindings' into for-7.5/firmware

Waiman Long (1):
      firmware: tegra: bpmp: Make atomic_tx_lock a raw_spinlock

 drivers/firmware/tegra/Makefile |  1 +
 drivers/firmware/tegra/bpmp.c   | 69 ++++++++++++++++++++++++++++-------------
 include/soc/tegra/bpmp.h        |  3 +-
 3 files changed, 51 insertions(+), 22 deletions(-)

