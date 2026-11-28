Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FFD1606A339
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 23:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2TrwRKFr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLXJMq/D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zDhyJjcKPLTtb+taByALbKAiSZsC7um6gJqL2LcFhg4=; b=2TrwRKFr/LKWz2z9bNYdXY2o8R
	hfKr9boGDd93keROZZXtW7tg7UUSNVFHnti2c0sp5J9CbbI+en+fw8BwXf5JLrZMZsge2t7K3I0fd
	XwEL2rqiC0S0W7HcjgsAOPCi/uHmmxPh/7mZZH3/yXs9jeeVWi0Z3YYF6WcdGix/JptWs4f58fYl2
	UsEQf8fB+CSgFz//stq9JuwsLnKlaEbu1bT6MFWT7ex+XMfpLNpQeHHJwyvYaZQmZurz0a593hIZl
	zccSFnd1bbLXHe4S90rJx7ZnClrgcG20Ij9/8JUy+6DivKWyvcQB8mt67x06sLFgIw4ZUBzUQkEht
	Gheg2Wgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXRuc-00000001JMz-3Qtn;
	Sat, 28 Nov 2026 23:32:58 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXRub-00000001JMj-42Mh
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 23:32:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6C61B43480;
	Sat, 28 Nov 2026 23:32:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795908777;
	b=L0tITPvYkAz7n5WemhsBJyKa4YNO85ZkA2LOi7Qqan+TRbkfNTALIe43bl3n5eZIJuGW
	 nO1fUDY4OXLsn18atFHU+YPi4B2aqddHi03geS7VlCGkcLcz2+q579jFHrCnMnP006ZuU
	 tJV4VKen/+/4ycet680xWmZOL6DOyH0k0TpU3jrGK/ggyfVUuvkiRXGWHo9JighS9ovoW
	 t6tQOmrxB4qGnWscYD/nMKXW+RQubqWpSvrz6wXSo/TG57buXxzE4yO1N2kermSXSScMz
	 KW3csPSgeP8hTDAaIHel8DA2/SZl+J8PsYRdVIeSplUSi1I2csDuWjZXaNGuOH25jig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795908777;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zDhyJjcKPLTtb+taByALbKAiSZsC7um6gJqL2LcFhg4=;
	b=DQ8AcCasNdB5UniWaJnlco5PZKOM9e+mZr3DkF0PgELxS6fsHt2TcePz2CFoLWUsjDKs
	 wEw9Z+GCq9ug/K9mCA4D35T7NuktSwk3fuRqFv0tP3yw+TP205dVhnbd3bAn9hRCec+Kx
	 eTUEnAL6tGVlp/YnZCH01vLhS5Xl0ym8zL7fHzAcw6G8lVCaA3H/7Ltg4ezsa+YEG+Bol
	 s131TjjS7d0lPt5VPij/cyq/N6ywr+0NOOYAq56QgUh4PYscS9J443CE1AMODoR1RolKC
	 ekp0tmBEgy2OxXVyBh03Z3lRPBlEt9IkTw56vB8hTwrNYw+JmGGQrM8N7JeV32p7YKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B128B1F000C1;
	Sat, 28 Nov 2026 23:32:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795908777;
	bh=zDhyJjcKPLTtb+taByALbKAiSZsC7um6gJqL2LcFhg4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fLXJMq/D/DT1T7EbY+uhN3i904HL11xxsucfNpCYSOBDmyp6jlmAdXlOp0Z1c0g94
	 rIzJvqppp+QwD6GqmiReu8ZycPHMmPpf/JD+Y+c0z9s6XmDRjqw3ayfdUa19geFqMp
	 w5hgsx1vSJWO7Xlgu1J08v5wRKNNOyirsAz0yrdoyyvFjYL3GOKGZYHsDuP4dEqIVW
	 aJtAl8HD5uIttot5QAAtXCFVgGA9fJGSrGEMiO+7XdoPgnHXtrYU4iPccN/KLQMKOv
	 qPESWuzuJb/2r3dIVH80JbUxkAwBAdkQ29BTh6Xks4cOzS/b7NJMdWJCONmoBRglHE
	 o+7wMFg2n4HCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 38F3A4E2B0;
	Sat, 28 Nov 2026 23:32:56 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 17:32:55 -0600
Subject: [PATCH v2 1/4] dt-bindings: vendor-prefixes: Add KickPi
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261128-k5c-dt-v1-v2-1-eac2647049cd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795908775; l=1315;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=qtduEcF5xcdlysL8TIQkwsicdt+h8xLmoRokkC9Xer4=;
 b=LffeeveS9vTabFdLmJdqcsBpMxfVMUdHe1lXkrO2a/7VtnvjmZj11fypBZaYytA3W/RftBnFg
 su7FtyrvIELDIJ9db2EbxmhHK+eE9xNIF2F/jLmei1ZRagL3xMxWvkC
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

KickPi K5C with Allwinner A133 SoC is made by
Shenzhen Kickpi Digital Technology Co., Ltd.
Add a vendor prefix for them.

Link: https://www.kickpi.com/
Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
---
Changes in v2:
- rebased on next-20261127
- moved AI note from commit message below "---" line
- the trademark sentence dropped
- the subject shortened

Anthropic's Claude Code (Opus 5.5) added the 2 YAML lines in v1.
For v2 it rebased the patch onto next-20261127 and ran checkpatch,
dt_binding_check and dtbs_check.
I reviewed the code line by line, ensuring correctness and purpose
of change.
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index d307d3f6294f..8dac6e3b7e85 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -927,6 +927,8 @@ patternProperties:
     description: Keymile GmbH
   "^khadas,.*":
     description: Khadas
+  "^kickpi,.*":
+    description: Shenzhen Kickpi Digital Technology Co., Ltd.
   "^kiebackpeter,.*":
     description: Kieback & Peter GmbH
   "^kieweg,.*":

-- 
2.34.1



