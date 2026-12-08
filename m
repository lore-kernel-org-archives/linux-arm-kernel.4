Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 843C9606A339
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3+KDPSfA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PIMEPNl7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zQdcohSMKljpeUkeGPSYklSMB7CXpOp5Esg5ackcKC8=; b=3+KDPSfA1HOPUt6ViITpAMh5Th
	QS23aVjmcR29g39ocZ81PnK4hoKdjnLyaOQFaTxIu70gbrcmpehClqvLuG0psnIG6MNjhJUyK+Xap
	blv7ww1JtKXr5hVsDtopl3DPGMUSlkfwz1I8tw7d+9VjbVFHmtNLOuQEVA3OOGAX6qllUsA4/QLCI
	7C7JWH+ycFSYns4TJyL7pOb5lMJNb3cu/eFLbv6uXnnrLEOWj9Jk+vfh2dOWme6dcd7jTKcu8kyLe
	culu37dPcxb5eGHvAqpQzBipIPnZ7acetpgu2PWccNThdzAgXzipss9jS0Rmo3ag1zv+qc8UG3IDw
	TiKhj1wA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxP6-00000009ThD-3ni4;
	Tue, 08 Dec 2026 15:46:56 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxOy-00000009TZj-26uo;
	Tue, 08 Dec 2026 15:46:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 43EBD43468;
	Tue,  8 Dec 2026 15:46:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796744808;
	b=t87vTigT6cUlF6TRCyimbSlskuo4h1Wm03//oiE8UjOYwg2UpbHah/5PtzMR/GNFY7jN
	 Ok8Y8vdD4KBHNG2OsMWnm0XBlNtP/TgKK+6qUhr+6+mRiq02yslSHoxmvqPo943MedxaZ
	 Xuvp4OFa2P8T5SQ+FDc9xhDjxL/xjHoNSyfLeGsaXauFVVLni1qh/NqrLR58fHOTfIhx3
	 KkqqdtEIILL3/jhvh0+bwUDr5EDiGQG3NbsHj8IWbRWwZWcliVNoqrsG2wYPGsUNna+yf
	 I1NiROA/qLK7w/d5fZQ1ev/p/c0TUJYDX90lb2tJKMEODJY9usMBoxfv1RVa+MIt4Fg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744808;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zQdcohSMKljpeUkeGPSYklSMB7CXpOp5Esg5ackcKC8=;
	b=q/ZVLZlrKAh5yaVzUd5iEhKZV9IjHhbNeAB+MMh0QqSvwRXMpPIX/Bqq8j1n1DIEZyHp
	 Cy+lvIpN5sC6PS2/pOdrUB5x2LXIuQ/aK7Z89Zi4uP3QgnsHnqIu8zWEBdCmcnNVzRuYf
	 U52WUcfK34rI9gzUBZl1a93bztdSo+DduU5jzfiM47B+ASAJzCGFqlCajbm03sysl04i0
	 DQ46+ZIncgUQKyZPdF0awIl2vbD4Q5EFJ7ilounigpXPuChtznKyN6irnaEBzffpsqCL+
	 RFOXGhwXzz34tqkF3L9UzoP6MpukaZkVwPmH/OA9tEI/DGJ/NOgp460i3zY4DUSLZDA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7710E1F00A06;
	Tue,  8 Dec 2026 15:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744808;
	bh=zQdcohSMKljpeUkeGPSYklSMB7CXpOp5Esg5ackcKC8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PIMEPNl7vn4nBQXOgvNJKRpftgTUQDjyit9FUjyBUI7ziB6xlVPv+L4liYO1epG/r
	 EwARfA4hlJSHb/J5vsO3R48EaacuEGNAK238PQo8NigdFAk9TMmVkYx/luZmgomC2r
	 CNJhBDnsrU+C51+ujueleLH8RmMVktjk42ByK38eUuHqMbS4RwVGNgR72fWrcgIv0c
	 aJuNCR9oWalHE3KaO8ez1mm0Cts+w7jt1Ir7QP/YmYGo+MPXIuvph8l692+UR8jr7h
	 cvl0QnH5hpBjkEvQfdKWe2T451SMhVZiZdMCt6eviCJERWy3EkjsOwqW8IyWDTutlt
	 0ZTg0V+shujbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 09EA2513DD;
	Tue,  8 Dec 2026 15:46:47 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Tue, 08 Dec 2026 16:46:17 +0100
Subject: [PATCH v4 2/3] dt-bindings: arm: rockchip: Add Mekotronics
 R58X-Pro
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-rk3588-mekotronics-r58x-pro-v4-2-47ef3654f8be@pardini.net>
References: <20261208-rk3588-mekotronics-r58x-pro-v4-0-47ef3654f8be@pardini.net>
In-Reply-To: <20261208-rk3588-mekotronics-r58x-pro-v4-0-47ef3654f8be@pardini.net>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=977; i=ricardo@pardini.net;
 h=from:subject:message-id;
 bh=27EU4ho1M8OpFIJD+vnrnUcssGqmQA6cyWAPdWaLPac=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrGCZlq07+E0qAbr2arXWWe65SbQUdn4wavMVY2
 h55LEV8hHKJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaxgmZQAKCRA7Xj/jnsft
 6afKB/4kIv39TCo6lw+6LxM8vk/m/GyH1uruMcyhLly7u6+lPqhxqhH77K41uU1wNdmp0b0/n0p
 iXTA3hMvL/ovjvlU+Dd//iDFPny4qEbKYxKvd9hmS+GuwTprrwOn6MR/JiP0JIKPTY9+cmGSgaj
 enE9+QnG2A1jweOUubf9XGDQlheWWyrIZsQL7i3JUN0vlyo1nc1mHw2wIeMYN76hRc4UjSA6M7t
 JhHVVbUudP/60hZAC86ovbvCW7e4J+8yinCQQEBgRQKeoP8RJiSvMF6P7ReJruRCQOmnRDDjVla
 k+xVVh7g0U/BZuCmIqkmHkuD4DzWmPYmZEFyhIWnw5TihhZX
X-Developer-Key: i=ricardo@pardini.net; a=openpgp;
 fpr=AC18230CF6AFEACADC4888933B5E3FE39EC7EDE9
X-Endpoint-Received: by B4 Relay for ricardo@pardini.net/default with
 auth_id=588
X-Original-From: Ricardo Pardini <ricardo@pardini.net>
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
Reply-To: ricardo@pardini.net
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ricardo Pardini <ricardo@pardini.net>

Add the compatible for the Mekotronics R58X-Pro, an industrial mini PC
based on the Rockchip RK3588 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a24949b163cf..e8817cebdba9 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -864,6 +864,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Mekotronics R58X-Pro
+        items:
+          - const: mekotronics,r58x-pro
+          - const: rockchip,rk3588
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi

-- 
2.47.3



