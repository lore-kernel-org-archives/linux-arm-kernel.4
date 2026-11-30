Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14331606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 19:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tp3G6h34;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTKce03o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=39TqH0FgiOJRV1WCcTN1xAtHrnYVuhloEBQ/IU66NCk=; b=tp3G6h34ZAeg/N
	l/ubagiaNdPL+AidWW2gUes12OQjqbqa4R76LgVYRwFBjB5jLWqXUuOG7ZkQXNLoqPXcIL81tg+zy
	+W6LRnBfSwMtKnh91Z4xEMcU2eVmAIlZ4fc5KciiMVESyQpBHCnp30AtEPbW/mtA2PJKC1PVrUnbC
	SZ+ROCU+ilS0NVOv4iUwuOaWhvEnelP6TBzlZXSl5+138Qm0bLM4L1DHOduCL5AQxISdXu9K3Udd8
	UzMrJzUFaUJ8pjsEzYyMMlyungokJEq/NkhWow+rmUC1I6L+aznXRzjt1e1Hpv32um+4taXq78h6g
	1xvEvcVAFOEWo9b+TNEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6jx-00000005iGD-1X4S;
	Mon, 30 Nov 2026 19:08:41 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6jw-00000005iG5-1CCJ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 19:08:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5D388609ED;
	Mon, 30 Nov 2026 19:08:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62E6B1F00899;
	Mon, 30 Nov 2026 19:08:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796065719;
	bh=39TqH0FgiOJRV1WCcTN1xAtHrnYVuhloEBQ/IU66NCk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=iTKce03ore8DNGybD2IwkYICcnLVXMthyIM4muf9YVOcGU8zG4wcZdRV5bJOXSbmd
	 bT29bwPmoubyRh3TyMLFJ1xy5XrxKKrq0+qmoIEIuySDnos50wM/QFlokNDn+wMZ3h
	 vFt65/It6DVSOIs6UVkfe2AERwGCbXHXhqtjxOkkC/CkAZokq+9l5xxAcODaVvZxu0
	 D9Csjkv8iYNEqywvuE3lAwzEUeQOSzoUpTTZ4en7kb7+D7YKZwTvlX7PCXwWzbfwBp
	 6oSuGYGi7ihZdQeyy0LyDJy9JckHnAt/9uXQyQDBIWqkpQIMaTgCW5yOeZcgHEoLcC
	 x87F2MEpOn4lw==
From: Mark Brown <broonie@kernel.org>
To: Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: linux-spi@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261129-s2p-c25-v1-1-6630ecdf4660@mbzuai.ac.ae>
References: <20261129-s2p-c25-v1-1-6630ecdf4660@mbzuai.ac.ae>
Subject: Re: [PATCH] spi: stm32-ospi: Fix runtime PM leak on resume error
Message-Id: <179605120955.253439.7749707113070868318.b4-ty@b4>
Date: Mon, 30 Nov 2026 15:06:49 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1122; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Sx76Ogb+tdS0pO0bq/ER7V+A7NyLSibc5YRawC0FZM0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5T246onnigq1XD9/O5uUf38VM//63mtXehCtzxZJL6
 TtVi6XUO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjARhUsM//Tyc47qlE5as6Lp
 xYriHQ9UdFZOvLo63GDu7dAVFvxmtVMZ/kpl2ux5UDTrw6aHqXwJGZfY0vRX7mW+9Do4wKD6LNd
 5EQYA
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 11:26:48 +0400, Arina Kharlamova wrote:
> spi: stm32-ospi: Fix runtime PM leak on resume error

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: stm32-ospi: Fix runtime PM leak on resume error
      https://git.kernel.org/broonie/spi/c/20b16e641e21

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


