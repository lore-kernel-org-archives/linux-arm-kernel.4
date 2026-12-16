Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE609606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 13:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HRQm3+RJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpD1wctS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JnwoWaHM4dZTjYASTNqH7cEm+OFj/gM1hkSr/zsg/Sc=; b=HRQm3+RJUtlvYh
	vwA7u8ioFeuTPj4swldn6wcMpdu7x1ygDhYz4+ezTXc+NGICwvxCAZOMtc32tcy9QTDqvOEjHODvc
	6CFSd/wFBrAaQuqhSDszJMuR71n+ZXOspak4IZkRNlm8803QuurhztZS7VsiPFLL2sQbSaJnJ19xb
	BTxkUdOiJtNmYMqqONvmQX0LO8k7Z5EBcCjti6fmSDg9nBG4NvV4wCpd/rpxtmbtxo2VJUKanxTRa
	jqBqKLX6eDk9hsxdp+dIE5p1TQq/Tm63ukspI/dYJBVurR/jSRtzS2T7Ne+dZRoGy63c23sWlMMS5
	CUGbubj6M9D4lxWcYGXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoz2-0000000DrDH-2HEN;
	Wed, 16 Dec 2026 13:23:52 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoyt-0000000Dr88-34jt
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 13:23:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3000F61208;
	Wed, 16 Dec 2026 13:23:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F3191F00936;
	Wed, 16 Dec 2026 13:23:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427422;
	bh=JnwoWaHM4dZTjYASTNqH7cEm+OFj/gM1hkSr/zsg/Sc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZpD1wctSVhqiVdvxBe10UFwRYzsAD+GjFKhS7WyUatUrvsUIeefB+v4t/cNi1/Pzg
	 KDQG8kmbXYpA/mtCJ6njOTYU74RE6y3B7qONkfpgp440vb3sxjyfoFyw/i+IeVbf0v
	 PTWY3gAL6Fb//66CeMFj721BUVzi2jUCZuaX7cSGonoM//fLvB7Wqn2WL/97r1H1uP
	 eATBtwOv+RKPwut+vLhmDoqF+ksbunYN3Znp7A0Gef63WCAW7Fhf/5GzhETzJmdU5C
	 C6ZL3IrStt58Y4G+esV5+GxpJ8SRcGQ9JpXy9zVMTXbt+TPlJkVUaQhURQkT7z1qR3
	 /CsJV0LXbNpnw==
From: Will Deacon <will@kernel.org>
To: Mark Rutland <mark.rutland@arm.com>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	Colin Ian King <colin.i.king@gmail.com>
Cc: catalin.marinas@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	kernel-janitors@vger.kernel.org
Subject: Re: [PATCH][next] perf/arm-bmu: Fix spelling mistake "oveflow" -> "overflow"
Date: Wed, 16 Dec 2026 13:23:33 +0000
Message-ID: <179742573989.3076934.2367433035665290716.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214200600.404230-1-colin.i.king@gmail.com>
References: <20261214200600.404230-1-colin.i.king@gmail.com>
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 20:06:00 +0000, Colin Ian King wrote:
> There is s spelling mistake in a dev_dbg message. Fix it.
> 
> 

Applied to arm64 (for-next/perf), thanks!

[1/1] perf/arm-bmu: Fix spelling mistake "oveflow" -> "overflow"
      https://git.kernel.org/arm64/c/fc8675a71f59

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

