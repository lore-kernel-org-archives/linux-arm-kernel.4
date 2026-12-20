Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9560606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 03:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A4IRfL34;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrssw22q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ktwahvcGdbatRMh2fGkog6nDjA+QJBwwVLUNMedfJrc=; b=A4IRfL34YD7YT/1vIi0Ga41xMk
	Pk/fdjw9vU/yKVndp64ypf1vkkl8SzQnOsI1F7Mimh36JWh6qnRUD0Mul2k6Dk8IES3U80PGLEwN0
	n2VX2/DVgbKOPUP0MewoJP+6JMwgktjP/+IsKLNfr2XtsTqYKGN0jAzP8w38hrG+Eww1BOxS9OW9E
	GLsnV4VfEq6kdij/KcH2DdU1hq6q5AKHdWwUgQ5yc2KG1nQCijQa1qeWIiYeklYP6eFmn0ACOYm30
	alG5djCdrMAqAesxPIs+AchF13pklVNQIU+WBAkxZsR/s3hAr30D5kRANOiGq+3luf1zEGvo631Zl
	5A4S3mhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf7sq-00000005fbZ-13iw;
	Sun, 20 Dec 2026 03:46:52 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf7so-00000005fb7-1E83;
	Sun, 20 Dec 2026 03:46:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5EEB344128;
	Sun, 20 Dec 2026 03:46:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797738409;
	b=OqjLD1c6ilkSvhGQLpZcvPA5uUC3ocnOQDYxEQp3k3iA5w+2N3T1mZ4TU1oOmu1Ow8Om
	 Bj4YrnACCdOMKPO/mMk+h9cD85GMuuU2OaRAcdgw9s87oKloGdpP3tQurMxihn/rDTNHR
	 xczX145Ye8mb0kBD/gQghy/UbTjlqBat9bJm7jtGqDICmk338DCkJmdE6CAggEQrQzoIx
	 +D7+dUTJZ+EbO8H9nquS7jYUIBCfoETK8h2Hwsj17XKAIFluiTu4A2GUXUJ8NYREz8dc6
	 AHYKZxZqaeqQLTmVpcxjMa77MhK3/+k8jAE1Dkkv+HGT2Rqgk/JWecNnKsCUYD6ltyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797738409;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ktwahvcGdbatRMh2fGkog6nDjA+QJBwwVLUNMedfJrc=;
	b=pJdnHwmYcqDloRGiM+5fS2wi7YsqQOJYVPDe4zIHQep8+G0NFV9tUyRo/EG6ifzxsGUJ
	 p2QGlOhXtBMd4DQM7CO9rvhya6N3sns/kabde9nvwezzbBE7aPb0JdBNIoSL6XyUYkpAG
	 q4/2yCK+SjeM9sv47TVybKXw2u8OqoUDXABd/fHLKMHyEinMMXVp6PM/eAOjJqtRhif7j
	 KkE5VaOP/tg0QzSoOmpA0CFaW747mytLvYffVEIqe9I+h8Dxl61UT6KilJLnEX/1vul4h
	 i9k1jLwxzX3VXOYpG9xHuUhuPg3tZDPwTGrcTEPpjRxwOWwlYjuTw2UjUiNYBhF2HEg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA0031F000DA;
	Sun, 20 Dec 2026 03:46:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797738409;
	bh=ktwahvcGdbatRMh2fGkog6nDjA+QJBwwVLUNMedfJrc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nrssw22qO3S6gnTMb+pHyTPZ+3kN7eSoHlc2XtNxLgDSav80xxvCZA/Q3R3vtFKS4
	 JptCPaXwT5VlhNhpRe3iTR5HLQApO769XkFCTqoIGjJZf69xaDSPoemMD1buuG44sp
	 CyhFNTinixiAN5drlY7X6CC+QbWqf6KV8I0VOXxMI6vRrQxOQHllkNQJSL7qlf8ATr
	 BqTE59SOCrHE8pWU7KsazXHctbeI5QcrvRNG8PhXmMRWHXIlunXiurC8KrqfBgij08
	 QvhAUgW816PzNru2yLpLLTdZGWZzCdx73s7JUJO0ntKwwaaoNoJoZ40NWbDfgr8fCf
	 UELdU/OHlA1hw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4293F55AF2;
	Sun, 20 Dec 2026 03:46:48 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Sun, 20 Dec 2026 03:45:10 +0000
Subject: [PATCH v2 1/2] pinctrl: rockchip: Add GPIO version ID to bank data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-add-board-ok3572-c-gpio-2-v2-1-7a10394f32d8@qq.com>
References: <20261220-add-board-ok3572-c-gpio-2-v2-0-7a10394f32d8@qq.com>
In-Reply-To: <20261220-add-board-ok3572-c-gpio-2-v2-0-7a10394f32d8@qq.com>
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: Ye Zhang <ye.zhang@rock-chips.com>, linux-gpio@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797738406; l=1120;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=V+Y3cPdgiR995LxNYutm9x9v5Muu7OEbnFmoPzv2Yms=;
 b=oGKbONECRod2pnLnGmxr3133TueuK1mWguRQVKuom9SxNbpnvOnyylZ06gtb3M74bMaAsfQW/
 pP+A/AVOvsBD48Ptq6dEU3YnGVtlv7vpgzzV3JMDRnVfcHzDdRKv5vO
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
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
Reply-To: 1579567540@qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Cunhao Lu <1579567540@qq.com>

GPIO revisions that share a register layout can use different
debounce clock rates. Keep the version ID separate from gpio_type.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
---
 drivers/pinctrl/pinctrl-rockchip.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-rockchip.h b/drivers/pinctrl/pinctrl-rockchip.h
index 950097699643..13abfd338c7b 100644
--- a/drivers/pinctrl/pinctrl-rockchip.h
+++ b/drivers/pinctrl/pinctrl-rockchip.h
@@ -317,6 +317,7 @@ struct rockchip_drv {
  * @gpio_chip: gpiolib chip
  * @grange: gpio range
  * @slock: spinlock for the gpio bank
+ * @version_id: raw GPIO hardware version ID
  * @toggle_edge_mode: bit mask to toggle (falling/rising) edge mode
  * @recalced_mask: bit mask to indicate a need to recalulate the mask
  * @route_mask: bits describing the routing pins of per bank
@@ -348,6 +349,7 @@ struct rockchip_pin_bank {
 	raw_spinlock_t			slock;
 	const struct rockchip_gpio_regs	*gpio_regs;
 	u32				gpio_type;
+	u32				version_id;
 	u32				toggle_edge_mode;
 	u32				recalced_mask;
 	u32				route_mask;

-- 
2.53.0



