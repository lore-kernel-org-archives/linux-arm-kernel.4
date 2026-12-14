Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A49E1606A324
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 11:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3MjA6Kq8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7dt2gur
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LvTvDqY8PMCGIuQfosLAzzwElSzHFE2Mzt6bC7DFcug=; b=3MjA6Kq8i5BIKC
	vBNuapHfK9gJRZNTLYTEwbuSb3VWK/nMU7GMzWGx2/IElZD7An995JzEpfYsHwJtmWAvnLMT5//8p
	r5ZWKoK6l8qgz7okXOB4NO5OtM0KQfVYDDa4Zf2hRGPakB99Sw6v9fTx3wA0L9Ncu18XGyTivhyUh
	xgaW6zdCr5lTeTWYuFot36rWnsvuT9kVP0r1QLJ6chw2LdIFBKTFB5wWh52KlTVcMuWwFVF5vN+sq
	sqtPzWvXkYoNS/uhDbwDu+IU7uK8mJFWXLfl9zSMdEYWArMACKg1PGukIPYj4Yr959M5SqMT2lzKJ
	XJBWcgpzwNaH8D/E7agw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQGJ-0000000AH6w-3FY2;
	Tue, 15 Dec 2026 11:00:03 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQGA-0000000AH41-2NPK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:59:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 263F740B81;
	Tue, 15 Dec 2026 10:59:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06A561F01569;
	Tue, 15 Dec 2026 10:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332394;
	bh=LvTvDqY8PMCGIuQfosLAzzwElSzHFE2Mzt6bC7DFcug=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=l7dt2gurxa5xmodOzp+aIXFYFp6KFWsiZw5PikrR8mtIFUs0MnwZCEzGuUSRhM89i
	 oBPpbi0l6I5O8gAvlqO0J11WHmQxQ95vAEJ9oJkJO+6QyDRXyxVfX3TuvMhkl/db45
	 t8ICSo+rXs2k2Y2ibMAGFXG39FrytZpRKxaq0H9Z6rCxqnzW5OK3bBfheWkv0pJV5m
	 2cit3UByzAyEAjUoGTe8CQz/PD1xP2OY0gT9ABDqG6oPzuanyfK577M8g7loNEzB9f
	 IgkwfcsVQxZ76M0Xql8YIq/M2istv/3+9etQsKzqZgmXyYyEQq5PsTx4ExBkU1oCO0
	 HpQfwWGOo9rDg==
From: Mark Brown <broonie@kernel.org>
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Amelie Delaunay <amelie.delaunay@foss.st.com>, 
 Olivier Moysan <olivier.moysan@foss.st.com>
Cc: linux-sound@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261209-for-next-v1-1-d6202f37668f@foss.st.com>
References: <20261209-for-next-v1-1-d6202f37668f@foss.st.com>
Subject: Re: [PATCH] ASoC: stm32: spdifrx: Stop control DMA before
 disabling kclk
Message-Id: <179727093647.34690.8352018158908462768.b4-ty@b4>
Date: Mon, 14 Dec 2026 17:55:36 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1140; i=broonie@kernel.org;
 h=from:subject:message-id; bh=F3XSVQhUDk/W7mITg3qmpos5h7JmnoJJvvaSAG8D4Eg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVZZdNNMu8vFziU+SFudO0V+85GT+hu/fo2zmn4gyOn
 N9f/OTJ6o5SFgYxLgZZMUWWuCzul/Ulr9fwHVzYBjOHlQlkCAMXpwBMpNuWkWH/XrlfWWtjT2Zs
 vn8nRdVWwX9G7ObEVQVdd8X+38wXrOhm+O9RanFb9/U6HbOPq5puXZJLmatuxlwb9ijizKqCs/l
 RFewA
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

On Wed, 09 Dec 2026 10:53:33 +0100, Olivier Moysan wrote:
> ASoC: stm32: spdifrx: Stop control DMA before disabling kclk

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: stm32: spdifrx: Stop control DMA before disabling kclk
      https://git.kernel.org/broonie/sound/c/641c2feae748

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


