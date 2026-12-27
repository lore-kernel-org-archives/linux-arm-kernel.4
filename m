Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C70606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 17:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YubF+NLu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GwlC/LK+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sKdFvr2ztVb6bwoIp0vF5s+/wX671MRONBzJz2IbIrw=; b=YubF+NLub8Qasd
	MKKfD77j5z8+6QlNgLzOSaW6XUheju1TJrVSdv8G6xeJ2w/Up2OevoN2yLiPKM+Ei2npIUIeTfPl5
	9h6xjM8mJzn/BV8reccfk8xNafeP9JTIteQ2voxpygmLI5yIpQ98UjesOThUc2oVeU2yI6ZXYyPFg
	Y6MH6R+DDnHySAV0nTTcvgRAWkfEhkRgOXSN/wkk5jZ5pFr3Lovp7R31aNfgzpiQo63QM2JWFGUNF
	NyKAheVQuCVEA29BQSFPvcH5dFRc8E8KbsiigTP+sbffSbQFMpjYomfF4s29mh2VxwptgvdHYcm2W
	2rK0B01uCuPx8BzKjuGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEMu-00000002caH-0LvW;
	Mon, 28 Dec 2026 17:18:44 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEMq-00000002cZZ-3rn8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 17:18:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0A3AC6128B;
	Mon, 28 Dec 2026 17:18:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F60D1F000D9;
	Mon, 28 Dec 2026 17:18:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478319;
	bh=sKdFvr2ztVb6bwoIp0vF5s+/wX671MRONBzJz2IbIrw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=GwlC/LK+MjEiniqPBPNkpeFYqj6AuLf5DWJ8mi9IVhwpspqV6UWWZ9OK8eWTjqVB7
	 11BaR26DJwL3EXENqWi0vwRELwEACuQTcBOl/war6kxpkrXBXdH58MRxeCzsK8Sr/7
	 6IO/xw/AByYUmvBEKaBqyc3C5zK/29JTLO1Pw73FiXCsacfSOYSNeqJnaRFkDvh+WT
	 DKv0UpcMyuPy+C+9crUqlINlxZEE0WpMFhpUiu5q5yyTMtNhQO9rz3K7oe4kYF12h1
	 ZuYx7pR7vsQvgN+4xTm3ma2x22HPk2OAamQNiio1mwf3/LAJ0TovfRttgLKhCCHDMQ
	 w9T3WoWmFl4Og==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id C87DF432F1A2;
	Mon, 28 Dec 2026 17:18:37 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Yuichiro Goto <goto@k-tech.co.jp>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, linux-spi@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261224051718.108597-1-goto@k-tech.co.jp>
References: <20261224051718.108597-1-goto@k-tech.co.jp>
Subject: Re: [PATCH] spi: imx: Disable interrupts on PIO transfer timeout
Message-Id: <179841470144.962067.8000284622474847760.b4-ty@b4>
Date: Sun, 27 Dec 2026 23:38:21 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1119; i=broonie@kernel.org;
 h=from:subject:message-id; bh=7/JxQBd5vxmeFhF3GZs9+8QWbFOX0quQF17/41AARts=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKNZr6ds6v+UsDS3E+vu1eLV4Ytz9jzxuRH1ZeUAOWLs
 uemr1xZ21HKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJzPvF8E/rZ13QxlvbHrL1
 6HhlJbeprXp8//T9t2Udcx4lPjjHsDWM4X9K6v7MzYbaX19f6rY898Ze99s2D8aFrp/FL8yTnBD
 RNp8LAA==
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 24 Dec 2026 14:17:18 +0900, Yuichiro Goto wrote:
> spi: imx: Disable interrupts on PIO transfer timeout

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: imx: Disable interrupts on PIO transfer timeout
      https://git.kernel.org/broonie/spi/c/d134d81cf0fa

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


