Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A221606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 23:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FYXyEq1i;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQIiTB5d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fXlyWcwzZzlUiL2o7jRlDleKeBrAuNuR1UE03//Lyn8=; b=FYXyEq1icKwvyY
	TtfBUUvZTEClw1u4zx2pyJv8tFUf7Ig3hU5kipOKXm/JkNiyCu/AK8+YuRCOGZT2vTzYA7Cgv5eY3
	/jbRYxt5wxa4K5U8MzjBBEZLxJpVAnd0wUsokYYkHO9r80q+zAIySgvWbVGJXfMU85rRGUb1AxaGe
	UquKoUuD2cyOyjFH8+O50aDBXqgBflsKcfb6nmIVEsCbYTBoCAyh+79EjjkfEjSGKCUwt/bWrFbm+
	uzQ31r2jMk8w3syb0njALZwKnCIT5gxsVU8L9uWISz2Pc0xIMxM2fUAkHS0F60cMmTJTcuUnZIvX8
	+CQhgPwrAoKBfmH1dRjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsNK-0000000FnLl-0Dva;
	Thu, 24 Dec 2026 23:37:34 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsN2-0000000FnHO-3AHw;
	Thu, 24 Dec 2026 23:37:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4135E43681;
	Thu, 24 Dec 2026 23:37:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C1DA1F000E4;
	Thu, 24 Dec 2026 23:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155436;
	bh=fXlyWcwzZzlUiL2o7jRlDleKeBrAuNuR1UE03//Lyn8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=iQIiTB5dWLQ84coAycETVce0bfB0irIjbfqXugm4saMqKHrBemaDndpFt/2xVM+hu
	 +nFgm1eTxYfnLj2g3tigRSJgkAcuyg2SonxMsst3tguco1+zFKkBrgHm3IaA0/PK1W
	 fPh3hJmLR0ylGSPu02adup4MEUpAcfByNW7NvjAsF5rTFDDOGxX5yFHL7TQS1sqh+B
	 mp6ZReJ1XrPsIkeSw0lejnowpqmGRTOfXoJ4hXKharR1ksgMPZ2yiM7fV7WIVeeOw5
	 +IMTah9JmGgpHWMGwKUQKmv2aLN5RNBQhVkxNO4n7wIQtg9q8S24o2qT3pJpbj+CNY
	 SJMARCOxL8nHg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 581843E69298;
	Thu, 24 Dec 2026 23:37:14 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Heiko Stuebner <heiko@sntech.de>, Wendi Mao <maowendi230@gmail.com>
Cc: linux-spi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org
In-Reply-To: <20261223120116.607-1-maowendi230@gmail.com>
References: <20261223120116.607-1-maowendi230@gmail.com>
Subject: Re: [PATCH 0/2] spi: rockchip: Preset mode polarity before
 asserting chip select
Message-Id: <179811694025.962067.13158704849032751454.b4-ty@b4>
Date: Thu, 24 Dec 2026 12:55:40 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 20:01:14 +0800, Wendi Mao wrote:
> spi: rockchip: Preset mode polarity before asserting chip select
> 
> This two-patch series ensures CPOL/CPHA and native SPI_CS_HIGH
> (CR0_SOI) are programmed into ROCKCHIP_SPI_CTRLR0 before chip select
> is asserted in both the normal and atomic host transfer paths of
> drivers/spi/spi-rockchip.c:
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/2] spi: rockchip: Preset mode polarity in prepare_message before CS
      https://git.kernel.org/broonie/spi/c/2a369109a0fb
[2/2] spi: rockchip: Preset mode polarity before CS in atomic transfers
      https://git.kernel.org/broonie/spi/c/1854e6ff2326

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


