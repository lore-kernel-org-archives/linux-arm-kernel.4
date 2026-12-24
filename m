Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F2C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 23:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2Ambkx7c;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYkFYfIf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ecNgtJVHapbOYRkjwEcLICm8dscUncMjeoPwoSoKico=; b=2Ambkx7c1MMSjz
	XkRtE0A4Z3FWAz3qyCDloID0jvBbknq+VNJraHEA5kCqHVN54I8pBC72nRhHhRz1inD7kSjP1UpBB
	B6dCzZl+VabYHcgG5b4Kj8FHyjiBKHWVdvmoPIIkEndWAzrJai1tFVXJsmzu5TpnyqvlZOaJStaFK
	pG4mSIha0OORI1JfsRop9fsVqnogkAypJ9CK5/NOWsUNTC9reyCckg0GK5qrT/QS1Fxsy9lAONjOB
	lb66mZrxW1/VdFAFSY2XcCn42kRghIB6BaNUMokW//SDD3zoHxthRFy+2oy5xQs0mX2VaoHrLEL3Y
	PERW9HLyTArckthsDe3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsN2-0000000FnHQ-3Ybe;
	Thu, 24 Dec 2026 23:37:16 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgsN2-0000000FnHI-0BV9
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 23:37:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 72EDE600FC;
	Thu, 24 Dec 2026 23:37:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 102241F000DA;
	Thu, 24 Dec 2026 23:37:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155434;
	bh=ecNgtJVHapbOYRkjwEcLICm8dscUncMjeoPwoSoKico=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=mYkFYfIfqJA0etTPVulLWIzGmjKcOhDlYcJkWxTOE44w0sPDOmH0bcNk764Q5A2Zb
	 aPG74oDNHWHK3inGhoZfetLei0iYxd2cq1NHrdoguLhiHlsSvSfCEe1kw3EVDdSdSY
	 KLeaKmSjwnTdNz4rt6hC/YaXTAON86ILckvN3tEG/E1KYpQcROGBR1MqLK/7jUX3TM
	 PTe2NFQoxMnwyKtivq0wx1oYitkiMrfbUPrUqHeSjJH59XhiZTBu7XTe8fYTyDl0+M
	 LFdFQAJyT0ar+rA7dk5a3T5MkpDNu++hqv1ZNR2uWTwgpT3y5E4rKuIm76buJ2qnNE
	 D5b1OHx4GfHFg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 5EC983E6927C;
	Thu, 24 Dec 2026 23:37:12 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Daniel Palmer <daniel@thingy.jp>, Romain Perier <romain.perier@gmail.com>, 
 linux-spi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
References: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
Subject: Re: [PATCH 0/4] spi: msc313-qspi: Fixes for the FSP and the window
Message-Id: <179812655495.962067.4813352010292815518.b4-ty@b4>
Date: Thu, 24 Dec 2026 15:35:54 +0000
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

On Wed, 16 Dec 2026 10:04:59 +0100, Angelo Compagnucci wrote:
> spi: msc313-qspi: Fixes for the FSP and the window
> 
> Patches 1 to 3 fix three problems I found in the MStar/SigmaStar SPI
> flash controller driver after it was applied. They were in my local
> tree, but not in the version that went in. Patch 4 drops an include that
> the driver does not need, as Uwe suggested.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/4] spi: msc313-qspi: Stop the FSP command on timeout
      https://git.kernel.org/broonie/spi/c/776919028db3
[2/4] spi: msc313-qspi: Read back the window setup before using the window
      https://git.kernel.org/broonie/spi/c/3632dfc3f959
[3/4] spi: msc313-qspi: Refuse dual and quad reads the window cannot do
      https://git.kernel.org/broonie/spi/c/f4027665d01f
[4/4] spi: msc313-qspi: Drop the include of mod_devicetable.h
      https://git.kernel.org/broonie/spi/c/93c7df9dac1c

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


