Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E713606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u9hZln8T;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icVCMsfe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xw0h1oXF+IdxuGeEVC1dDUVCNO6MFNtwvEC8JvSwzJ0=; b=u9hZln8TPyGG25
	IeJKoCQ+u6y89QideAYStzL/WQHgbVk/N4ayvFwTQ7rbNPYiLZjQ4prZt1dNUP3r0kJe+M7LjmSIV
	iuSEni9doeszPV6fKdLyOIfEs8UNlXMofq89UkY3DxxF5+jlBlXC6Zyq8T2+jWINQZU7KDBiZrG83
	UkkFg24jYg5v5D5jFipTtHZAaSxXuzXCuxoIPXAl2y6GG8X2/RhDCO0M05BmvZmdJ8NY46AYbnlj4
	6kluadQT8ZYCTmDsBQPoz5dEhBSxUxXHHyd6ntKZkmx1xpVdi7rK77RP0LrxUTcy79fF8sWOWe8qP
	07PdwGbycibmBVligrgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYVK-00000005kuC-19Jr;
	Mon, 07 Dec 2026 13:11:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYVH-00000005ksH-3wIt
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:11:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B02E543B86;
	Mon,  7 Dec 2026 13:11:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0987F1F00A17;
	Mon,  7 Dec 2026 13:11:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649099;
	bh=xw0h1oXF+IdxuGeEVC1dDUVCNO6MFNtwvEC8JvSwzJ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=icVCMsfenflGA33p/hQ/ImXjCWmDKm+m4qowjg4BQ4NXFrheYfgJB6QolHMzGyWfg
	 /v6P7V1uwUQohR3kQ7tsidY+Qku9GlOjhFKXDwZmNr1kgM5wxHkVWrNVYncE3oUN2x
	 AGv+z4A3ar94iOcqfSBBvntYOBMTvWZWCkMXoOatPqyqzaFkROgArvdaU2lUJKXP/I
	 D3x0eoDv5hyhQvI7d6OtltWNANk3+b2lao9Sy3Sxb9Dq3yEwRvcsKVA0qCM+PRonNH
	 PBLkNsRdrwjCMir9UuRHHnBVYkFP+jTUS0sEFiHfX1/0+f9jC8XyqxL6Wx96EgrNVz
	 JtYQv0O9Z2icQ==
From: Thierry Reding <thierry.reding@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 7/7] arm64: tegra: Default configuration changes for v7.5-rc1
Date: Mon,  7 Dec 2026 14:11:18 +0100
Message-ID: <20261207131120.1407443-7-thierry.reding@kernel.org>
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

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/tegra-for-7.5-arm64-defconfig

for you to fetch changes up to a2101b64218a2c7b17f6bdf79e2e23730e5a1244:

  arm64: defconfig: Enable DWMAC_DWC_QOS_ETH as module (2026-11-17 13:45:59 +0100)

Thanks,
Thierry

----------------------------------------------------------------
arm64: tegra: Default configuration changes for v7.5-rc1

This enables the DWMAC DWC QOS Ethernet driver as a module, which is
needed for network support on Jetson TX2 and Jetson AGX Xavier.

----------------------------------------------------------------
Mikko Perttunen (1):
      arm64: defconfig: Enable DWMAC_DWC_QOS_ETH as module

 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

