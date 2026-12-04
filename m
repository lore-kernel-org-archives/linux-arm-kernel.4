Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D33A606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tv0/3Jj8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EwSvEAc0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZRswfuI7SqA6Qfz/8CmyNaVEqlX7iD6F0aQkGJBXowo=; b=Tv0/3Jj85bXUxA
	sNWIWB+slpeWxossAT7txjzRRnUxqL13CmP40Ma/098G9ujw3zt0hyWFEpex8rseAiGD0CcPfer2f
	6Hq11X974FTZzrPP1Hzb74dBd1TDTE5BgyWZ2rodbQaA4QcFV2B20XwvkyvHBQByY6NL4BDwBn0cl
	AMtEtNFTSLAUsqszkZ2d6bZCq2olTL821CT7V124btTczUUvEub1X92nKnQkOb2d7NX6id/955kVV
	c+jk2WXrLWLSVAqAB/BdNj+QRnurhC4TBzynsagsOc1Y+igvMkj5K8tcz5iyNDiZH6SVo0KBFbWSJ
	M50PdJweAhxCMFzg+dEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYF9-00000005hwH-2jS0;
	Mon, 07 Dec 2026 12:54:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYF8-00000005hvu-0R34;
	Mon, 07 Dec 2026 12:54:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D8D2A40456;
	Mon,  7 Dec 2026 12:54:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4CDF1F00936;
	Mon,  7 Dec 2026 12:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648097;
	bh=ZRswfuI7SqA6Qfz/8CmyNaVEqlX7iD6F0aQkGJBXowo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=EwSvEAc0UGq/ZghhNhc8CFqUQ4kGZukXkG+sTLpEOEbTaMTDQPf8TOsdBrGMfjb41
	 8twNZbK/vl1Uv+DWHrnNFaFB5gth+wRCfJn1HaIGaLhO5XDwIwht0sNeEAmfXT/HH0
	 L7w7l1JHk0dDM1WEPcwJoaQLzONA2Z+U9OFdJElpOheqcOS4+4PEW4yHtVyGfWjmGC
	 ZrPbACHzEBmgL4za92SuyPXRHjSJcRSa1av3zDo7B//5WfktDJZ/rGKECH0pogAnmt
	 RpgUl/x6HHFHEffUj9qky7SHZ6I8jskoFxgr8wmVKkjFiNdCXvIV3VZ/qyOXBYZXTD
	 4uicKaQSwtb4Q==
From: Mark Brown <broonie@kernel.org>
To: Yang Siyuan <hsyysy@163.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, 
 Nicolas Frattaroli <frattaroli.nicolas@gmail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Heiko Stuebner <heiko@sntech.de>, linux-rockchip@lists.infradead.org, 
 linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261127153024.2348805-1-hsyysy@163.com>
References: <20261127153024.2348805-1-hsyysy@163.com>
Subject: Re: [PATCH] ASoC: rockchip: i2s-tdm: add I2S_XFER to register
 defaults
Message-Id: <179641086940.164407.13443811624907943907.b4-ty@b4>
Date: Fri, 04 Dec 2026 19:01:09 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1133; i=broonie@kernel.org;
 h=from:subject:message-id; bh=oSwuN4dPbGUgR9iKTUEXyYWrPaqEEHz6BkRgiNl3iyg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1syzWsuW4Omctyer7F39u6yeD9/P5b+LPDpFaP46k
 WNnMqYd6yhlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEuPYw/JW3692zZNMvhz0H
 l7sd2fPcrtg0+O2+4NPPGQ5OtWiQ22HHyHAw2VOD7enu/SJ6/I4VfnOnv+y7qH9zJl/kS5sOnrc
 B71kA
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

On Fri, 27 Nov 2026 23:30:24 +0800, Yang Siyuan wrote:
> ASoC: rockchip: i2s-tdm: add I2S_XFER to register defaults

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: rockchip: i2s-tdm: add I2S_XFER to register defaults
      https://git.kernel.org/broonie/sound/c/56d213a97606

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


