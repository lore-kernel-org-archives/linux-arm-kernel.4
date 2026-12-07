Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5831F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 12:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Noqzp/sc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1ZzpYtc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4/LkYTgFiAjS6g+AflF91u9PxJ2n3ULjtZgz7HHcofE=; b=Noqzp/sc3wL0pK
	lsI91P5rZwxQsiNw/i5VkWSXKVECKd57Qt89HZCW+VJy8rVNlBpNJg+6jbwJrNae4Mm+bkOXra4qH
	RLOAv6A1u4CYtUBgXjopzBUo/A+jiaGfRNCC3XQvkAYMNKSWLx8+LWfIe9ZrizurZpBAxsCL74Hi5
	j3zqRgSoPFIqtUytjOf9i+vr2WK1Hmojt+cwyBlkSQ6BUAJetKn1SySzwZQbTJrjjSSjiqPbxZFyW
	rkLRDGW+TZqTA+XEXjM+7F4BEU4kgmw8IvZUc0zf5obGmRYUapIAXAEseAM1XwPPKwGcmuw2vioyh
	rf2PmOKHUP1Y/sDoWJnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauJ6-00000008x5f-24cF;
	Tue, 08 Dec 2026 12:28:32 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauJ4-00000008x5Y-3uls
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 12:28:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 39E3545135;
	Tue,  8 Dec 2026 12:28:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1AD41F00936;
	Tue,  8 Dec 2026 12:28:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732910;
	bh=4/LkYTgFiAjS6g+AflF91u9PxJ2n3ULjtZgz7HHcofE=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=C1ZzpYtcOGtoTGGgHsZ5F4wN7ftxi8ea7QVsDPUTLPFp4ve4GbvVvXh57sTaZnpQJ
	 7Ch1FY+iF6cnf1d+ZReb/Q9BlrJlePhM3TSZpvf4hGor/UAzRg7R2+Agkn/7D1N7jX
	 SG7qeP0SGJHxMck4w7aWGONtWv+/HAGAP9N6qBw3DMPaxvXfUw5TCo0lngTNw6UWxU
	 885r0Et3KSrtdsUiJTUMv90b8Yzenn8TDD9XcnTGL1eVtnl9/Pnx6MEbSeJUCQc2I5
	 E1qIB0ZioRdTofWwoD4hMk2xwnudiSco/Yd4TQ3eECLWtoc3cVFvAi6Io8lKBGANEx
	 JLclpJTjJdYzg==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
In-Reply-To: <20261202150416.174091-1-tien.nguyenminh@embeddedlinux.blog>
References: <20261202150416.174091-1-tien.nguyenminh@embeddedlinux.blog>
Subject: Re: [PATCH] dt-bindings: sound: sun4i-i2s: Add Allwinner A733
 compatible
Message-Id: <179666812886.222727.10728966319858512138.b4-ty@b4>
Date: Mon, 07 Dec 2026 18:28:48 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1142; i=broonie@kernel.org;
 h=from:subject:message-id; bh=stYUWJAfx1dhDp7bfInKn0j2aZJmGWq12959tXffo3g=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFv7800Fh1ZcmNmYdvNb/33ZNetL/8UI9DQ/nNSztXz
 TbZ7sjP0VHKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJWCQyMrzaUivNx8cVwSpQ
 +Zgv7YjjhA1SE+RWWkUKFUfxnX8XUsnwV6b385cGg892fbJLc00jb0zau7k2b5GVZseea94fFh9
 z4QYA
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

On Wed, 02 Dec 2026 22:04:16 +0700, Nguyen Minh Tien wrote:
> dt-bindings: sound: sun4i-i2s: Add Allwinner A733 compatible

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/1] dt-bindings: sound: sun4i-i2s: Add Allwinner A733 compatible
      https://git.kernel.org/broonie/sound/c/75e4f38f2c96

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


