Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D95606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XqMZE2FY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEN3cCay
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Yb+PFQPKh1rr7kdnvDQM2Ec+lcXO7aWs3Q2Zwon2ETk=; b=XqMZE2FYBWEXUC
	47oDbjjnP7tfGy8sfN5j0a7wMfEt0jvcd8miRR3U0aApwPyqh1Qwk5QxgX37idDpu1qNPCcG0uWlQ
	zqxZ6T+ej77D7s6Od0Gr4zQo/F/wnyQCRfHiT02Lt1s+BCrmxvw6CeRa20F31ZTnGpDied7qqu8ur
	/qQiQwW6CdptSwss91I3h94yPijpkWlE4Y/X3yPnIH0o1BRct9kJA/eTZ3/tYQgdQ3K1tfnybjrqp
	/HrJrnOx4eHPgW64SSMnETNdH+4X93bNyIuY054X9mRpPAY1fYPEAw6NjAE1pD/8tZBYVeJ7Cpn/g
	98mjrHujeUWdJ8gEFK5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmLq-0000000DPOW-03lW;
	Wed, 16 Dec 2026 10:35:14 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmLo-0000000DPNj-2NQ2;
	Wed, 16 Dec 2026 10:35:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C779462751;
	Wed, 16 Dec 2026 10:35:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ABC71F01566;
	Wed, 16 Dec 2026 10:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417311;
	bh=Yb+PFQPKh1rr7kdnvDQM2Ec+lcXO7aWs3Q2Zwon2ETk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=iEN3cCayFoLe8j4EVDH2mupiCXTdQ4bMoY0yUUwyRQ87k91RS/1C9PQhqqTLQvQKw
	 D8MM7/f+/6RSj2loYgX61SmAReNrqK4c9cYj2NHNWvk9abUlCXEXU59egV9vVo+Irh
	 by4wuiTSuU3cn4dBsnUPjHGRe1YNjEWRs2gtz8VJKd/832vXAyGaIoGVirhSIdpT0/
	 LPTsX86uD5ysNFnBG5aLvJqTV7mdsGt28u7c2gq7xZ0gDwI+ufAjxLIF0fzmTpzt82
	 UMDjX1h9DVxPu1MvN7tSW/ozDHMB95ls+W2CzEya6VOeFtUWCAQl+0jNakcQ81nGHN
	 aL4/D1DVfXGig==
From: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Leilk Liu <leilk.liu@mediatek.com>, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: linux-spi@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
In-Reply-To: <20261213-aries-spi-v1-1-24fa14a70412@yahoo.com>
References: <20261213-aries-spi-v1-1-24fa14a70412@yahoo.com>
Subject: Re: [PATCH] dt-bindings: spi: mediatek,spi-mt65xx: Add MT6983
Message-Id: <179735564585.5619.1223643061839135116.b4-ty@b4>
Date: Tue, 15 Dec 2026 17:27:25 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1116; i=broonie@kernel.org;
 h=from:subject:message-id; bh=um4j440Fbs71541H+n51yzqj7coc00yW7M3IHoyJ/Xg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVMqOl9jM+U2dc3az79GOYzwVe9hPbxDxXhrC1etubn
 SxPVQjsKGVhEONikBVTZInL4n5ZX/J6Dd/BhW0wc1iZQIYwcHEKwETUfzH8r4/8qXA6l/M7e9fx
 8ue10QfZPn53/nPiFeuf6ghZBvb4QoY/fIu3l+6/ytVy1IfLNF3/YkF7U32NXZvtVU+dmS+dbm5
 kAgA=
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 14:03:24 +0530, Venkat Yadlapati wrote:
> dt-bindings: spi: mediatek,spi-mt65xx: Add MT6983

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] dt-bindings: spi: mediatek,spi-mt65xx: Add MT6983
      https://git.kernel.org/broonie/spi/c/7abc43161585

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


