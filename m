Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A10606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 12:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UdH7OzsV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ESbj7kV6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vyHzrjvo7QiqYI9hupKfM2VIybycz/9dLlsjn5zz22Y=; b=UdH7OzsVV2H9hd
	j/1DYyyOiBYpJ1e0tNV9pfPol7YgSfUeVyQA4zjSTttnxdSWAC8op79BSk5eSwZGABJZGh74eYOCI
	qn+nujae32RLLstpop9qnbS8K373OP9dzGjrk+jEKd2puex8nXgD4Hma5MJO56BcR6OyrKJYACn1j
	X4iYx97Z66lm2pELXXNj4Y37wg3/4plZHf/tU1190VspVA/gDu9FmOk5TWNrfY0br71daTymyCDo4
	jxUVSRgCCffOFL/ojbSQwRMCnYoDcLZiXaHndxMdUjvgqr/AslVdocFMm7ipWOOeRY+MTTQwQZr+S
	KLGmii1K26sfh31buhzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSH9-00000000G7p-3zvt;
	Fri, 04 Dec 2026 12:20:31 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSH8-00000000G6u-2lHA;
	Fri, 04 Dec 2026 12:20:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0A5094054D;
	Fri,  4 Dec 2026 12:20:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A76191F000CE;
	Fri,  4 Dec 2026 12:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796386829;
	bh=vyHzrjvo7QiqYI9hupKfM2VIybycz/9dLlsjn5zz22Y=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ESbj7kV675TxKduaazMubeEhx1DhIDgoXfXMDDS1+oXJndHV4uE038n4aH04Zhs5C
	 ifDhq4nqbxjKjZjo9E/RJuBREQ/IBVa95AaEIukcOGE9+ju1cYk7bZr53rNMjSpQSE
	 B4FK2OKvwU1tqvAN9OGXu3HPDKccqNTkCveh/oP5DSQvFxHCHmcq2kLtzJNhUVja/e
	 BDLl2b4lPMBmm1oP1nm1F0vgE0JnnxkmRahM9WEJCzwfU6BC8bAeZdRPf/7Xab5fCI
	 a7HGX3olI8tr7+qB3442/qXnusXwGh+wY9hroTDX11Y2/huN8ELQpqKFIzbhTwTTrW
	 S0y9q2Z1iSjpg==
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Anton Vorontsov <avorontsov@ru.mvista.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Chris Boot <bootc@bootc.net>, Chunyan Zhang <zhang.lyra@gmail.com>, 
 Dhruva Gole <d-gole@ti.com>, Felix Gu <ustc.gu@gmail.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Foon Tan <lftan@altera.com>, Frieder Schrempf <frieder.schrempf@kontron.de>, 
 Gabor Juhos <juhosg@openwrt.org>, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>, 
 Graham Moore <grmoore@opensource.altera.com>, 
 Grant Likely <grant.likely@secretlab.ca>, Han Xu <han.xu@nxp.com>, 
 imx@lists.linux.dev, Jayshri Pawar <jpawar@cadence.com>, 
 Jisheng Zhang <jszhang@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Johannes Thumshirn <jth@kernel.org>, Konrad Kociolek <konrad@cadence.com>, 
 Linus Walleij <linusw@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-rpi-kernel@lists.infradead.org, linux-spi@vger.kernel.org, 
 Murugan R <vadivel.muruganx.ramuthevar@intel.com>, 
 Orson Zhai <orsonzhai@gmail.com>, Parshuram Thombare <pthombar@cadence.com>, 
 Pratyush Yadav <p.yadav@ti.com>, Ray Jui <rjui@broadcom.com>, 
 Scott Branden <sbranden@broadcom.com>, Suresh Gupta <suresh.gupta@nxp.com>, 
 Tomoya MORINAGA <tomoya.rohm@gmail.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Witold Sadowski <wsadowski@marvell.com>, 
 Yogesh Gaur <yogeshnarayan.gaur@nxp.com>
In-Reply-To: <20261127153158.2969573-1-lee@kernel.org>
References: <20261127153158.2969573-1-lee@kernel.org>
Subject: Re: [PATCH v2 00/10] spi: Fix DMA, bounds, clock, and chip-select
 bugs
Message-Id: <179632041483.72655.9340505845712827654.b4-ty@b4>
Date: Thu, 03 Dec 2026 17:53:34 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 15:31:03 +0000, Lee Jones wrote:
> spi: Fix DMA, bounds, clock, and chip-select bugs
> 
> These issues were reported by Sashiko.
> 
> This v2 series addresses Theo Lebrun's review feedback on
> cadence-quadspi (patch 06) and rebases onto spi/for-next.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[01/10] spi: fsl-cpm: Map the zero page's address, not its struct page
        https://git.kernel.org/broonie/spi/c/52a59f65a90e
[02/10] spi: bcm2835: Store native chip-select GPIO descriptor per device
        https://git.kernel.org/broonie/spi/c/f3ca646dc670
[03/10] spi: ch341: Limit transfers to the hardware packet size
        https://git.kernel.org/broonie/spi/c/8bde9cf59840
[04/10] spi: sprd-adi: Do not copy uninitialised data to rx_buf on read failure
        https://git.kernel.org/broonie/spi/c/f2302b1e9112
[05/10] spi: topcliff-pch: Advance tx_buf between DMA chunks
        https://git.kernel.org/broonie/spi/c/0accb66ebf97
[06/10] spi: cadence-quadspi: Validate num-cs against CQSPI_MAX_CHIPSELECT
        https://git.kernel.org/broonie/spi/c/c72b22856d2a
[07/10] spi: cadence-xspi: Zero the tail word in m_iowriteq()
        https://git.kernel.org/broonie/spi/c/706029b34742
[08/10] spi: fsl-qspi: Propagate clock errors from fsl_qspi_select_mem()
        https://git.kernel.org/broonie/spi/c/9d00ac50ec8c
[09/10] spi: cadence-xspi: Advance tx pointer between Marvell b0 chunks
        https://git.kernel.org/broonie/spi/c/59c0deee0a5c
[10/10] spi: cadence-xspi: Skip tail read for qword-aligned Marvell b0 receives
        https://git.kernel.org/broonie/spi/c/a43aa75bda32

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


