Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80FEE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zGA6WB45;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhTp4nWy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bNkGU3bxzYO5vct4AEiBHETaNVWDgIsegupydf5bSWQ=; b=zGA6WB45wOP4Gy
	fQ6y+QllArevo2E11bUVsl4taFEOiamQ0hj39tgA/vPYb1ykIngq0FMbhrxO91PBzjQPGGj/n5dU0
	2uxj/5kj9PIVZhqaeMT8PrA9G7tgj7AVXeF3M3nWH2hlZpYGB0bLpeZuNMHbWcNaho0Ehwg5u1quG
	GvnXQ4hNK1cSgJ5PNADwDKIbhkn+1wQj2Ba6XX4io7/TcU4EBCVfPUeon1436psdMRmyQD4K0suHm
	zjWuL37nKg+PelWiMXA04op2MZO6kLAqURvcEgkj8kfJBoG4Sgh0EF0QOkbbiiGxyNUvputdlD9P4
	iNk2gWzTY/GsTit+CpBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYOx-00000005jks-2Pow;
	Mon, 07 Dec 2026 13:05:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYOv-00000005jjD-2RpJ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:05:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1F3AD43C60;
	Mon,  7 Dec 2026 13:05:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DB031F0093B;
	Mon,  7 Dec 2026 13:05:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648704;
	bh=bNkGU3bxzYO5vct4AEiBHETaNVWDgIsegupydf5bSWQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LhTp4nWyBKVV+Twirv7CfNcJbEmNlA48WWS8IUQPE9uuCT8dCFOZimL5vG8Gm6V30
	 3cTIJZl3IV5Pt9C9piywPYKgjpM2mFdm7Wh1hcORWoIApRcSpwdb4GVcy4BNygtPZH
	 ZcjeuiIhjO/mpW3JNfxBj4epqyBQtQTue7PTIwzhEvlWqy7UEjNB3YVfbm8NLxZFxC
	 CWe04+xqrYtqGzeDvJV38Ix5UpIO5ejoDjKiBWz9PsnS3UH7VTHmANE8wGu0OpGjYX
	 ctfbY1VTr7zs8jywX3nlR5d7wA9KyUpS0L+tuMmZzA9Oqn6DC8cldq+Fs400z35IV3
	 cFbGEcB9qsnhg==
From: Thierry Reding <thierry.reding@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 2/2] arm64: tegra: Fixes for v7.4
Date: Mon,  7 Dec 2026 14:04:56 +0100
Message-ID: <20261207130458.1402943-2-thierry.reding@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207130458.1402943-1-thierry.reding@kernel.org>
References: <20261207130458.1402943-1-thierry.reding@kernel.org>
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

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/tegra-for-7.4-arm64-dt-fixes

for you to fetch changes up to 8ba5d858f3477d70ac5da09b7b887e79f5fa6cea:

  arm64: tegra: Override ethernet FIFO sizes on Tegra194 (2026-11-26 11:52:25 +0100)

Thanks,
Thierry

----------------------------------------------------------------
arm64: tegra: Fixes for v7.4

Fix several errors due to missing power supplies for EEPROM chips found
on various Jetson boards. Address range translations are corrected on
the Tegra264 SoC and the NVDEC power domain is parented to the NVJPG
power domain on Tegra210. To round things off, the RX and TX FIFO depths
of the Ethernet controller on Tegra194 is overridden via DT because the
registers report them wrongly.

----------------------------------------------------------------
Jon Hunter (3):
      arm64: tegra: Add regulator for Jetson AGX Thor thermal sensor
      arm64: tegra: Add regulator for Jetson AGX Thor system EEPROM
      arm64: tegra: Add regulator for Jetson AGX Thor module EEPROM

Mikko Perttunen (3):
      soc/tegra: pmc: Support nested PMC power domains
      arm64: tegra: Make the NVDEC power domain a subdomain of NVJPG on Tegra210
      arm64: tegra: Override ethernet FIFO sizes on Tegra194

Thierry Reding (4):
      arm64: tegra: Fix address translation on Tegra264
      arm64: tegra: Fix memory size unit in comment
      arm64: tegra: Remove PCI ranges from VISION chiplet
      Merge branch 'for-7.4/soc-fixes' into for-7.4/arm64/dt-fixes

 arch/arm64/boot/dts/nvidia/tegra194.dtsi            |  3 +++
 arch/arm64/boot/dts/nvidia/tegra210.dtsi            |  1 +
 arch/arm64/boot/dts/nvidia/tegra264-p3834.dtsi      | 19 +++++++++++++++++++
 .../dts/nvidia/tegra264-p4071-0000+p3834-0008.dts   |  4 ++++
 .../boot/dts/nvidia/tegra264-p4071-0000+p3834.dtsi  | 18 ++++++++++++++++++
 arch/arm64/boot/dts/nvidia/tegra264.dtsi            | 14 ++++++--------
 drivers/soc/tegra/pmc.c                             | 21 ++++++++++++++++++++-
 7 files changed, 71 insertions(+), 9 deletions(-)

