Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F12606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kgf81Xpk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZ1quH+Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=USPGzkP3glUAwaKaTUAbr1mFgr8pZGHrCxqhvVQgl+k=; b=kgf81XpkffsNQo
	vQt6+h00z1Cldyd85W39AfMfLcLdkjJcrhK0DhQ0tByAZ+0vZLA6sFBXeMeF4WDSm/UMWb4NwD86N
	0TAySYQEtGtjWzBgq3YiBHm2x9Yt8pJcDZKyC0CDpYYvXgUdDad457UzoclwIiiw+WdCP15dVAbvN
	wRJyJq0MCXUOaX5sSPDgQsC5JooBurk4pe4gahCEmtLbke3N9PEojY3nx8rJfBFQ9od3L/kijI6cT
	A3Yo4CFCZSJ7W1iSCWaoWeGVzgePJh3qjPXhuy4NP93xtWSqGluHu2iFfCOAm5wQ19PDs1jUvxwpr
	CHzw11q4V7sBxAMljBIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0M-00000005eLD-0YkN;
	Sun, 13 Dec 2026 20:17:10 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpzh-00000005e0n-1SDN
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F0C2740F3D;
	Sun, 13 Dec 2026 20:16:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99C811F0156A;
	Sun, 13 Dec 2026 20:16:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192988;
	bh=USPGzkP3glUAwaKaTUAbr1mFgr8pZGHrCxqhvVQgl+k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TZ1quH+ZweUEIddkzKgj4F9eW5dGu8Hv/ZyBSN5qTneK1B8mCs4PuA5iH3ciDa+Xx
	 az8nuWKA+MKI3ZfKJ9l3jhXkluH4OjTqAQb0aretZex6VpoMY5Z66iR5Nyyb0+KRED
	 jgmPpXvWWFcG4PxgXmCMZEnxOUmKp4y6frHIfoKBPWZKDZ+VARJz2lZW0gm0EGrEmj
	 uPYj1MhUJ12ZnPqRqrOMPMe5JXwpCngZ+nBzaoSFJj1mKI7oq0Al3H6VZTgawLpdZK
	 xwJKEGWQpyTp8pEcJUHSW/cNEy5x8zJMmjavi26D4IaPdQ65++TbxLTZ53c0uoNheS
	 AsAY00l/uPk4Q==
From: Will Deacon <will@kernel.org>
To: Jirka Hladky <jhladky@redhat.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	kristina.martsenko@arm.com,
	luyang@redhat.com,
	dockseed@proton.me,
	jmario@redhat.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4] arm64: clear_user: keep alignment padding out of the zeroing loop
Date: Sun, 13 Dec 2026 20:15:35 +0000
Message-ID: <179717324358.1220243.9439684244441016182.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126161526.1745191-1-jhladky@redhat.com>
References: <CAL2CeByu46f48j8O9=237fvhpPUCsKjOZkFuuHU3xrr3wVF5Eg@mail.gmail.com> <20261126161526.1745191-1-jhladky@redhat.com>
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

On Thu, 26 Nov 2026 17:15:26 +0100, Jirka Hladky wrote:
> Commit fe59e0358d9b ("arm64: lib: Use MOPS for usercopy routines")
> restructured __arch_clear_user() and moved the loop alignment inside
> the function. In doing so, the loop label ended up in front of its
> own alignment directive:
> 
> 	1:	.p2align 4
> 	USER(9f, sttr	xzr, [x0])
> 	add	x0, x0, #8
> 	subs	x1, x1, #8
> 	b.hi	1b
> 
> [...]

Applied to arm64 (for-next/misc), thanks!

[1/1] arm64: clear_user: keep alignment padding out of the zeroing loop
      https://git.kernel.org/arm64/c/0cb8169f600b

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

