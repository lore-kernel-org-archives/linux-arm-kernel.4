Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D8E606A329
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 11:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AVM1UfBe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrnnJFtP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qsWQrBwJGaoyJIAJcjZ5OKLaCjIpscMh2tesnEDsJJU=; b=AVM1UfBeoMFE/M
	RwExIgiRYies2fHxLu9senxN/2Yx+0ojDE2LijvSdLcqW8BmSTE715cm0Ecs8iozIIi9iao1Tximr
	wp0TIrsxwUl/YlVRxoWEb+4+WdVyHhLtISSeEejhtNlSmSA1fQC338fp08jjVGlUr6auT4sXd2sPT
	6DEodFU4pDqqVegkZUQEcStOQy9oRVMI4LV7HD3A8zIt7lPTc+Nno682zIQAu62PfD2vy8LU36F6y
	rSw41de+R+2IG6EBw9I3pHfwWLI1uLWiJBU4OmHGZ6DCMrgZy9rjmW8k4Y9Zl2qhll7cGp4jPgo0L
	xq83Xo750GbMv5n9Qfcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLxd-00000007YUn-3ouI;
	Tue, 01 Dec 2026 11:23:49 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLxY-00000007YSQ-11FI;
	Tue, 01 Dec 2026 11:23:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6E25062490;
	Tue,  1 Dec 2026 11:23:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F20B91F000C1;
	Tue,  1 Dec 2026 11:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796124223;
	bh=qsWQrBwJGaoyJIAJcjZ5OKLaCjIpscMh2tesnEDsJJU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=GrnnJFtPLJSbsdO2bHsnHTV0n0w7y+MM+lmdhquaZ8hBt4kVxgghW+FDBgyPxG2fc
	 hONnuE83EDWVFHFYaXnGu65Y1yaW+gVSiCCUgopZzW4m0y8p7kvpQgzEZkvBMf6AUo
	 iwlQyPVtTvXdfvRhsRexvUYnhF9w+vqCSUfWpR/pulrM5qNMMREzcWXRAdZTKU9TpV
	 sq5dmKbqOmJnJotbb6Cb2u+O28+R8LVQVCtP28/9mY++jtURgO9a9uSl+DgL9+VTdf
	 V5ZJ68FAlHb1Qn00nv2XokDDqTCroQALIFaZ+piq2g4pAbz3fbQyUBLYysT3Sg8KrF
	 UqCX00Pp5zYZA==
From: Mark Brown <broonie@kernel.org>
To: Heiko Stuebner <heiko@sntech.de>, Jon Lin <jon.lin@rock-chips.com>, 
 Jonas Karlman <jonas@kwiboo.se>
Cc: linux-rockchip@lists.infradead.org, linux-spi@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261122174357.1295391-1-jonas@kwiboo.se>
References: <20261122174357.1295391-1-jonas@kwiboo.se>
Subject: Re: [PATCH] spi: rockchip-sfc: Only use x2 clock rate on version
 10 and later
Message-Id: <179606142863.253439.5040003845705661346.b4-ty@b4>
Date: Mon, 30 Nov 2026 17:57:08 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1145; i=broonie@kernel.org;
 h=from:subject:message-id; bh=pJS8KhOxsINHRmYowuqaKQQcyWWTrbTGfXxhX6zlxIM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL51tnsnRly5HHPy+eBy+K3fGr7H3fvQcO1Be6XFrAcK
 boSrRw3r6OUhUGMi0FWTJElLov7ZX3J6zV8Bxe2wcxhZQIZwsDFKQAT6fzB8D/iyUPlkkhtN+Hc
 UpEdnmwlfA43AoS3vM91+WbzzcIn6jcjwwLepHUH3M8y5cRxr3smuuIQy6QbBdFe20o2f2666OQ
 fzQwA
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

On Sun, 22 Nov 2026 17:43:57 +0000, Jonas Karlman wrote:
> spi: rockchip-sfc: Only use x2 clock rate on version 10 and later

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: rockchip-sfc: Only use x2 clock rate on version 10 and later
      https://git.kernel.org/broonie/spi/c/b8c25c09ea22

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


