Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2AAE606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fpHH3+BW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmEqddaQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6zFqtWUImgpFiigB95qvZyvgVoZ+uvXY+0vsiXenrS0=; b=fpHH3+BWxRaEDh
	YnDSPpmkw19t1/kjfmuo6X78DigHTGE9qMKpNYPckEp6ajC0FKhDcxjNIplh3zB+MSiY/qWAZQfi2
	jn38AaZmD6hzeMguwJSIGkIao+OhVbvPFMd6KYFcszjTNUDDU2h5u7u/IiKQEaxc/5DWuouewIjIj
	WK7kTWpARE434v7LG1oDNj3p84RxaAbVkTLyTbIr5xflE4RppkYv/B3wXLXzG9pCtMnhP4Ek3KksS
	hzPi3cOW+gTDY8Cb7AEQb77MHUuQY2xhbJh1Borp6a9ECJQtXx0y3mr0znylJahV6BuPtkf/xQ56i
	q5NJLqC2lBaNadTTBJBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYFD-00000005hzu-3yd8;
	Mon, 07 Dec 2026 12:55:03 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYFD-00000005hzI-1SZG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:55:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D6F5442AAC;
	Mon,  7 Dec 2026 12:55:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8989B1F00A1A;
	Mon,  7 Dec 2026 12:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648102;
	bh=6zFqtWUImgpFiigB95qvZyvgVoZ+uvXY+0vsiXenrS0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=jmEqddaQcRdHQC+d2+hY7xEPRkBa5Ay6nR8d2tnAWCwnN9qvvtH3pCaBK7w25LVgQ
	 GaTZsOYja550MTNf/yyt23wJt2GPMS3luNu/03tLXauq6bvz2vWSZdX7n6wCc6LzfC
	 wqbT0kPk1YnMwdOe4sk2wG5sKAuiP5Z3oDDOEZ9Lw9o5nPTGyznHxMKrrY18zweT3H
	 Qmc9JSHragJqpX58HJ3QyT7EVPZH/+LygKp9JK48/6q7oIWsVntIqDZNPV5R2LOiHB
	 ymvBN3hdXH2jgcT1vljjV4Rr++uQUu+zmI8JzRKi2rQB8RxIYuMPhuO8GDP2ysC3BC
	 mVrNYP/ExOuwQ==
From: Mark Brown <broonie@kernel.org>
To: Olivier Moysan <olivier.moysan@foss.st.com>, phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, linux-sound@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>
In-Reply-To: <20261201094343.26675-1-phucduc.bui@gmail.com>
References: <20261201094343.26675-1-phucduc.bui@gmail.com>
Subject: Re: [PATCH v2 0/2] ASoC: stm32: spdifrx: Fix resource handling and
 startup
Message-Id: <179640683479.164407.13426494504969365464.b4-ty@b4>
Date: Fri, 04 Dec 2026 17:53:54 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1529; i=broonie@kernel.org;
 h=from:subject:message-id; bh=i6FLM87OfUoFuKDHVzJWDknpq/yYJH+3rvAT8UxHRbs=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1iwK1J+ryioesYZf2/lDfvOH4u9bOoV43n29N6mZ4
 0VOhsfMjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAExEbTnDXymLuZ0/Xd/1LmQ4
 2FX85J1n+b2377/auFv3fXYM+9rfZMXI8NhBwmKbTcs7hcPnRB/ZSsVqyCx8u5cxP2rewU5r1n2
 cHAA=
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DATE_IN_PAST_48_96,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 16:43:41 +0700, phucduc.bui@gmail.com wrote:
> ASoC: stm32: spdifrx: Fix resource handling and startup
> 
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Hi all,
> 
> This series improves resource management and error handling in the
> STM32 SPDIFRX driver.
> It also ensures the clock is enabled before setting the substream
> pointer.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: stm32: spdifrx: Use devm helpers and drop remove callback
      https://git.kernel.org/broonie/sound/c/ca50658417d5
[2/2] ASoC: stm32: spdifrx: Enable clock before setting substream
      https://git.kernel.org/broonie/sound/c/70659284d20e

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


