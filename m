Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3E5606A324
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zqpASxYd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iwdojq41
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZjwRRisA7SKTLEeEPZSgN7BZOmzyAN94NJ4gDVIExG8=; b=zqpASxYd8GW3qh
	PEam7f37cvhHelj35jK0kVkjqvMqg+AOCQwfUByEznh/sKo9JpW5V6HbnYUYnA/UlbxflLTbC6uYs
	PXQBE62wWxYmHGr7z/bVinX2ma6YPZc+GsLIm1ZESFthnoQVV1N1UAigB+g/mDUHEoMNPjV/YI7f3
	wn+uZOs5CO3w3XiOOe5pOJ47OchoineCyYtohnnwLuSq4uYu/b794pW33XDMsCdf+b1lAMc+bFzpx
	g6W0zZJ4U/tkIg05EwDV0dQRdwJTFl96ywUEK+5aB4+MEuYaoWmx9C4rW8QmJ6kF7RPWFuG0ZnIvC
	OFE2/Rhi3bx106d94I1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmE0-0000000DNP7-1xuT;
	Wed, 16 Dec 2026 10:27:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmDz-0000000DNOI-0u16
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:27:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7A97C61E3D;
	Wed, 16 Dec 2026 10:27:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0F4E1F00936;
	Wed, 16 Dec 2026 10:27:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416826;
	bh=ZjwRRisA7SKTLEeEPZSgN7BZOmzyAN94NJ4gDVIExG8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Iwdojq41W4MUfC/gXVF3GzXUHOMeJJ9RJ6YKc4GgOYpq9yVxnoD4nUewHLhhNelPm
	 r6scJMaho2LwIDYr8P3ufUuwr2suZxUk4hj8olhCVYF5BGqa5O6acVItS8YY0vhw5k
	 Hv31a0y2J6YSDXy/LKMqba3pgfm87q0p/VJJW1J5NGGinGEa9xjR27HKZcVGHPldW5
	 oSh2E0zXZfVEJr24eGDX2ZOYT1KXtzMzD6DihKV8ubOOKbSL9FzT+N6CiRm2GHkUH9
	 3Fba4HO496qKdpVk5XJ2At5JB0wtNHru6glS9YU9EH8/gyCKs/qE//HyKNn+7HzjjQ
	 giZIn1BidXaMg==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Daniel Baluta <daniel.baluta@nxp.com>, 
 Adrian Alonso <adrian.alonso@nxp.com>, Mihai Serban <mihai.serban@nxp.com>, 
 Viorel Suman <viorel.suman@nxp.com>, linux-sound@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, shengjiu.wang@oss.nxp.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
In-Reply-To: <20261215092317.3027652-1-shengjiu.wang@oss.nxp.com>
References: <20261215092317.3027652-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH linux-next] ASoC: imx-card: Release DAI link node
 references on teardown
Message-Id: <179734874674.5619.8789027787340221702.b4-ty@b4>
Date: Tue, 15 Dec 2026 15:32:26 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1151; i=broonie@kernel.org;
 h=from:subject:message-id; bh=63LJDywrdLcRohdHr1+pRm6l0Ez6v6v9viW8hPQB6AA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKV0ksU+FctCmKK2y/FVqPXNr1b8YUpx9bGp/c9eNbvT
 HWesNi+o5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABPxzWL4K57Z9ko1pMXxbcKe
 hUWL8synFBW7u595or58jib38UaleQx/hf7xLJqTrBLbLfXEtmn5m0Re77cH+A75Fa93eOT053E
 MFwA=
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 17:23:16 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: imx-card: Release DAI link node references on teardown

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: imx-card: Release DAI link node references on teardown
      https://git.kernel.org/broonie/sound/c/c70ce28c7a90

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


