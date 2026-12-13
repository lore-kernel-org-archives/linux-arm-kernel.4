Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E2F606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ybLqUIZ7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLxh0cn7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G2HfT8oXxTFq9hOFOrNOq8FXRUs1qoXYmV0gFmvzXOg=; b=ybLqUIZ7nS+GCF
	M32AKWYWx6A40/XLWgfzY4VPAxVEgUwhBPyEAp9n+AspkNicDaqQ5ghnAdKoagBgJmhKs1QDeYopp
	rBkEW7iv0HeRmQO3NKRBOs4lG/BBXDaAZhrfmVXGj7nqOHfXkcKECkNl6PIIgv1cOYR5cSo//voes
	6W9HI2+Lu8wxpBdefWSyZ1kG382HMc7LPlhy8I6nL2VBtgddQW7PegbjJFIU44f8z5jm3lUXSc6jr
	VfLUA+yrMZd3xL8N3SnSDD8V4h2aVdC0RkCXcsLrRpEEXHgkzBdq9lEja1mtIJTC74dZ4nLoNCQaQ
	ksHS5bSmTspBEbxDziUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0P-00000005eSx-0I8q;
	Sun, 13 Dec 2026 20:17:13 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq02-00000005eEU-2xit
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7751A41B0F;
	Sun, 13 Dec 2026 20:16:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B4271F01562;
	Sun, 13 Dec 2026 20:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193010;
	bh=G2HfT8oXxTFq9hOFOrNOq8FXRUs1qoXYmV0gFmvzXOg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fLxh0cn7dstqMNG1L1BDdHxeub15GvCe74hmcZX/ZLEpt5Ln8EX2X34Buq1icTwc5
	 0j4Ag+HHmLRECLHSpKUak07ZbQCPFt11nG/9Vh+xUnMbXNJaEwSFizewTfdMg6/FhO
	 xdQq3lzFAFaxz0XCkWRW+IBS6o9MUMI+aS5smKFJa960i22em5SLaUyfwNIOSYhUlq
	 1Y2IZGqyN06Vg261dS3UhcgSM1OcNEvXRp4PcgafGLdcf7fAIszWT3SGbxCRLapJX+
	 3dpLHTbX7Y29EZySNeDDMbQ6hDJejL69Y2F38YJSBHvZ2KuVLKxxGSz4o163csSu9A
	 /5/+cxzqkNNTw==
From: Will Deacon <will@kernel.org>
To: catalin.marinas@arm.com,
	Nilay Vaish <nilayvaish@google.com>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	david@kernel.org,
	yang@os.amperecomputing.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: hibernate: save MTE tags for all pages of a hugetlb folio
Date: Sun, 13 Dec 2026 20:15:43 +0000
Message-ID: <179717995830.1338142.14885347951125843536.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211002150.826553-1-nilayvaish@google.com>
References: <20261211002150.826553-1-nilayvaish@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 16:21:50 -0800, Nilay Vaish wrote:
> hugetlb keeps its MTE state in the folio flags only:
> folio_set_hugetlb_mte_tagged() sets PG_mte_tagged on the head page and
> leaves the tail pages alone. swsusp_mte_save_tags() nevertheless lets
> every page of a tagged hugetlb folio fall through to page_mte_tagged(),
> which tests the per-page flag. That is false for every tail page, so
> only the tags of the head page are saved and the tags of the rest of the
> folio are lost across hibernation. page_mte_tagged() also warns when it
> is called on a hugetlb page.
> 
> [...]

Applied to arm64 (for-next/mm), thanks!

[1/1] arm64: hibernate: save MTE tags for all pages of a hugetlb folio
      https://git.kernel.org/arm64/c/f7f07e6f9999

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

