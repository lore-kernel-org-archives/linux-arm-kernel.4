Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66E17606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 05:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jtix5rUA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l3Xq6QyT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rgGgiwSeYzHiuMXnDDPXJVBfF0vn/KJ0FFg8BqJUXBo=; b=jtix5rUAEDixjOgasahglugDA0
	eoF1gUC7Y8AnLSV1u2x9MMB1COJplE+vvoxW4N2UE8gjXlA8tMTnm2h2OIsiKf153ZGMRjSoXnC/1
	tlgxPvcb9CLLM240UvjgRVCfPIPURCJDybCTLnFJ4eD5YFuOEzIU6Lu4CqIrNx01HabVZFOx9nbLG
	ITMv1S9Snvz84S7NGj1paTPognmf8Xu1Wyewg4svhSuX2+3PzqDrIIr0lkBOyvD8c385qyMx+G+Kc
	SwyIJ/1y+UeSKizBb2McV/Xluj1o3khtFt0HncwW33fJoNcoqLaoqwJyUCJLng1c+ONwTDO8P/7dU
	57Smt85Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa5GV-00000003Hyq-2kCP;
	Sun, 06 Dec 2026 05:58:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa5Fo-00000003Goo-2aGV;
	Sun, 06 Dec 2026 05:57:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0D18F60A60;
	Sun,  6 Dec 2026 05:57:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796536663;
	b=xDZXkRatAdH/W5qt4tOyWeN7spyNRYpPB3dW7IOkzv6Q9u4F/EpbaXKrWQDRu+dquQ3T
	 PTVt09oGKEjR6P/hgnHd5hhNexbuU5OG0ACXVZIWCh0wFgq0en7+QbqO8e1uWyZNDLbp4
	 tWivkD0wjVsicc8NrdLYkXdNDkmRYdZdMM21WGB7pm9h7a4sYh8Y2vEjCG4Jr+cvUQ/hS
	 V/J9UpEzy7DR6ZhhnwEltSqL7u1vTxmX9/pfuBJrgH7nyM0Kl6CfKQV1wTlDet2B+V2xI
	 ySTjTw4EMJGhfJxiS+m/rcJfHBUUy/szwyNxZ3xNtIrYjTsh6byd2WY3c85QwVjvXeQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796536663;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rgGgiwSeYzHiuMXnDDPXJVBfF0vn/KJ0FFg8BqJUXBo=;
	b=h/PUYNeEBxoVLM2VoZ2/tIV+Te1OrJkqVjHq9GnyM9bH0hh1tL4EevZ8N8gwwrenKkjl
	 tqzlqxxHxgUEehux/wEZBXmykfM3AIh/hXfaNdprnf4uUSkJNZMMthkwZhKAulKXSVQia
	 iPgzXFjY1mVJ+fC9OzgppwBoM8SdTlePHT1EkkfX7iBDrdUOuXymNp+4X6RNcmbDVyw9w
	 5sjdEFo51MvUD7I5UkNQIeUvGsG5Y6gnTbzfMgRHO8SeOjSS/ytwzMVSdeUqMe4DNjPRz
	 85aTQsv2AJYd6iKgT3AqqzHVBfjVR8pwrYJ5z15JD8ThZeDZLpGCfHrNrbdjwGfs2eA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3E9C81F00A18;
	Sun,  6 Dec 2026 05:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796536663;
	bh=rgGgiwSeYzHiuMXnDDPXJVBfF0vn/KJ0FFg8BqJUXBo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=l3Xq6QyT0sg5xAWeqbmDKD7KqCVUBOafCGA0Boah8o4Sfz4peFwmcByPCBETT2oQ2
	 Os42GTdpQ48bn5ddJ+8PGGw/ZvDGDQbroZbm84G2s7mLQeSGKVv5vHkvaaVZOAaVP+
	 rp/3i+E7VnJQgYEhGI5jyR1FYV5oOyi+iLj5cFdYO+CDzxqWvVXWffZtzfWtvn1dLl
	 oVUkSli1zESc3lGunGp2A8IeY55rNaUuawgGNr1bp30VlfIN4hdQjTeQg9HqWeYmhw
	 en9tPqXqztJ0RppF6kgeEMX6Eyy7AOavGc28KnV8BjRhdeVDRaVG85dDkw4czLs3F1
	 K/sGlEocOolqQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B9BC350647;
	Sun,  6 Dec 2026 05:57:40 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 05:57:51 +0000
Subject: [PATCH v4 16/18] dt-bindings: media: rockchip-vpu: Add reset-names
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-hantro-robust-v4-16-b99d33a5ec6d@gmail.com>
References: <20261206-hantro-robust-v4-0-b99d33a5ec6d@gmail.com>
In-Reply-To: <20261206-hantro-robust-v4-0-b99d33a5ec6d@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Nicolas Frattaroli <frattaroli.nicolas@gmail.com>, 
 Andrzej Pietrasiewicz <andrzej.p@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-media@vger.kernel.org, iommu@lists.linux.dev, 
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Sergei Khomenkov <shomenkow@gmail.com>, 
 Tharit Tangkijwanichakul <tharitt97@gmail.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796536657; l=915;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=4CcLsq1ziNHnpJiobBQhx+OlzcOJfOKtooMHRyEOrCI=;
 b=MCwxewgc8zyNaJmTBY8I4/PJCeIyN+a8Lg/+ZIDDA51U416jogdtLf1EJalPfdT62RcnB1/hG
 ctUQGQjb9mTAlzKOoWjIFZQYE9/laJ2B8+VxEyJCn/eECv+S4aZO+6o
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

The AV1 decoder driver resets only the AXI and APB lines of the core,
not their bus interfaces. Name the lines so it can pick them.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 Documentation/devicetree/bindings/media/rockchip-vpu.yaml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/rockchip-vpu.yaml b/Documentation/devicetree/bindings/media/rockchip-vpu.yaml
index 8c2501634080..533ee3eb20d2 100644
--- a/Documentation/devicetree/bindings/media/rockchip-vpu.yaml
+++ b/Documentation/devicetree/bindings/media/rockchip-vpu.yaml
@@ -79,6 +79,13 @@ properties:
       - description: APB reset line
       - description: APB bus interface unit reset line
 
+  reset-names:
+    items:
+      - const: axi
+      - const: axi-biu
+      - const: apb
+      - const: apb-biu
+
 required:
   - compatible
   - reg

-- 
2.55.0



