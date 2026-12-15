Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6071606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 06:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=if2FBy2n;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJtGo5uw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e/Wuht0osfMk/an8DhChJcF/b1gFNomiKRZpT5I0cXw=; b=if2FBy2ngLUzLTN5ciBoG0kfQo
	HrIhwuw2gst0UPDSrd8jlmkLvBdL/tiPP6sVX7PofiszEyMunBgk3nbN/oGLsBUpzER3j5HMpvNuL
	0ep2oN7luh4LPj/r4StRrBOSx/ZjbGRgDpd2RPPpiPtw9G1GpmSpfrofmSlXsHjo3vjESwAmLTFLC
	xLarYbXmJJFuW2jFvn6x0+Nh8oa1v1pSapNp13pdb7giki6gSyHUXzhYKBqlkHZ7gRFrj0ftx25GI
	dSIUXhpG7XAznGfJYVMIcPQmazMFNwiwrFflE3YJLUBCF6YaCgdyMSWXRG+CSIA7e3r1PePhm+jwu
	cnh21+ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMUG-00000009l4B-2Tp4;
	Tue, 15 Dec 2026 06:58:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMTz-00000009kvT-2Gi3
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 06:57:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 40027419BD;
	Tue, 15 Dec 2026 06:57:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797317875;
	b=oJmtT4BJOLDdcHfUaLd3+0Hmc/QDSSSCv+aUA/W4zrR1+NmN83zKu1EDy3f4cMUEWUsp
	 qUiZdOEsk0l5H+I9MLLT3DgPV8mxqkwqCzQf5hkM5aKdhlrSQLZuJl6Bx0xB6bQSdCVhY
	 9ugqfJlROGy3Du4FI+dkGV2mN7kFBoQBOrHqaAKOYBra5EKOyVPr65lgDl+3Z9zrlFdCL
	 TdWfSpgLuBZXk44vlEvFW7cQ0Jrqq0Lle8OPcaCtKQCgp05fXpgKVqa5KrzFtROr4Ng+I
	 EkWIjczL9PbFUsoT90mfylreEgLbNW3iR7WJYgiEyErSeNriPGTTwGJ01gkjmWxSKEw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797317875;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=e/Wuht0osfMk/an8DhChJcF/b1gFNomiKRZpT5I0cXw=;
	b=dDRAfVtFEjoMDlVpJoS+XmKAPwDaXqE25M+HGPxtllO8AkfjKf88iq+VyPUClzAOMCzj
	 wL0OfBWImjRSCvCqSfuTTwJH1hm/VWyW6np5BtGVjydOOTOoBpFEPNOyVgqe+R/hYb1ql
	 gV2gB01Ln7VoQ9df5cNrXcn5XGw8anT0vhw8UG+otUGu6M4LHq05bpFNHBaRsJwbKLpRt
	 7kicr3jVoAgpTKnWRHZM7OrHDucFrEJ/1CkS5Dx1UFX3Z+5H0WZ1zPEaTNEaoIW9aTQJF
	 TBLUu4Dh400T4nfsnPWO1XfOcyp7i6X6zAKMB5tmsNhNxzyvlIIi4HkdgWQfkb0xm4w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 746C21F01564;
	Tue, 15 Dec 2026 06:57:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797317875;
	bh=e/Wuht0osfMk/an8DhChJcF/b1gFNomiKRZpT5I0cXw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FJtGo5uwOz88kG/vGynoHh9/YM9tBGhvsCXswbiu+n1URwy93tOB1rNUMvjsjStX1
	 4Qtx8Umm8U5OouXelCKDHk0ZzPeJL2FZQR6eXDqUrV0gcv/wzMztHaaORLnONRE15a
	 wO2LmPG1w+n7o8aS5tlltVlGxFOg75HsbWVQksWciwMRJuCO0x2s5SKdVmFVl/KyWk
	 RyGfyw0Rd0qQZ7P8WYiiv8bUuEVpVdNTD9VUsqfCa6UwveQqdp5cRn+djAyf4tO5yU
	 05BYfBy0AtMgPERN/1VmlNQJOgOD5gRh1QCWHRQOYD/hmiOGV6WqdHKIytZ0R+NYOv
	 JcJ1IfQEsEafA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F3B6654007;
	Tue, 15 Dec 2026 06:57:53 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 00:57:54 -0600
Subject: [PATCH v3 3/3] usb: musb: sunxi: Unregister the extcon notifier in
 sunxi_musb_exit()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-musb-sunxi-unbind-v3-3-b3c338e97f5f@gmail.com>
References: <20261215-musb-sunxi-unbind-v3-0-b3c338e97f5f@gmail.com>
In-Reply-To: <20261215-musb-sunxi-unbind-v3-0-b3c338e97f5f@gmail.com>
To: Bin Liu <b-liu@ti.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: regressions@lists.linux.dev, Zijun Hu <zijun.hu@oss.qualcomm.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Maxime Ripard <mripard@kernel.org>, 
 linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Rajan Yadav <rajanyadav0307@gmail.com>, Hans de Goede <hansg@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797317872; l=3749;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=7a5w3xla9/fRG3hzkaGrJlLikxHDbrFvw4+8SrQl+gs=;
 b=kDd/2NmjyfIQjUtHeeiUtSpzRsIQWTgcCIyiVsKs5CrpjTT4lq3Clf1XlqrTioebCyNSKmjdd
 BAZeoWytL4YBI8ZAbnECcTWUq3rwLMiQ//kAEetXtRCqyQwqN1NHgOC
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Tested with KASAN on the K5C, on top of the generic PHY fix earlier in
this series: three child unbind/bind cycles, no warning and no report.
With a test-only hook that forces the error path, KASAN reports a
use-after-free in sunxi_musb_work without the cancel, and nothing with
it. This patch was not tested without the generic PHY fix.

Fixes: bb1d1ce8c74e ("usb: musb: sunxi: Uses the resource-managed extcon API when registering extcon notifier")
Cc: stable@vger.kernel.org
Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
---
Changes in v3:
- No code changes. One context line in sunxi_musb_exit() differs,
  because the new patch 2 changes test_bit() to test_and_clear_bit()
  there.
- The test paragraph names the generic PHY fix, which is no longer the
  previous patch.

Changes in v2:
- Cancel glue->work on the sunxi_musb_init() error path too (Sashiko).
- Reworded the comment in sunxi_musb_exit().
- Rewrote the message and moved the AI note here.

I used Claude Code (Anthropic, Opus 5.5) on this patch.
It found the cause, wrote the fix and the tests, and ran the
error-path test on my K5C. I reviewed the code.
---
 drivers/usb/musb/sunxi.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/musb/sunxi.c b/drivers/usb/musb/sunxi.c
index c36e6a69f18f..0eae788934ea 100644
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
 	if (test_and_clear_bit(SUNXI_MUSB_FL_PHY_ON, &glue->flags))
 		phy_power_off(glue->phy);

-- 
2.34.1



