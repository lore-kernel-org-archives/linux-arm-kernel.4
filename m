Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4417606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xxVdexrn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFVBy3Ms
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=81vyUf1RvqdYU+Xwqy0JzQW6oDF9p6ceNHxCSHgeAyE=; b=xxVdexrnaME7f/
	J4ILAw+21NpNpW8mDTd5Z35QTRyedv8++l0t9ZxozuEGWw13wIgb290zvc0VtFTHJGUjko97zz1sw
	CQLvGu8qnNd89+4IoIfYsXoQI7kLOeB/ysJPoimvXDRvUZ2Q171rciBZup3DpO7RAcHNmJjDGownh
	PYTF+5D4u3ix1FtQB7ytIb0fJkJxQuhbICz8bZ7ZU42Cnkl8e20Cl2YwYHNJWDN6sjOVsBTbL8fgo
	NAeIqxdDUrwB87UZzHqTde9XyFbeDCrFSqEjUrdWMt9G+auJjeC5DxMKv8RbpxuSQz+NHGmht1KoJ
	MmsvrGwJ9RrPPIJu1m3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0N-00000005ePG-1I2D;
	Sun, 13 Dec 2026 20:17:11 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpzv-00000005eB7-0mwu
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EB989410EB;
	Sun, 13 Dec 2026 20:16:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F7D11F00936;
	Sun, 13 Dec 2026 20:16:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193002;
	bh=81vyUf1RvqdYU+Xwqy0JzQW6oDF9p6ceNHxCSHgeAyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kFVBy3MsC0N8Vom8if9sNOTKFZwphjjlCaxKuRVXGdbGUFy0nQaU4mI5Jv57nZvXx
	 vjtTFpsGSVO7/5//DTJnhi3FTkkpqV2+Z3zxEkvLuBtGB5JOPvypoZyG++uJe7Is0k
	 IK+kMMBjWRh+wvAEvoFqcEy7LLSxmU+NRCN3MPQ/Y8XhMG3NkBdjhNXf97y4RPPsjr
	 HAmQ95ATh8yNm1nwaZ2BKOXqbKamRRPmLacXmrCaYsYXuiCmEXC6FPUUXH5AflvUD3
	 zE55phygNHXQQ7l3UcMhaRsZSgxJn2o8gulCPofcUvkh+gCFz0m3jE7QzV43jCC0WI
	 1lj9vrLzyxI2w==
From: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Leo Yan <leo.yan@arm.com>
Cc: catalin.marinas@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v2] perf/arm-cmn: Terminate the discovered node array
Date: Sun, 13 Dec 2026 20:15:40 +0000
Message-ID: <179717768832.1310991.18103888036243579605.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207-b4-arm_cmn_fix_node_sentinel-v2-1-a0214c47d880@arm.com>
References: <20261207-b4-arm_cmn_fix_node_sentinel-v2-1-a0214c47d880@arm.com>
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

On Mon, 07 Dec 2026 12:31:54 +0000, Leo Yan wrote:
> Discovery writes a child's type into the next free entry before deciding
> whether to keep it. If the last type written belongs to a skipped child,
> the entry retains a nonzero type, so node walks can run past the end of
> the array.
> 
> Clear cmn->dns[cmn->num_dns] after the resize attempt so that node walks
> encounter a zero type immediately after the last retained node.
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/1] perf/arm-cmn: Terminate the discovered node array
      https://git.kernel.org/arm64/c/194677382222

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

