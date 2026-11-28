Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A060606A326
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 23:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xGYKeRHY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tng1Fv+W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T1xIv2JvJHSjn/Wbp7SoMdiDchH3CFzXJcVJyxGrYIM=; b=xGYKeRHYl3pxpRPlhC3hfV3wfv
	+o97MEZQlPdO9vgOI+tlsXTzB0mXZJ81i3ZND/wL1Wm+9qJrG5ldSnKg0LAjfDrJk62PGT81l8ZdW
	cBKfVs0c9MPjSBSXxoG7s8A1UiF3+IKHOFVazffeKIO2Pb6anNR4E+5UGnXBr3t1gjINMxcTwhhSZ
	VDsObOnEBMQ85l/+Vx5Qt0FRsXgttmjRpw4lfH72+qxRy8wpOXPR2jOidQkB9DZZmxyrvU29gAWAd
	kXvgtSXkwfePAf0a57gNsLCSj1I8RRDYY9SQbUzKjO7LU5JY//UCQO03pE38ewcVEiIqTB/crtvSc
	zuhpVg4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXRun-00000001JPE-0XO6;
	Sat, 28 Nov 2026 23:33:09 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXRud-00000001JMq-0Ium
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 23:32:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2756E44D3D;
	Sat, 28 Nov 2026 23:32:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795908778;
	b=xFpnAbbV4HeG3Rl6NA9OZw4lte2iPE5pr2GOyIizPM8sNn/XepefXNmsvJlGfgvYq//w
	 8+kqUjNkDgXcPyABynYfbORaRnmG+qXC0EqElS8W9lwOixB37mTcPMAITMdRXxClauRXN
	 P0ymdT7NBjXAwxnViBnAVKBc23rYLBb8Ooj3j2jvY4iBZ+Xnh+Ry0OX8WM6Jp5lgVizIB
	 g9pbWkCdIswqb8F8GnMMlq14bnxkAtqUbQQSk3mZeoj7ZYB0VUBKyQDi/UwY0Hb1nKDqn
	 DmV7PJQKfuPojUUn7xhYy8gpllmOlbGrWOIR0C2pDzZcMZTzXqRDJgqluqo1Hy2ALQA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795908778;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T1xIv2JvJHSjn/Wbp7SoMdiDchH3CFzXJcVJyxGrYIM=;
	b=0Bj4iLXF1nKwSKF2u6yQ0vBGqZcekwrMMunZS/5lUoJMD/p0ZaS5FtQaKrYwIrp+2UkR
	 07ucZqk1Ifp/hkf/dp9ky/1OmyvOh8ykQfHanlG8SN4EJfeW6MD8ccfS7DNv9uxsZbjG5
	 HAWgJmkm4sZ1u96bfw5cJmM5Z5t1GoyZWZ5TOc/gdYk2Ri4Jn7DM+qAqdhLbVernOEnTg
	 wjHSq/SZMxYD2Og/0plErdpq/cU1irz0nj82SVJPM+TZGh9tRi/qgaUGbVtTGSfMyTvKN
	 NLuRMS88ogI/6axydI9W/JW7xIAoOs95ScRTGV930frkpUqmDjUXBeg0QMiC9deqgKg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CE2481F00899;
	Sat, 28 Nov 2026 23:32:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795908778;
	bh=T1xIv2JvJHSjn/Wbp7SoMdiDchH3CFzXJcVJyxGrYIM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Tng1Fv+WGP6JkrUByDAynMLBBDsVB7I9geeUV46ZVfZoAJDGgA/pGal1hs/Yqtb5u
	 NOqj21ktSaYwwgBb36npDF+zFRZKoo8lGfqpQ7vDtVhKF5LvhTgTf7BuR8NgEPu7tx
	 l8vxS30UFpfDVKHX2uwAZmQGpQrQ8Xu876rQyFfu0pjZwSUSPvuDmjU2dY+NxLVLnf
	 HwQIKClHbes7uXE1cH7NOHj1YEOrTXncutpbWm8D8J/z4a/5SpyzIYkXSgpui70/I8
	 vJ3/tI3Vl8N0mGnKB9lV8KnwHfasxI9WSHhAkzVce0RVrCXG9zuAAA5y995iWfMKCy
	 KmcsZs70PRKmQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B2794E2B8;
	Sat, 28 Nov 2026 23:32:56 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 17:32:56 -0600
Subject: [PATCH v2 2/4] dt-bindings: arm: sunxi: Add KickPi K5C
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261128-k5c-dt-v1-v2-2-eac2647049cd@gmail.com>
References: <20261128-k5c-dt-v1-v2-0-eac2647049cd@gmail.com>
In-Reply-To: <20261128-k5c-dt-v1-v2-0-eac2647049cd@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paul Kocialkowski <paulk@sys-base.io>, 
 Rajan Yadav <rajanyadav0307@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795908775; l=1206;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=URv5cj4OXEjTgq7mQVOobiIz+ANbpqloXfreM/pbqHs=;
 b=64MjMjUO7oZ+EvwtdmkupIUDipCdal91Ier8pWg11eIy+82cKChwRGbXwUUlPMmrKWtLdA4ZN
 SOuiSy+BFB9AwQIkjTaaCIrjXKEVwdhB2lMaXCL9n0NpsqRdOP8tw8W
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Rajan Yadav <rajanyadav0307@gmail.com>

KickPi K5C is a Single Board Computer with Allwinner A133 SoC.
Add its compatible.

Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
---
Changes in v2:
- rebased on next-20261127
- moved AI note from commit message below "---" line

Anthropic's Claude Code (Opus 5.5) added the 5 YAML lines in v1.
For v2 it rebased the patch onto next-20261127 and ran checkpatch,
dt_binding_check and dtbs_check.
I reviewed the code line by line, ensuring correctness and purpose
of change.
---
 Documentation/devicetree/bindings/arm/sunxi.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documentation/devicetree/bindings/arm/sunxi.yaml
index 7da84e2de748..b21205f327ff 100644
--- a/Documentation/devicetree/bindings/arm/sunxi.yaml
+++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
@@ -405,6 +405,11 @@ properties:
           - const: jesurun,q5
           - const: allwinner,sun4i-a10
 
+      - description: KickPi K5C
+        items:
+          - const: kickpi,k5c
+          - const: allwinner,sun50i-a133
+
       - description: Lamobo R1
         items:
           - const: lamobo,lamobo-r1

-- 
2.34.1



