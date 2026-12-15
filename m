Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8EC9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 15:03:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tOY19HTJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndQCOjDQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MsjxoES1ojnC2b91d7+qhSy6KocKZpuuoOyf+AmjZmQ=; b=tOY19HTJJCeU2r
	5pn4b2yoEvGcCPIG8FlLl6aQC7Z5YSjECcj2bwlJLQUhPuCadnPdAvmmawugB2P5HRHIGfgAjebRh
	AFFTCY6a58NXZb8LETiR1um1drzVOsw+zFLSbThDooid+lq1+WJqqmt1itw+YsbRCIqBOQDLyrhkU
	t/hOhk6+uiMXIIaDhB/RGgG7PbDm0MeU6lFgUmDwy/IzyL9EaqZHKl865afV3Mefv4PtQMKfruihA
	jwxeO4uIPdLaZuN84TL8CE2qDw0/wLU89VCB4mb5kUlq/V4A0I0IIrLBQS+2lWHT2s3Yi+8vNDUCv
	sT+dfoqkw3anOXZFP6EQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdU3v-0000000AxSH-21L8;
	Tue, 15 Dec 2026 15:03:31 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdU3t-0000000AxS7-24Xw;
	Tue, 15 Dec 2026 15:03:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BEDEE60A55;
	Tue, 15 Dec 2026 15:03:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B1DF1F01565;
	Tue, 15 Dec 2026 15:03:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347008;
	bh=MsjxoES1ojnC2b91d7+qhSy6KocKZpuuoOyf+AmjZmQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ndQCOjDQ6+pDuf7Paa3Prhy9RWhOCXwjVCVbfuOFZMP5lLYR5hNVUY2DClzvPhC/i
	 qHpVebJzASzZqqQGLCH/ODYNgsPJmmkUIEkyOaZyhcAZtQxv0cpXHTLgXmkqTcmdx9
	 wZgafWZJUSgFaiJU+9U69HSO3NvVkWTzDkIGrvo7Vx+NeKJu2NZs9rtbpWvtKkXZvJ
	 S31G932MrDs4ITGtbxfR4rnyXzoOcIxaIv3w7FAgEWrKAt97lJF1Y7qur7KkFFf10t
	 3RlpmS5c6MtqF4o0B2eD9Xhhl/YaxKImLtSq407I2bD7DnfpV/jvAmpAlxmpqSRCao
	 GQ54u5BvT5I7g==
From: Mark Brown <broonie@kernel.org>
To: Kian Kasad <kian@kasad.com>
Cc: linux-spi@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Florian Fainelli <florian.fainelli@broadcom.com>
In-Reply-To: <20261213103338.381649-1-kian@kasad.com>
References: <20261213103338.381649-1-kian@kasad.com>
Subject: Re: [PATCH] spi: bcm2835aux: Support LSB-first transfer mode
Message-Id: <179733610958.5619.4900261469010399624.b4-ty@b4>
Date: Tue, 15 Dec 2026 12:01:49 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1108; i=broonie@kernel.org;
 h=from:subject:message-id; bh=JW9I47QbLupPJ9jIImJRIOUr4eQKvu1r3yqR8tfRBFI=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVw/Y6fQgV3DP17vRjq92WmH1nvR6wWvBXbZ1f+JuPu
 66KV2oc7yhlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEEvQY/in6lr4Rt3e9FBUb
 zNxatql2j3ZqsjvfpPrC7bseOu6bvZ/hn4b9XJ3wRd4XZgslH18y08VngnnNjNaCL3Jrp+qu/m6
 zmRkA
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 05:33:38 -0500, Kian Kasad wrote:
> spi: bcm2835aux: Support LSB-first transfer mode

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: bcm2835aux: Support LSB-first transfer mode
      https://git.kernel.org/broonie/spi/c/c8281933d3b6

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


