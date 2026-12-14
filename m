Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C6D2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 14:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0UbcBw0x;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAlBngTL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6x7e/z4TWb4nypPT1743rk/mL5ONn12Dkqg3z6k0Sj0=; b=0UbcBw0xisI8gw
	Pl2bGngS8a3FbAaEG58pnSrB8r9EBW5DJzonQEHUPJSeLMS2AF8pnKYhza+4XPoXNq9sA/aTou12B
	yGWKkUdXgTh1vMiaAnFlAPC+4srUmC0EoXsq/yGZB6pTA6SPrsVMF0awb1Pmnm2jNXkx0Gv80zU+p
	w01OryT9BNe3Qc3zhwZTIvIlI80jCyju3iufd7bIccQyLkpprYBhqgBY2K3LBMeoVRZGCpzUyz9so
	0d18yrXHEwjBzfBs5sQd3FudmYwjqw0eaAuZWcx5pY8vpZR6aEymL2b2F5aGHio1e7i66zLq5Vtjj
	FYEd7tqz74gymt/MwVeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTNh-0000000Ap5X-21QZ;
	Tue, 15 Dec 2026 14:19:53 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTNg-0000000Ap5R-0HsV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 14:19:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4BAAE624F3;
	Tue, 15 Dec 2026 14:19:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E38DD1F01572;
	Tue, 15 Dec 2026 14:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344391;
	bh=6x7e/z4TWb4nypPT1743rk/mL5ONn12Dkqg3z6k0Sj0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=kAlBngTL7gTdysQeBii5Az5eV7OpSccmVPiBxl0Rg2eZ+fwJEMwwYJePw8D4fxvvG
	 BqPlSXZxRjmrwBjRpV6nCPsPwMYzhyDt0YYtKx7Lk/27x767KN6YGfZYn6fMnZ776l
	 omR6LjHQl5ol8kUA/7hSENJaUUXhQUKmN0UwxZzDFq7KrCaPv3kIdku1E5q3t24B0Z
	 8Gwe6bdAvaiFYXoNTnaiqMxC8VQweDgZV5YT6nnvOfEfdeJvRHy6UY7pPsZOPkp8vA
	 A9ylEf/ywwrosSOXTwKK2eF2JYMGBGl6c9/tWGSgNOkOKqlzh5zd4P4uKLP/EO2Zaz
	 UncEpwcNq/S9A==
From: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Daniel Palmer <daniel@thingy.jp>, 
 Romain Perier <romain.perier@gmail.com>, linux-spi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
References: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
Subject: Re: [PATCH 0/2] spi: Add MStar/SigmaStar SPI flash controller
Message-Id: <179727980660.34690.4208373318237993219.b4-ty@b4>
Date: Mon, 14 Dec 2026 20:23:26 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1768; i=broonie@kernel.org;
 h=from:subject:message-id; bh=lleVVJyHQuSwzo5ASKE/JCFs+ipMfSCBk+Q322EIXRs=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVfZo8jx4NX6rrOSldsd9lRaX0VJkaFR2zim074mOnJ
 zxIzr/YUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgJvcysjwOiZBxPGe0yK1W2+2
 nBW2LhN/s4ThUHVd8uIPHb5VdxIyGf7wd3+fzT//xtrZr/4qnJFdPVvHp+Ol+qlNATEFLezaxpH
 8AA==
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

On Fri, 11 Dec 2026 21:49:00 +0100, Angelo Compagnucci wrote:
> spi: Add MStar/SigmaStar SPI flash controller
> 
> This series adds a spi-mem driver for the controller of the boot SPI
> flash of the SigmaStar SSD201 and SSD202D. No driver for this
> controller is in mainline or was posted before.
> 
> The controller has two parts that the driver uses:
> - FSP, a command engine: up to 15 bytes out, then up to 10 bytes in,
>   per command. The driver uses it on one line.
> - A memory-mapped window for reads. The read opcode, the address length
>   and the data bus width (1, 2 or 4 lines) are set in the QSPI
>   registers.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/2] dt-bindings: spi: Add SigmaStar SSD20xD QSPI
      https://git.kernel.org/broonie/spi/c/c2e5c613b800
[2/2] spi: Add MStar/SigmaStar SPI flash controller driver
      https://git.kernel.org/broonie/spi/c/5e184658110a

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


