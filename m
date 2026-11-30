Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A741606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 12:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nZ/NndCd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRQ6KNVH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gfTcrtZY/iJYzafmzeVkY51kGB6JInkRv3/++NVvbf4=; b=nZ/NndCdniM6IV
	yk7PQDGwS4FQlivjlF/OlTxcc4Ze9b+6fCyUIAhme+PPLsZwnfZf3i6MtPD1zyL73dT+RpeTuWjyJ
	3it5MNwAc9pdD2PJaQdYUVER/TAZD+XFTJ1wrtvzAfdwbO0wP1ZWx+LYl2Zc1jNphfaaakpfanGZk
	NpadYTnW31nVwgefN07rNLQ8PvGF34osiu90ViceduYF0/hIXdg7+CpPH4olXVkG90Ta/yfF+HLbY
	flZr2uDN82nXNGukR/pi1eCjRxbxXcdUgJ9rMkQjyfPKNFp4S9tECtLcDXjRtBGKs2jNVKmjoKNhV
	XtIkzQzH6dZYvMIz2OYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMgI-00000007iXs-31vz;
	Tue, 01 Dec 2026 12:09:58 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMdA-00000007i9e-3V0i
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 12:06:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 11CF9624E6;
	Tue,  1 Dec 2026 12:06:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 728701F0092B;
	Tue,  1 Dec 2026 12:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126803;
	bh=gfTcrtZY/iJYzafmzeVkY51kGB6JInkRv3/++NVvbf4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=BRQ6KNVHJZJ3a49wOi/zvX0JAdKcA23dF9ppRjU1fQ2oH9sByOtwJt3m1AY5WHWWA
	 hRtAuoCCgegGHg3E8bZNImTGQU0syrrdYs4iH5m1U6zIp8I1th9tk38HvePI7rrk4b
	 QtvvMO9qSAiuSQ6dnsdJbydcFRP4MYrbjksKtZcVLqka2PSAshy09hpnS14FynhIQ6
	 gngewGs+iKLnK3ucDfefpW4Xz2szSGOrOmJaoLbRQ+0GdWRIImO6HmCEHdRf1t/yhe
	 8bARKPu42UmVmZ8ShzkCWV53hjvNpDaEC+EV0eqUlBBeIC+XuYRqVPF5JjU2unwVqv
	 14pp9KXPpy9bw==
From: Mark Brown <broonie@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Felix Gu <ustc.gu@gmail.com>
Cc: linux-spi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev
In-Reply-To: <20261121-sun6i-v1-1-ce211aace0e8@gmail.com>
References: <20261121-sun6i-v1-1-ce211aace0e8@gmail.com>
Subject: Re: [PATCH] spi: sun6i: Release TX DMA channel when RX is
 unavailable
Message-Id: <179606239176.253439.3873620937431198945.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:13:11 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1124; i=broonie@kernel.org;
 h=from:subject:message-id; bh=QEPWKVpIBtvm78wCXjTuXMSZzo3GPbvczXcDvuOe7Ks=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5dgRwr69wvM8dbeq+eeMktgDeV0nPbkx0uBbev+ftm
 a21f8SsOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRqE0M/+u3RE5j2l08Le5C
 1rRnZjUVnz/oKr42+Hhz6so1VhWWB2IYGW7xMvm0KNkcn/0y0q7w7eLg8j2XY7iV+ZPTjnn0v59
 +gA0A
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

On Sat, 21 Nov 2026 00:05:02 +0800, Felix Gu wrote:
> spi: sun6i: Release TX DMA channel when RX is unavailable

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: sun6i: Release TX DMA channel when RX is unavailable
      https://git.kernel.org/broonie/spi/c/ae279d4e6fdc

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


