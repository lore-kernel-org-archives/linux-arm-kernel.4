Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F9B606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yDkOwUmL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BwaGBDm/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0KveJvt7uS34+FGQTkO4rZGp5Bg3onfdBI1wflzgKEQ=; b=yDkOwUmLbZxl+Gsx8D+naLR8dz
	pm2uD4ekrYT716ASjTwKBEaYrRildNjOuFQrYLXCiF6JTo5nyZu0NiTFvFfvXTl/Avg8ma1WUHSSF
	oadChVUCeKFsEv2PVe5IUIuEOI3o5seZvykBMPOCFMu8aSM+Q+SIkJidtwWLAIuSwMcl5gqNpSKzG
	P/eLwOLztjaaOfVd90RRNYrIx6wSRwaFPzP7gQixtBB2dsHiNAVNPy3vHEZJ3XfFbt+v/X5MHgoSd
	pXUNeg2hEJH1iSOU/xclJMr9xiUPVaqjV+3cuWP6ETbbljiUn/n2kXpdg3rDu34GlCO7vaUnAc8uP
	d7/Gg0Wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Ch-00000008GCZ-0eDc;
	Mon, 14 Dec 2026 16:47:11 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Cf-00000008GC5-2dmm
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:47:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 160E343F84;
	Mon, 14 Dec 2026 16:47:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797266829;
	b=X4jEzu/nug0N6uzkk8B8ccjm9oZwTxYrFejOv4OBBggmpk1GXMgN1rqzR28CkK8ZNb3Q
	 tFH3rgWt+e4ZxETLcsMelSTPr35VYFoNbtdxvFxCM9bOuESqhCizUU/zupgbUJgoS2RwK
	 u7liLZy3gUmRf+MEHuzLrEyasbbO/WWdw5WmEaAkR5L9USoUSmWvy+7ALelYKteTEgBTg
	 nSvTSuDHXLBZJ2BOwzyX93u0w8BSeWoihnFftI15EoA6mZEKdgWn1O1+4Et89qICNoYTH
	 zLA2I5+cJ3rAcrbekSqotjsAyYmWuvBhBI0VFZNArxKFiWgl6lw9v9+i72/Iq7Hbr9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797266829;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0KveJvt7uS34+FGQTkO4rZGp5Bg3onfdBI1wflzgKEQ=;
	b=BciuwsTKEnT692daZgJYHbAf8TIvjcwq7MDNgzy/pM4ZpOl9Su9CK1VxHWsPqyde6+ip
	 h3qd4m86qAcxI+4KckrCrCSS4A/1mwkWHCRLVONE1I7G2iPjDFLgulO0tmwsIRA9ITt/6
	 AsobOib9uCtro5NOkpbRMQRmWqhIsHuD+KsL+i3AM5t8T0YZy737N8uj1scB45dFcTtnP
	 +RyJ197d2nVvFgP4nGkkCz2es3IrMBqpsrypL3vpgWm/mrFDl98JovaSnUdRPM8CwDHes
	 1qM1TaOCLizAztlNlbgwAq/2XxJX/HWd0NYmNDAR7yhmDv0JppZW+cNeXAPXlCYBQpg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 69D841F01566;
	Mon, 14 Dec 2026 16:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266828;
	bh=0KveJvt7uS34+FGQTkO4rZGp5Bg3onfdBI1wflzgKEQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=BwaGBDm/aFByNfOPYKIwh6lxN8Q5A2xc5Uog7rY33UUHDWQOA+qLnbMsFYAXIPAjg
	 a60Jx8X5t8MqduYLw2irbVB0/mvZnWvi8xmsKjSNg12ATDHUg7P0OG8mls4+WMV7jp
	 OH06g+w5IMF9Qg4Ibpvo1EBM+6J7oB2aAEuKSe/qj9S+Bg86o8qjcUqOunGzUdA+qP
	 fhCLXNy2HChhnd6snu9ss2CufzqHgufD3CwtCmmyfKxZX5bJSCODUBM1P3P6tQ6185
	 C+NbfjMulccKdIb+jwJ7Cj9bm9/omV7Ktg8slARVxjlGiPenZCwBh9cSPcCDMlSuHC
	 ec9zT0dXHgzNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C333153C43;
	Mon, 14 Dec 2026 16:47:07 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] usb: musb: sunxi: Fix unbinding and rebinding
Date: Mon, 14 Dec 2026 10:47:06 -0600
Message-Id: <20261214-musb-sunxi-unbind-v2-0-a763be8ed68b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAIodIGsC/32Nyw6CMBBFf4XM2jFtU5G48j8Mi76AMVJMhxIM4
 d8F3Ls8ybnnLsAhUWC4FQukMBHTEDdQpwJcZ2IbkPzGoIQqpZQC+8wWOceZMEdL0aMyVnvhS+u
 uJWy7dwoNzUfzUf+Ys30GN+6h3eiIxyF9jtNJ7t6//iRRoK+UvFS6cdroe9sbep3d0EO9rusXX
 nJcV8QAAAA=
X-Change-ID: 20261110-musb-sunxi-unbind-2ab4d0d6bc76
To: Bin Liu <b-liu@ti.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: regressions@lists.linux.dev, Zijun Hu <zijun.hu@oss.qualcomm.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Maxime Ripard <mripard@kernel.org>, 
 linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Rajan Yadav <rajanyadav0307@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797266827; l=1562;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=sXCbEeIQr6xdiuH5Z572vJzvcvU0xNsdF5PNAaFrJoI=;
 b=KLqJk69/skPc0D9y5WTlnmaWW33L9yIw3uILLwUTIiWm0YFpZCm+/FC3ut7Q4Eg2SMyxCgAYN
 yAxATcWOuCBA9vBhpBfJQtLB0vAaK5KpevNz/YcwviRa7ZK/CsQ5OFX
X-Developer-Key: i=rajanyadav0307@gmail.com; a=ed25519;
 pk=4ZPeiP5qrv2b44q/Obxi2koUS70Q6npbttJnpUoTlgg=
X-Endpoint-Received: by B4 Relay for rajanyadav0307@gmail.com/20261103 with
 auth_id=1391
X-Original-From: Rajan Yadav <rajanyadav0307@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: rajanyadav0307@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two bugs in the sunxi musb glue:

1. Unbinding the glue gives a use-after-free in devm_usb_phy_release(),
   a regression since v6.12 (commit 498dbd9aea20). Patch 1 fixes it the
   same way as the mediatek fix, commit 9e849380e3f8 in usb-next.

2. Binding the musb-hdrc child again fails with -EEXIST, because the
   extcon notifier is not unregistered when the child unbinds. Patch 2
   fixes it.

Tested on a KickPi K5C (Allwinner A133) with v7.4-rc1 and KASAN.
Patch 2 was only tested on top of patch 1.

Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
---
Changes in v2:
- Patch 2: also cancel glue->work on the init error path (Sashiko).
- Rewrote the commit messages; moved the AI notes below the ---.
- Dropped the mediatek.c note; commit 9e849380e3f8 fixed it.
- Link to v1: https://patch.msgid.link/20261110-musb-sunxi-unbind-v1-0-d821584fc4a4@gmail.com

I used Claude Code (Anthropic, Opus 5.5) on this series.
It found the causes, wrote the fixes and the tests.
I reviewed the code and ran the tests on my K5C.

---
Rajan Yadav (2):
      usb: musb: sunxi: Unregister the generic PHY after dropping its reference
      usb: musb: sunxi: Unregister the extcon notifier in sunxi_musb_exit()

 drivers/usb/musb/sunxi.c | 47 +++++++++++++++++++++++++++++++++++------------
 1 file changed, 35 insertions(+), 12 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261110-musb-sunxi-unbind-2ab4d0d6bc76

Best regards,
--  
Rajan Yadav <rajanyadav0307@gmail.com>



