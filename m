Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9981B606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L6AhQjTD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b03FR2Mv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jZE/EyZTZEIXbgiOarshPj71QZqmCV72WrOdLdJ6J7M=; b=L6AhQjTDs3RXo400G3XDtaGl5v
	BoW5cpqZlx98mrH1wZEhLZ4wG1fn9Cc4+ZjIoAtCRHpGr4bJNtkQ5vEw6mleHVY7VNBMQ2L6+9SRy
	RySk7yTzd7yoDNhgTOZ/cN0UHTxr92hnFb+y9m1N1bY05AL+RaY+FCZ5kof4GC9hMrgxvuSYBY5qa
	csPcSG09TdmE4uNJVxzVn2SJnEZZOiTqhnIautq/Hscjmf5BLFxU6ZbQW7l8HwHR+CZZyK5rEbX5K
	vozac0vLVdSHljTIdhjdmyZQKqb/Y/nSX1IoZSqDli1RQLj0gtXPqVVRTbEJEW5Qb8hv915tWdGjs
	BZ6BAb9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYV2-00000005kkJ-2hvi;
	Mon, 07 Dec 2026 13:11:24 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYV1-00000005kjz-2EWw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:11:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EAC1540406;
	Mon,  7 Dec 2026 13:11:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4577F1F00936;
	Mon,  7 Dec 2026 13:11:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649082;
	bh=jZE/EyZTZEIXbgiOarshPj71QZqmCV72WrOdLdJ6J7M=;
	h=From:To:Cc:Subject:Date;
	b=b03FR2MvJCSTH5ACirNhNMnXjT2WpIOD7UDJe80OpU8tl+VcNMC1DZhxlsrzNq1mO
	 216LiksRHQtqWfUweyUuy2+2uMW25a1MbWiordrNuAZUkI2/C8lJmwiPQEA5ObHxJ2
	 ED8oPC4R6cJgxDIcTtgvLuSPAJQhpCzFz0zWg7P1YVjBppqV1UYiVUhvvetTzeHxxu
	 hv86Zjj0kSvhGDPx6IaiNPT2W2SUWAVjlNWaHoYMlthQARgQ2Fc+TIKcLVL3VstFFq
	 dTfmbBpQzQtqQ5La1wriukJeOGoXn/KvMkVtuQrp6fQKf11TFj24awbtgBMGzeiDrb
	 66YcL4dMRkUAw==
From: Thierry Reding <thierry.reding@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 1/7] dt-bindings: Changes for v7.5-rc1
Date: Mon,  7 Dec 2026 14:11:12 +0100
Message-ID: <20261207131120.1407443-1-thierry.reding@kernel.org>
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

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/tegra-for-7.5-dt-bindings

for you to fetch changes up to d7f941a094a46f0e1a6da345055d227a2b36d116:

  dt-bindings: firmware: tegra186-bpmp: Add Tegra238 BPMP (2026-11-27 15:18:43 +0100)

Thanks,
Thierry

----------------------------------------------------------------
dt-bindings: Changes for v7.5-rc1

This contains definitions for the compatible string and clock IDs for
the new Tegra238 SoC.

----------------------------------------------------------------
Johnny Liu (1):
      dt-bindings: firmware: tegra186-bpmp: Add Tegra238 BPMP

 .../bindings/firmware/nvidia,tegra186-bpmp.yaml    |   1 +
 include/dt-bindings/clock/nvidia,tegra238.h        | 279 +++++++++++++++++++++
 2 files changed, 280 insertions(+)
 create mode 100644 include/dt-bindings/clock/nvidia,tegra238.h

