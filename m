Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966C0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 23:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1wnDYmEX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJQsNOvB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UYdK9CIFtGMefZoBxkSK9ukPt6B/2vsHButXtJg+mV8=; b=1wnDYmEXdB/xaS
	nujtRJJz/6DiYbE3uqTXW2QHIW16FOYRlvXZtSE3kh2c6lVilTZ6e7Haq1ub3FJk6glLny2xk2MHs
	qTCcO1DVOUh+0FtM1wMhT/lDA8kmO8IHKH0Cn/nxzhgFmUsEV6FYcd9tJlGRGTrdUpaVI4NRp5tYU
	oPKwBx404K5P9yFSV4H5+bM1jIwHnX82dZnhIm7Ktsi4hXT6qz2zr9ZjhHLZkYADJnucuYC/cv5l8
	ZeH1+WUFmn0prjLpUeMCmozk2yvwhbJ2z3pdIOXoNCq6ZggopOL8N1mmEuLfAIba0Ar6+nYsdnr31
	oX05paoiQJVZAOhJaXbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgVYy-0000000EBhD-2seT;
	Wed, 23 Dec 2026 23:16:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgVYx-0000000EBh7-2aCS
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 23:16:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DDD7242F34;
	Wed, 23 Dec 2026 23:16:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B4F41F000D9;
	Wed, 23 Dec 2026 23:16:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067762;
	bh=UYdK9CIFtGMefZoBxkSK9ukPt6B/2vsHButXtJg+mV8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=jJQsNOvBArvfM44O4uQo5R/bQr3ptWBg2E/iUcbiQbulDHfTaZyT3MEuz4pbSVYFB
	 +0oJGz1ikgtf4reRtePUyvO75GzUcv/FPKb1Z3WfLPo7bfHn6NLFt8tZ2cFaHNR0IF
	 CZSBwNWlafx2+47Fc9+ZM8uNEsuMTxI+zsitx3e195+Lg4bzVUZXd+TQKVKci0qxgE
	 mOtYsMaz3U4bDtU//+h5WGTnPBAYDCygB0qa2qqPytmH7UnHa4Cll/PnExwYOU8GT5
	 tPOKo7nQmgkarNdOMSALCO0rUmXEcDlEBWHFd53EErUvD+d6xovYeZ/zFle9MhOgFk
	 saLXqWm3GLYwA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id CB1303C1C744;
	Wed, 23 Dec 2026 23:16:00 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: =?utf-8?q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Daniel Mack <daniel@zonque.org>, Haojian Zhuang <haojian.zhuang@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, linux-spi@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261220095647.660606-1-christophm30@gmail.com>
References: <20261220095647.660606-1-christophm30@gmail.com>
Subject: Re: [PATCH v3] spi: pxa2xx: Load idma64 before the controller
 drivers
Message-Id: <179806101592.962067.17041582007614047585.b4-ty@b4>
Date: Wed, 23 Dec 2026 21:23:35 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1128; i=broonie@kernel.org;
 h=from:subject:message-id; bh=4YrYt5HsuqxRc1yg/zE9A7JUaHc4D/n+/+tgal8Jbjs=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ1wgzSD3yxXraV52iewnLrUz9mCRQ9XBZmYLrxtLrJp
 qRLAS3FHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZiIdT8jw5LENkbVffqcqV+b
 BW6tS9dmzzP122g0LcC0v7dj1kvpEkaGKSsfXV3u/tRzruZ0Kecur3VT5I8w+v3369Dbbcb1Qam
 QBwA=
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026 10:56:47 +0100, Christoph Müllner wrote:
> spi: pxa2xx: Load idma64 before the controller drivers

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: pxa2xx: Load idma64 before the controller drivers
      https://git.kernel.org/broonie/spi/c/8319d07fc5fa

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


