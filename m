Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24050606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 19:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vQomn7n1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nu2sMA7h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s69EcyEVp08aNmBLpaHFWq6SKNxMr2B6aahmvSpISEU=; b=vQomn7n1KeNzsF
	Uq1Fqg1pZWXH/go7jRlAQNpioVO19MrexeMDcWDuNg1xUlCeB3jSPVP/6nRXBzKf5AsO4OnnoDJy8
	rCRJFqEHOegPuHCtKuyEhLMiviIo6JZXraQvs3SEpr4v9Dqgi0jijT8iBTagwcvB3NEvGJ+dYEg++
	Bg9NFbeNejArbz+Z90RlUFyadEMEsNU7yyhinf82+PxQV9JomMbtpqreMVHUHw0eAnVbOuM4xl2EB
	WPCAIp1u+mghft9KIpEYibGgAXs3lJyFinEHuMMeDKbYCRM2CqunO3MZdM2omlJ7VwZS3pJyzXN4U
	bijpmCBr9egcrtakQH4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0kh-0000000A7MR-0sP7;
	Tue, 08 Dec 2026 19:21:27 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0kg-0000000A7MC-0phw
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 19:21:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 321BF60D66;
	Tue,  8 Dec 2026 19:21:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B1BF1F00A12;
	Tue,  8 Dec 2026 19:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757684;
	bh=s69EcyEVp08aNmBLpaHFWq6SKNxMr2B6aahmvSpISEU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Nu2sMA7hrzeU4G/BXr+yBvNQE6lCwgqTkO99zStO6xm/2FCZZkwsNdJKgmhqsTnc3
	 WI8PUWRZ5WkU7pCWQkps21rBTWZgKnbusBJhQaU3V5ExacTa4rhVDNEDw3TJ0Drqp4
	 2EY5qa0+utmbBoCI/RQs6TIoLF2sA818YiMHF942q4aoP79019hWjJC209bKcNUaqu
	 gAFbEQvkj21eruacfhaKcHYRAnceE9LMxuYnJSZV3TkOr4an/k+jcA3tL7yAlFvgIg
	 QPy+qReXwvrHBWZPpZ4mosYonmIFnKbt6sQb8aKjNtcF8miQr0jgGiWPB4WVOTExfZ
	 N5YWdQHHvl21w==
From: Mark Brown <broonie@kernel.org>
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Amelie Delaunay <amelie.delaunay@foss.st.com>, phucduc.bui@gmail.com, 
 Olivier Moysan <olivier.moysan@foss.st.com>
Cc: olivier moysan <olivier.moysan@st.com>, linux-sound@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261208-upstream_spdifrx_patches-v1-0-0bcf1d1b1e8b@foss.st.com>
References: <20261208-upstream_spdifrx_patches-v1-0-0bcf1d1b1e8b@foss.st.com>
Subject: Re: [PATCH 0/2] ASoC: stm32: spdifrx: Fix control capture error
 handling
Message-Id: <179674529087.6344.16196162765000751820.b4-ty@b4>
Date: Tue, 08 Dec 2026 15:54:50 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1448; i=broonie@kernel.org;
 h=from:subject:message-id; bh=isbp/VVJ7oNzLE3bJzEW5BMfiY+6EGaP0mwav26IBcs=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlIjac18lfuU/QSif7VsG6ZxqtrHFRUy03FVwsaLcJV
 K27Ed/SUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgIm8eMTwi+nyPs4J+Z7cbELv
 6udunv3sZuac6piZDB9b3Nf/nd+QH8PI8GET+4FjzCd7wlw4outC2CW+eVk8kTnbsHRXxYWwSxw
 uvAA=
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 11:13:03 +0100, Olivier Moysan wrote:
> ASoC: stm32: spdifrx: Fix control capture error handling
> 
> This series fixes two error paths in STM32 SPDIFRX control capture.
> 
> The first patch stops the control DMA transfer when setup fails after
> it has been started.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: stm32: spdifrx: Stop control DMA on setup errors
      https://git.kernel.org/broonie/sound/c/02849f1501d3
[2/2] ASoC: stm32: spdifrx: Balance refcount on control sync failure
      https://git.kernel.org/broonie/sound/c/aed5b4f7be18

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


