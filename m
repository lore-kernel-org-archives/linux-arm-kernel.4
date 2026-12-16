Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E41606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 13:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GvCMq7vQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwbcPqEe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lQpnOl72du5H8XnGgLyLoKXxBfPgyFgsCMepAODfEU8=; b=GvCMq7vQwE9ynJ
	FxrR/gC89/l5IFldPP+QXOG4e0bxJP+7nFpJ9DzLlPWMEz4mCDUHNwBXtiXV1LChbNZRO3YJ9/aOQ
	mZfENo6KjD8ONb4nv3jNtpmLt/9ajKIWoR3aBnymjBallJET8mmU6+C5M++wKSFXCdFjQFi3vGEVQ
	loqmsIhg0gstFmGSwUo3sEfRb7t30CFpLVIxT7ZApuFZgGOh1Vi1Pu03mzGLNDkClfaVq7+2IYp9d
	f/PZjwStluUepyPzc4OKnM4OGIE+z4uVhEoxJoABJmyv+OJv/+o3wOSuZWMwcmx9iwE2IVLOHbsdY
	17d0YFkUyHl/u5oNLnoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoyt-0000000Dr8A-1nyA;
	Wed, 16 Dec 2026 13:23:43 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoyr-0000000Dr6k-2RJm
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 13:23:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C602B61401;
	Wed, 16 Dec 2026 13:23:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0151C1F01567;
	Wed, 16 Dec 2026 13:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427420;
	bh=lQpnOl72du5H8XnGgLyLoKXxBfPgyFgsCMepAODfEU8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gwbcPqEeERaqqhSI/DlFe88v5CMYYqty/36aPO9pzieGRqomHQvZmhHPJPHOqjeP5
	 rJ21uAp/v4ljFNbJxdTNGcPkIcGoOfAFC+L40lACfUfBg9uGNqkgTP1odiU3p3oehe
	 0noDsGsGZcuSSkF/2X6as2oJnA+aQrDjWIq2kX/VGlfY2HB2c/J7yCRUKuSDmEQgah
	 NWfql2rsZx38LHLmbUD9sug2jdozFSGrNEZcTganHWtO9NdVm6yxEW3A7aR1AJoGfu
	 EnIIFs3hjO4ugO+JaiITc+P/zIsOMkCStmLAi3otlo8PcXoKuZtaPWRATLmkaG5frv
	 DldS7AFUa2sTA==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Qiao Zhou <qiaozhou@asrmicro.com>,
	Charlie Jenkins <charjenkins@tesla.com>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] arm64: traps: release die_lock before oops_exit()
Date: Wed, 16 Dec 2026 13:23:32 +0000
Message-ID: <179742541274.3074278.5556568025399535305.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214-die_locks-v1-1-c73dc4f83c0c@tesla.com>
References: <20261214-die_locks-v1-1-c73dc4f83c0c@tesla.com>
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

On Mon, 14 Dec 2026 19:44:09 -0800, Charlie Jenkins wrote:
> die_lock serializes oops reporting so that concurrent oopses on
> different CPUs do not interleave their __die() output. Commit
> 6f44a0bacb79 ("arm64: traps: disable irq in die()") extended the locked,
> IRQs-off region to cover the panic() calls, which also moved oops_exit()
> under die_lock.
> 
> oops_exit() runs the kmsg dumpers. If one of them takes a synchronous
> exception, die() is re-entered on the same CPU and deadlocks on the
> die_lock it already holds, with IRQs disabled. The original oops is
> never dumped in this case.
> 
> [...]

Applied to arm64 (for-next/misc), thanks!

[1/1] arm64: traps: release die_lock before oops_exit()
      https://git.kernel.org/arm64/c/5bff41628710

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

