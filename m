Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D19606A6A4
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 13:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y+oKO3N+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DA5mJQql
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=79olbyLIdtGReBZ+uVCF0/m42lKFLwjsr1mj3k7qYwE=; b=y+oKO3N+BKYKhh
	hnCunosNVUpXiPq1KC/5Losz3M/FRQn+lOuNW/ePVK/RpHUGLHBR4BC8j8uMl4LZW4k+VFmPu+8ow
	VixQ6N4oHvRPF71v4ZWWIOxaXQyaEgfwhTRQ5uKC2NPx4z3S/jov4vL8I8Zh0+rRkDF11ZO6dTTIB
	+BBJCTl7+QGDZqZ/V1hNdTflm7tgy7kzmfTga0uWX40oY5pTde8Dm5QM6/1yF5jPwN4A4mNl2qfdC
	3O4GlagByibK+j7xQDuvRN7LyNErvP8bZrUWXa85lHPrhFxzthAqQPofEDHKComE4zJsyUnIUqByN
	31XZy4dUIMO/MbX7E7Uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjYJ-00000004y6N-0mz1;
	Sun, 13 Dec 2026 13:23:47 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjYB-00000004xzs-3SNZ
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 13:23:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3C551611A9;
	Sun, 13 Dec 2026 13:23:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 663EB1F01563;
	Sun, 13 Dec 2026 13:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168217;
	bh=79olbyLIdtGReBZ+uVCF0/m42lKFLwjsr1mj3k7qYwE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DA5mJQql7B5GkqUcmc5P9RJ4lF9UTmbTxNTAnk1yvctrWv47ImAwNoTVsrogKdCDG
	 e/nRHihyhOT44PPRlhJxlZhgKwYNE5Is7cmACMk7yiv8UFODBhiZKZOThkRSMLnuEl
	 uElVquea2yuIxfN6Xabl80LgjrFVzkCD/BVBNleXZssHOatiZY2mMHlRVEGlqxJaQK
	 cZbIVw1e5N0BAqcnGVGKXEnNNtY9qPJ9x/yRCnbTCqSpMUMOGbh+S4NZ3+EwWqZs5P
	 QBTnV2LZ/OJrugL+u0wASZkfoSiv7B/I+0gaWT/W+6Mbvx7scpJAFG9RTM3zz/K5Ib
	 24aLstgizI4jw==
From: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH] perf/arm-cmn: Sanity-check DTC discovery
Date: Sun, 13 Dec 2026 13:22:45 +0000
Message-ID: <179710232443.2966193.16442325975787321151.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <a1abc2ce99b91db64948cfc3b639c878f896858c.1794245895.git.robin.murphy@arm.com>
References: <a1abc2ce99b91db64948cfc3b639c878f896858c.1794245895.git.robin.murphy@arm.com>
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

On Mon, 09 Nov 2026 17:38:15 +0000, Robin Murphy wrote:
> With the device isolation feature, the control registers reset to
> the "all ports disabled" value and so require explicit programming
> by pre-boot firmware. Apparently if firmware forgets to do this,
> we can end up skipping all leaf nodes in the discovery walk due to
> the CMN_CHILD_NODE_ISOLATED flag, and thus dereferencing dtc[0]
> uninitialised in arm_cmn_set_state(). While this should only ever
> be an "early platform bringup" kind of issue, it's not too hard to
> fail a bit more politely in this case, so we may as well.
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/1] perf/arm-cmn: Sanity-check DTC discovery
      https://git.kernel.org/arm64/c/010bee81ed07

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

