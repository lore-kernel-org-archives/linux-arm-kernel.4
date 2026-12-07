Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E2FC606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 12:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wz2T1CYu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ve7z3acK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=061LGvC7OE279fO8gYPluNPHqOQQJGh17RAFDDgB22Q=; b=Wz2T1CYuW+K0S6
	XMv0F0/DfeTY3+cWw4S68awxRNtIOdV0aOCJP9nKW2G4KQGlHv0FPXTZrq7SA81FwHQymcSs48BGG
	yNR9J3LlZR4TEU23qTfuW5GjkBnU3ESQjeYjQsGsTlL2PpzG/hn5QH0qXDA+S9wNXwsMb/gzfK0BW
	NSYXygl3VEdUaZIerCW0ZVLEUh0jN4Tn4vNlC4wu+LjXcTwft9ysNO+/BVdjIUwG55QdL5foezJLD
	eZwEtqVM7L6AHU7+DuXLSfRspMfWA4YQRrr0jJXJslvKzh5qGYCnUHa7NY++SfCn3bNQ3Ed8ITUMk
	RocQp6qYOvo637IjzekA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauJL-00000008x7h-1tyr;
	Tue, 08 Dec 2026 12:28:47 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauJA-00000008x5z-0xHZ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 12:28:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 37F7C61B63;
	Tue,  8 Dec 2026 12:28:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A841B1F0092B;
	Tue,  8 Dec 2026 12:28:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732914;
	bh=061LGvC7OE279fO8gYPluNPHqOQQJGh17RAFDDgB22Q=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=Ve7z3acKxc19Ncfj2GhU/Qjp6qfE4o9dUonqUoykg5BDDr8B0IXVbsRLWKGHFMNtU
	 aN7NNXdT2By6+Fr3E9mkPCYi2JNFe037RBejQC6YXQ4rzYODtU9R22645XUCO0E+Cj
	 pnL+BAD2jrzBZFBHjaZDtuuPLBCDHk6GlhNLF7pcKgwK3JS8OBikkfRs/APa4POUbk
	 TCdx+rS0WakQVfBKzfRMSHRGq+0UmjES8RfMbBqC442obU5X+h4QI5p9S3ky4jbiAQ
	 5OL2ok8aN8+1KnQ0bmiT6w7I9gd6mQVzXFhQMrjEJfIFjDzZJeN+Lf0+2mRJJ5TU/c
	 nOrAHPy4xza5Q==
From: Mark Brown <broonie@kernel.org>
To: Ban Tao <fengzheng923@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
In-Reply-To: <20261202150446.174811-1-tien.nguyenminh@embeddedlinux.blog>
References: <20261202150446.174811-1-tien.nguyenminh@embeddedlinux.blog>
Subject: Re: [PATCH] dt-bindings: sound: sun50i-h6-dmic: Add Allwinner A733
 compatible
Message-Id: <179666840072.222727.7333253172695985061.b4-ty@b4>
Date: Mon, 07 Dec 2026 18:33:20 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1152; i=broonie@kernel.org;
 h=from:subject:message-id; bh=9ngMaYgyrNFodv1gPUdWEMyZq2DWnVGZRq/ay/cPXQg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFv79vybVlltULTptpy/xtf9HnHVNbjx3YsWtdsZun1
 8NGff6GjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzkGT8jw0fOzIA/qrPdbq94
 u32SdJioQtiqy5kB8Xrh6/R+NGZ6lzMyXJVnlntq/MFXvedC9Ytbj64uuCV5029b9FX2vN9bry3
 4wwIA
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 22:04:46 +0700, Nguyen Minh Tien wrote:
> dt-bindings: sound: sun50i-h6-dmic: Add Allwinner A733 compatible

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/1] dt-bindings: sound: sun50i-h6-dmic: Add Allwinner A733 compatible
      https://git.kernel.org/broonie/sound/c/afb974df932a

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


