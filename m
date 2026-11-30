Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E376606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 12:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QY0NFA6J;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcb8kbiZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fUe0lTYsGPH7DfVU8Gcxiy68YIcpovAN5RVX7oIRaHg=; b=QY0NFA6J3tkePC
	Lf3DFysQjsFVA7v/hLmE1J1ToGr5iiq4xbMXyS6CYNeeLoZaVFY07Qs+jUJhcK2p806uiLAlRgViC
	T2wJn6dYjKeBgyIf8j6uqUHLeUJUbbkIWkis8cbFGjWsbVt/b6ptG9CIJ3ZgxOGtGN5s+Pvhpp7p3
	FbvUxnLqSbbaowv0pwFqoABkADpOPeqziVk5UeoFpzi7MHvcjVr7YDKX2MTg5/cLZZsd0jkJ9eRUZ
	XZKPGDBkUTvDKAaceaD7ufvDO8UBuohA32sjZyeGpVJlkWUceAedVrZBm7MRCQ/XeulIz1bH6b8Gk
	kf2D/PK6vhfh++tfbZgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMg1-00000007iWq-0bfX;
	Tue, 01 Dec 2026 12:09:56 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMd0-00000007i6m-1nzg
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 12:06:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 32E4C415D7;
	Tue,  1 Dec 2026 12:06:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 010FE1F0089B;
	Tue,  1 Dec 2026 12:06:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126794;
	bh=fUe0lTYsGPH7DfVU8Gcxiy68YIcpovAN5RVX7oIRaHg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=jcb8kbiZvta9BS7CrhvLEZQb0HsTSRN4IiBNqhyeSJsthiTO6x8qo330islLquhLW
	 QcYtlyr9MBkF+yLFuzMXsvTvGeKHeG1sT5K8DabMY+OFvwXIbmyJWnta8uOCa4gAGJ
	 w8K7sq9NyRS1RKIpewD4f0gwQaE1RzSYLRsWooRcxEm85TLoxcudsVsgnYWi5BslWy
	 2p4L5rNFdzQVXSDWpQRNDrsOpxaE3iPKkQ46tsuzW9TbwMHxgwVejY3/HIh/32+i31
	 UXVry6HRKEAcKgeGjocs7ml6dTuqOYmQBoEkz47zsvEFsv+BvdeVkEwCNOXeHJwbzf
	 vu3ZASmfedb7A==
From: Mark Brown <broonie@kernel.org>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Andrei Simion <andrei.simion@microchip.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261120035939.12774-1-phucduc.bui@gmail.com>
References: <20261120035939.12774-1-phucduc.bui@gmail.com>
Subject: Re: [RFC PATCH 0/2] ASoC: atmel: mchp-spdifrx: Fix format handling
 and MR configuration
Message-Id: <179606358998.253439.8616587602123501309.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:33:09 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1528; i=broonie@kernel.org;
 h=from:subject:message-id; bh=QX8+8ezqO/ZTuBv9LJUERWmNcSQYaG7SQ2T4/i+wNqA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5drjNf9Zo+KFwzrKDUnOZNjX/2RHM8rfMleVj2awlf
 5hta48zdJSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiVXcYGV6s4XR5Nyl+34UF
 LI8dNoVO2SndoKgVft337MasuHih5fMYGd5yVc4P+qng9Xf3h18/lzEvfGeyP6OXMcu5wrlZc9c
 sdg4A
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 20 Nov 2026 10:59:37 +0700, phucduc.bui@gmail.com wrote:
> ASoC: atmel: mchp-spdifrx: Fix format handling and MR configuration
> 
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Hi all,
> 
> This series addresses two issues in the mchp-spdifrx driver: inconsistent
> handling of the 16-bit big-endian format and MR register updates
> in hw_params().
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: atmel: mchp-spdifrx: Fix 16-bit big-endian format check
      https://git.kernel.org/broonie/sound/c/6d80a2e2b5cd
[2/2] ASoC: atmel: mchp-spdifrx: Preserve MR defaults in hw_params
      https://git.kernel.org/broonie/sound/c/bfa5f3714c0e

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


