Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3087606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 02:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i4N9jcFp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEtkJgZz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MYpv5TGgyOsFDeWiuTDaGaZOqEo0DUrH2L7jzN01wh0=; b=i4N9jcFpCLJYcIHJpWiO64tUSc
	3d344zqTOPAHkPneCgP+JhfeKTOxuypE8n5d/4suzWZh68TrheYqs2giXjUulJGfo7FQwMvd0OADa
	Z4N+fiWa6tqiabl4+Brk5Y9CJkUmV4kP3Zka9hvCmd73TpleJHGzNk8fxw5lGfgZvCR1uuUufnwNF
	NO8CnhzRHN1Y2+XOJM12fjLT36QAFxF7i3nt+i6nGmY4IWhDTKxlMDPJ4VvBRaFK1lqUa6hm5pf6O
	SULjXeV2vKnIz7Xa9Qf4YDsN50Ms8g31gh7U3qxg3nP+J0SHet4vHVkzEP0zqsMjnS5U0rPqqg7Ai
	34/qSXDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaknt-00000007xpP-1VxP;
	Tue, 08 Dec 2026 02:19:41 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaknr-00000007xod-2BS5
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 02:19:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EF90D60E6D;
	Tue,  8 Dec 2026 02:19:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796696378;
	b=bGdg0ZUh5+DVT/jD5rUYFfC41frYGb5Ey+E0y8IpvxJX4iR/mAl8+Pn50cRgi8HGPQ9n
	 8jGOniShQKhCX2sdSFJ6P7iwGOuIhrMn9cP9KeDHhZ7CdGj0WMUu+4mQoVuHuhnf/ZSFw
	 5qsG3mKOI8ygO8Sp1n8wHvcBoA5UrgM7QE4fAq5ZBEs9L6bLv38g3ltRHRAaEJA8cGZ9g
	 Nu/qpncQB9M4/yKI2Gf5QSlR7+eBKXJBe/ToPLFQq9Tu/2dFijqMycrIK6hoauOXgaCwR
	 a88/+3aJyBTzHT86HKDWOqcCSgCQio7Bu3aV15/H66os7qNu9HW5vc6ZRaplkUdclSw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796696378;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MYpv5TGgyOsFDeWiuTDaGaZOqEo0DUrH2L7jzN01wh0=;
	b=pOs30ktwAXTUOtR6d0lw/DDqrR65bA4ALjdncfrbmTcn/rhRRzDmqYE1BtwehjSn4NAr
	 S090m7wuTfREqOSCJI2sw7C+Z/vNO6oa+Z3OaCRJAwKnWgiHhmmwVUMTGatB4JLZ7emMY
	 jIS2cPTeWaW1obwP/ly//jSw836DvBciJ4nvBB4sT3ci5n4//BpIbBAVQtQiX/9Y8/mdn
	 EgHDIFAtokqbTMDe9cfCUwcY3z3/SjE6CvoWUZ8LY6smaYLceVXlw7OC60mCryPgWwvOF
	 XFEWXD8M31rnTpSigKcJC7LsC7G3E+slg50dWjkC8wtPxj8pdx2TPV69lKtdtlmGNhA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C27711F00A06;
	Tue,  8 Dec 2026 02:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696378;
	bh=MYpv5TGgyOsFDeWiuTDaGaZOqEo0DUrH2L7jzN01wh0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kEtkJgZzoiAO4xdYsppzoN5i/0iHKl55QvWz2GZuBqrnGAXe9w4KmxmI2bKEd0WaV
	 f42b+NBppcoJvzXkvrLGgBQkxZgS2HAzpjaq3Njqr8zSL4yN53kllyATOAjFJA/iCQ
	 dWBWG2ZxHRDSDl4dmWFHI2NLnTLAxFuIJmR1arZg+3sWbBW3658gcYaFQktNiajgA+
	 fnpXIcF4+UkaMdtrMem1Vat1ZSH2Ug0TJcwwtYJYzIHbqaasDQkvPTYvYhplGhdUwB
	 s1rmFUv4MYRYlYKsynoeEldsuCPuC/FINSHQ7l95gB4piKZp4Ph5SEtKnvhD3Vm0kj
	 N3oVJ8Q3fOd3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4C5BB510B7;
	Tue,  8 Dec 2026 02:19:37 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 20:19:37 -0600
Subject: [PATCH v3 2/4] dt-bindings: arm: sunxi: Add KickPi K5C
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-k5c-dt-v1-v3-2-e133fc771748@gmail.com>
References: <20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com>
In-Reply-To: <20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796696376; l=1256;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=8+i000xKkmdHuhoV6powKHt85MIZMKnSCljp1kPyoWg=;
 b=SFc9XmdxNyp8/j0QfMQ4teHP0mKNaoY0BQw9i5RNrsBQhmN5cXjdpVtPPZ1xkSo4x89O4pMwF
 rRFX5KDiX8TAhNcbIpxZv6Qonzsmhc0xwwEI+brhrrh9V/5+IazPHxB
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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



