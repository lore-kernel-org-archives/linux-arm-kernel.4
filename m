Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C670C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 12:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IyQqbw97;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtSEliFZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Bgz2yv6viPJ42J38OXDkcpImcx+LlpbRkIFRFVq7Wlg=; b=IyQqbw976nw7Up
	LlCR7HicBf2JiU/JokKREm/gAnQDgGU7pD2/gzvPA7gnLpCPQ14KJhLCIwu8vw+QdnUq+rU0WEozh
	Ax41FnTobARI3jbu3JzO5mpn+nkSK7wWUmBh/xXl2Ajh8LZonhPGtQOVECDnA6ppnSPgTa3xYZjI6
	6axrnv98+Mh93TUkRapCzLWccD2pwY+PPGD4hVwlNpDSzR21V86X8HAiWssOCbL/YkWA8DYTte0Jw
	w9fwJ1CtBrnVjXunhflJ7Pp5QlYKuRxuPkwqJ99CBehaF7KSnDy8ZPq04PcqBLzl2GTENIz0nzaYB
	Oi6ELXhPpYB5mryhgEEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMgI-00000007iXT-1Nqn;
	Tue, 01 Dec 2026 12:09:58 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMd5-00000007i7R-39sJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 12:06:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6FF4F453C0;
	Tue,  1 Dec 2026 12:06:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44E5D1F00925;
	Tue,  1 Dec 2026 12:06:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126799;
	bh=Bgz2yv6viPJ42J38OXDkcpImcx+LlpbRkIFRFVq7Wlg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=AtSEliFZhHPQ4uQMtZzc6bGQQaTf/P0hIXLASuR6osx15rN5DxTDZKtJ/uVE9tSyW
	 EOfTk1eiSX1V0UZXMGUorGqvYbMQpyZplJiMUaCj7KjPCgzbMz2BzVO30nvpc+JWoj
	 IX0VrGstt3kIF4WYgBKaPxZ9bMsBjAq4uKb1gEsLbKfPHNqJXrjsqRamHk5EPwXvtw
	 sUod5VsfmdPcva9Fq/ZL21sSc3amywtsf2zfWWWJGH8ln15pjWmuZOT5/pk9YNj+aT
	 9j6h6UFTBjKV9yxpE2FYq3zV4FSzI3SzS3cNbezoy6Y9Cwi9AciUKdmc2Oo0L9sIOY
	 uekt230z2p0ng==
From: Mark Brown <broonie@kernel.org>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Andrei Simion <andrei.simion@microchip.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261120094354.6814-1-phucduc.bui@gmail.com>
References: <20261120094354.6814-1-phucduc.bui@gmail.com>
Subject: Re: [PATCH 0/3] ASoC: atmel: mchp-spdiftx: Improve probe and PM
 handling
Message-Id: <179606136223.253439.8176552535849064996.b4-ty@b4>
Date: Mon, 30 Nov 2026 17:56:02 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1649; i=broonie@kernel.org;
 h=from:subject:message-id; bh=2nw5HtLW3b3dP6F1gvf2ngvz3hqw8JsG/+kgKie4bOo=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5dnh//RXbOF9VYudzyc8FFhHGT9KP2JTu//9P6OHNo
 PWu2pw7O0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCR82UM/2y+sYkKTLfZd2XV
 9k+OB19Nsl3dkzJ17XrvC16yTz96mzxgZJik+33n9Gv8j+aoKdbKhq1nmsaeOOejV2PN/TvHA7i
 aWPgB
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

On Fri, 20 Nov 2026 16:43:51 +0700, phucduc.bui@gmail.com wrote:
> ASoC: atmel: mchp-spdiftx: Improve probe and PM handling
> 
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Hi all,
> 
> This series improves probe error handling and simplifies runtime PM
> management in the mchp-spdiftx driver. It also moves IRQ registration
> after runtime PM setup.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/3] ASoC: atmel: mchp-spdiftx: Improve probe error handling
      https://git.kernel.org/broonie/sound/c/9d4bfe077aea
[2/3] ASoC: atmel: mchp-spdiftx: Use devm helpers for runtime PM
      https://git.kernel.org/broonie/sound/c/582d2686d230
[3/3] ASoC: atmel: mchp-spdiftx: Move IRQ request after runtime PM setup
      https://git.kernel.org/broonie/sound/c/fdec9546b1d3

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


