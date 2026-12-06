Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C6E1606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 01:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JaR+gz5u;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mag2DqvG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7N38hqPIxM3L8xrLJoN59WTt7yOY5AfeTrFf9ozVDwY=; b=JaR+gz5uQBCzRLOavinU2iendH
	QFvWJ1RLv6XwOOypKxNGbWVPqvD8mmtpmqf8byC/j0oUWj34xpwEYZU5qnylS3kLRkseyXplYKqW7
	mqyv96Qftoaw1yfaw0VhTjHcConFORw6vB3HVYpUjl8oLHo11p5gW+qmwvstQWpPOPvwq1XROIBQz
	qhxrccnIWjGVWHtzg56fBNvgJ+fFeaG5vOJwB9d5KgezSbHyKAzEOCy3D30+hvasQJAp5FptJHZhn
	9HRJ7JtZhN67+wKFJ1H9nQaJrM9EHviBxrKJ5XFmIKtTw5HcO/i+8JvjNZH+VJ1qBHZOVD5Uvh37o
	1/LMlMpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa0t0-000000034cw-34am;
	Sun, 06 Dec 2026 01:17:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa0sz-000000034c9-0Ipz;
	Sun, 06 Dec 2026 01:17:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7293E44548;
	Sun,  6 Dec 2026 01:17:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796519872;
	b=b/Arj7Y8T/eJgQMATHC7bM2lvCQlYPND4b/0b78sdDLsvdpP13Sf8fUjnBvtSLdBeOrM
	 //ijSf8K/X6FWfklNwFi+7oT6loTfx70xFjaR25tkrmymy8PaPiB+S8Z+T74ymO4Hqfbp
	 9WM7iVFcDjorY4HUkmd33p8TNEdq52sD1VvgmEZW1S80ADdiVNPEX1ALkayDSTkLZKcV8
	 7uDuHEeEqj62JPUoWdrfxp1JPN0lfUh2JQzGvjd4VmXox6TXMAF4GBsmo8rD5DVgaPkTH
	 imoQmY2MjAjQJhV95hMRIHW4L24nmOkCADYqRc3hqMPx2U/+0evJHwanPJKoZlZOR6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796519872;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=7N38hqPIxM3L8xrLJoN59WTt7yOY5AfeTrFf9ozVDwY=;
	b=fdfUWrDQOMl2mIh+83QaZ0Tmr4lRgGz2u+kXy7NbZJ4jQTx4+KVh+0TeHJ0z4+L9gg1W
	 tm4CVSWAyp3nDtTPbe8h1UPKmRDY+XMl/UCS6+8hzH3MGGrnKq9lzAaGaObSfmakCM7zK
	 zKOBzaAanWX9OptwtdlLjv6PaPoHOgJqGMLyv+ksYPA+UY/O33miDAvo/JsHH9vDPcTrq
	 3+EeXONsYoc8Ic6GSwZAS4QvSHCHIomCE7iHT6SQfVfNnZYbj3rjSWSK+Z0u5vbRRJ8hW
	 CTBdzx5iK4QDBtIgaSAP3k5A6YVT3fpMT2zI/2H8dwv5xADnW254b2UUCYYRu+lVvjA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CB6A81F0092B;
	Sun,  6 Dec 2026 01:17:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796519872;
	bh=7N38hqPIxM3L8xrLJoN59WTt7yOY5AfeTrFf9ozVDwY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Mag2DqvGFLQhxpOukHO162BibrxKHkIYOw2a3pSbcZi+vJIzddYJps9C31WAYSabR
	 M58briHvyGQ/W9zJ6b6QG0TATb9ZzytZaeHTK8/DNUP/xjHdWxUvhVoM81/L3qZbCM
	 cDpwKXrHxPufHJ+inAFY03zBds7/xQ0tjwZSWrobUsrk1rIWKExr5fcAZW+8dlvVa7
	 0n4AjDjzbFBapLsb17+j2hO3cw6wG3LFBAVMCQdru15tzzIDZ5mFJmeEYiwIVzxA+I
	 do9bi7zRZhOhlX19OKc+wWl45SyjbFqj5lPaY0hEO6m/Qi8eHjuxz2QoT8gJYPJO+D
	 hNxV74DDei+bA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5D8F55053D;
	Sun,  6 Dec 2026 01:17:51 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH v3 0/4] iommu/rockchip: page fault and reset handling fixes
Date: Sun, 06 Dec 2026 01:17:50 +0000
Message-Id: <20261206-iommu-rockchip-faults-v3-0-c74f38a3b6eb@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNwQ6CMBAFf4X0bE23RTGe/A/jAdpFVoGSFhoN4
 d9t8aAX43GS92Zm5tERenbMZuYwkCfbR1CbjOmm7K/IyURmUsg9AAhOtusm7qy+64YGXpdTO3o
 uNGAOWik0BYvfwWFNj9V7vrzZT9UN9ZhkadGQH617ruEAafevEYALXoEx5a7ITVUdTteupHarb
 cdSI8iPRQr1yyKjJRcIgAqUxPrbsizLC0pF+doSAQAA
X-Change-ID: 20261110-iommu-rockchip-faults-0c1e41c33ed7
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, Heiko Stuebner <heiko@sntech.de>, 
 Jeffy Chen <jeffy.chen@rock-chips.com>, Tomasz Figa <tfiga@chromium.org>
Cc: Simon Xue <xxm@rock-chips.com>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796519870; l=2446;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=1pK+g1ixdHpkdd014++UAbHgQElKJq8XkiZSuwuRmWw=;
 b=h+BQmeDAnmEylvwW7dCSG4pieMt6NjNsrg95KzhLLzfK94BPnUFaEj85bQV+BN+YLYfWo95HC
 qDj48xUrRKZDiO1/xLSh/LSj5Xq9FpGK2wV/GexjAPPN/Q8wZxGAFjW
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: aiyengar1990@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes for the Rockchip IOMMU, found on an Orange Pi 5 (RK3588S) with
codec jobs that fault (Hantro VEPU121 JPEG encoder, rkvdec VDPU381).

Patch 1 fails probe when an MMU bank cannot be mapped.
Patch 2 rate-limits the page fault reports, not BUS_ERROR.
Patch 3 fixes the swapped poll period and timeout of FORCE_RESET.
Patch 4 makes the stall and paging helpers work per bank.

The faulting encoder job itself is recovered by the Hantro series
"media: verisilicon: Recover the Rockchip VPUs from faults and
timeouts":
https://lore.kernel.org/r/20261113-hantro-robust-v3-0-82383c722ad2@gmail.com

Tested on the Orange Pi 5. In a page fault storm from bad JPEG encode
jobs the page fault reports are rate-limited (10 runs). With a
devicetree in which one of three banks cannot be mapped, probe fails.

Developed with Claude (Anthropic), which wrote the code and the commit
messages; I reviewed every change.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Changes in v3:
- New patch 1: fail probe if an MMU bank cannot be mapped.
- Patch 2: don't rate-limit BUS_ERROR (Joerg Roedel).
- Patch 4: rewrite the commit message, problem first (Joerg Roedel).
- Link to v2: https://patch.msgid.link/20261203-iommu-rockchip-faults-v2-0-40e11e3132ef@gmail.com

Changes in v2:
- Drop v1 patch 1 (log_iova() on a reset IOMMU): superseded by
  b62f4603b0d5 ("iommu/rockchip: do not walk the page tables of a
  disabled MMU").
- Drop v1 patch 5 (hold the master in a fault storm): it masked the
  fault interrupt, and Sashiko found races in it; the cause is fixed in
  the Hantro series above.
- Rebase on iommu next.
- Add a Fixes tag to the bank patch (Sashiko).
- Shorter commit messages and comments.
- Link to v1: https://patch.msgid.link/20261110-iommu-rockchip-faults-v1-0-b1dda574dbb8@gmail.com

---
Arun Iyengar (4):
      iommu/rockchip: Fail probe if an MMU bank cannot be mapped
      iommu/rockchip: Rate-limit the page fault reports
      iommu/rockchip: Fix the poll period and timeout of FORCE_RESET
      iommu/rockchip: Don't skip a bank whose state differs from the others

 drivers/iommu/rockchip-iommu.c | 79 ++++++++++++++++++++++++++++++------------
 1 file changed, 56 insertions(+), 23 deletions(-)
---
base-commit: 052bac98639386c83fc5d6d74a645fd993855fbc
change-id: 20261110-iommu-rockchip-faults-0c1e41c33ed7

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>



