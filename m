Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6AD8606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GD1EwuAc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWwCJFQt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZHtV7a1LWR8LTQ6+Zeq7HcDOvijlzahvu/vfmLxOdEc=; b=GD1EwuAcEq+4hF
	ABIe/eIBW2FJ5mURWfqVm4Irw2K1Fc5Q2wlGrtLOvXx+R+APpUdhOooq5Y8/qJ2z9z6uvTnJhF2u2
	njY8hWmkG88H0jxiVWN+7Wu2gVFPAbbvjM+GiAzgESdEYzyAdn4NgBwMiPljjm5BPzXVHz1f3szWu
	d0GY2PZgU50wNUzrGYNkx88p9Y3g2U0iAUZ6sIKPF7KJ+ALqqpjEFjJVz8u5FTCqh9B6bUQdrvfI9
	ZFde7TcHbMQELhwCnUd+QKC3sg07YUvTmcwpWadLoKkXc6r6MF5lAU0KU12StjxVRDwFY6jWVCPku
	pxpVMn3jFlRhdCI2b2Mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRO2-0000000AQiF-3aBm;
	Tue, 15 Dec 2026 12:12:06 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRO1-0000000AQi4-2mLB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:12:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E89B861369;
	Tue, 15 Dec 2026 12:12:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EDBA1F00936;
	Tue, 15 Dec 2026 12:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336724;
	bh=ZHtV7a1LWR8LTQ6+Zeq7HcDOvijlzahvu/vfmLxOdEc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=TWwCJFQtGSERYz50FmKO37x+R9m/1ghgNlhUsNYm+Z2WR00Fn3OpmNAl6ipBwTeWr
	 rGH1cPvNp/1g3NFacvGqn6cKqupqNMUsZQS14RQb00L5IKU0gFRfLND8qNXACEHf7/
	 Dp82hyCySHyvWWwb5HnSBpogzHjVgAIBhO4UBEcgesKFwF7yT+L41d5QD+fgyv7/cg
	 tyRgU95HOpHDgPpeI2QSP2DjRGFYnQSdva48z3RZKwkQym2coAky5o5n5/Llgx3hI3
	 NT4YTqM9zhEeByNyOMR13cCZX74ZYP7y+BF20u1ITQ/Dpu9hmeZ5a7dyBKsnehZeOl
	 Pziy8BPb5mp3Q==
From: Mark Brown <broonie@kernel.org>
To: Olivier Moysan <olivier.moysan@foss.st.com>, 
 Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, linux-sound@vger.kernel.org, 
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261212030004.2796758-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212030004.2796758-1-yuanfuxie@stu.pku.edu.cn>
Subject: Re: [PATCH] ASoC: stm32: i2s: register mclk after the regmap
Message-Id: <179727273646.34690.798272568462876918.b4-ty@b4>
Date: Mon, 14 Dec 2026 18:25:36 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1112; i=broonie@kernel.org;
 h=from:subject:message-id; bh=zzhRTIeKt17h1aHIrXDG7wL9eYamLW0/RVLxBYAG0g0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIV9SZk/eqXmdylFGj+f5++5WSzWUefOhlsStwtZzz1k
 O780pqVHSUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjI7T8MPx4/vt2c8SDAve8f
 r/Ozgp7f18q03N0YFD0/RzpmvWS/wPBPddLKnUbSv2fN+PDU6OL5yDO/FVYw8j5tvBR1+dd+oxc
 feQE=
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 12 Dec 2026 11:00:03 +0800, Yuanfu Xie wrote:
> ASoC: stm32: i2s: register mclk after the regmap

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: stm32: i2s: register mclk after the regmap
      https://git.kernel.org/broonie/sound/c/5dc5485c0f9f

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


