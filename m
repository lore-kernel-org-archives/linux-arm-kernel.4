Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCC5606A331
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 12:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xl4QMDW/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1gL+oVe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Cp/U6pXrAPrWmP+fQhEiAZKF2Ll72vFYqWartrQzvLI=; b=Xl4QMDW/8xo95v
	547fru9TYWHISJiEHrx8BVp+NGUeuFBk62aRsjbM7KD6TAtA7sLGTgxWeOrVBAXUH5aNib6I47NOX
	j3EmfbPzpybXlMWOv7ZsunvZeOFgEMCKTGfljkasRFjfy1pWKOkS2pcmDSVBwktjkPeD3H6yzw436
	M07OALibdkdj7fuqZENodDPqxS2JqI2+vNuLm8I+a/cASYx2dfdIA7Ts3kveZUvHZiRs7OdHwgq0t
	u0ywkUq0k/MjrcySRug2I2tvxidW32ZG9FAHQtTgKFRiND5HTSrbtepraUD8ao6QZfQxF/RNFk/4A
	LRRZA4sNLhPGcifbEUzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMbO-00000007hp3-1fSD;
	Tue, 01 Dec 2026 12:04:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMbN-00000007hos-0LJa
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 12:04:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B1A4F419D4;
	Tue,  1 Dec 2026 12:04:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E4D41F000C1;
	Tue,  1 Dec 2026 12:04:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126692;
	bh=Cp/U6pXrAPrWmP+fQhEiAZKF2Ll72vFYqWartrQzvLI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=h1gL+oVef0984TMkDGhLzKD0YLw79BQfI21qLK7xn4T+EZsezeruSZ1d2t5BMXD8U
	 aILzupIpgVOj6dwKVAYYAYuNDz88Puq1yrN7FheHau4p7O4nvv8gW8Vo9ssJt46qUa
	 X3/qRaTBHm7PKG+/bLgxCE7rUn+aVHvva0cTlb56aiGA1AtWz1i5rdqUAoXdcf+Bx/
	 3oiYOOHCUGyvsRcSvO2u8Ib2LrLohHRm2N+to5fyE1iSB5AsMxZjHU/wsnt8gCl3j3
	 qzQJGYuQdUyaRjOgLNFZ7NfgKPTIT5CAYM4TXP1nHLg1yLLt69m5JxWTBaChGhDtaz
	 8jjZ88scwBaKA==
From: Mark Brown <broonie@kernel.org>
To: Olivier Moysan <olivier.moysan@foss.st.com>, phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, linux-sound@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>
In-Reply-To: <20261125104833.514491-1-phucduc.bui@gmail.com>
References: <20261125104833.514491-1-phucduc.bui@gmail.com>
Subject: Re: [PATCH] ASoC: stm32: i2s: Use devm helpers and drop remove
 callback
Message-Id: <179605825137.253439.10261940209213058484.b4-ty@b4>
Date: Mon, 30 Nov 2026 17:04:11 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1145; i=broonie@kernel.org;
 h=from:subject:message-id; bh=O1/gslj76/miNRNMSZrsZ6/85F9DxHDTHWhxF+RJb/4=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5tj/QY/rEdNz43c6JYldjtJcrzyg23jpX6uufQ77b9
 rzQUsud01HKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJZMszMryTuB25fO3xJUx/
 N81aU+voz+jIsbyRVz0hKfK1XdDCW16MDNP+F03bcKo/Pd/N9/zKCKl0uZTar7P/eIb8ij3/w2D
 Pa34A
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

On Wed, 25 Nov 2026 17:48:33 +0700, phucduc.bui@gmail.com wrote:
> ASoC: stm32: i2s: Use devm helpers and drop remove callback

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: stm32: i2s: Use devm helpers and drop remove callback
      https://git.kernel.org/broonie/sound/c/e6c245ad5524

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


