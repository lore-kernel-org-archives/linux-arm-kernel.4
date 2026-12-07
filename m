Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B7F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SOAYrppI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xr9wVsyo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pJu5pbgQPVM/p8xVJ3F7Ywrn/N4Set1KCJ4DGZz7bb4=; b=SOAYrppI+JG5jp
	M7rRzXvm31ajE3AuUfvh83+/MsZRp4hpQ1AnyXjE6usKLKIjJR8Do6ADWcJi0xyvmUp7NSKf59oXa
	kkZ3N5odXnMhfNDr+p94tcr/YlzTeNzMMj3y9ccKYSdTqxuEO+Y8UYIXpPnG6SF6e3e5/lIkMk1NM
	QNm/iTO3cMyL3m6vg0QDCo66E57GijeJpbR8b8aXO/siduoVsK9wJmmPhmEPtTjZ67Wa2mDbaEz/U
	p9sqrtYpC8nFje7kCzc/KXI6sv9M+rz6K3yYmYEmzDQL7Zb9CrZsXcCQZ/aeFsEj328/irLtFSntc
	TnDpbkHHpNNLS8OYgskw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYVA-00000005knF-3ZaO;
	Mon, 07 Dec 2026 13:11:32 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYV7-00000005klW-1dUz
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:11:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 99D2D60D52;
	Mon,  7 Dec 2026 13:11:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC9071F00A13;
	Mon,  7 Dec 2026 13:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649088;
	bh=pJu5pbgQPVM/p8xVJ3F7Ywrn/N4Set1KCJ4DGZz7bb4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xr9wVsyoUl0+IOwJZ0JAHn5qIhZfBkRI85n4PBOd1io5YpQZQUPhHdBBmBIaTFzN1
	 nns6PjSllXidntflDErH6/Mac33+AT4yKAYFKMR6qS0UEQLhsu3/TbEFKeEwKUii9v
	 2TlMFlzOlgaIMcyJLzdtIyE9P9WF/9zDHSwDd3tHqzV3hfGVzviFbmB+iswABQyeEG
	 lLeRSl3xYSXOScEbDTOxAJ5yb5I4bunmxQyUtnOM8GTyuhOx4W/Jj1amZagTQLuwK5
	 tyecKF2Y5IT+P7rbaJmwLNE6PkPJ3P3ZSpVX7kIpOqRkJKO1nGd8wRXYtMPm4TCPlS
	 PHsdkED7m4Fhw==
From: Thierry Reding <thierry.reding@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 3/7] soc/tegra: Changes for v7.5-rc1
Date: Mon,  7 Dec 2026 14:11:14 +0100
Message-ID: <20261207131120.1407443-3-thierry.reding@kernel.org>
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

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/tegra-for-7.5-soc

for you to fetch changes up to 50bb5ba8510230aded2d4b2b327b85aad2b577e3:

  soc/tegra: fuse: Replace chan->device->dev with dmaengine_get_provider_device() (2026-12-07 02:19:11 +0100)

Thanks,
Thierry

----------------------------------------------------------------
soc/tegra: Changes for v7.5-rc1

This contains a couple of minor fixes for the Tegra114 speed values as
well as API updates for DMA engine.

----------------------------------------------------------------
Frank Li (2):
      soc/tegra: fuse: Use dmaengine_desc_set_callback()
      soc/tegra: fuse: Replace chan->device->dev with dmaengine_get_provider_device()

Patrick Fischer (2):
      soc/tegra: fuse: Fix Tegra114 speedo fuse offsets
      soc/tegra: fuse: Store Tegra114 CPU and SoC speedo values

 drivers/soc/tegra/fuse/fuse-tegra20.c    |  5 ++---
 drivers/soc/tegra/fuse/speedo-tegra114.c | 16 ++++++++++++----
 2 files changed, 14 insertions(+), 7 deletions(-)

