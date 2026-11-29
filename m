Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFCC6606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 10:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FChGXhs3;
	dkim=pass (1024-bit key) header.d=docomonet.jp header.i=@docomonet.jp header.a=rsa-sha256 header.s=20240125 header.b=Cn4asTMz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:References:
	In-Reply-To:Content-Transfer-Encoding:Content-Type:MIME-Version:Date:Subject:
	Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G6JHF/xRCZV5Wr9pYQCuNzMTAJnlLelH5RVkMZdD4vQ=; b=FChGXhs3NzjTI/
	vsWuY46o4o0Q7ylCw9EhJBALfZRRoxscgiBSc6KhPTJ3CN84vUz7JOKYwhTQBTdIljeGcjrvnOG+q
	qZ3Vpp19BVA1ID2VAIDd04AOwnSLAlZyfD5bbX1u/eNJ8V4L4k88pzX4D7Z2Gelby7Bc9a7hQdnOf
	Ehv6Gjqb+44NJvBWgTK3Bhj1Zw31De0BFdQiVS/2CF5FgSieygaIsL5P1h+DwzxayIrKnU8DBMoko
	9lRacCf5Y3e6uf7Ik3gLgd97PXlHjTUxfspz86o8rOiA7hjvSkkK53Zv+2A0lbv71TNiCajzfNQ22
	x9VLhkDnhTQeYTkzs9CA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXcSq-00000001rgx-0PGg;
	Sun, 29 Nov 2026 10:49:00 +0000
Received: from ocn-ckd-mts-122c34.ocn.ad.jp ([180.55.182.99])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXcSk-00000001rdz-2Ad9
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 10:48:59 +0000
Received: from ocn-spm-mts-105c1.ocn.ad.jp (ocn-spm-mts-105c1.ocn.ad.jp [153.128.190.234])
	by ocn-ckd-mts-122c34.ocn.ad.jp (Postfix) with ESMTP id CC81B2C000BD1;
	Sun, 29 Nov 2026 19:48:44 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=docomonet.jp;
	s=20240125; t=1795949324;
	bh=y9IG+SXkTb272tXemjcW58MlQe8rFyEXWwm4XBDOOis=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Cn4asTMzdoN4l0GNVHPrWzpLxDrnjC8WUQiDUsJ7VkSuHz7/rWXKGifdkTuks1ULj
	 OfY93HUwzSNTwWz9mLk4wtNbdII9RtAYtX/98L+eX+JBNQxN060qVqIiDCoywc/bT5
	 j4yT9iSFjDphDeoOPPS6r8LtWMiCQq9GzK9ty7b4=
Received: from ocn-vc-mts-109c1.ocn.ad.jp ([153.149.236.232])
 by ocn-spm-mts-105c1 with ngmta
 id 9990b1cd-18ec7e653ff9ec30; Sun, 29 Nov 2026 19:48:44 +0900
Received: from ocn-sdpx-mts-111c1.ocn.ad.jp ([153.128.117.205])
 by ocn-vc-mts-109c1 with ngmta
 id 8a552321-18ec7e65015136b4; Sun, 29 Nov 2026 19:48:43 +0900
Received: from docomonet.jp (p3688129-ipoe.ipoe.ocn.ne.jp [153.238.101.128])
	by ocn-sdpx-mts-111c1.ocn.ad.jp (Postfix) with ESMTPA;
	Sun, 29 Nov 2026 19:48:43 +0900 (JST)
From: "Shigeaki Asai" <y-asai.0816@docomonet.jp>
To: Young-Jun Hong <nirvanah@nirvanahyj.com>
Cc: Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>,
 iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH 1/4] iommu/io-pgtable-arm: use inner shareable for Mali LPAE on a non-coherent GPU
Date: Sun, 29 Nov 2026 19:48:43 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Mailer: HidemaruMail 7.47 (WinNT,A00)
In-Reply-To: <20261106054210.2893230-2-nirvanah@nirvanahyj.com>
References: <20261106054210.2893230-1-nirvanah@nirvanahyj.com> <20261106054210.2893230-2-nirvanah@nirvanahyj.com>
Message-Id: <6DD7FEF33C53392F3006A@docomonet.jp>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_024857_008758_3CF64A78 
X-CRM114-Status: UNSURE (   3.98  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/6/26 14:41, Young-Jun Hong wrote:
> io-pgtable marks every ARM_MALI_LPAE PTE outer shareable (SH = 2).

Tested on an ODROID-XU4 (Exynos 5422, Mali-T628 r0p1),
kernel 7.3.4, LibreELEC with Kodi.

With this patch, the board ran for about 4 hours without freezes or
errors. H.264 1080p60 (over 10 minutes) played three times and HEVC
1080p30 (over 8 minutes) once, without any panfrost errors.

Without this patch, the Kodi GUI never appeared after the splash
screen, and the following messages were logged repeatedly:
[   25.284080] panfrost 11800000.gpu: AS_ACTIVE bit stuck
[   25.295125] panfrost 11800000.gpu: gpu soft reset timed out, attempting hard reset
...

Tested-by: Shigeaki Asai <y-asai.0816@docomonet.jp>

(I used Claude (AI) to help read the logs and to check my English.)



