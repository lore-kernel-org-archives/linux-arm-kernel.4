Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40594606A331
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 13:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LY371/eJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXy7QDN8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3Zmq/a+gFzVFhP/i4anLu31Hyy4C3jesQEZzDy44iT8=; b=LY371/eJWhfTB0
	+zIfhXD4FAqL977NJxBLg7u8+8wpx0PMqQ1dDM9R5S19imR/23eDlEPcFh2r1tuhXAOg62S1cJW3A
	+u4gYaDa1Kco84Q2NcUEG+2PnlUmU9WtCEHnAcxMXEzLQ8CrM9ASMV0ttKQHOFF5UK4b8VcZuBQbS
	P3RNJjbWYbvDAaiRo7AZNPnQ5hBunRrFNM9vygiwHlEew5KCPgSLFzkpR40xIutvZAL3/13heUrjF
	mEiaa9+a/Bwjx05SLxMDoSr4hKox6w45CeCyomQu6hZCCF3p6dC2jjcMM2s5mr7pai6WvdhARRM8k
	Gf0Cw5JfZKfe9AzUogFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjXw-00000004xlO-1AEg;
	Sun, 13 Dec 2026 13:23:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjXk-00000004xeF-0aIC
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 13:23:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D706D60102;
	Sun, 13 Dec 2026 13:23:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24F581F00936;
	Sun, 13 Dec 2026 13:22:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168180;
	bh=3Zmq/a+gFzVFhP/i4anLu31Hyy4C3jesQEZzDy44iT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NXy7QDN8qpxj2x67rIFY5TibfytpWYjAwsV2QC6ZituoTIQhjrJjOn3z39bhlqm3n
	 bC3IRq6NMvuG8kOt+5vOLGx0YWj0aEQq/tI3r7GOogdwSUsXwFGueg0xnPUDTqjcTP
	 Pzewjt9/7fpSCY8gGl05hq7owRVnX6zVfqwc81jRQCoYfwZ5HifnBNbMvO+vRniUN+
	 Tt56elA7VlPEPtbAePW6s5hxjJjcHdrxJEabhAnNiTYCj1BF16ouIEk1z/oBY9Dm1n
	 DfPRwzpnhKDRJGHR0XUCgegYV1XnWMcg3iFFpYcEjm2yDFUUzcZ6wM5CWTFi+4gfO1
	 3F8Jh5vr6/qyg==
From: Will Deacon <will@kernel.org>
To: linux-arm-kernel@lists.infradead.org,
	Ada Couprie Diaz <ada.coupriediaz@arm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Barry Song <baohua@kernel.org>,
	Vladimir Murzin <vladimir.murzin@arm.com>,
	Puranjay Mohan <puranjay@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Xu Kuohai <xukuohai@huaweicloud.com>,
	Lucas Wei <lucaswei@google.com>,
	Mark Brown <broonie@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Tejun Heo <tj@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>
Subject: Re: [PATCH 0/2] arm64: insn: clean-up memory barrier generation
Date: Sun, 13 Dec 2026 13:22:31 +0000
Message-ID: <179709801591.2719207.2641630284222786314.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261016165140.254791-1-ada.coupriediaz@arm.com>
References: <20261016165140.254791-1-ada.coupriediaz@arm.com>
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

On Fri, 16 Oct 2026 17:51:38 +0100, Ada Couprie Diaz wrote:
> This is a small follow-up from [0], taking Vladimir's comments into
> account and going a bit further in cleaning-up DMB/DSB generation.
> 
> The first patch prepares for inlining and cleans-up the enum cases,
> encoding the values directly and matching their numerical order.
> 
> The second patch inlines the barrier type check and the instruction
> generation functions, allowing checking at compile time for invalid
> barrier types (only non-deprecated types are allowed now) and safe
> usage in alternative callbacks.
> 
> [...]

Applied to arm64 (for-next/insn), thanks!

[1/2] arm64: insn: clean-up memory barrier types
      https://git.kernel.org/arm64/c/91df52e0ba0a
[2/2] arm64: insn: make `aarch64_insn_gen_d{m,s}b()` alternative-safe
      https://git.kernel.org/arm64/c/5ae810ae2a5f

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

