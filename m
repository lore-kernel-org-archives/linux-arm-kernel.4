Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D4CD606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 12:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aNJlUb99;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAKE3AXn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6XfyXnyNDuIGYa8306uK1qoTp6uxgf0H9wOk8JjGh40=; b=aNJlUb995rAjDO
	KCg04LhpustCP4OzPt5eUI+QBldDL6zpftjNCOmP5ZUlpUPpZt9QRRxXkL7TaAAjNqH3KrgoAYgHQ
	BPJY2tXlWk4sew3ZEwBV4Ybpde8aUeV5TAouE3hR6q8KkAbze3bn2R1FXdgLvUCZvKWXsKBSitxpV
	zvBeqFpPlaZMwa/5fZWhbTQfv28CnDoD5rZgo/yMWvxv+yv73hx1UommX2YgOUh/RYujyw1CvVWax
	uc1xsmc0ZF5emu1G8N0+vSE3KM9gxDLEsytwnYtOMB1G/7Ru6LQ+oXfxyllcL7jw6C7DjpfgjIDEg
	m+Vxi9foXWgXnWi9I7/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMus-00000007lFt-1r6g;
	Tue, 01 Dec 2026 12:25:02 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMuq-00000007lEp-1Vzt;
	Tue, 01 Dec 2026 12:25:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 61F8161259;
	Tue,  1 Dec 2026 12:24:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 416081F0089C;
	Tue,  1 Dec 2026 12:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127898;
	bh=6XfyXnyNDuIGYa8306uK1qoTp6uxgf0H9wOk8JjGh40=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=BAKE3AXnMocvij2NS8xRoSjtWQo4BCOEmMkn3JKxYkTmVOCGyFy1hhcoK3ossRqOL
	 w23EbV8g0jD5qr/4qyT0T/ePDS17IalM3M8oMYbuIFZmFal6MurQIU8B7XucWccOWt
	 rl/1/F10vP4ti+HAECP8oipTpNGgcruKAw/OR5UolTzjIBWltdw/H4wpjVe2XMFBdQ
	 T78A6r40pE0gWi9C+nRzYfeDtdBiLEXS8icYZYtIvsH7mDJZNseeTBkjz/+aDs79st
	 3yFxakLKXYGy1z9lUuor0BsC3wS2FwWvneKCezibRFLs2asHjYe7oOg9rdS4DU2Y2S
	 RDkHnhIZ9FPlA==
From: Mark Brown <broonie@kernel.org>
To: Artem Novak <artem122novak@gmail.com>
Cc: florian.fainelli@broadcom.com, bcm-kernel-feedback-list@broadcom.com, 
 linux-spi@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261122082302.170387-1-artem122novak@gmail.com>
References: <20261122082302.170387-1-artem122novak@gmail.com>
Subject: Re: [PATCH] spi: bcm2835: clarify native chip-select fallback
Message-Id: <179606316637.253439.14325294691753894341.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:26:06 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1111; i=broonie@kernel.org;
 h=from:subject:message-id; bh=fHBwnoNFzyhscosma8D6NxqEOOk1E2SWk5v68eI41gE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL59kx/OzlnwsWWsPTIXzeuNf4/5tv318tCiU/t2b3Aq
 Pi3m/und5SyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiR9oZGe4tbJ0v5PYx496j
 qIaGUMljO7MvXD/58MV3wbxPFhurb5sz/Gaz+WcY/WGJi9ad3afCJnXMUdW6qRGseYn94XRVfva
 031wA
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

On Sun, 22 Nov 2026 02:23:02 -0600, Artem Novak wrote:
> spi: bcm2835: clarify native chip-select fallback

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: bcm2835: clarify native chip-select fallback
      https://git.kernel.org/broonie/spi/c/3eacab835db7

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


