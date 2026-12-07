Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5134606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i796M0jH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSgaqi/p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ahhp2Cx3KXfo3sa1uXGBOKUStVpblelH8VJMs9eDzFc=; b=i796M0jHKmfeKZ
	5X4c1Szff9O9ogAOTyajPcUM5PCOfxFyl/6u8o2v9thIXLukPSzMRgXQLKH/ssci9eyjL+H6+hdDb
	OrPSdN2h4cKeA3hTvOPrB53xT0Kd2oX/N01z411cXSPczMyUoDrna/3liFAiuOqOKpBO12OYLkvJZ
	+VG+weeIxYSqlRJkqJhAa7hq1VKkdaay0/D40qHr/qwh+29PWjHX5ukJGpaLUNUaAjvxtWn8/XM+2
	h+La5/uZ//eHnqPCMGguW1dpmJ7KtuzIy8uYd1axrch0SINuZ+jXZFRnyF3Q78f+IsIef0ZRRDqRJ
	l9t5ddl6g455TLJat0lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYVG-00000005kqr-0HQF;
	Mon, 07 Dec 2026 13:11:38 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYVC-00000005koY-2KqS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:11:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 19FFC412EF;
	Mon,  7 Dec 2026 13:11:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 666651F00A1F;
	Mon,  7 Dec 2026 13:11:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649094;
	bh=Ahhp2Cx3KXfo3sa1uXGBOKUStVpblelH8VJMs9eDzFc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BSgaqi/pLtJcZ8iONRWgi3grOuiKWHzV+2+X0vhUYLXzqLuMM71f7A1NJWIChumkR
	 zDI1bw5hvyOsc+pthrclufTm5sLebGzXgQH3o6DHcWO1VaAv8/auIM/FDv98qz2tW7
	 1xzO3daOA5tAlrTErMrTV0WXPT562jZb0fhLI5Gp22v9iaWB5f024XwWOajq+ELccm
	 3PkD4wkS+TvKJhGqZ3ROAGhs1tH6KCiJ8ckqc6RHs2Js+c54H+EXNofyV3FZ0zQ03G
	 2Mhm6ON2Ko+7cjkaS8ENcUJ67Xgn0NxGecEXVBDu1pjHtwUsEBhaNvqwoEmqkHWIjF
	 WVwKURTDWL5FQ==
From: Thierry Reding <thierry.reding@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 5/7] ARM: tegra: Device tree changes for v7.5-rc1
Date: Mon,  7 Dec 2026 14:11:16 +0100
Message-ID: <20261207131120.1407443-5-thierry.reding@kernel.org>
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

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/tegra-for-7.5-arm-dt

for you to fetch changes up to 9815c9492497d24040eee06aad40cc4c10746cd8:

  ARM: tegra: nyan: Enable the 32 kHz clock for the Wi-Fi module (2026-12-07 02:24:30 +0100)

Thanks,
Thierry

----------------------------------------------------------------
ARM: tegra: Device tree changes for v7.5-rc1

This contains a single fix for Wi-Fi/Bluetooth probing issues on Nyan
boards.

----------------------------------------------------------------
Volodymyr Chapman (1):
      ARM: tegra: nyan: Enable the 32 kHz clock for the Wi-Fi module

 arch/arm/boot/dts/nvidia/tegra124-nyan.dtsi | 3 +++
 1 file changed, 3 insertions(+)

