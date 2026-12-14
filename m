Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89287606A6A2
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n3Nzw6qo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhyL+wU0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HX2VEDkDpmGMLIMLNxIPOW+BPpAL+plodnE22Vsoyjw=; b=n3Nzw6qoUQ/+x6sF/VfiDe3ST6
	ZcRJR2nOEmBpE9Qjx+Mqtfg1XPScTzp0cxXM5zD7LyzlikZu7udpMfPXtu2cTCo5kNxGOfJkz8jNV
	KE5bPbZ5wjpvL/ogry6GykEIi3vxHwffm1CS059RLh2rbBOsFoo6t0SHuCiwkOH78tTG4C7QLXTJW
	1mMUa3y5jTLczRopQgUcLv8i1sDdImC3ZlU6wlSo4WB54WKUAeVODKtrG6ANspS163qKrF1JXrTEN
	vbN9GIoZfPOBNjZH1UpYTGcpvmc/0ERz6uUmxPCRRkTCR4GgWXl6A9ZGfkbPXr51Y5HR/Q2UG+QtR
	H+JqA1Bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Cm-00000008GEy-1p0n;
	Mon, 14 Dec 2026 16:47:16 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Cg-00000008GCD-2qBo
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:47:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DC4DA62238;
	Mon, 14 Dec 2026 16:47:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797266829;
	b=p0aLic+8Z3yEv4KNhnywqtVyCvJQPjQew8oNJw0nEdgvW7XqP9Errvts6yi7Gj8kowOn
	 WvGzWQoLOnVGoi0/8zasxL8v9k+sUORtW7CxipLxgk4Kh7d35t7c+MyLxRK19PkUCtvQo
	 zr1q4KRC9TyNCldbahsk7rBJ4CizYAE1jjhzmw1I1kted+xqWFWsFyp7ULFLBpX+UFipk
	 Vo+kvniLmgmGqsIa9tBs3Ry5hIfII+aUDyeH2ZjdIBCXclEgJuR3iqVjyQ7pYP/BHlPZM
	 dFanUodgE7BaUKLvqX+fQHXnLH9tQD3YmSDnrljKqCRVQUHCbRyKhZDsrdEg5HQeTlA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797266829;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HX2VEDkDpmGMLIMLNxIPOW+BPpAL+plodnE22Vsoyjw=;
	b=v2+SLycSJQeH+ei9aPe5ove4niRnWJ19aB/v6xmNOBm1XRUmS/8CKZT95S+eAG7jYBdL
	 AhSdMw9cCSEdCS6XCdg6cdMiEbGbdJElVFC8UrTq5O2rbCMIj/a556KdJ5O3ZUHAqZ3W7
	 Vy4hxrnvuOcQQT2gLyYQ/Wq+Bbx45qKzavtAGvKKQDm+S3kkg1OCeE/pAYauY9WhiHHNg
	 H2yUY6EShbB7CribJ9/a2oo+PaJt4OCT/ACaXyWUVKDGwKXNl5W5kmdInUzmFFg1GTBUa
	 4Qu+YpprFXpbeBEpii8TT46x9J0k+xZ1qkZ3zMf2z9U3mpYExThdsGnvW4hotyvHjkw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E21321F00936;
	Mon, 14 Dec 2026 16:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266829;
	bh=HX2VEDkDpmGMLIMLNxIPOW+BPpAL+plodnE22Vsoyjw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dhyL+wU0lqxhS1yuAsao1IXjSRx19uLXL5hqvOz3dw9Db9spsMhTEd52oIrSA7Tmb
	 hDYeBajep4Ljrm6ZOkb0rfEWBxq5sHa0U1mmiekuAxrVf6dxx6klCARmqiib9JNNfm
	 B9U3i53LztPzQSVD4lJ/vHqJ+02E9xuCr6wV/HxuGTs4TZRIsUt3QPpQo2xbJR19Sn
	 KV5JEekg/8JNxbmVFWAkgHVtnx6nk2MLyvtK39VuHVfQNLWd0/TpKvPJ0V6LUBuNzK
	 4cjt9aCa5sVi6qPTLSmCbPCkikyBlNpt2bvOIJbpsvIh8W2BzqLCWNG8MBeHjjlhHm
	 eZAwfLK637Lhg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 72A0D53C47;
	Mon, 14 Dec 2026 16:47:08 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 10:47:08 -0600
Subject: [PATCH v2 2/2] usb: musb: sunxi: Unregister the extcon notifier in
 sunxi_musb_exit()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-musb-sunxi-unbind-v2-2-a763be8ed68b@gmail.com>
References: <20261214-musb-sunxi-unbind-v2-0-a763be8ed68b@gmail.com>
In-Reply-To: <20261214-musb-sunxi-unbind-v2-0-a763be8ed68b@gmail.com>
To: Bin Liu <b-liu@ti.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: regressions@lists.linux.dev, Zijun Hu <zijun.hu@oss.qualcomm.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Maxime Ripard <mripard@kernel.org>, 
 linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Rajan Yadav <rajanyadav0307@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797266827; l=3447;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=nLFlkUmfX1mFCGE1rMH6Wqh+aZyYq8Us+RYkjSnrtTQ=;
 b=iowPo/XoldL1+JAkDKHg3u8cZJCM+2lDv7+4KyoJiIGF6Hs2ytuUwCJs09piTzwl0dFa1UgVy
 F4G6F9N1GTMATJpK+WEVZaDKRJRXDYOXjbwKytyXvfsz91kRB6XQoRX
X-Developer-Key: i=rajanyadav0307@gmail.com; a=ed25519;
 pk=4ZPeiP5qrv2b44q/Obxi2koUS70Q6npbttJnpUoTlgg=
X-Endpoint-Received: by B4 Relay for rajanyadav0307@gmail.com/20261103 with
 auth_id=1391
X-Original-From: Rajan Yadav <rajanyadav0307@gmail.com>
Content-Transfer-Encoding: 7bit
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

From: Rajan Yadav <rajanyadav0307@gmail.com>

Binding the musb-hdrc child again after an unbind fails (v7.4-rc1,
KickPi K5C):

  notifier callback sunxi_musb_host_notifier already registered
  musb-hdrc musb-hdrc.1.auto: error -EEXIST: musb_init_controller failed

sunxi_musb_init() runs on every child bind, but it registers the extcon
notifier with devm on the glue device, so the notifier is never
unregistered when the child unbinds. While it stays registered, an event
can also queue glue->work after sunxi_musb_exit() has cancelled it.

Unregister the notifier in sunxi_musb_exit() and on the init error path,
before cancel_work_sync(). The error path also cancels the work, because
an event before a failing phy_init() can queue it, and glue may be freed
before it runs.

Tested with KASAN on the K5C, on top of the previous patch: three child
unbind/bind cycles, no warning and no report. With a test-only hook that
forces the error path, KASAN reports a use-after-free in sunxi_musb_work
without the cancel, and nothing with it. This patch was not tested
without the previous patch.

Fixes: bb1d1ce8c74e ("usb: musb: sunxi: Uses the resource-managed extcon API when registering extcon notifier")
Cc: stable@vger.kernel.org
Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
---
Changes in v2:
- Cancel glue->work on the sunxi_musb_init() error path too (Sashiko).
- Reworded the comment in sunxi_musb_exit().
- Rewrote the message and moved the AI note here.

I used Claude Code (Anthropic, Opus 5.5) on this patch.
It found the cause, wrote the fix and the tests.
I reviewed the code and ran the tests on my K5C.
---
 drivers/usb/musb/sunxi.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/musb/sunxi.c b/drivers/usb/musb/sunxi.c
index 285bb7d510a7..0f6eac9a159c 100644
--- a/drivers/usb/musb/sunxi.c
+++ b/drivers/usb/musb/sunxi.c
@@ -246,15 +246,19 @@ static int sunxi_musb_init(struct musb *musb)
 
 	writeb(SUNXI_MUSB_VEND0_PIO_MODE, musb->mregs + SUNXI_MUSB_VEND0);
 
-	/* Register notifier before calling phy_init() */
-	ret = devm_extcon_register_notifier(glue->dev, glue->extcon,
-					EXTCON_USB_HOST, &glue->host_nb);
+	/*
+	 * Register notifier before calling phy_init(). It is unregistered in
+	 * sunxi_musb_exit(), as this runs again each time the musb-hdrc child
+	 * is bound.
+	 */
+	ret = extcon_register_notifier(glue->extcon, EXTCON_USB_HOST,
+				       &glue->host_nb);
 	if (ret)
 		goto error_reset_assert;
 
 	ret = phy_init(glue->phy);
 	if (ret)
-		goto error_reset_assert;
+		goto error_unregister_notifier;
 
 	musb->isr = sunxi_musb_interrupt;
 
@@ -263,6 +267,10 @@ static int sunxi_musb_init(struct musb *musb)
 
 	return 0;
 
+error_unregister_notifier:
+	extcon_unregister_notifier(glue->extcon, EXTCON_USB_HOST,
+				   &glue->host_nb);
+	cancel_work_sync(&glue->work);
 error_reset_assert:
 	if (test_bit(SUNXI_MUSB_FL_HAS_RESET, &glue->flags))
 		reset_control_assert(glue->rst);
@@ -280,6 +288,12 @@ static int sunxi_musb_exit(struct musb *musb)
 
 	pm_runtime_put(musb->controller);
 
+	/*
+	 * Before cancel_work_sync(), so new extcon events no longer queue
+	 * the work.
+	 */
+	extcon_unregister_notifier(glue->extcon, EXTCON_USB_HOST,
+				   &glue->host_nb);
 	cancel_work_sync(&glue->work);
 	if (test_bit(SUNXI_MUSB_FL_PHY_ON, &glue->flags))
 		phy_power_off(glue->phy);

-- 
2.34.1



