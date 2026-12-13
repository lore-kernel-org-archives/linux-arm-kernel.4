Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B58606A336
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CC1rhwFt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JCppkmcW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QQNweqtEZmm4CLt62zYIfLKQc1KwlApGJm6eozyuO5U=; b=CC1rhwFttBClsX
	ML6Rx8tcGqvZkXHxgx2fIrxN0sqJMslToUKkKFfVMmZop6Nt8UfBQxxfSo+47xxDRliTpTTnd7NUO
	wZ5einwkj5GqoRJH2g5D+zVDWvubnsdq/17KDolIHCR0MJ9xanvo+qqcU2RFUYk1QxM2W5+R4pDMi
	+rlKRhpET7E5dyqpjUJt5HMYFp6OQIQcmLLoxIIOTznoz12zsOXwIFGtOWUS5MPN0LPi0XBCiSvBT
	jAkjH8CFNIx5GYoQIO8/GA2dfIoCnCHhvQqRjZfNO55108OIIRnHEKG6iwBarFCa4tIGT5lxANs30
	SqsBZMdbS2gLJ00geXUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpzX-00000005drJ-3YGL;
	Sun, 13 Dec 2026 20:16:19 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpzM-00000005doU-3gij
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 62F82444C4;
	Sun, 13 Dec 2026 20:16:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57C5B1F00936;
	Sun, 13 Dec 2026 20:16:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192968;
	bh=QQNweqtEZmm4CLt62zYIfLKQc1KwlApGJm6eozyuO5U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JCppkmcW4JNxGSLcppuu7kVqA7paQanaNa8+bMkmvCVMdT+xoC+EurPjacCx5/uKm
	 qLe3ue3cgJGWBg++JhyicpY5CzMIcrkfc2WqQ5d8CBs+WL+L4wwR73ugmBCynBVFsy
	 ZV2KBtGZIxb+DqmmdIvmB0KQGyocnJSGFJE3BxFR4KCEH4f59BDgY2Zf3KNtNmsdlc
	 ibysQOQjN5yYNkE96smFcPsif9FZz+yu1uDtUCm/nwq5WD1dudHsCJ1q1w5iZcCaey
	 ncqK1o57Iaa+fzQ/f1ub5qY9xq5YbXO0yXXGA9lfSNxW2AKFP/gepxGpwda8HYIgxq
	 JH+TQriSjt9Lw==
From: Will Deacon <will@kernel.org>
To: linux-arm-kernel@lists.infradead.org,
	catalin.marinas@arm.com,
	Anshuman Khandual <anshuman.khandual@arm.com>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Daniel Cashman <dcashman@google.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH V2] arm64/mm: Limit ARCH_MMAP_RND_BITS_MAX to 23 for 42-bit VA
Date: Sun, 13 Dec 2026 20:15:28 +0000
Message-ID: <179717708881.1304689.16949579740498821694.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201034834.700673-1-anshuman.khandual@arm.com>
References: <20261201034834.700673-1-anshuman.khandual@arm.com>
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

On Tue, 01 Dec 2026 09:18:34 +0530, Anshuman Khandual wrote:
> Reduce ARCH_MMAP_RND_BITS_MAX from 27 to 23 for 42-bit VA configuration on
> 64K base page size, which ensures randomization range remains within total
> available user space.
> 
> It follows (ARCH_MMAP_RND_BITS_MAX = VA_BITS - PAGE_SHIFT - 3), established
> via the commit 8f0d3aa9de57 ("arm64: mm: support ARCH_MMAP_RND_BITS") which
> got changed later in commit 51ecb29f7a65 ("arm64/mm: Define PTDESC_ORDER"),
> rather erroneously. Revert back to that earlier comment but using the macro
> PTDESC_ORDER instead.
> 
> [...]

Applied to arm64 (for-next/misc), thanks!

[1/1] arm64/mm: Limit ARCH_MMAP_RND_BITS_MAX to 23 for 42-bit VA
      https://git.kernel.org/arm64/c/50d2da764041

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

