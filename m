Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E3DC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uUAdK2jn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+dhkuAv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TTwXDEl3Y2i5WhdDyiVoQKzo1SYOCK/J8E3GrznBoMk=; b=uUAdK2jnksjNG5
	m/rd3gvzKIfAdwcgI3dLaNOiX4IbVPJWGmHjAfSDg4UAv7NL4f5oQSkQ/p83dx2Xgm6wZzTyt5yys
	8lxHhI6uD6H19DVRSZixCZG2VVeXoWkIA/RJ6lGkUm8CGpTyxArKHZaPopWxkvl9XpNwgYeHFl7F1
	cxSqK2tsBs6Nof3/SlR9bDdSQKt8Q16hrhc7GOhVX8g8yOkDjd5zSILwwQAd6qEsNIQHevr0uUv5w
	vmx/dl5Ami2EP0r1UxR9h064Z6/Ki+Ccm6s5lHjdM1zAQvD0gakR/AWYp4JMuT3+g3s0nyCIG0rVU
	raixKcGJlHAr9mdGc8zQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYVK-00000005ku1-0i9F;
	Mon, 07 Dec 2026 13:11:42 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYVF-00000005kq2-2Xt9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:11:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1227761182;
	Mon,  7 Dec 2026 13:11:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34BCC1F00A11;
	Mon,  7 Dec 2026 13:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649096;
	bh=TTwXDEl3Y2i5WhdDyiVoQKzo1SYOCK/J8E3GrznBoMk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T+dhkuAvLgtnjwZYbTXx7d/HHfHcLRub0jrhr76K9jR8avLMvw3OH+4UQokzv9iaL
	 HXyfHvD2oeOWSxSIPo4ba/J2kmn+9YnARBE8/uA2Y9y3HBtpoPCBp5kTv6J4EjTdBL
	 tKJyQ1nawFvImtiq8lcI6FMJxtFgwPFFdrTyCLxcv+t6ZcuscXew5A33jammFi/arW
	 JNuqrYsOAxKuVO5iJLdp7o7oEfA7ZBiYyL1ygrNXrv7DqBICnzOsq4SepDczsL2qds
	 PoJgzTz/vZ/gUrMH4w0s9akBbavutvznTVN7cWb2NXdaRmtukS4APmVU/Owgp0ig+1
	 iq1RPvCvhanlg==
From: Thierry Reding <thierry.reding@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 6/7] arm64: tegra: Changes for v7.5-rc1
Date: Mon,  7 Dec 2026 14:11:17 +0100
Message-ID: <20261207131120.1407443-6-thierry.reding@kernel.org>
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

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/tegra-for-7.5-arm64-dt

for you to fetch changes up to db88ac9ed4ef45e35b1868b35ea5faca4a6d073c:

  arm64: tegra: Enable and mark the Tegra264 GPU PCIe controller as ATS supported (2026-12-07 00:35:48 +0100)

Thanks,
Thierry

----------------------------------------------------------------
arm64: tegra: Changes for v7.5-rc1

Contains two changes that enable the integrated GPU on Tegra264.

----------------------------------------------------------------
Mikko Perttunen (2):
      arm64: tegra: Add node for the GB10B GPU on Tegra264
      arm64: tegra: Enable and mark the Tegra264 GPU PCIe controller as ATS supported

 arch/arm64/boot/dts/nvidia/tegra264.dtsi | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

