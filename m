Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D31F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:38:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wS/sjEew;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBQ6B+sF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZsbYxaE2AoB+5ktylgxa0x3qrj8db6i9MR5sWmPfyXg=; b=wS/sjEewCIJ8k+
	B0eBTcc0eY2XrH5iX4dY7QkhCodrMruJay5vBl9IuSsL6sNS44oN3DFrRlSL33lfwQlpECo3OEM89
	7RBviedzhFaGFdyHj0XRlcKmg+kzwtnKQoHQZJOBpJswKvaBW6N8fuZMu+J+37oT59v5xLvq11W1v
	RaIQNjx2nOY9hHRGdkUAY39edY2kP+B9asj+AJb4JwdLgABbPvIYunST+9+z5hbmamiJchy281hBL
	yjayaSkr07NALoVfzRj9xw7POpq8AsTGflr0k8N7J9rWX6aTNem1Q0GdcKKNMjzVFFisS+B6wkq67
	+dUPpba1t6yWp0+vNaqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCoO-00000008s4a-3rIK;
	Mon, 14 Dec 2026 20:38:20 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCoB-00000008rv7-3bWU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:38:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 995EE414CB;
	Mon, 14 Dec 2026 20:38:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D85E71F01565;
	Mon, 14 Dec 2026 20:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280687;
	bh=ZsbYxaE2AoB+5ktylgxa0x3qrj8db6i9MR5sWmPfyXg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PBQ6B+sFxuP2pl2QmRFtBRf/W6tAogBgq+2yrPrkrHODDaPLACLX2isMvEZKpMJrO
	 XiErUEPJw6ssTZ8HzRggX7UqfT3x8uQawipLikaiT4x5qv8bGkcpL+kAQdK1PhcfjO
	 EGEvNpXHXHqMqds9gACtD1IhzOG7dI0k4j2Dl1yIszP3jHPnBjZlkUSGxQrwPnwbF3
	 zOHI9mdDQ+X6XsIDhU8fKTEYi99kBVhj0KtrAFV7G12rP9lpaysYHVK9DWbDtQ4exw
	 TRsk2x+eNYRpp79pJeUoibCmkrrlLCmA0qT0qcHJ5HdZOopKVUMn9g12J0U1P4Tbvr
	 UcNqS0y1ZEy7w==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Linu Cherian <linu.cherian@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] BBML3 cleanups and additions
Date: Mon, 14 Dec 2026 20:37:30 +0000
Message-ID: <179727143516.4173772.17849369110287441922.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127151157.406111-1-ryan.roberts@arm.com>
References: <20261127151157.406111-1-ryan.roberts@arm.com>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 15:11:53 +0000, Ryan Roberts wrote:
> This series updates the BBML3 allow list following a review of Arm CPU errata
> and implementation support. Add a comment to track why 13 CPUs are not in the
> BBML3 allow list, and enable BBML3 for Cortex-A320, A520 and A720.
> 
> Applies on top of v7.4-rc4.
> 
> 
> [...]

Applied to arm64 (for-next/stragglers), thanks!

[1/3] arm64: cputype: Add Cortex-A320 definitions
      https://git.kernel.org/arm64/c/7106131320d6
[2/3] arm64: cpufeature: Document BBML3 exclusions
      https://git.kernel.org/arm64/c/35c93d6e9c08
[3/3] arm64: cpufeature: Enable BBML3 on Cortex-A320, A520 and A720
      https://git.kernel.org/arm64/c/9f25400f93d7

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

