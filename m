Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DFCD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 13:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GzHNHARY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgTm5Yr0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yzXHfiC7JFKuPcl7rbqgkwUzEWj07BP02gsvQukN/7g=; b=GzHNHARYXwHWpb
	pZzYWTN4JErwRkvPagZd5BNsISNIIiQNWx0xuPRFxmFkTrqWkfHPJvzhkqOlyN+2IVZ8/wU2xLDg7
	bI122OxKVGFmcUAF0BlfCU5qDFT9OR2j0bPT0KLD4wmhQ9y8gYF3X/F0LdPZKp/1vW7QaaX7nZsLt
	1r03kLBIR9sbiVBxLhWpZlXRtgcSpA28tmEmxQNXmcr40RIwvpOgKnWWxA0V4fQCf6I9kHe7vysWC
	KZNiDp9o0EVhRsTFUelEmwUM5h/dUIeYI6NUCa/BcmGgyTix2rECYSOvgJNdQNXipNnchEnLbUxHa
	dZIKcP2k/7RIu7lh8a3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjYx-00000004ym9-2QuC;
	Sun, 13 Dec 2026 13:24:27 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjYN-00000004yDf-3lht
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 13:23:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A3DDD451D5;
	Sun, 13 Dec 2026 13:23:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 207EB1F01579;
	Sun, 13 Dec 2026 13:23:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168231;
	bh=yzXHfiC7JFKuPcl7rbqgkwUzEWj07BP02gsvQukN/7g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VgTm5Yr0SbVLSVHHCKXi5s4iz0Z2ZLW0tAZ+yejVUJZRo9GxS6nWk0D4xAc3qJi9M
	 VqbFsoDSkiNl3SHMZ3XYf23JoGxyJbgGlhu0LwaEQ8z9I6h2bUmFm1wqil5jSv3vrZ
	 jSTjIuRxu7XTFxJKNiihlVIu7Hg47S2+wLDmPHyP0VKEb6dPpQQUJNyiA7E4BmUFei
	 6oxuzqXIdSY5eDwm85IIXiklNdBSBVxxE8MPMTQpU+jbIg5CC+acJ2ym24vEkNWPQT
	 G3OVovY2iXYWyYPwjWgZXoR86vYhUj7gg8jzkvZYAf/Vm6Ttk7+j17Rblw8J3L+6gr
	 dy9Tg22Pqv8LA==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	TAKANO Mitsuhiro <takano32@gmail.com>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Zenghui Yu <zenghui.yu@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] arm64: errata: Fix two Kconfig column entries
Date: Sun, 13 Dec 2026 13:22:49 +0000
Message-ID: <179711426813.3218299.10036357615788026606.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124154446.1094507-1-takano32@gmail.com>
References: <20261124154446.1094507-1-takano32@gmail.com>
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

On Tue, 24 Nov 2026 15:44:44 +0000, TAKANO Mitsuhiro wrote:
> Two rows in the arm64 silicon-errata table have a wrong Kconfig column:
> one names a symbol that does not exist at all, the other misspells an
> existing one.  Both changes are Documentation-only.
> 
> The text was written with the help of an LLM assistant (Hermes Agent);
> I reviewed it and am responsible for it.
> 
> [...]

Applied to arm64 (for-next/docs), thanks!

[1/2] arm64: errata: Set GIC-700 #2941627 Kconfig entry to N/A
      https://git.kernel.org/arm64/c/bac6b5abb969
[2/2] arm64: errata: Fix Falkor E1041 Kconfig name
      https://git.kernel.org/arm64/c/ee4f025736b1

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

