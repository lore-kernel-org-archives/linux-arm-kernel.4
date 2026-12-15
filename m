Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C42AB606A680
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CQfbnfZK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjozAQCt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ynxB6U2WvQzdva8/0OZ0Hf8BUt2MRmG7RrohaebVj5U=; b=CQfbnfZKG+gtgF
	PTFYjlBg77x68BQERuHdL6bgZurIYRmkAs4IaNlxDpp+VozLTeDfqDfIACtIrpyjNlVQBa97Yj/0C
	DODU9lA/rG+gjctEe/ixvW7OZPQYtiWUI+WVMseS+H7hkm498YHBBwpAMfhn9RyooYEMw9ZSv+vmd
	aPMDogzE0EqzP/s+NklpFMLlzihKRrOL9gQ79c6pshSmfG7tmuaXPJoWQx8vquUMml4puqTbFvgvG
	dxn5yuA+Ws6tyJX3zq5WJJfoy64aC4edc6Q2wicAA+RpQC+ehmHhsHGRZwD7fyOJ1FOjL2Xann/L7
	flW8PMLpuwqQsCft3zYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmLo-0000000DPNu-3r4M;
	Wed, 16 Dec 2026 10:35:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmLj-0000000DPMO-1o4I
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:35:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DC9CF62744;
	Wed, 16 Dec 2026 10:35:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8CC01F00936;
	Wed, 16 Dec 2026 10:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417306;
	bh=ynxB6U2WvQzdva8/0OZ0Hf8BUt2MRmG7RrohaebVj5U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=hjozAQCtrSiI/aL0FiEXq42VPLRfyrA0tXPP2+JYkWLlsaq44X9Ai4NqCqBIpb72Y
	 Xxxvr1SFHHBrjeEAlrWTca7ihGdBZ481/lNj4T3GbR5IY5RGLEQ+NGbna82P22c6HA
	 1r35MPackvmVyjJQWqVn4eMNT9qrwa2J7Vid1VPmCwf6AbIs3DN3lCztjnvxYbuWJd
	 rruyW3lgTkthPUkn/DxkSaegzAaDJ8zdQ6gwwE1U3UiympSMXG+duadwzpPa3+UtDQ
	 y/kNpI12Hep1vNoRhwpAmHQ5oyWCC4owFiWHo7qvAz3NMhzdFQ1EfdQlI+kifcjXSy
	 eEsSZ+GY12ezQ==
From: Mark Brown <broonie@kernel.org>
To: Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Michal Simek <michal.simek@amd.com>, 
 linux-sound@vger.kernel.org, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261212034247.2877183-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212034247.2877183-1-yuanfuxie@stu.pku.edu.cn>
Subject: Re: [PATCH] ASoC: xilinx: xlnx_spdif: init wait queue before the
 IRQ
Message-Id: <179735088005.5619.11266010481790353009.b4-ty@b4>
Date: Tue, 15 Dec 2026 16:08:00 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1128; i=broonie@kernel.org;
 h=from:subject:message-id; bh=KVZutgb2qxgxCUx+WDuYjwfsU83NZ5ZueBW9X/A6pOc=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVMsOfHPaWczL0VCtqWC63rubOf7ui1jMctpvuPT6Uz
 qetOmNPRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACayKJCRYRqXn5X3D+XTCaJL
 /8icvRdbo8+62Oxf3q/WTY4+b2aYTWD4p6L53yBHXPyr0Q45U1bu27U3i3z/c7t/u88UdlD2C4s
 ODwA=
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

On Sat, 12 Dec 2026 11:42:45 +0800, Yuanfu Xie wrote:
> ASoC: xilinx: xlnx_spdif: init wait queue before the IRQ

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: xilinx: xlnx_spdif: init wait queue before the IRQ
      https://git.kernel.org/broonie/sound/c/c0381d599a84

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


