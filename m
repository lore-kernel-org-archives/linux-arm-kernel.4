Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6560606A693
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 01:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HhbfXWwj;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=g+cbo+ZX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=14QLiqAvyZw4raaLMz/2fWOx9sYFfUQsvwMCWr6tL9g=; b=HhbfXWwjWljJL1xwnUb0GAwdy+
	RhBYTPbc/zPLXUK0PWNmGE6xnA12Y0aoHYNHytTCkAa7xoDhCNrEGGBl/z26srX4pwSeql2IW3Psf
	6fzJsH5ShKjjWwQLdSqlkPrZwBfO5Wghb2BM9BzVGF3JYREXZGGbf1HHUGEuOiYgdcaMPvQwsRq9t
	8qLrmBZ6/ofbCOiC+zOoK7g0sB1rNQiBkRMniT5cQzzu1y9w05TJ353D5x0LZB3g8f25AyThVxJ7s
	GFPHyBchROqAXAvmOtr9wjMLXIRhBBqJc5lqrsdGW9KbZu89LyOO22F8BTq2sZ+Phe6sC0nKbyEjH
	B39sQMiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiitH-00000004tml-1xGp;
	Wed, 30 Dec 2026 01:54:11 +0000
Received: from mail.lucidmail.xyz ([78.46.175.68])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiitF-00000004tm9-2E2m
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 01:54:10 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 878081780A7;
	Wed, 30 Dec 2026 02:54:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798595646; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=14QLiqAvyZw4raaLMz/2fWOx9sYFfUQsvwMCWr6tL9g=;
	b=g+cbo+ZXdgUmZMIBHaTIlEKJ5TGImqZtSuF3EyR/8r3EkN49TfS5Nyf8NXEA2fg5f/FL2E
	B8Lbja/qE13hE06IjBD4SFbMgY/hkmy8LmxQ02pmj8uOx9hCp4IwvaS9ArXyOS2usdRW1s
	DCyBMZMDiB0//FpWlhYjSi1nJW1GP5BLTIdS5sl46F8dskx6m9+rQ0AzDkZ1bSHCjwtmGZ
	8Sod03l/CikuGD04y7uWh83wkrcW3/RBbJNKRzXxpWgXeromA6HXK0MNn6TF1sSFSyLbut
	fmxJO4w4zrBD2KOinqFv6pDLVQRDp9YzCQMK2tPqTYQaw88Q4K/+G+Bj6hAM6g==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] iommu/sun50i: Fix read-only mappings and system suspend
Date: Wed, 30 Dec 2026 02:54:01 +0100
Message-ID: <20261230015403.2105669-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_175409_741438_E331BF46 
X-CRM114-Status: GOOD (  10.93  )
X-Spam-Score: 0.4 (/)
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FROM_SUSPICIOUS_NTLD,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,T_PDS_OTHER_BAD_TLD,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes for the sun50i IOMMU driver. Both bugs came up while looking
into a display that froze after system suspend on the A133.

The first one is independent of suspend: read-only mappings were never
write protected. The second one restores the registers after suspend.

Tested on a TrimUI Smart Pro (A133) with kernel 7.4. The A133 support for
this driver is not upstream yet, and I can't test on an H6 or H616.
- Register 0xb4 was 0x05550000 before and is 0x05550aaa now, also after
  each of 5 suspend cycles.
- With a debug patch that maps the buffers of the video decoder read-only,
  the decoder could still write all frames with the old register value.
  With the new value, the writes are refused and the driver reports page
  faults ("master 2, dir wr").
- H.264 and HEVC decoding through cedrus gives the same frames as the
  software decoder, with no page faults.
- Together with a fix for the display driver, which I will send
  separately, the display no longer freezes after suspend.

The patches and their descriptions were written with Claude Opus 5.6, an
AI coding assistant.

Leonard Widler (2):
  iommu/sun50i: Fix write protection of read-only mappings
  iommu/sun50i: Restore the registers after system suspend

 drivers/iommu/sun50i-iommu.c | 40 +++++++++++++++++++++++++++++++++---
 1 file changed, 37 insertions(+), 3 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.98.0


