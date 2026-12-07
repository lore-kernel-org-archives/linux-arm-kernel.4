Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB15606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:16:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DceTroTy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZmIfbyc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iJP2GyK/N7Bew0heU+/T/3CHMX0JVzw12H/Plj953yE=; b=DceTroTyUvlUNoWQSGTXwWwZ12
	sfzCct7rpgYaH1M30kSfCzQfzheTckZ2RTzC+UIA8cq8mphNKIk0qPtZ3T6wzzA19+cSgyfVGkhos
	NPYOxTuH+dibaw9NiXIbZBaeVKK2+meNolvuZbySB2f4ig4MZ2CIIIswR4eaRl4dssjFVA5VIGzdu
	PG/dU6sXfNUWuRZwyRKTupsCTsxk42+CPNUzmaF/1AWwoq5yBilhzKjszXzPdnmbWrHHPckvdwrAc
	AYtHUWoO/e6Ns+pH6MjT/9fKJm864nPM3NUJmHp9Nn6s5HXcAdVKxnW2mxm3DwsjPaEpl+yc7h0PG
	rqzBi7uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xag3x-00000007Owj-1B6q;
	Mon, 07 Dec 2026 21:15:57 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xag3v-00000007OwT-1rj6
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 21:15:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 73BCB60DF2
	for <linux-arm-kernel@lists.infradead.org>; Mon,  7 Dec 2026 21:15:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA6C81F0093B;
	Mon,  7 Dec 2026 21:15:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678154;
	bh=iJP2GyK/N7Bew0heU+/T/3CHMX0JVzw12H/Plj953yE=;
	h=From:To:Cc:Subject:Date;
	b=eZmIfbycd3uxFO3QP6nP9OzrWhRDM0R+2d+RqzJIVAfcDFep3UNHQe7TLgNGzF0oS
	 kzY5XcPa0hjxAhIpKA4kDX1YO97ikDqMJtS3ocEEHO5tqA9QrELINr+u2HXahnsar8
	 rge0EHV2E44K1ICWHGXKvFbv+HDYXbpX3Dmz+hSatn6ze/0To1zO0vjKXZbbz9C88N
	 NS4YlzPM7UcyETkcEW/51Di5OzpYTE48AyQBzPmW51KuhADXxpbdgAmvMnRBfrAc3q
	 +fF18YqJRMGNC327ksAv6xhwZcyva+4MRHZHTK99b6PFSIIgIUygsB/agF+lU0lUM+
	 AHKFpnarn6hZA==
From: Sven Peter <sven@kernel.org>
To: soc@lists.linux.dev
Cc: asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Sven Peter <sven@kernel.org>
Subject: [GIT PULL] Apple SoC driver changes for v7.5
Date: Mon,  7 Dec 2026 22:15:36 +0100
Message-ID: <20261207211537.42352-1-sven@kernel.org>
X-Mailer: git-send-email 2.55.0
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
X-Spam-Status: No, score=-29.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/sven/linux.git tags/apple-soc-drivers-7.5

for you to fetch changes up to 6a2cf965b53f24f37cc94c948eb6bcea1aa3461f:

  soc: apple: rtkit: Add tracekit endpoint (2026-11-13 18:08:35 +0100)

----------------------------------------------------------------
Apple SoC driver updates for 7.5

- SARTv4 DMA address filter support for M5 SoCs
- Fixed swapped address and size shifts in the SART driver (which had
  not impact because they are the same for all currently supported
  variants).
- Start the tracekit system endpoint for RTKit-based firmware running on
  co-processors which is required for e.g. MTP (touchpad/keyboard) or
  AOP (always on processor, used for e.g. the microphone)

Signed-off-by: Sven Peter <sven@kernel.org>

----------------------------------------------------------------
Sasha Finkelstein (1):
      soc: apple: rtkit: Add tracekit endpoint

Sven Peter (1):
      soc: apple: Fix swapped paddr and size shift

Yureka Lilian (2):
      dt-bindings: iommu: apple,sart: Add apple,t6050-sart compatible
      soc: apple: sart: Add SART4 support

 .../devicetree/bindings/iommu/apple,sart.yaml      |  1 +
 drivers/soc/apple/rtkit.c                          |  2 +
 drivers/soc/apple/sart.c                           | 49 +++++++++++++++++++++-
 3 files changed, 50 insertions(+), 2 deletions(-)

