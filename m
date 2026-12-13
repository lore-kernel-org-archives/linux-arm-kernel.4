Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E12606A336
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e0+GNwVq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhltHIgS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/jDhtcU7SqmRway0coIvrGSk4gaEMp32DfDSCwx46Rc=; b=e0+GNwVquRU1TZ
	a1UNgKZzXLJUrSJpWHzpiUbFNH2S5dSk9zDH8nI/OWSxtEhfCl+yraA4piv9nCfQcM6jVIvpWGq7G
	PEgo9+2JD1/dumMnMaDhychFV1LMfBSk/Jb2X9fOsV5pHCrZKRmsU6HyqSqUotlhvGpNkPpUWEFSP
	sXpRMyP+EoEBj4ETwHbuC7DYGUpdGPi6RlQWUmdOy1994t8OmVHfnZrvhG0nnWWolHHgITE+K0KeJ
	zw+V90i0WlrjstDBKLUdQzCRLxyCVYOGJwBG5Hp4J8J/mjp4v05SX1hEoFBLpzZOn6yWSIxHwmMGD
	zG6JmlkuQhNhtziov0NA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpzY-00000005drT-06Dh;
	Sun, 13 Dec 2026 20:16:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpzP-00000005doz-376m
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0ABAA60DF1;
	Sun, 13 Dec 2026 20:16:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C97C91F01562;
	Sun, 13 Dec 2026 20:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192970;
	bh=/jDhtcU7SqmRway0coIvrGSk4gaEMp32DfDSCwx46Rc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jhltHIgSIiokP5712QCSFXif3Ghb5i4BB3N9U3ZdhS62zyld1QkOcEXzVfx/zrt4V
	 uJ2RCctnZKdMhZ1emPZx1jpB4cZQ0xDZmQOnjiN1zsih+kpjp/gntp/7n9qcYeXG92
	 J2x5G6NYuAQHtkat3gkMdgcKydX6adqsE4NqjhVEXlAMS4YPdNY6LWnmMg29/303Uz
	 8UeViihX6dArZMlh/8cpQ/GUzK7gWbd+6r6UHdrT7jXTu3sGfDiRrIjpSufsgjwora
	 XXJxpu8Gwv53cxWV485SRZGt8r0XE8gfvB9i51cp+SoDuBK5o6mCRieyGu2c49iXsx
	 FjggaiIxBMMtA==
From: Will Deacon <will@kernel.org>
To: linux-arm-kernel@lists.infradead.org,
	Ard Biesheuvel <ardb+git@google.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>
Subject: Re: [PATCH 0/3] arm64: Combine module .init.text with .text
Date: Sun, 13 Dec 2026 20:15:29 +0000
Message-ID: <179717124097.1154171.9527270251860732445.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261119165825.1793558-5-ardb+git@google.com>
References: <20261119165825.1793558-5-ardb+git@google.com>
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

On Thu, 19 Nov 2026 17:58:26 +0100, Ard Biesheuvel wrote:
> This is a follow-up to "arm64: Implement support for BTI veneers" [0]
> which adds support to the module loader for indirect calls to functions
> that were emitted by the compiler without a BTI landing pad.
> 
> This series takes the ppc approach, and simply combines .init.text with
> .text when loading modules, so that cross-section calls in the same
> module (which may originate in the same compilation unit) can never go
> out of direct branching range.
> 
> [...]

Applied to arm64 (for-next/cpufeature), thanks!

[1/3] arm64: module: Keep executable init sections in the core text region
      https://git.kernel.org/arm64/c/3f657d9ca96a
[2/3] arm64: Re-enable kernel BTI for compatible linkers
      https://git.kernel.org/arm64/c/be280b69579f
[3/3] arm64: module: Revert separate init PLT and init ftrace trampoline
      https://git.kernel.org/arm64/c/81364f31db69

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

