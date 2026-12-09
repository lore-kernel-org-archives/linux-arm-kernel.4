Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98955606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 20:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OPasH4Ty;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLGxO+Cn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ea5hH8eIe+tS0f9A8PuF9SyFNjkn/ptsue3QwAESiDs=; b=OPasH4TycfyDJ4
	2cQIj0aUlrA7J27RCxv26dUkweZNzsyRnB0REyL6r0/PwApyqhGMmSurtUzTDWYLsar1NPKZ/JkBC
	2fgjm4D8vKKK4m2zyreVuWN+5z2WTFhZDGkiW/m1PMIYnQg2QTerir8FlsmTOLE0xSVW5LENyf4K1
	JauCgOKaoCz0d7InWZD3S67aXLKFAavLR2V+gwph0bemBJUKkQLp9F9DSS4HlQ7peZWFUeIcFmM3l
	XJj7c8DQBIg4x3h2u69t5EjlZeNe2+AhF1BUXj91FJ05PAQI034EImjuiOlCUnvCavuOynEcWg8Ot
	KpvFS+MvjoHgSY3TDwMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOjq-0000000DJ8V-37QW;
	Wed, 09 Dec 2026 20:58:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOjo-0000000DJ8B-3LFD
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 20:58:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 06F9560D42;
	Wed,  9 Dec 2026 20:58:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FAC01F0092B;
	Wed,  9 Dec 2026 20:58:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849887;
	bh=ea5hH8eIe+tS0f9A8PuF9SyFNjkn/ptsue3QwAESiDs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=KLGxO+Cnu/yKXDSesc5DaJTw7ENjE725Ku/22qN0wQXpuzHDjfWIBqBu7ux2dp/sA
	 EqKWlQsvahIp2JVv/4bq7Y3x9fIX9Hw7nkpCTzPH51DqVG7vxNAG08fW0C2vLF7JBB
	 aeKjLiEJ+VT5C5jMBU83IcRf2MM+5eMBUBV1FHz6Yr8V/7IcEnE6kRZCPmg8a33FDO
	 zKTlSz8tEW0Vzda06YM85KynnBMocS2RunxciA2LXH15RrR3Am7pm8rrilNoKvIi8j
	 aukb58MlxGP6OJC6SUf9zD+GNhl0aFtvBpK5rYmtr6FqMX7JgopU1fqQ1dTmeVMUZG
	 d0bEFX+CeCfrg==
From: Mark Brown <broonie@kernel.org>
To: Lorenzo Bianconi <lorenzo@kernel.org>, Ray Liu <ray.liu@airoha.com>, 
 John Crispin <john@phrozen.org>
Cc: Christian Marangi <ansuelsmth@gmail.com>, lei.dong@airoha.com, 
 Linqi.zhang@airoha.com, linux-arm-kernel@lists.infradead.org, 
 linux-spi@vger.kernel.org, Rajeev.kumar@airoha.com, upstream@airoha.com, 
 Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
In-Reply-To: <20261208172315.714522-1-john@phrozen.org>
References: <20261208172315.714522-1-john@phrozen.org>
Subject: Re: [PATCH] spi: airoha: rename the upper DMA address register
Message-Id: <179683804985.65207.10356460134504876490.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:40:49 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1114; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Jgg4V/8iza3PkoK2N2qvc3+fkT4r3uTyfHt2mxv88is=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlD9xWX6oboueq/qzXUWLZrb6HLy8mHQr/3W0x43TrP
 4kplpdXd5SyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiOjUMf0W6/S7Me3N5Li/X
 l5LfyuU7DwkuqJCxYEwWecD8L+Wrbh7DH07Wt6tcbexz5avaFI/3ro5U3/XjQ3SrH9ulTuOwpMm
 VLAA=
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 18:23:15 +0100, John Crispin wrote:
> spi: airoha: rename the upper DMA address register

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: airoha: rename the upper DMA address register
      https://git.kernel.org/broonie/spi/c/39b00ea6408b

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


