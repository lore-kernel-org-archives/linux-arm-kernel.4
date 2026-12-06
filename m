Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF367606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 07:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HdlEmXYg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmysNtlT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ds6cwEgUYzhrzqaY0XvVE+xJ3zCFyDZjO5EBzlZfn6c=; b=HdlEmXYgkqdWoDbDrYnt4+RHfl
	innXMAC1p7F+OxX2khSxjR2BZLf0hbBt6MchXoxhNBPGUHxOXIGscCOCa+YRST/GMoFHnyv5MVr+Y
	mdKTWUuHDWFRixP8p7viP075X1lR0Ec8hLVhVmPR9bq+juJRMBrp90M8amVfjIvkcnHhrBcg8QuWi
	NdLKuSlqjtfZmlya6Dqg5GbXnbTAM0K0/MsM9mmkcjk8t8tWiXsIktFyL88Kwz/mvsTDYEWWFLxPn
	PyAfjsL1I0/RFesS7+ECi192pUxrP12wKsDgxJBSZDGrqXjlcVUWaBovTLWDeE6lW0eTv2TWt15V2
	IeovmyhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6EW-00000003LQ2-1WSo;
	Sun, 06 Dec 2026 07:00:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6EP-00000003LOf-33jA;
	Sun, 06 Dec 2026 07:00:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D94A060E44;
	Sun,  6 Dec 2026 07:00:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796540420;
	b=3FmuQoBAg87ohxZq8PIfpfGNxkZzOQUkWx417b9FyR642WmZmhfyaYjggPyoqrnAH7pd
	 7bt38YnCXRZH6l2S8f4nw1oA3U5WbvpPq62upODZjdbESsVVXT/AB99z2kbcUUuN0eIGD
	 vnITTxI6PfpACIRUjisn1S6JzJtfWioj5YswcIaYNkgRw1HbCAVHeE5Z1th9Ly3HUL3g3
	 O5uDHHbMQsBskvRU7pd+Og0KD+hjmTCivlkyq5ufnlURSY2z0D339CgGope3qqOn5ICUQ
	 pLdWARIyBgGd5txAOCbm3nh3tQXwPZ91tOX2cLIh2hCWtqFLcsSJem/f/oMEOB2sPwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796540420;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ds6cwEgUYzhrzqaY0XvVE+xJ3zCFyDZjO5EBzlZfn6c=;
	b=rJrigXBQx4vYaMW/QisBf6c4ublvtiQv8QkbMxDflzk7BiRFRSBECSiDF7zwUqJ+oxSV
	 2s6gnLm57IalSQeSZ99zo1SwojFZqUShIfKXNQL0c4aqD/w18q29AuzdskLcNzVOGhVMQ
	 8sWftnr/RLDdTXH8Yujniyzxv+fdwXODCTHlGlblUBsUgXXt9gmGNFwr7ZhVz3+FSuhfZ
	 Hd9/K3BZbA3aESdpDgrAsU1rEBQAeTlz/baMMIkQHadN3GAO8T8Ys/58FaT0d4ua/Ldyy
	 OGL0IilWMGHeKJeWazXK9wjgrAcV7DxFrJUUYhRqhEfPP9gS184l88Ku8U9ggaLRyYg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1C69A1F00A07;
	Sun,  6 Dec 2026 07:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796540420;
	bh=Ds6cwEgUYzhrzqaY0XvVE+xJ3zCFyDZjO5EBzlZfn6c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZmysNtlTf7hI3hWluyM9emXweix0cYtvRI7Orq9yGo7GYSpIXgvzZJi3q8Fd4sfq8
	 C2AL4352fv3etRt30/VyQfVG7eScxEjWzZLgPUQlpJL+TZVzLljo3umIKMRfa7NMNg
	 jrMbfG687GQtWuudHM1EOxPmQoAMZO4v+hWgJ1b64vcOLxnckMJO7fz1whlsVUaZzS
	 ixd3ra6w+tJmvCx+XhErJWD59dq2GfG1lRf1nvPlSKD+MGx6YS1kocXcg0fBQsUOWX
	 KFXk1+h4fE/ExerFTyfM7JFezGw1eg/w1Ee7sT06c8d/PBjCuQAFUAwRPlMF8RpYuK
	 HioVtyThq4F8w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9535D50654;
	Sun,  6 Dec 2026 07:00:19 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 07:00:18 +0000
Subject: [PATCH v7 1/2] media: verisilicon: Don't report VDPU2 decoder
 errors as success
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-vdpu2-errreset-v7-1-7229b820ade3@gmail.com>
References: <20261206-vdpu2-errreset-v7-0-7229b820ade3@gmail.com>
In-Reply-To: <20261206-vdpu2-errreset-v7-0-7229b820ade3@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796540418; l=1143;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=vST39kf8Jw4RRY4Vg/tdwC+7a0fs89WBBZTY+1+n5aw=;
 b=/6xdeTRFL5MpELQWxKULdWsCoRKV9xku+PTSBYwVLhc7yIvGI5aEB8lKdaPsiB1/JiRZKT4RK
 VqOesEejJpFAHo3OWHQpoZyh2hwHDfW6PRRoggZS93bY82TnTxMTgA/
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

DEC_IRQ is set for every VDPU2 interrupt, so decodes that ended in a
timeout, bus error or stream error are returned to userspace as valid
frames. Check the picture ready bit instead, as the G1 handler does.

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



