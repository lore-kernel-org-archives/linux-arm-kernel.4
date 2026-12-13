Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D5D606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 21:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DST9uS1U;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMHDB6fi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MYpv5TGgyOsFDeWiuTDaGaZOqEo0DUrH2L7jzN01wh0=; b=DST9uS1UcRvf12SiQGlu+SyGoh
	j0Ifm/Yehvi1fqe5sZB7JYu9KJ6Lq4V51MuCrmoCn5nECL9MR888wymZl+0b6QlVUX2Fc7Jpua1nJ
	ShR5d20fW8HYchVqz6lQI9jal0FKKKcVZmKUxg8ZefjTGvSI2u5ntwzxemaJ9jD9bpHyWo8u2eMqA
	XAhwjSpZWZGREro+jxDLYV4gM76e8OOZTactB1zJEAFnMPzFkvx+hZiRcrjTy0sxjHpxQH0/D2+aZ
	hxTXmiCh4nHCz/uQr2jsO1BGO6cSDgewtQzERd8k1mWDcSWIjO8tmSdXc+Lp7vXdvMpLqdGNomKe2
	aLUnY7vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcrMs-00000005lyO-3bgk;
	Sun, 13 Dec 2026 21:44:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcrMr-00000005lxm-1HfI
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 21:44:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 908E844676;
	Sun, 13 Dec 2026 21:44:28 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797198268;
	b=oyTWEScJLmk4PTruTm0JEziZVDiGPcS9YcVoc1ZuXTUym8YS2WRQC4W9spLy88N527S7
	 v3sACPeQfTyrFbIy2ATExRbBe62NlUJ4ZHe2xsQyEOCChbMWF2Sga08yT9SxX7ymGWIdD
	 6o47xl3kZ93YmktMLyF5hMtdmS9uScEzQCVr2UicEz3gfeJ5FOE9HKvY8lS/J62JJ8DzB
	 WbuQs05JwzmQiFGuHEf0JhcYkTU6TRs1MKRI/rvMh8bTrEKAb4PBY633pXrY+KQdYUjBX
	 thOqzvtUUSJb1TbyjKW+E3s8JHBxhRU7XWRMdTtQuuLKLBgAAFl4T8mfhnX6zJfFwog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797198268;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MYpv5TGgyOsFDeWiuTDaGaZOqEo0DUrH2L7jzN01wh0=;
	b=WM/Jv912IJfFJgflb8PjNdqHF/oN0DAO84gDwPvpD2oIpiQ7mP+v8j/DFnCaa0l2Vs3v
	 jqAcoLommyK4uQtYmCQTRpd6j4gbAIerz5GQ3fTanKPb79F6UJeGD6bbaBUPOUKFVTX/c
	 M0y+yWIt8fmeqFqoO1iUaMI4/sAW3+wGSTkLKjG5HO74a0yN8ObgDMjn8cUaY5xMqQlJU
	 YjQQ1jQ6cvND/Ap/emNEaI3PvU+FPAKwCVzc5P2szk9w/2TF/XfNc5T7wN3quNqBX1a2K
	 4BXoHa/lQ6xqJElEGWR9Z64SzE5phJBc0bS1jlzv4ijT+MT3+GlJS4o1gGqmGLGbS2g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CB85D1F01570;
	Sun, 13 Dec 2026 21:44:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198268;
	bh=MYpv5TGgyOsFDeWiuTDaGaZOqEo0DUrH2L7jzN01wh0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nMHDB6fiFPbz4TS6ORuOHirul3erpA01tJhDkX4Nxya6OUARH2mFRSs2fZ8jA/FMJ
	 HN3qw1yjovfNr4J9BDCfNgRx5ILS8WAiD5oOGLOCdde5r2v/vjJSZ5CdTt/FEUiB/S
	 UmPu5JHbYZoGliGVPSqjGFULj6S6QWPJwItJ0KIPJ0iRa0aqXZv/TJ3lMWXlo++hgu
	 EPlJpYezn+B0qMZLSD5o+yTo31FlFhx3R22RU0t5Loe8BcMrm3xhW11g7d+cWdjPg0
	 Ajc5D/sS6ifSmLSA6dFpyvY42uzQtQjCc9ICbe+aEeNaVaw2yz6aMYDP6mJEi41Ah5
	 Z3g7p46wbhmrQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 560B953700;
	Sun, 13 Dec 2026 21:44:27 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 15:44:27 -0600
Subject: [PATCH v4 2/4] dt-bindings: arm: sunxi: Add KickPi K5C
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-k5c-dt-v1-v4-2-9405dbdd8940@gmail.com>
References: <20261213-k5c-dt-v1-v4-0-9405dbdd8940@gmail.com>
In-Reply-To: <20261213-k5c-dt-v1-v4-0-9405dbdd8940@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797198265; l=1256;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=8+i000xKkmdHuhoV6powKHt85MIZMKnSCljp1kPyoWg=;
 b=FaDJy0PWjWKKfkb77u/emWQfcAA6r4RIvNHLWw4+4V6VXU6DR2zPnkt1l4UyCI0vV6am753Op
 +NdLS8GTK7QCpykLmpvxvMkVqK0/B1rL3LxR9vapWQb4mHhwNOj23d/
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Rajan Yadav <rajanyadav0307@gmail.com>

KickPi K5C is a Single Board Computer with Allwinner A133 SoC.
Add its compatible.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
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
index 28437c47ac01..01a21df69b6e 100644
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



