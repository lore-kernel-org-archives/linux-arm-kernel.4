Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D724606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 22:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mP1ioMHw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGSfG1is
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QVuGstWwJ4rB2q2+LTgYINSqBFsrm7xUptnaX8xjKgQ=; b=mP1ioMHwea9SIo
	kFv7Y/lGAGCQGdlRUTxQbNEChCli25yVT0s8Zn9cGXpJz+tIbdy/9+DwJcIiOVFR0V2sz5eEfQz++
	HhuNn6sGaWB8ZwOt3556fh0siH0Sv5juAkL8ERTZXn9rRB1bRe8uHO3vvdPVtb3+ePL7ZElaKQXvU
	hYQFKxksBqGTKBmCltlQLJAH0a6ny0WJfTdyZ+x7RHyG0xXwA9esOoLlTotikwKE44lZs8n0mrnwl
	mw1F39cxpLmRY0s9Ex4d2rDSjOaECG+WsTskA5gmXJM3IOSFKTYu53pZSh1m0YNTRFlluS7if3068
	BDCrFIHLqQ/CqucyNfuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhZxU-00000000FnT-1zkd;
	Sat, 26 Dec 2026 22:09:48 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhZxS-00000000FnD-3Wj4;
	Sat, 26 Dec 2026 22:09:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 035C060E1D;
	Sat, 26 Dec 2026 22:09:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92F291F000DA;
	Sat, 26 Dec 2026 22:09:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798322985;
	bh=QVuGstWwJ4rB2q2+LTgYINSqBFsrm7xUptnaX8xjKgQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=hGSfG1isa+mXvsj39+mLmILXJcPGGCQhCfjFxgTvlUyVJ7t823OPzZfOrY6oztB6A
	 nxq2rBDOspU8XWq0cMGGdpelw+nmfgyujRmJXVQQKOSkXP3nxtxKKNcNyiLWuHp9HZ
	 81whi/fuyuYMLOk8nOxfFq2QTT5e0QGKGbh5DXMbkuCL2+aNGx8MEeXy0MiRGnMUSR
	 /I2m9TCplBnf4/OljtSDkPQmO00XEomHeRPOebn/unqNXVVh4F7JdoYdkDxxGRBx5v
	 dtPs09zHl9ne24cP5mFXS2ZGCLzUZqpkmZ9SwGGCRQ3k4hEn/O8TN0CyXFDT5Y7evj
	 BoONn6+tz+ILg==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id EAACF3EE0828;
	Sat, 26 Dec 2026 22:09:43 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Valerio Setti <vsetti@baylibre.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org
In-Reply-To: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
References: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
Subject: Re: [PATCH v2 0/2] ASoC: meson: audin: extend register range to
 1KB
Message-Id: <179811679165.962067.100706986605086180.b4-ty@b4>
Date: Thu, 24 Dec 2026 12:53:11 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1567; i=broonie@kernel.org;
 h=from:subject:message-id; bh=TClfmYSoaug3qvN+3JDLDqfr7xy+lHbNUoalBxcrEdI=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLINrNXXzvmZGtsa/+Xamsef1nT/n76qY+XznUl7XuVtl
 8y9zWXr3VHKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJPPVn+F/7bsGZtQ+/7km5
 cH2dh/+8TZKtvT+ipyrbXMqcKBzdsXUpw/+0p80nivLzGPL2fTliPan96KIKG4M3nO/690Um2uR
 0ubEAAA==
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

On Tue, 22 Dec 2026 18:05:03 +0100, Valerio Setti wrote:
> ASoC: meson: audin: extend register range to 1KB
> 
> Following an offline discussion with Amlogic engineers, it turned out that
> AUDIN actually takes the full 1KB range, not 0x148 as it was originally
> proposed when AUDIN driver was introduced [1].
> 
> This work has been tested on 'broonie/for-7.5' because [1] has already
> been merged there.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: dt-bindings: amlogic,gxbb-audin: extend register range to 1KB
      https://git.kernel.org/broonie/sound/c/eed70cce2084
[2/2] ASoC: meson: audin: extend regmap range to 1KB
      https://git.kernel.org/broonie/sound/c/bda89fcb3f25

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


