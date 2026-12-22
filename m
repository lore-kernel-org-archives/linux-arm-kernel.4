Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CBF4606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 09:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X5BZ+zNd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuseFRMA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:References:In-Reply-To:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ynKso/1a7hXDnH5RxmiYxpXz9DPYb6psNl+pJA6OBeU=; b=X5BZ+zNd2qivETO+wsGkbbZ2zM
	+P01zizRjF9GxxlAR4Kt7c8f/KeXpVWOxHvc544N3x/T1VqLHIVgW6tyoMhFFkjepnITsx68dlvaS
	dz5glFwzYyL/78dzPJKBIcV990V8/nK4UmI14sCqE2xXFLHNpJSscDdGg45md4kfjXt9EMy3FZGvx
	nQ2S5/rutMADKrj5Dt52nXo/W8RPgJbq4XHESOiWsywpmRXF/+i4Bcu2rJBMNnWKEr4m5IgQDnpf2
	WxHLUllvJoWQ+3G5gbe0RcwU3Rn3/L141rZobugnS52semEDhWJwz+oQXYOQBT45ishYg2BamPOlZ
	BKBnVAMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvr2-0000000AC8e-0kYz;
	Tue, 22 Dec 2026 09:08:20 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvqU-0000000ABpP-3oZe;
	Tue, 22 Dec 2026 09:07:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5C20160DEA;
	Tue, 22 Dec 2026 09:07:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797930466;
	b=nJ3F+/VQk+WndWqwWWldErY107XMRNFjtLs02fVPqH6seQQrenAVzwICt5TmI502w3y7
	 pu/SQgowr1Lo18oiwQ/J9/H+hiYDNgkociKe9lgD3qkZMiQqjetebv8GQDZQoPDLcAnAX
	 AxbroRNXolshGYuzHsBQSTF4QSt6LFrDPU1tOPQ0VpEekJbLlynss5OAJsDg+yY4s2020
	 TouImpmmuhx9QwaOWZWhEW/VmsO0jxtATg2GX/HPodqbhP7NIE0RUkwXyaXxzLkbsI6WY
	 PvroVEw4w1ubJ8cKbSM+grj6Sh9Drn3SCUB3h9OibQ6+nfn8s+8wfxsBfOyk99apHJA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797930466;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:In-Reply-To:References:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ynKso/1a7hXDnH5RxmiYxpXz9DPYb6psNl+pJA6OBeU=;
	b=0NVmAuoqKCRnfyPzYNtBfG6tTC6xT9GFEKOdpsmC5JE6WVrkwrZREw53wmUhiGZVy5S5
	 XL3PJOGkFOOs5nQZD9whsvO8cvHC93fmivVjiVJnZUxgmWUHQr7VeQ+13zxKCR3i1p1z7
	 yIexmDupmU88cS+BP2KZDy8MIqXNdBJ40kLEsWzpCGD4G4cTbECeoMbD2ksAGHWCbkj/U
	 NiDS57HNc4/GtnPuYbJYRwqmtddLa3dO3Z/7onAxn0ZcyKdqZoU/yZdw318Ir0AyJ62+l
	 e2b3ZQIxC9beEVC39TFXmpFaWqETl9j0udprqo30pOne96IajBK7OpEgY7mxFl0U2Tg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 948951F000D9;
	Tue, 22 Dec 2026 09:07:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930466;
	bh=ynKso/1a7hXDnH5RxmiYxpXz9DPYb6psNl+pJA6OBeU=;
	h=From:Date:Subject:In-Reply-To:References:To:Cc:Reply-To;
	b=OuseFRMAjrJhIz5xCMVbUlK4zh708UIw0Hby+QEs2YmaGbZ9YlLsRJYK4r6wm12kr
	 vwhaS0Og1lHOn2gEc/pYnCqb+z3CMmKqQej5fuUR4TGI/PCVyrHAwYRzvht2Uz7FZT
	 CiJ9q8bluFHVm0ODJr0a9afGnmmTGaugB5pXqRrMPmxU4edQeR47QAjAQWK0aG7XCj
	 r9YPsnpi94ZpH1meowed3hZ3RcgFXs531RHm6h5+v2OlojgrATtk5KpBu9yfvFHtev
	 jux5ZFMt7swTLkWBNOR8F4ZmS01bsK7qWqXkjbSK4dUtlkSI0Q3rIkv/0+XdrOPhr+
	 4LINxTERQdcVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 20DF1566C5;
	Tue, 22 Dec 2026 09:07:45 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 09:07:45 +0000
Subject: [PATCH v2] dt-bindings: reset: amlogic,meson-reset: Add SC2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-sc2-reset-v2-1-e9f9bf2457d6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAOA9KmsC/22OzQ6CMBAGX4X07Bpa+RFPvofh0C4L1Egx3Uowh
 HeXokePs5nMt4tg8pZYXJJFeJos29FtoA6JwF67jsA2GwuVqkIqWQGjAk9MAVA3ssAcTVq0YvO
 fnlo7761b/WV+mTthiIFoGM0ExmuHfTzFlMnA0Rzg1y+j1lsOo3/vP00y5v7NTxJSKLNMVtVJY
 X7Or92g7eOI4yDqdV0/uLbbltsAAAA=
X-Change-ID: 20261219-sc2-reset-cad16c5cb06f
In-Reply-To: <20261219-sc2-reset-v1-0-74419932c585@gmail.com>
References: <20261219-sc2-reset-v1-0-74419932c585@gmail.com>
To: Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930465; l=2185;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=VJkIKLQ/l9w3RA9TWD4Bft8fh7IQc3fVWGYzgZ1BZ08=;
 b=jxqk/6Jq+ZC9qsuZNXD8FohE/JUOU9YWVjlLRmL7VLnx6beGwE1e+OuHYWdSy5u5S10JIAUG3
 eGRErjxD6mHCQOPgvJqQ5ofJrvL/Da17yxd6QyJdu9UUZ0zPU3WMvL5
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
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
Reply-To: msingh2127@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mayank Raut <msingh2127@gmail.com>

The SC2 reset controller shares the S4 register layout and numbering
for common reset lines. Use amlogic,meson-s4-reset as a fallback, as
on A4 and A5, so the existing S4 driver can bind without changes.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
Testing: Booted the combined SC2 series on next-20261217 on a Jio
JMSC200A. Unused clock and power domain shutdown were disabled.
The reset controller bound using the S4 fallback. USB gadget
networking worked. Individual reset lines were not tested.

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
review, builds, hardware tests and drafting the submission.
---
Changes in v2:
- Use amlogic,sc2-reset with amlogic,meson-s4-reset as fallback.
- Drop the driver patch; the existing S4 match is sufficient.
- Link to v1: https://lore.kernel.org/r/20261219-sc2-reset-v1-0-74419932c585@gmail.com

To: Philipp Zabel <p.zabel@pengutronix.de>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Kevin Hilman <khilman@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-amlogic@lists.infradead.org
---
 Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml b/Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml
index 150e95c0d9be..572e93040e80 100644
--- a/Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml
+++ b/Documentation/devicetree/bindings/reset/amlogic,meson-reset.yaml
@@ -25,6 +25,7 @@ properties:
           - enum:
               - amlogic,a4-reset
               - amlogic,a5-reset
+              - amlogic,sc2-reset
           - const: amlogic,meson-s4-reset
 
   reg:

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261219-sc2-reset-cad16c5cb06f

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>



