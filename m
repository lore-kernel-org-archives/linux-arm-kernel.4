Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A829A606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CWAUmhVQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQD41oXC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GF9jHm7gjfUUzERFbFvn+504dZVbU6k356hvL9G3M8A=; b=CWAUmhVQXWR5zW
	z98c17IiB/gBigOpw8aBH5kgkoRsgi5bWq/KhuzhAnQN1ek4nf0RrSOWa7gaJByE6bmz2cGhoaOp1
	xSkOg9jZVXAP2x1INfKQUJSp115WaEqlYFsWiuuzCmgTVcPs5gNOk3zIuYRZDCcVxH1ZBLJ4POO5v
	3wSwwaBHq6RnPA6hqAxBroIn5bd7x5wr8bj/V0vF4dGcpbIKZvvhYBK2vynITr95/trZxqbfaI66/
	BmIHrzLDcowqUXHBT3phHBYPSJmH4+ws0m0M9Mm/TraBK5rX1NxgrtC5g5xySbN/epPtPUHV9FCB6
	ODfcMWaH2n7o46+1+RLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0L-00000005eKZ-3fIG;
	Sun, 13 Dec 2026 20:17:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpze-00000005dxy-1h4X
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 29E70448CA;
	Sun, 13 Dec 2026 20:16:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1B0C1F01563;
	Sun, 13 Dec 2026 20:16:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192986;
	bh=GF9jHm7gjfUUzERFbFvn+504dZVbU6k356hvL9G3M8A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iQD41oXCkNgTLoJXpLie89liIZbcxwQxwJJsAWD5SLbocteIxtBwgRmLcCLooHF1U
	 fC7UtTlCPJNdhfnXekrWwwZ24dMhdFcILFNBukFOnXE2FXOCsjg5IDPGPq8VBzPDSa
	 yMpJfsDDmmLwM8R0Gi7skgR3+HfTjeZm45rCtr/dO8zGrUqYbO27SOFK4a2Mrr9zOf
	 zwxelYzBltTd85yqRa9o4aTdTyG7XSz8CqkZCrYbFcZbdOae/03/1wl8Iq0OlxAfnE
	 NO3IGtvkMSAgp8888vEce9LUE0IbtK7HbAyTu7KGRgLCayF0HwZt1U+YfuWG5qENFy
	 8bzdG1PGgucjA==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Pengpeng Hou <hppiscas@163.com>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] arm64: move CFLAGS_REMOVE_insn.o to arch/arm64/lib/Makefile
Date: Sun, 13 Dec 2026 20:15:34 +0000
Message-ID: <179717697808.1289022.7531944153941850440.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179634970118.74470.1923533876716280169@163.com>
References: <179634970118.74470.1923533876716280169@163.com>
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

On Fri, 04 Dec 2026 10:01:41 +0800, Pengpeng Hou wrote:
> The ftrace exclusion for insn.o is in arch/arm64/kernel, but the
> instruction encoding object is now built in arch/arm64/lib.
> Object-specific flag removal is evaluated in the directory building the
> object.
> 
> Move the rule to the lib Makefile. This addresses the stale rule; it
> does not establish that a particular tracing recursion has been
> observed.
> 
> [...]

Applied to arm64 (for-next/misc), thanks!

[1/1] arm64: move CFLAGS_REMOVE_insn.o to arch/arm64/lib/Makefile
      https://git.kernel.org/arm64/c/237dd877ea59

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

