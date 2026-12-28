Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F6B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 19:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1ybz44ut;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oH+BZt8O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6Y6LLiwwWbnY3UMDmBcyrgXCg2sz1UKjW4bVUJZgoU4=; b=1ybz44ut2JduZe
	0watfp2WtOqHBslyX5ccqoJAPznvfRlW2tccl0HOIFJXU3bCOZBRXrB9gNZe3dErfz7eKjmZMxURo
	p4nuj77ongwgE/QwEgQWjGKi39dWoO6xYI4PwM7TSNoynoiq9mo+aauanweRh3M068A0BeA3Opz+x
	o5CIgsJ/jx2n9psps1miv4Xr8/9uMjsTwKK5XzGmnk9HVUxR7z0tT6CCiz5uVyHbiYS50+7BXI4It
	rviWSvVazq7T3QDdRAytKl3sYX/X7O8tttrT/tQ7gC9hasDZUGHSBhPSDaF7ek+kQA+70pGB7LVae
	+3IJnUnIEvTVjvLP9V0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGBR-00000002lAY-1hh5;
	Mon, 28 Dec 2026 19:15:01 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGBP-00000002l9I-3z9r
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 19:15:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B9EBA600F0;
	Mon, 28 Dec 2026 19:14:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55DCD1F000D9;
	Mon, 28 Dec 2026 19:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485298;
	bh=6Y6LLiwwWbnY3UMDmBcyrgXCg2sz1UKjW4bVUJZgoU4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=oH+BZt8OI3IkY0aYyLB7IrRqtPzVaLWHOTjRbTNm70b9BM4vNNralx/UguSUZRSe/
	 tnk6TdlLYkWNRbZLbpR9FdQL8ynG86oqzOOmOOAx/mIkV/XZA1fq+93rZqqPbwGq2I
	 R7BPOll4XlYjqzGVnXllETJdN8AuwZt9p4N+HwcHqjVo2gttgbHCP3Hr57PBYixxq4
	 WBPTgGYfdMRwMNf+3zGHL+DI2V3ngPgM++80Pj1Nj6TZT5M4ZKiJVu8JInooBePcCC
	 zvviPwAZleQQEF2aX4pyGU3Hx8jYLRR/NbUsSeU74sZJOEsReUbPl7IlLopdB+/zQb
	 KcCGKtvBXMcAw==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 23D7B43489A1;
	Mon, 28 Dec 2026 19:14:56 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: lorenzo@kernel.org, ray.liu@airoha.com, 
 Vikrant Yadav <vikrantyadav4802@gmail.com>
Cc: mikhail.kshevet@gmail.com, linux-arm-kernel@lists.infradead.org, 
 linux-spi@vger.kernel.org
In-Reply-To: <20261130162743.12168-1-vikrantyadav4802@gmail.com>
References: <20261130162743.12168-1-vikrantyadav4802@gmail.com>
Subject: Re: [PATCH] spi: airoha-snfi: strip plane select bit from dirmap
 offs
Message-Id: <179846985957.962067.11549321617174779664.b4-ty@b4>
Date: Mon, 28 Dec 2026 14:57:39 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1129; i=broonie@kernel.org;
 h=from:subject:message-id; bh=2AE4CRkhkJ6H6Qi3AelEw8wREu90Egt0PJg5Y97qh84=;
 b=kA0DAAoWL+9zsLPQOIkByyZiAGsytTDIAv6o0VZDXfzyBdGMHUk2rm6wu56Lb1BzaGpOROm1/
 oh1BAAWCgAdFiEEXmoL6X9066wOwaGGL+9zsLPQOIkFAmsytTAACgkQL+9zsLPQOIlR3AEApu81
 JLNjkYMMvs0UyFIG1LCFrJvpwq8lHBC9oG3onXcA/1IWBLjNgxtWjgmF1DYYcOnrfty4VHgKk4O
 mq1CJx3wI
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
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 21:57:43 +0530, Vikrant Yadav wrote:
> spi: airoha-snfi: strip plane select bit from dirmap offs

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: airoha-snfi: strip plane select bit from dirmap offs
      https://git.kernel.org/broonie/spi/c/c4eb0da931ce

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


