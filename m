Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE28606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f56GJxJ9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpCfpP4k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=y9YT8RZzY4/opVV99PEiZEyfSKQr3Hzc0IfDo+S/8TM=; b=f56GJxJ9+ixcth
	Nh0ePCq09Ax0LKnsD8WvNRXDO6Z7M71+AFHgziR/+RQl3WjIMPZ/KPXvUjIOaXHelMbewdJ+fd1z5
	I8J9LuSp6ZamsaIPDRuaH59kQIwdcZpm/B54jNALrJWn1gvWUawybOhmtqqg/JFxmr+A4ikKZ+SbZ
	mV+pHNFpslbJ9cVxpd/EzEwk51fH9/hyoT43CmQT715J18EgXmZ+q1U1AKG+6MbkCURfy63ULnJgo
	T70ZCjvrsHGBBRgQNTlzMT4HdxQdO/+fSoqpug1CJAQy4YVXsBCVmEmNl3zhQ0r78S+DR2iEnoKmt
	Pw6AZzlJqHKd9kl+qkNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgEL-0000000Fmtj-3CSf;
	Thu, 10 Dec 2026 15:38:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgEJ-0000000Fmsz-3enj
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:38:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5400C456E7;
	Thu, 10 Dec 2026 15:38:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13E071F00A11;
	Thu, 10 Dec 2026 15:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917127;
	bh=y9YT8RZzY4/opVV99PEiZEyfSKQr3Hzc0IfDo+S/8TM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=DpCfpP4kPTcEluLQb4TxJAtky1gfVgH3pc8Y5bGYJ0zxpjx1MKXNTy4/lN/lCKb4U
	 xX527h8u/ekF7STmmFMdrsI78tlSKqYTn2ZDJbM44OGAp4XhcNn3plf+ibWi+8ai1T
	 OWEH1xz0mlDfRdFuq9kw238+36/kUa/LfFmSrjlxkBS1zHnsv2o8xhXF3v3hS6eAsL
	 kBVNqJgmYN4dIkXYLSPobZujDwiA0F4vy/XU98gF45pxBL0hsN62mvQUeBt+/d0tOj
	 77GWXXQPMTnpjQrBjn6DJYVPzYauoPizgrQLRRr7oUK+shtSy0E3fb8l+bzjOVRJS3
	 CkB20RjOXGLrg==
From: Mark Brown <broonie@kernel.org>
To: Olivier Moysan <olivier.moysan@foss.st.com>, phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, linux-sound@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>
In-Reply-To: <20261126100730.10594-1-phucduc.bui@gmail.com>
References: <20261126100730.10594-1-phucduc.bui@gmail.com>
Subject: Re: [PATCH] ASoC: stm: stm32_adfsdm: Use devm helpers and drop
 remove callback
Message-Id: <179685989370.65207.18377496246434667234.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:44:53 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1159; i=broonie@kernel.org;
 h=from:subject:message-id; bh=8yb8aRB8PyDT6NfipfQniKevkWJHZjdGq0tPZcBG4XA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKljjcf0mw7ILJGZ8F20dWv5ubefrSrt+uLpcTTibvPr
 L9a1sSk1VHKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJpJsxMvReVJu51uTSzYuX
 fSuU/j7nXP5nq8/On6Ub96fU30xTYL3N8M/oV7Ljyee9z37X7Xw3Ty7rlJimn9WcXWJF8k+K551
 d68oAAA==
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 26 Nov 2026 17:07:30 +0700, phucduc.bui@gmail.com wrote:
> ASoC: stm: stm32_adfsdm: Use devm helpers and drop remove callback

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: stm: stm32_adfsdm: Use devm helpers and drop remove callback
      https://git.kernel.org/broonie/sound/c/99811b3d09c7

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


