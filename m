Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9719F606A697
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 18:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d1jQNrZr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nVjQo6zp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8v1SlkixduMXANsuh7OSipKe8y0qRIE45nWIzzfP9yc=; b=d1jQNrZrPSrp26mS3+mXOFQtWp
	7/RTtOa+H0A5SGUQ0ZjbtFo7Rdg8vzhYfNruwJBJlvGf7VzBJiMPggKdT6/AQlqmHYQgHJ6oC0ggm
	OthovJf0jSnpqo7WAd/+jV8V3JSy4VHjnzV/n9/UkibHCbtFKg0ASRlN3bKZcevzTIwe+68pc5fpp
	hJ6Mvjtj5onx7OV+M6gwlNSQdK7DAaYhU/KBMeZqGkqYRjME+YKY0MO142X8mUJB2Igza2RKSu1lm
	syPAubLb0XVW5vW0G5hlt9fsZx14MdaL5XgDUYTobGOqGcYxqVhR3rucif4onjjb73Liddel4PWCu
	1YcYZUXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoqY-0000000CVJI-3JpZ;
	Wed, 02 Dec 2026 18:14:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoqX-0000000CVIQ-0eAt;
	Wed, 02 Dec 2026 18:14:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3B23861332;
	Wed,  2 Dec 2026 18:14:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796235263;
	b=ojhfQkgF6iYACrH4xkNsNybl0xcTAMF553ib5QttUkBkNtSkgxUTW+MBNKcVywzZYxZl
	 PyyZWT7KXcjR5rwdSAeZXf2ikotqdLpRc+w4JIULcstIrAVQnk1e9YWqOHQtpTlSsBW63
	 RpW3wVcPOmeL6bJIfAAj1ozBI68c6ZlzlD5O8zzlrnCkZpGa/fIPab+FLaZiIreQKOPOd
	 B7pFsVn1KkHFeH5DGC/UREvu+VTOHWyq01qTJA9jujbZDA8GWmAJwGn1ha3LyW2QJh9ue
	 y2abJCcipDmnuPtogqzL12lIK77dIFny5lHtSetgMjYAx6VojKxj4qHckcwlOQ35B0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796235263;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8v1SlkixduMXANsuh7OSipKe8y0qRIE45nWIzzfP9yc=;
	b=ym2XckINOuBWa4yJ6n+baCWaxXnFG2UTTBO8EwW/jEtirnS4uRUK4zFW1x25Ei05ghoY
	 7UEiz1wNH3qkzucSJudK85S8XSZkaVyuRhlbKKm//gjJ8zKMPlgw7FqZRIkFrk4bKLUzs
	 JLw0u9fJIXrq1QpNQiEgSt9vTkBJcOucxXvEalR9nWZqlYsWBKasSWDsOGfqWaCp0Afoz
	 1twzZI1NvaE8iTxajNZ0lstm9edH9ShLKH8zg+0KaapM3z4tqRa/kVzLEVeaB1owLP2vx
	 0rgzy4YmJ1BPTnecKkF/0BxJbicLbN1riJ6LeX3AcTvsTs2W5FIgwHINh+ePJObVPUw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A0F8B1F000C1;
	Wed,  2 Dec 2026 18:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796235263;
	bh=8v1SlkixduMXANsuh7OSipKe8y0qRIE45nWIzzfP9yc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nVjQo6zpgy6QyGNSTa9VPVdRI6XKVlKyH3R2Ist1QDuFmz/2pEqgH0JjK+Toihir/
	 BFtUTFzSQQZcIQ/z9/eRlcemNOV+NMmoj3vW/oT0GY0G3B4DPxZTWGJpicAbkM9SdM
	 48I8M+g6pfxIWGfp/loTkJBc7c0jOmYIxomaGVzmkffxdGZG/vr4C32bPr4GXQMF9q
	 UYlVcqchllnaGD2vYkXm0/QlYxqduAF8zjMIyysId0lfobojyOvhmjg5akwkJQIgd8
	 aUev01hM0Uqw3i5tbSiPSxLXPvn1sbXrGe32tmeCq82hFnHOLfPSjeUk4QtkHCkIhV
	 J+BcWrNgVMjZw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2958B4F5AC;
	Wed,  2 Dec 2026 18:14:13 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Wed, 02 Dec 2026 20:11:46 +0200
Subject: [PATCH 1/3] dt-bindings: memory-controllers: mediatek,smi-larb:
 add mt6797
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-6797-smi-v1-1-993ac3c36b8e@protonmail.com>
References: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
In-Reply-To: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
To: Yong Wu <yong.wu@mediatek.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796235251; l=974;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=3EmKZic9dvhjqyZDaP6rNxdOHlg9BJCI3fFwV5DGWhQ=;
 b=Q/iForSTgwTzxemUmeB7NrQGGej3mcNsYzNiaZakTQrBIWnUtvakSHUS2Iexm3vyxDoDDw1La
 bqvCMQYGll5AxiNyi3SDYsuZu3uztq15746Z7lnsJw034oE7bvyHxhO
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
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
Reply-To: rva333@protonmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roman Vivchar <rva333@protonmail.com>

Add compatible string for the mt6797 SMI LARB that is compatible with
the mt8167.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
 .../devicetree/bindings/memory-controllers/mediatek,smi-larb.yaml     | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-larb.yaml b/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-larb.yaml
index 79ef73e52c5d..fbccb1bea277 100644
--- a/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-larb.yaml
+++ b/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-larb.yaml
@@ -31,6 +31,10 @@ properties:
           - mediatek,mt8192-smi-larb
           - mediatek,mt8195-smi-larb
 
+      - items:
+          - const: mediatek,mt6797-smi-larb
+          - const: mediatek,mt8167-smi-larb
+
       - description: for mt7623
         items:
           - const: mediatek,mt7623-smi-larb

-- 
2.56.1



