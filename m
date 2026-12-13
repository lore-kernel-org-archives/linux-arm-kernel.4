Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE307606A6A4
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 13:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oPbcPX1H;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JT/5wUt2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Xa7s4FgMcnTmKypNW5Z+39Uhd8o+GUXW7bnWnhC4z3s=; b=oPbcPX1HNxjdDt
	t4ePsMM8G6np63UcltjpEAGtIaKcuYp0T8CF3o9oTgYPctaXiaOvgE73BREjmo6HSCGc6/IiNCGqf
	8tEv9ZE5FK69c5UiWCCBoDQBVERnmwXFeJaaigIpFyALSv72Gk8qn3n66C3kCeiq11RO0HcgLFZnS
	2HuUrNfzBA7g40JTh0+mGq6/V+PRsFgjTfqm2bUCxJEqkFok9mV2VWIl5QIZYdMMRphp+2v6Mdb2x
	o5xC97Y++TR6Bb270dOPc9QZjBiQiM2Lt8GdyuHjeSJqyEEVx1kzKrPT/wJoRGsg/YzWkLvOO2xze
	20kzfuGC4Qrg7eVmFcZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjYI-00000004y4i-2LRE;
	Sun, 13 Dec 2026 13:23:46 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjY5-00000004xux-2cNd
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 13:23:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 632BD42A96;
	Sun, 13 Dec 2026 13:23:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C638D1F0156D;
	Sun, 13 Dec 2026 13:23:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168213;
	bh=Xa7s4FgMcnTmKypNW5Z+39Uhd8o+GUXW7bnWnhC4z3s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JT/5wUt2Xl8KpqSAdFUaYo0GstVGgh7/uXIj8cqcRbCgXLNzlIy7KM+ug70WjS2Hp
	 8fqozluWC6kK6qQdKtPK+3VgXj0cE/kZCiUcR6FUhzfSJcZxLVTe2WnrWMeu9so1aN
	 E8SSIUJE1ZT6pVi25dR6VqPg4eL9TW4wQr+awcZh2jyrp2ei59P4p2J1X87rhR1idQ
	 rR5tDx6z8BrkL11dQc1WeM2XP9of7ALvJxlH+4bsGcXfDFyfKxKrrw8rFIhCqmhhHQ
	 6oljKcS7xB27yKWbcSU/cFhaSMEaUBkAmTY3M8TK6lElpsptli1E0k18k7JwsSY9i6
	 CGMUgZZmZvQdA==
From: Will Deacon <will@kernel.org>
To: linux-arm-kernel@lists.infradead.org,
	Kevin Brodsky <kevin.brodsky@arm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Linu Cherian <linu.cherian@arm.com>,
	Mark Brown <broonie@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Yeoreum Yun <yeoreum.yun@arm.com>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 0/2] Add test for atomic uaccess with permission overlay
Date: Sun, 13 Dec 2026 13:22:43 +0000
Message-ID: <179711346586.3162941.2347505045027959429.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261119-poe_futex-v3-0-0baeb0aee0d9@arm.com>
References: <20261119-poe_futex-v3-0-0baeb0aee0d9@arm.com>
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

On Thu, 19 Nov 2026 10:56:17 +0000, Kevin Brodsky wrote:
> POE is not currently enabled at EL1, but my series [1] protecting
> page tables does exactly that, and it has revealed an interesting
> issue.
> 
> Regular uaccess uses unprivileged loads/stores, which have overlays
> applied and are checked against the user's POR_EL0 as intended (same
> restrictions as when accessing memory from userspace). In some
> cases, such as atomic operations when FEAT_LSUI isn't available, we
> need to use privileged L/S with PAN disabled instead; overlays are
> not applied in that case.
> 
> [...]

Applied new selftest to arm64 (for-next/selftests), thanks!

[2/2] kselftest/arm64: Add test for atomic futex uaccess with POE
      https://git.kernel.org/arm64/c/8883e24372ec

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

