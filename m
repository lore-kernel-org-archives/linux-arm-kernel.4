Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7273606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 17:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FAYqZgaj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DsnMyO5Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rZjwyO+Ng+jxXo4N5SD++iNcSnpWZA0TW9wp4L2V46U=; b=FAYqZgajb+tDmv
	DjJgQnRbxrjLJEqPT+rWBknWWJV4VPL1iGlfi92/LnpxdW2VILdU1hcvVMoHtti7YcpfXC4qhVjhi
	ciMmc6M8H1STGmgluaov/DVsuJf4GWmbbGufqIm3uWxGyUYbv5yadq6Z20m1KcubLTsRRp2Uq7Mks
	j1RxPxEvaRcwNG/b0dMHqjEqSKpLjUt3DWhVjt/0awDmxCZR33MB2akd6WjPcRn+bB6hufRaSHRUr
	WS/MxGxcqQSopeg67BW6z1qY07JfCOCs/peLber16X+9wjHXu5rwSIv2fDsvFvjodPo4f+YQxLEDC
	d7iFwFC2e2qBAKxqFDAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9oR-00000008NHk-3jVH;
	Mon, 14 Dec 2026 17:26:11 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9oP-00000008NH0-4Bs8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 17:26:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 891C242DC9;
	Mon, 14 Dec 2026 17:26:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 129591F01564;
	Mon, 14 Dec 2026 17:26:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269169;
	bh=rZjwyO+Ng+jxXo4N5SD++iNcSnpWZA0TW9wp4L2V46U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=DsnMyO5YSobAPNN6h/9hu5shCyapSDLY2BnnaqeM8RIpkYkxfCjQRrobc8nXqviK0
	 bptRJ0iQN0wmB6rzjKJLz4LeFLnSsHDVyxqMqTdmXPKAgELqzr+1yR1Y2TqeLC2Rsw
	 2M/CrIO2VVNu51N0w5YThfEFKe3593pggAJvuIHufVu0B51qcoEJc6QRPQGAmQ/+f4
	 0eDD5Fh0XM3+qqJ33Kah7vmdZxiu8P+ww3ABZ59qzx32MoZv2es0mbqG1j9IolsP6+
	 iHJ3Q1XFp2+7Q3pE5C6exZAbJMsuU2rNraFyzNcNGUcNj3C7sB+o2Q4spsSb3xih+N
	 QOu8xx7GETBYQ==
From: Mark Brown <broonie@kernel.org>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Andrei Simion <andrei.simion@microchip.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Christophe JAILLET <christophe.jaillet@wanadoo.fr>
Cc: linux-kernel@vger.kernel.org, kernel-janitors@vger.kernel.org, 
 linux-sound@vger.kernel.org, linux-arm-kernel@lists.infradead.org
In-Reply-To: <8ea5bf4f9d7c5866877d820590b311541f37776b.1797008569.git.christophe.jaillet@wanadoo.fr>
References: <8ea5bf4f9d7c5866877d820590b311541f37776b.1797008569.git.christophe.jaillet@wanadoo.fr>
Subject: Re: [PATCH] ASoC: atmel: Constify struct snd_kcontrol_new
Message-Id: <179725652122.34690.11982327347567359814.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:55:21 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1114; i=broonie@kernel.org;
 h=from:subject:message-id; bh=YFe8aYny6S1INg2xwhyq8TzwXACzmMoFfW65JqF1JRM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIV1NaGfBYS2LBHQWXfR4+G7elFv9aL7bA8+HfWrqkrE
 8uFThpXdpSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiea0Mf3gmp89Wlm84KnEy
 TuDVdGZDNZZ5ZwRPnW+wjmM+NT8yLp3hf7zY+6vTLJv5LmU0Hb/h/Hqn32Wfds7lfLd5H8/qL7h
 ynBcA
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 18:03:30 +0100, Christophe JAILLET wrote:
> ASoC: atmel: Constify struct snd_kcontrol_new

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: atmel: Constify struct snd_kcontrol_new
      https://git.kernel.org/broonie/sound/c/f5373683dbd9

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


