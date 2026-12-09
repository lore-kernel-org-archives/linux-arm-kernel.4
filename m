Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B63606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zzUstlof;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFL1+y7E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SUExyWpgD8+aCnR2yrKhKHaeHDc61fLXRAb+0tu1vu8=; b=zzUstlof37TBFE
	uLjiBPn54vUyLQZyor8TEz/7cqqcRcbBpPytg0pVLG9jIhP+uN7EmyC8WZ8QEjTuxhWXbu9SLPmWW
	ipLPI3l3wu2T5ZUBdcJOD06H1ZaAaQyBCpgK9KgygWn6HgiXEKhuDlAMCrOBBaIBTwK5eJokW+KPo
	oC0EcIyB4p0Ghq4Ol1ZiPbRkFqYiFFD8fXPBMIzK/Dj/36lnPwov/+UBE8bIrFb2RaMusbCDSGD51
	J41K0b/hVbVynvIsyriGUPn3MBTl42AVPRifGY9oADyxYRVVKbUdCm8qU78ARvl/xfP61aRcoaqop
	oIdAn5G2KkIzJyR+iqow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcS4-0000000Eo9B-1Jn5;
	Thu, 10 Dec 2026 11:36:44 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcS2-0000000Eo8s-3yQk;
	Thu, 10 Dec 2026 11:36:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9C1DB41170;
	Thu, 10 Dec 2026 11:36:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 092351F00A07;
	Thu, 10 Dec 2026 11:36:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902602;
	bh=SUExyWpgD8+aCnR2yrKhKHaeHDc61fLXRAb+0tu1vu8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=mFL1+y7E+hLZce1n8jWATcJxpoHXXrNSfDy6Px6C4Qep/8hU6RKU8BLFNhoUDHhnK
	 4xUfUAjVqzIxdCGaLvnBqDSaP5mRXuDmGlBpYX3tbY5sRdMsjj1MxckhZ6xZbHGszY
	 G7oyCP1fn5NTQPpjPfdPWCjFjs2bElW1+hN7pynqzwwzgQbTIq4Vwf+SNQ5p0LN0Ly
	 jW3mHPtUmRGz3PK2VxZAwzmUnEFzosd8L72lL2Jzqjf4TthY/gYFTLRDkGRY/MuCz2
	 SE1EWGdTHHdkoGmVcrg9pFu4fRhYLdL90fehkk7tT8eg4FxM13KnvT+p52F9hyVhX7
	 YTbJlxl1+tIKw==
From: Mark Brown <broonie@kernel.org>
To: Florian Fainelli <florian.fainelli@broadcom.com>, 
 bcm-kernel-feedback-list@broadcom.com, phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Ray Jui <rjui@broadcom.com>, 
 Scott Branden <sbranden@broadcom.com>, linux-sound@vger.kernel.org, 
 Kees Cook <kees+treewide@kernel.org>, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
In-Reply-To: <20261204031716.9685-1-phucduc.bui@gmail.com>
References: <20261204031716.9685-1-phucduc.bui@gmail.com>
Subject: Re: [PATCH v2 0/2] ASoC: bcm2835-i2s: Fix clock handling
Message-Id: <179685776523.65207.4786012802659504686.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:09:25 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1456; i=broonie@kernel.org;
 h=from:subject:message-id; bh=a4APEq+hukckQ6BCbSMq4hY/dYO81Wj5Bry55SO9ppM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKl+o6tlvzUaHdw/frgBM6CEPdZlivW1RY+v/39c2Dk8
 uXTF7vu6ihlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEXpUz/Pd7f2BK62uGxbwb
 Qi4/7/1q9dZsK89KZ+Wb1Tr6zq9bylcy/DNPV3BnLJzwvOJ3uTqjiEPRtLsfvsy5HiRhvlC1Lrv
 5JBMA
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 10:17:14 +0700, phucduc.bui@gmail.com wrote:
> ASoC: bcm2835-i2s: Fix clock handling
> 
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Hi all,
> 
> This series removes redundant clock operations from the trigger path
> and fixes error handling when enabling the clock.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: bcm2835-i2s: Remove redundant clock start/stop in trigger path
      https://git.kernel.org/broonie/sound/c/03c4a6c6defb
[2/2] ASoC: bcm2835-i2s: Check clock enable return value
      https://git.kernel.org/broonie/sound/c/1510e774741e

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


