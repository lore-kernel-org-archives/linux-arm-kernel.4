Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B86AF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 01:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sRRVpu7j;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abrHVTSV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1fKhePWMgKeFml99Oz/1uq5hHnOwdXn6LRWynWMCE6U=; b=sRRVpu7jo39DWR
	2uhExmr+HrAMpy4qCVyA+sYH8oJBd2K3bjTch/SHDkCWa6GGf1UysA8lnszrixux+/kiWb8vNXo86
	Lx06OTA2DshLo2nqSDa+KZhKTVlw8fxLdkBAs+oNX/G93R5f2logG42Ecmrn3F2W8NRTiIqe63vuS
	L9qowDMgF8rOdEq/6BTNQE2dV7MZ1xbH0lJe5okzHIdr4CCkAGcD7gf5T8FcBQrw8ZxZ8l8hs33AB
	H4INRMGrhpiSzbYRIEu/0ajfFozC2BoF3uSR8FE9C9HcVloao9ElVxZir6rs8SG97jKRPzCjn5oU+
	Ke5/d1RGGpok+tXRKTUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgBGC-0000000Bvfp-34GA;
	Wed, 23 Dec 2026 01:35:20 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgBGA-0000000BvfK-0DJo
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 01:35:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7F301417F5;
	Wed, 23 Dec 2026 01:35:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4332E1F000D9;
	Wed, 23 Dec 2026 01:35:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797989717;
	bh=1fKhePWMgKeFml99Oz/1uq5hHnOwdXn6LRWynWMCE6U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=abrHVTSVsM7tf2CpucugwWbOQAzblo4vKerZLxdKSlnQ8Q+e6gVQ2YSsTt1A5cFYh
	 4jJVjRd0nFmBlsP3UaqUi4HSCMCRRweRhVJsSXz9iBUkOmkXHaUkF/z/yMn2e+ZdbU
	 vEZ/Oo5QURBRQC77kZ9io4wFaMVeLCx7Iu9hAtupz9N4NRCapj4kef76m0o4QI60qm
	 5kvK7XfthVinT2QFOmgrtTWvRGu6m9w90vOZbDYJFq8UtqDCHNX5DdmyREOGDu29yf
	 eM7U/JsNeR7Za7o59FzrmKS+lExYxeQwgCQDtwf3G305JaHtbzhpk+VQXxBWFXR7Zy
	 UIdqsbbpXUVXw==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 7F7443AE17BD;
	Wed, 23 Dec 2026 01:35:15 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v3-0-d3ed245d2435@bootlin.com>
References: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v3-0-d3ed245d2435@bootlin.com>
Subject: Re: [PATCH v3 0/3] spi: ma35d1-qspi: Fix continuous reads
Message-Id: <179795039214.962067.11645347362868600808.b4-ty@b4>
Date: Tue, 22 Dec 2026 14:39:52 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1589; i=broonie@kernel.org;
 h=from:subject:message-id; bh=G++LpAdcK3n6t2oPgIwKRBiCD9nehUfvgsgPANtuj1A=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLK1VYMnJhw9pCu9y8pn+RSff4nHDB7eaVrbVX3O8FVVs
 tV76RtmHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjInfsM/13Uo55eefDUoaYz
 LpO3vPZhH5/Yp08P97H7Z3e8eVCn94nhr1Crm4D+zLy2YxlZTN5V14TjEl9cPMNxu2h5XNvnaH4
 hHgA=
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 17:22:52 +0100, Miquel Raynal wrote:
> spi: ma35d1-qspi: Fix continuous reads
> 
> The controller is arbitrarily limiting the size of the SPI
> accesses. Patch 1 drops that limitation, which makes it suitable for
> flash continuous reads.
> 
> Patch 2 is a general improvement follow-up.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/3] spi: ma35d1-qspi: Drop a pure software limitation
      https://git.kernel.org/broonie/spi/c/0dd33470b2d1
[2/3] spi: ma35d1-qspi: Reschedule during long PIO transfers
      https://git.kernel.org/broonie/spi/c/4b0a3b8482e8
[3/3] MAINTAINERS: Add myself as Nuvoton MA35D1 SPI controller driver maintainer
      https://git.kernel.org/broonie/spi/c/ce7b5c08f279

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


