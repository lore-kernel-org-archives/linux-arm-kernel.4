Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C25960A260E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eO4yXnco;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWERzHSv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xgX2EKoZR7wrbIVexa/R+KIP/MgeymWJWE8ZvCAQ41I=; b=eO4yXnconZzYVP
	v2kVVKmRCvI3Z6Ap4EBEi7uY6zSOY5P0qAi7jEVZxfcUEcTLLjtvhuIctSLhnOKHhx+BBTH3Dam+T
	EL0XKd+UuWOy+DlP7tv1I4v1FnNZuhmW/VxokRXcrB6LdKBKJT6BoKMwIlgA6qFSRyHfuSPSw1ZqN
	RmK1J0NT8rwK+8Xepw7N7K2XM5QYPczzf6OBeKvhq4aFnm5IznhwTAK2lSP/8tBszbza44wcxxcal
	D25yE+79/n5ZmntunAp5RNFNN2THnPdyseGuRlFg1trId9Bw87GVUPrYzT9SGafzwCdeF1tUOTnJB
	56FcL+ceshmYFjhcMN2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7zs-000000083xz-2McY;
	Mon, 14 Dec 2026 15:29:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7zr-000000083xs-493J
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:29:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 71E0D4220C;
	Mon, 14 Dec 2026 15:29:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72D991F01563;
	Mon, 14 Dec 2026 15:29:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262191;
	bh=xgX2EKoZR7wrbIVexa/R+KIP/MgeymWJWE8ZvCAQ41I=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=FWERzHSv6Z6Hi0k/+IMNQI0E7zoggVzRa+cEFEDhX4hf6RF2sAr65R1A/64bbll0R
	 hwFrRP6x5KcEkOURvM60gPHa9j4xiDnxL3VI8xDfyf6vTZ8H9fAW5J+W+HReMr8fFW
	 rhZ3EFy/2eRh/3ZU4YgMDrb5HZZBj1F0gr1rRLhdTeTaZXL3IQhxWMs8y5P/IOeZWV
	 TfOBosS4g0jWqarF66eaOv9agCR5TfOTq5K+qmKfCpqVdAZRImIJWV2ITYXK4aLl2s
	 Ac6Nrh9l5bze2BCAgrCz7wzMPU1KyH1IOTpBC/ANwI/xMVUusGD127jH1zBIAIIVBo
	 p7SW6ATT+rTfA==
From: Mark Brown <broonie@kernel.org>
To: Daniel Mack <daniel@zonque.org>, Julia Lawall <Julia.Lawall@inria.fr>
Cc: kernel-janitors@vger.kernel.org, 
 Haojian Zhuang <haojian.zhuang@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-arm-kernel@lists.infradead.org, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261212132711.2610198-1-Julia.Lawall@inria.fr>
References: <20261212132711.2610198-1-Julia.Lawall@inria.fr>
Subject: Re: [PATCH] ASoC: mmp-sspa: add missing clk_puts
Message-Id: <179725613736.34690.10994815437668131325.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:48:57 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1090; i=broonie@kernel.org;
 h=from:subject:message-id; bh=oc+TH6J/UgbNQKdmb2o+7tOoVapjjU5Hv7V3BIqZBz0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVuLNbVwpJXa6Xnv77pNq/XTsud72xKZ+me7q9NY7Hq
 E+BT9Cno5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABMRPcrwz5z5utkth4k782R2
 6RsWbef4K2qyw8j43/UKbQExgUD2KEaGrg1sU167L9ffFM+zljtUlfHBzqnxIYq5l3al1x+KNld
 kAgA=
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026 14:27:11 +0100, Julia Lawall wrote:
> ASoC: mmp-sspa: add missing clk_puts

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: mmp-sspa: add missing clk_puts
      https://git.kernel.org/broonie/sound/c/0e206f4c3baa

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


