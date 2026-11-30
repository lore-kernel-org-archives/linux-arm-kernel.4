Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F6EE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 11:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0aG+X/NM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHwI9J5J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xDnGdIO+L2nWRo6W6TZz3zw+dKfB6F/mdMV9HOTfC6w=; b=0aG+X/NM0ohVYU
	hQUvmOUp3JQU3YVO9XB+AsOpEgqknf3n0ESaEaCjbe/OGWbW48WK3r3H8WD8+DWucQXIft7ExC71C
	UD9bz7HBddxX3RcBAXjdZwdIu2F02K+G/vvbRVzxOG17fKX1LKZnQT5mO8I4R7slHb1hDWbteDlBp
	lB33ZEnyi7sr0ie80ERcV3Dq4Gm02+xDFlhVZFQXcXd8iCuY9VLFNunD9x67s9582+6EKRoxuMdE7
	QO79hJ3OWZbdyLDTsPtvCXzfbSs2QgFUL90MI4S995d+plSbpJKEslmPiNQzJHRR4x2gLmO8ZDdA+
	s4hcpk/BBc/UB9POeR9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLyF-00000007YjE-1YTH;
	Tue, 01 Dec 2026 11:24:27 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLxl-00000007YXf-0C1q
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 11:23:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 812CA44418;
	Tue,  1 Dec 2026 11:23:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C82F21F00893;
	Tue,  1 Dec 2026 11:23:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796124236;
	bh=xDnGdIO+L2nWRo6W6TZz3zw+dKfB6F/mdMV9HOTfC6w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CHwI9J5J2qu1+ZPL9RAQYkg0rk4twWZ/ZNVB7B/iTBmZ/1RHuzG18OuSSijclr2R+
	 sGVJbooq9o0k0PBUxVVr2N2KQMu9wLfENIjDp88vUs6YJfQmguG3BsAjhGaU+UJ9jW
	 1pdzuwbCPayg7NlfjtGQNuJieOHGf3WJw6O311IdNFmSjuOFJAdeT3VXZDcgvdm02l
	 dLMySs911t3fOLqlQIE6Qdb0lBG5x2/J2NbLz3FQiP24wIXsqnqqwrebBZhPX8lPkp
	 mM8q1zrS+y76inMsZD9r36Da1KXPx0h2Yrrq3QAplS2ckuAu3kJwGG0NB0Hc7vpKc8
	 azHLiFmLc7+AQ==
From: Mark Brown <broonie@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: alain.volmat@foss.st.com, mcoquelin.stm32@gmail.com, 
 alexandre.torgue@foss.st.com, linux-spi@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261130124050.73934-1-hppiscas@163.com>
References: <20261130124050.73934-1-hppiscas@163.com>
Subject: Re: [PATCH] spi: stm32: select GENERIC_ALLOCATOR
Message-Id: <179605700540.253439.596064498853598505.b4-ty@b4>
Date: Mon, 30 Nov 2026 16:43:25 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1086; i=broonie@kernel.org;
 h=from:subject:message-id; bh=nE7fTCm7cg21x8KlHZA7eKvc/lxvIacJRjQv9EJrGc8=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL51nmul/+WnRk5zT88VCS1zd93I8uNLN9zW66HbdZdW
 Gs4yVKzo5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABM57cHwP5H32tt44e23Xn43
 ri3MZ5vA/cR6IkvDdxeXjZ/9ViVdU2b4Kyy88V7NkYLg969eVDAtlZmbzrPWs3nLs4h3dW3mT0J
 uMQMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 20:40:50 +0800, Pengpeng Hou wrote:
> spi: stm32: select GENERIC_ALLOCATOR

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: stm32: select GENERIC_ALLOCATOR
      https://git.kernel.org/broonie/spi/c/123d35f02ecf

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark


