Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F9C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oYOHk27R;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XioG/24W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HqVnzOihFcphshHWAOU7mLNKMsKAgnNLrpKEfnVUhNg=; b=oYOHk27RW5gPrX
	o1cofw8cNhBji1TY8kBbrvqSt3M7opE/QYDFla/lEbN0ZovlBD0hGdAxV4m+4kzc4vQrDL/6DdxyK
	sJUZpLCaeDQrEAIRWtmTNaCXlPBmh7UIRxCsGvySrArWvjx9jJmGkn9UBHRs2elnHXg+hCT/4WbIS
	Hs4OjuGzZlxFKWzFRXQmXGlNbbuQt3QI2N/w7edEP7NFQXVwtBEVurG27NWamfJwK6UuomWAG8WR/
	tJi6aUZK+IAZyxDdTE0ju6mzMNny8yA36Bx+CWJY2LsCznmYjOywvkVcH+MbpoOGiGbJ5FiklrM5L
	O71NvUSGPp5Q/9H4jJIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYV6-00000005klU-3Bog;
	Mon, 07 Dec 2026 13:11:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYV4-00000005kkh-37lG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:11:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EEB6C61FE0;
	Mon,  7 Dec 2026 13:11:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D3861F00936;
	Mon,  7 Dec 2026 13:11:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649085;
	bh=HqVnzOihFcphshHWAOU7mLNKMsKAgnNLrpKEfnVUhNg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XioG/24WJhJmFcTDYX9nRlgWiKLjLYrYfLcuaoLeKbkGMsYTjvLJ/NtrUV/PbxR+C
	 ebM5FjeA32VxCDmFyP62avHRlYd3LwgxZPyvj+4e6j0ZhRQBaSFOhSvcCopdD2HOZY
	 060ZW1PMAIVvDQazKyYh1yZEEgFj+71aSkZG80HTMOYVyrjDNebOfiRerZ80Ww7+zy
	 meFvOzWZoJZa8j0ZYNL5HLi8s/Ad4zv99ULb6ew5EWfLTNdKN6Ub35kgs3fX2GtHYI
	 c8+L5Hv5VKlaJue/XuV/ye36JjDCesAjtYE7Gj6wj44/q/CsfPattav1Fvd+FWa7WG
	 O8r271mpH+LYw==
From: Thierry Reding <thierry.reding@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 2/7] ARM: tegra: Core changes for v7.5-rc1
Date: Mon,  7 Dec 2026 14:11:13 +0100
Message-ID: <20261207131120.1407443-2-thierry.reding@kernel.org>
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

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/tegra-for-7.5-arm-core

for you to fetch changes up to 80d074abc61b08908d347b0e797c83315d8bbc12:

  ARM: tegra: fix typo "fuction" in comment (2026-12-07 02:00:07 +0100)

Thanks,
Thierry

----------------------------------------------------------------
ARM: tegra: Core changes for v7.5-rc1

Not much to see here. A simple oneline typofix is all there is.

----------------------------------------------------------------
Hemanth Selam (1):
      ARM: tegra: fix typo "fuction" in comment

 arch/arm/mach-tegra/pm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

