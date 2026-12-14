Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0A1606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wF/UM1bF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCxCApL5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GYJu8V5rwjC8umiZZ7HDlc5DM6FMzssLJKHCcA7MW/w=; b=wF/UM1bFFp25ZF
	RkZHvgj8IB4kmM6/tbIiTThxKstMaZkwsbppQCObc6A5KubN9O9f/xkyQRTjDT7p1pi5DfcgIZlyQ
	c963RihXlb9k7PW3qaCAMHxABHO7q7lf8NM/9p7WcreAmpI+FMEv6SID1+qVYupKYWbGIBcQgOOM3
	US0WjizdbO4B2iLQQzx9rnYo/aFhxsqyQAv9RIRVI9Me0bDfxZfRdYxpuC6nAsWwX2xwDu9bguEW8
	Ff2NYCYLjcN8Dd5D2yBNjajrWEooRGPXcvKxjFYxhvIKaeUguSrAUDjg2jdFjmfqOOVkA8srwo30O
	p+Minmaxj4FGPPLkZNtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRMH-0000000AQNt-22gR;
	Tue, 15 Dec 2026 12:10:17 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRME-0000000AQMm-2ymZ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:10:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4ACB644986;
	Tue, 15 Dec 2026 12:10:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72DF91F01564;
	Tue, 15 Dec 2026 12:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336614;
	bh=GYJu8V5rwjC8umiZZ7HDlc5DM6FMzssLJKHCcA7MW/w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=LCxCApL5AdjhRxYyGBlIoiqUxs4+GOSEn7kTUEF5TMmX1S2NF4EaRtLeY2T5rMXVu
	 oBdDyxxzsSNxfUs1/WaRVfjCeAoidqT0VmFL6xjvc2im6k3LoeQATLW/ncCW22qF3p
	 Vi90/m0FIG899WSOvcgOLW4r3XkWUKg+v9nH5D4ne7J+pDjDhKjVGN7rZTaxsF/sK4
	 YHWL2863kVLVEKchFdvXK7tLDWqze8ilxeQJWuyxpOqNTgmk6UwZn7uVS6zpuLokp2
	 kEPGpII/e8t8fOy+3EhPIAy8eN/wCoGgsZHk8hfigAJuJfw3lXNtd9wgcRdsYSRUDi
	 BHKkzBRimJDSA==
From: Mark Brown <broonie@kernel.org>
To: Alain Volmat <alain.volmat@foss.st.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-spi@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261212092855.2753230-1-haojiang@stu.pku.edu.cn>
References: <20261212092855.2753230-1-haojiang@stu.pku.edu.cn>
Subject: Re: [PATCH] spi: stm32: disable the IRQ before releasing the DMA
 channels
Message-Id: <179727957642.34690.17319849476441888552.b4-ty@b4>
Date: Mon, 14 Dec 2026 20:19:36 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1133; i=broonie@kernel.org;
 h=from:subject:message-id; bh=4ZDAba/gjmqCNFa+U96hy0c4xIp/TvJqqKYuRTspZFg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIV9ZSiTU7sfxhlt4IzXn4L46byX5Kz4lYHBB+x+qt6S
 e9xDUtcRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACYSHszIMF9G75vglEiR3yIr
 HkdWt8b4nws9FTfzhICv38w1hfr8Ugz/KwMkUhQEK/+W/FXarmu99Id3d9qcSHmRmbvdJVfli7b
 zAgA=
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026 17:28:55 +0800, Hao Jiang wrote:
> spi: stm32: disable the IRQ before releasing the DMA channels

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: stm32: disable the IRQ before releasing the DMA channels
      https://git.kernel.org/broonie/spi/c/5331ab9119e3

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


