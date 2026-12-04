Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E967606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=atPiMKIK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMsWxonx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=L+K4GKqBWBJKLGn3UG4HVl0zHf7m+Uxb0kr4mGVoeD8=; b=atPiMKIK01kfDt
	DVIR1ev1o8MGfSDByOdyZRwz+plFpczLGv3EIjc0XMkq0KFQZC00HviJPoqo5nvsNIbub24IH4uD8
	gNrVEdBwN7MBHcj6PPv6hsUPpm9C/WCo2Fmn1UO7lnVtjyvWN5t314Jjq3imrPdJ8cZk6n+MEeIZt
	X+Gd7zy0qDsPlnNA5RtEjYTIjArJr/hcU4SlbNf3Rc7mJ5S1HF7qasefc59kiE8vv8zd2wp4tBETP
	pEbg8z+PjuGt4Ju7tbmHSEHK59sKvybN5DZwxbH1Lrr0L5rjZndT2e5rtt58BbYab+Jm5LppkVxe0
	FzzFb/P/E7HhizCcYDjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYFW-00000005iCN-1ToU;
	Mon, 07 Dec 2026 12:55:22 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYFV-00000005iB0-0KL1
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:55:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 82B13620E5;
	Mon,  7 Dec 2026 12:55:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 854C01F00A18;
	Mon,  7 Dec 2026 12:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648120;
	bh=L+K4GKqBWBJKLGn3UG4HVl0zHf7m+Uxb0kr4mGVoeD8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CMsWxonxXzzfGAGC5kWzg3WaJne/9B3qgFSTx1bOWEDhQPSvUaTz0aUuRVPWJnwYa
	 9c0Wb//0sp4GcN+H8271WpqFk1AnVNhc2cqwe0DqLKj5ucbkuIs0VA2C8Irg8eS01B
	 8HtYX86mIpKLanecx1xXFiGlIP4GJpmcf+6ptZmJZl2rKUIspPeonFHy1LbhauNguA
	 uER8zyOrxyIGZcm8/kHTR1E/Wt0fVLBujJxV2PaCp17r2yJObNvlWHaGiGYRrTcw53
	 Vtq2BeGoEiIoUH/SPq5zOS4ODRjl6fbxU0Q0C3z9sn07pc0BPvHrlkD7I8dJS3qSiS
	 5i3XjSy4dojcw==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>, linux-sound@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261129-s2p-d102-v1-1-3e8ad20db1b9@mbzuai.ac.ae>
References: <20261129-s2p-d102-v1-1-3e8ad20db1b9@mbzuai.ac.ae>
Subject: Re: [PATCH] ASoC: imx-pcm-rpmsg: Destroy the workqueue after the
 component is gone
Message-Id: <179641214202.1226717.16115343500540073911.b4-ty@b4>
Date: Fri, 04 Dec 2026 19:22:22 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1162; i=broonie@kernel.org;
 h=from:subject:message-id; bh=8cRBLFwkrkFXu2xSEsLtYQ5QnnlICtx5M55upACDZHk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1myumNCymbHkHu9Tf6/o860zZawfvbWw+1bm+Db78
 pIYqQlTO0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRXQqMDHMelHfZ82+b+fKT
 h/Wcm1PvT/P6zd0/PTaVcV7X/wWxS+8y/BXJ2SIpnbaHc0Ka4rz7Z1pdj+wS27hLJPgb07Ml2+M
 S3/ACAA==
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DATE_IN_PAST_48_96,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 11:31:23 +0400, Arina Kharlamova wrote:
> ASoC: imx-pcm-rpmsg: Destroy the workqueue after the component is gone

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: imx-pcm-rpmsg: Destroy the workqueue after the component is gone
      https://git.kernel.org/broonie/sound/c/369e4f2af640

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


