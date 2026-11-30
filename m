Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45E6606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 12:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3YU0p1Dh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7/DbRjH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kiWZgEREjDy50pbBRExzLlePM+2v0WznTDWczM491Nw=; b=3YU0p1Dh2Ofn7j
	neMTapa+g9qE2Sf1SqJn7W9vkuz5KO/2k7wHnfb7F/+ED0TRtnMI+9zgFowqLfFso+FF3gOJ6ZZzL
	GOwkQl2beL/+verDgarymkOOYkUngdMP3GIACuImkEtJFmPFyX6XZPyiuNxILmg1MSe50eBr842sS
	5CQHH7lHwvA2Cmiia+kOfETcqd/F/1ocvP76MkkOsaKxJOJmA/uHIW02FzjiX7G4uPLLByCgNlsTq
	zZc/X6vwPhB2EVJi/CbImRJUt6bmKrnXOzyXf3S+CWVyo1OBXLSe51Vaido7E2xZXys4zwy0p3rCI
	iGQVH40Xi5b84ejfil6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMcx-00000007i60-2blq;
	Tue, 01 Dec 2026 12:06:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMcv-00000007i5u-2yYq
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 12:06:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 778D2407CE;
	Tue,  1 Dec 2026 12:06:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39B611F000C1;
	Tue,  1 Dec 2026 12:06:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126789;
	bh=kiWZgEREjDy50pbBRExzLlePM+2v0WznTDWczM491Nw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=a7/DbRjHCuk+kwJyyawRl8N0J4Dr/MNqRdzxQIBBtlne4Umoo4xjwAWcpe/eFzu4y
	 HR0Kz0EwPFKKVzaGXd2pr0yCVT4imKtFs/cQ0wJdilFEuMSU01MKmtVJG1C2w/8quK
	 Y8ORVvvqI7z6Bdm5RI72FtCoNoeqiEC5s+cc5aBgIB0IfXFcgW8/Ok0AT9f7bMApNv
	 kx4i2Xg/ivyOFQXnN3e5TX99t2MMPZFHIxl/Yj3Stldwh6+zR9ycGE0cO06MZESRYV
	 Tu9aQtA/klR8ejf3sICj3qgFCQHmHFsbaCxZ0QybT2Mcg8yzT6LKX1fBiub2rp8qtr
	 kZDzFV2eMLXZg==
From: Mark Brown <broonie@kernel.org>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Andrei Simion <andrei.simion@microchip.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Codrin Ciubotariu <codrin.ciubotariu@microchip.com>, 
 linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261120104630.10240-1-phucduc.bui@gmail.com>
References: <20261120104630.10240-1-phucduc.bui@gmail.com>
Subject: Re: [PATCH v2 0/2] ASoC: atmel: Mark interrupt registers as
 volatile
Message-Id: <179605855425.253439.10845120619059824510.b4-ty@b4>
Date: Mon, 30 Nov 2026 17:09:14 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1479; i=broonie@kernel.org;
 h=from:subject:message-id; bh=/5l3r6pru9lbNEn3d4jnEpJSHB617L6n06U49MRS8Jk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5djim1+2SkKgV6jjjbb2Z+/nl4OuHA3q4vbeUrFz0Y
 aEmu2JpRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACbySoHhn9U2Bp9MttULNP5c
 FS21/TxH2tt6/dFARwVrs9gnsgqVQgz/I5q2Non3f58wXYF5n9zB7e9X1mhs0/S5cDHB4VNLS3Y
 rOwA=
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

On Fri, 20 Nov 2026 17:46:28 +0700, phucduc.bui@gmail.com wrote:
> ASoC: atmel: Mark interrupt registers as volatile
> 
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Hi all,
> 
> This series marks the interrupt mask and status registers as volatile
> in the PDMC and SPDIFTX drivers to ensure they are read from hardware.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: atmel: mchp-pdmc: Mark IMR as volatile
      https://git.kernel.org/broonie/sound/c/ecbaa9735c69
[2/2] ASoC: atmel: mchp-spdiftx: Mark interrupt registers as volatile
      https://git.kernel.org/broonie/sound/c/fe9d304ebb68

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


