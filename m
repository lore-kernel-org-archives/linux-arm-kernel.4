Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED3E606A332
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 12:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WfgWlsZP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OkdphRrm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JGrf7JFmwyxJ3dg9NHa5/hlH0w7o1LLEdyEqapRgcvk=; b=WfgWlsZPaIH/tN
	cDftAxdYNFHE4rYErgasuIFF2n6mhzHfCnP7eDQkFmqh2iLKif03iwU3r6tg1xjiCjEIGQMxzlhyL
	B8Ox74srH9RThwSgfgoUJbSV7idgJGG3Q/mFpeUNX3Q4W4IA9aJRMLRuAnK76fVi+277XZM3uhFDI
	mwAFLldyP+7ggZ23Ip1Nqh2udiiLtidcFsQOiMQLvBz568omRzURP5vo+dRuQAXuZazlJAgnwNhKh
	vhbX/QdrAWWg+dyLjj0to9DLrKo9PRPaJ/tzOojWUX4yt0uI9Dn871rcvmrrU2zfMIsmQBHDtLe+t
	/q5f2otRnZE66iySPi7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcHG-00000007yFg-3PEs;
	Mon, 21 Dec 2026 12:14:06 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcGx-00000007y7l-1j7F;
	Mon, 21 Dec 2026 12:13:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1B3E644EB7;
	Mon, 21 Dec 2026 12:13:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797855226;
	b=AZNzEFPJbRhJGPkLQTHpQ3w2dnY6IepkePDASDTBCsPTFoBoRv2d6d/JaUhR4SizRbHn
	 g4+qMpEjozC4OiCKHSc99ARXWFKEoq+m4LyjtFO783G4Ah8vN8Grn6IhfIn2TcMhkMLND
	 6PKv5C1rGB/4xqxsOi4QHrpL/2McYOiqE7z9SqkCsC72E7LnzlKW5NCEzKCPpbkS2fG2n
	 BUYRs9tR/VkQynaWEAkalBuYp/bYs0DieJ0BOCMrZs+Jtia8yRn6TEHs09v57d1jFjd3I
	 cupbct/ZcCII03hgpB1JmqgnwIEJ1xGrMUcLJJNziOpi5pOHynLMcH5WY1RixEbLYtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797855226;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=JGrf7JFmwyxJ3dg9NHa5/hlH0w7o1LLEdyEqapRgcvk=;
	b=O8AXpri9GIckCLHWNjLsmqPIKYPH4+eOzzjmITXlNKAA/Td13XFCyOuotWaGM5z+rKw1
	 8t01DI9Zzn6jHgwTsj7nPgecFl+Id4wJwWGNrFl/vxgLlCDRi8o16t8PPjYpq8HDc9Fa4
	 BLNq5X0bjKz/BuQmXFRSnHEKa984yJDO801EE7m2LRBpOP8YVfkQ+XHbcsGZ8IYkqVoHc
	 HHS9veyH8iXHrq4h7LcSMPfoGTY1mP6SVbR42AvVYxjZVnvfogaklMXVd0ojl8m+ITGT4
	 iDYsLGQB1+3NQ78iGNAhDlvxTJYcbXGFPCx5H6Wk8MtCR+YKyNucMJQWgZHjuzOTABg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AD2D01F008B3;
	Mon, 21 Dec 2026 12:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797855226;
	bh=JGrf7JFmwyxJ3dg9NHa5/hlH0w7o1LLEdyEqapRgcvk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OkdphRrmy1xqUExUWsXLdAH+U1A7y5qTKbXHs4RYImWGuqvOnPOCfrStM54wigdWz
	 jl8/Z0HiJ5DcXnphO7JzmifhdqbEYYew0Ps7TRnzQ510CSvG34RdNxXhRH/if0sB2z
	 DBuEEs9Ot1ORylJhOoS+yFNUZgT9md2RUiDlt9HonE99xVYlTURPUAL4qmywguX3kh
	 a6pWaCAzY42vtOmsFt1P41FgeZqvjjHZyTBRSS13oQRd6UDDZHZsxorg4/f2E8msqg
	 y4on/Y6mw76/rLaSxV1RmeFriIARIoFRZouZakBZiWr5ybdqZ3XAxVCUfdt9PufqQa
	 miERt/jwnW0jw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 359D256236;
	Mon, 21 Dec 2026 12:13:45 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Mon, 21 Dec 2026 12:13:37 +0000
Subject: [PATCH v2 4/5] dt-bindings: thermal: mediatek,thermal: Add MT6797
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-mt6797-thermal-support-v2-4-3ba853f2f264@protonmail.ch>
References: <20261221-mt6797-thermal-support-v2-0-3ba853f2f264@protonmail.ch>
In-Reply-To: <20261221-mt6797-thermal-support-v2-0-3ba853f2f264@protonmail.ch>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Henry Yen <henry.yen@mediatek.com>
Cc: Roman Vivchar <rva333@protonmail.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797855223; l=885;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=4BTHy/f39B/pyrHXHQFI4shBkDlGab3YCAYlcBm/tdk=;
 b=J2WjqYMShxlm0nWH73znMz3/Exsv0uaqcVJO4fMT0WGHNNG+tBhBJ6YRqCvnXZEapVDBX6vaU
 Hdkk6QrJZRiBgZAdLcqXfAPJNYLXLSigQukfiWPvIgdM81mQ1sSqAiB
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: bengris32@protonmail.ch
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roman Vivchar <rva333@protonmail.com>

Add a compatible string for the mt6797 SoC.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml b/Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml
index 7bd0955e6d04..9f85d37d925a 100644
--- a/Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml
@@ -24,6 +24,7 @@ properties:
       - enum:
           - mediatek,mt2701-thermal
           - mediatek,mt2712-thermal
+          - mediatek,mt6797-thermal
           - mediatek,mt7622-thermal
           - mediatek,mt7986-thermal
           - mediatek,mt8173-thermal

-- 
2.56.1



