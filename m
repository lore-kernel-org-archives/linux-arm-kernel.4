Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E4F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MvlmxYpr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkJ3O66X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8NpOU2FNY0xY/LEF/4IH91vpLl9Lqd4RsHgPQ+TbS7s=; b=MvlmxYprI+G63MyvKN2WkQQVei
	/UUb6BZ3ZBhjWgqoH5tet/z5F55yZQfFpPwh0NpYt27gOoYbGraCKB6UBN0hLPt1j/qXhLnjDpeSQ
	H8zExyNcrTmPORgudiid7KX072U4BLkMqWrtflTeGMd8Ngrqd5LqCzMTH1+kTDvRnwgYcUuB3UxUB
	FYra4TMJFghNeGzmCIaAb3t3fKL3IhIJrtHUhYpgj5WFN1nE665gFTF3udVdauwIkQ9fREO/7uKDy
	8G9anEgPTUxEsLvgAn2svkxa8RUPjgDG3yorIMR37P8xn6SMnQdJtjJa6N0EayteSZHiIgvN+awDA
	rDq3MLwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYOt-00000005jir-1oEd;
	Mon, 07 Dec 2026 13:05:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYOs-00000005jiA-0H7d
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:05:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7392B620A7;
	Mon,  7 Dec 2026 13:05:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C61161F00936;
	Mon,  7 Dec 2026 13:05:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648701;
	bh=8NpOU2FNY0xY/LEF/4IH91vpLl9Lqd4RsHgPQ+TbS7s=;
	h=From:To:Cc:Subject:Date;
	b=gkJ3O66XARSjQR4ugHHMyGYRbSNr9H1+r5GNVhEoySIp7ps35o34HHPum6iBBsAcv
	 KLOX9bCYpYMouyYf/uZPWIz2/Q7pmyYoW2kU9uH3ECawzZk1HyAXrA5ZL5BN1tRY+B
	 o0i6vVOx7VoFIbKyC84QQjHSYqtyzBnbo7NgQ1qWef+5wDslLTAfBdK/rRRHc4EL0g
	 zZlxZmoAK5jK2gvE20PaRFQ42f26rtt3RmHCSId0wmRkMruMpBrkBAGsLmi7HCunyU
	 RexONOExMIl+zUYtebC7Au2ZEitShqn/R72/WrPCw8CBhntpYmQ/rZnHkTyT8w+std
	 UMCfpRchO6Q+A==
From: Thierry Reding <thierry.reding@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 1/2] soc/tegra: Fixes for v7.4
Date: Mon,  7 Dec 2026 14:04:55 +0100
Message-ID: <20261207130458.1402943-1-thierry.reding@kernel.org>
X-Mailer: git-send-email 2.55.0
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

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/tegra-for-7.4-soc-fixes

for you to fetch changes up to c810a7d641c5daea788fd1e6e88cd9ca6d393006:

  soc/tegra: pmc: Fix NULL pointer dereference in powergate debugfs file (2026-12-07 03:02:01 +0100)

Thanks,
Thierry

----------------------------------------------------------------
soc/tegra: Fixes for v7.4

This contains a NULL pointer dereference in the PMC's debugfs and adds
support for nested power domains that are needed to properly boot up the
NVDEC hardware unit on Tegra210.

----------------------------------------------------------------
Artur Kowalski (1):
      soc/tegra: pmc: Fix NULL pointer dereference in powergate debugfs file

Mikko Perttunen (1):
      soc/tegra: pmc: Support nested PMC power domains

 drivers/soc/tegra/pmc.c | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

