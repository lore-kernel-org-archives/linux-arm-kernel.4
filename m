Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D40D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xRNrvcsY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZJGosWK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=w22Nnhzt4RYcI8Az6HXH5WwxAy4+Nyt9XJZOrQYYL5s=; b=xRNrvcsYN9T/OG
	Zu+Ve0OTw5a9pmyWeIHowDJ62x/M3okoKL8L/kk3urvcIVIYla1137cV+U7l0WTs14T9+i101p/bg
	ClJyLFvMSuBiOD+XoLwHuNZ2oFAETzAOkG/kuF6thxDilf407HF12vQA+rR6GBdEGPW5jokRdnoCf
	zQzbq/xkIXfAZFZr0cwqXLssZpSDVF5T1zzcAAC0vQiVP4rIMUSq8521chYshDDu1taq19LKVC1ah
	pg97Nq3mvWjihM6/D9cgKk/djhGcFLQjH0W0kfBkBBnvAy/sYa81SqugXHhqY+f/rdqCAU72UG2Bz
	7al94W8nZYV/oGjnvtvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYFR-00000005i7U-0HSN;
	Mon, 07 Dec 2026 12:55:17 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYFQ-00000005i6N-04LH;
	Mon, 07 Dec 2026 12:55:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 40C58620E7;
	Mon,  7 Dec 2026 12:55:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39B751F00A14;
	Mon,  7 Dec 2026 12:55:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648115;
	bh=w22Nnhzt4RYcI8Az6HXH5WwxAy4+Nyt9XJZOrQYYL5s=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OZJGosWKXKmEtvoNC4UFYfW6Y/cjgOyDDxmeUSEnLf3UWDiqT6hC06NeiGvoCWfMy
	 mZXhLv5VoB4xIyrNTJbAOw/T6mv5HVsNNwcsqg6fNw5nTecmvlFpb0/96pHGvRFVtz
	 88icLpukq/K1PpDhgjQan6WKiXO1Fv+MvMJVGoelMcppfpH6rPIsV6ugQmX1yzC07s
	 Su6ehOt00JO1jQgWEeCHt73mu4v7IHIFI59V5SzK8Jkb52tn7U6yOVeViNrCB14A+I
	 1QmBfHQ4b2mWqpKcGQYbGoyLKb2QEWc+AFDeY1UFKWMgyhUwZiBjy3eIJuFSa0esRK
	 EOE0vwiXtVp4g==
From: Mark Brown <broonie@kernel.org>
To: Nicolas Frattaroli <frattaroli.nicolas@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Heiko Stuebner <heiko@sntech.de>, 
 Arun Iyengar <aiyengar1990@gmail.com>
Cc: linux-rockchip@lists.infradead.org, linux-sound@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261129-i2s-tdm-rpm-v1-1-d81d9818be1c@gmail.com>
References: <20261129-i2s-tdm-rpm-v1-1-d81d9818be1c@gmail.com>
Subject: Re: [PATCH] ASoC: rockchip: i2s-tdm: Mark the device active before
 enabling runtime PM
Message-Id: <179641005737.164407.4973463250856589939.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:47:37 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1166; i=broonie@kernel.org;
 h=from:subject:message-id; bh=QLYK/dh9CVdYaTupLoPTu8N+rtPncbibcHinTpBnE9s=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1qyPX26Z9vCOzb8FJR/5ucWfxbG/vebatukbk4qjs
 af9T0b2jlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEyE3ZCRYdLpz/9WTGPPlKks
 5Fe41VOQmHT2eOqM6xUlCb0l4WuunGX4X6GrNb/Hw8PKfXn28SenXzP/XH//RebvVSeeHvJ6OS1
 3LxMA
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DATE_IN_PAST_48_96,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 18:58:22 +0000, Arun Iyengar wrote:
> ASoC: rockchip: i2s-tdm: Mark the device active before enabling runtime PM

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: rockchip: i2s-tdm: Mark the device active before enabling runtime PM
      https://git.kernel.org/broonie/sound/c/b8b4b5b0bf11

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


