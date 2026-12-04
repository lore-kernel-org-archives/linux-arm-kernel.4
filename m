Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BEC606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 06:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DmwSeIZo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQxnuZyY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7XCr+AB8Wyt/T6nh/NfW64s7inyX1/OmGgJtK6XuKwA=; b=DmwSeIZoMlOzPJEFukBEpygHiI
	xmj4QsItbw72eooMm+zF4J1jZoR38T3DZDSGmWY/oqsl15/ECOFMWvS5x1cWUOnjWsH7TUkt74SrV
	+Q9eDKlpnwsyOfLp/U/rD+j0v1BVbi/eqRF0Qc62Tvk0lPD38Nmdf+c7mkyf6OAoVgb6F8jLbI7TE
	iLqkcMd1je9QIbhoOq82MqQErYYnEp0E5YaiYquR6RdaZSmQKbHzPQYWnQYHySomh/hqDaBWwujGr
	LREPpdRQyUskiYPTT28OZ1WIyEzbdGmoHtKHt9LD5HHgb+FhrKHJDaohpgy2ff6RsIay9Wz51Rttm
	SOOLSpJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMsY-0000000GoP8-1fGC;
	Fri, 04 Dec 2026 06:34:46 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMsW-0000000GoNw-3Ep0;
	Fri, 04 Dec 2026 06:34:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0A02840DED;
	Fri,  4 Dec 2026 06:34:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796366083;
	b=Kx37bKQJSK+rhvEJ5qR++c3nsXSY4Wem8BxEY/B7YIZAYGuyocCio3b6OCJkk+z6FEo4
	 BoHrKAg2FUgHZc/kfGA9pcuUt1t9zctH1hlbEcRlZg5Wy+0v8O9xCJrFi/MKSic7pHLnw
	 /QErYgINaoTio8axE2PZk2BGXuaDc6BL6a8lAx6onU1XMdBAX/LJ7oNKfs5aFVsMsVQ3H
	 LAWtn+3cI30WhTvo/p01cLtxyKdFkRacbjN43w6PnCvV3WTgmxztktgxmwBlNqPB4P7M9
	 pWxgJhQ4nkmH90aNGCIl6+tflYFH/9TEFnVAZfGUYEZOLl48OHMRbobCrj3iz8NygFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796366083;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7XCr+AB8Wyt/T6nh/NfW64s7inyX1/OmGgJtK6XuKwA=;
	b=Z/xyWwMYcGtCD1ciQIrC5+bQNDB9UapUVEccMZ5/0LlXqyxTpfFAGPnqSCi2MPhn3wrB
	 IrLb80EOOI2eXtT8eBOk4qD6K64EU24cmpdLr0AMhmT6zjbPGQQRYNPNMXiARxYQwNuxt
	 AWYu42WQV911IMl0TAZeH320TFIc75vYJxvbiypjlphQV3XjmDDpPKVnfTcs7aiLRb4Rw
	 SU5eRG03fsff+Nww6bnagjTRb02XdCudMbl+Sen8S/rAR+wyP7t76Tlv7oFjj5i1fLpNx
	 T5LsWnxkcLb1hAIgTIl7NhOymKRwm6gzbc6JqBDjnjiOEs+C/8sn7er0j9CdEZwjDBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 978AD1F00936;
	Fri,  4 Dec 2026 06:34:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366083;
	bh=7XCr+AB8Wyt/T6nh/NfW64s7inyX1/OmGgJtK6XuKwA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CQxnuZyYBUqS1+meMhp+QCiDv3mn/KIDZIDDry7ujH/CFYlZJEngJ0CspMRfYpXKy
	 fl4SdSoz+nHQJZEXOcYoHaKn67mQJWIcEbo5s3hchtE3qL07Bb0kwrb8XYmTNSgDV4
	 IBDMTUdhNm27miPKJUVguoQfpjCBYsgiXjwRVuh8OzqbaMOw9L1NCrdeTguLcEcQgZ
	 s4mm1qqy2WJ0YMRK2qLzQE1/fqR/GIqNpyJ4Q02WYsfaw4KYYFxpW5F++Lmrw6Wu+e
	 mERoOeBAAOIWEckrbCp4WyuyZUNjleXLZz/6poheq7O4pN4mTQiPcasd2TBnsoF36i
	 TlNa+gervuCxA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 234F44D956;
	Fri,  4 Dec 2026 06:34:42 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:34:41 +0000
Subject: [PATCH v5 1/2] media: verisilicon: Don't report VDPU2 decoder
 errors as success
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-vdpu2-errreset-v5-1-ec5b097a5b0b@gmail.com>
References: <20261204-vdpu2-errreset-v5-0-ec5b097a5b0b@gmail.com>
In-Reply-To: <20261204-vdpu2-errreset-v5-0-ec5b097a5b0b@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Jonas Karlman <jonas@kwiboo.se>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796366081; l=1243;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=okAdGBzDDvsWDal+BkwV5SPJdb9yOgolroK8C/ZQV9g=;
 b=Rible1LkjrWyghjiuCW6bRfb8sW4srowTDFTbGv0waKNM8n7R56Mgf1wmKlf9mMCMVAe46PbR
 FSBFu5+g5C7D/UN7I//KOgxO+/veXZ5t70R/Va8PRUabuuE93FvJ2dQ
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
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
Reply-To: aiyengar1990@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

The VDPU2 interrupt handler completes the job as done whenever the
decoder raised an interrupt. DEC_IRQ is set for every interrupt,
including timeouts, bus errors and stream errors, so failed decodes
are returned to userspace as valid frames.

Check the picture ready bit instead, as the G1 handler does.

Fixes: 879dee56a40c ("media: rockchip/vpu: Add MPEG2 decoding support to RK3399")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/rockchip_vpu_hw.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
index 614d54e3a8ef..5784140f729f 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
@@ -392,7 +392,7 @@ static irqreturn_t rockchip_vpu2_vdpu_irq(int irq, void *dev_id)
 	u32 status;
 
 	status = vdpu_read(vpu, VDPU_REG_INTERRUPT);
-	state = (status & VDPU_REG_INTERRUPT_DEC_IRQ) ?
+	state = (status & VDPU_REG_INTERRUPT_DEC_RDY_INT) ?
 		VB2_BUF_STATE_DONE : VB2_BUF_STATE_ERROR;
 
 	vdpu_write(vpu, 0, VDPU_REG_INTERRUPT);

-- 
2.55.0



