Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE2A1606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 08:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XqBqvZG6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZicGu25z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GnoK2uz288NOva/98QQTjDILOnjayyXcPdLj9f3QxeM=; b=XqBqvZG6g0kRRO4kfxjioD/mhn
	cX6c6I9R2V92sBfJV08Ykv7ZVrdNjy+8WQyq65yGxF1pd2LTV7gKIQIFNCmDwGE2PYG2Rt5vjBhch
	8BhYKa3FLwhFWZkfukMsuEFKjXp+LbGxjP+8sGjwC45F/+U04oMLTFD+NaSnL9vYyBGGJn7dYW/Ke
	C88GdUZswRjGEkZYyOeLpGoWq/pPJCHdjeiADPqwfu3bT4l7IeG+N0UIBFh29JJMWZ0p5VIugJ+Gb
	Xb8P00jOezkCmEZRio50yzW59liFocLa6ugf/tYIEkCU5fZnyxf9Wnoy1zIk6NTBf8NrMd3VshBUq
	9mNQzlng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeT2R-00000001Y4s-3U42;
	Fri, 18 Dec 2026 08:10:03 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeT2N-00000001Y1s-3mz5;
	Fri, 18 Dec 2026 08:10:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 65BC840182;
	Fri, 18 Dec 2026 08:09:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797581399;
	b=Zghocmc33qNI7AwAtOsv/UNGisAS0dQXEoTwKfsLIqZogAFE8c+/9DpB6/5ft+6/Tzzz
	 QILkdsnao2Z/7Bh1rahOMcmKnTfMMa6hPp6ICf/mCxdkySbgDZHaLow879jlNg4HbpDJn
	 4Mp6vuo30A09rh4FHi9wlC9hLY2PdNdcFUP16k2nduM2FHGaVHdzyHlwhN8+z/qvHpp0D
	 +P51uWaIgwmU5x/+XIrZD58Qp5fmM6WBVXD2JWdc43x8AZ2xiycH9daK0pPumR0xqttHl
	 TV6Uk2bipeF8DPshbSwr4mPIsMGlWs/YFrifdRPqFakmlMIgEO1Yy6exRvhhPvuN9uw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797581399;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GnoK2uz288NOva/98QQTjDILOnjayyXcPdLj9f3QxeM=;
	b=rsHlSkZbQWgkdtCJIMS6OHsh6ZVdG7OFcpxp+Mn1Dodz30MDdWI2S1XeyiKAkLAR2ZUW
	 jKfLYaaJ1DFVNQ6Rmk3DIpcyLTtRodrEGlqxpPblo4F74D7w2emxhUvYG4DlxAFQrZ6jH
	 7jeN35bPdm/Do2lEPHvwjoSr0X4XgH3R8g7TtCz06a1hoZBM6FE3zIu+huUoYiUIxIThM
	 P6qjeNM4Sop4egdDDXqPEJQV+ih/EOSxFDv9TCmUkamhc6kIS95mmVbt4PQAZ07mwF2ZG
	 V0fRw/9NLczyqasbRWyDuLx+aZdTjuXKu0+ZZNdEe5FpM5UtN8PANdLayrjPu81twJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AC73D1F000E4;
	Fri, 18 Dec 2026 08:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581399;
	bh=GnoK2uz288NOva/98QQTjDILOnjayyXcPdLj9f3QxeM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZicGu25zW4tElui4UGuPf0BitVLcYYzYZoEOIA+TjGDY4UwbRQZRPu7LXL/qNYyQC
	 dBRei9x/t7gT0PZ3YBUIW12+SP+0nJB/X12r6XX5YlXoEd65tzf85FZ3sg8pbXiOMs
	 8p36a/j84ALbargxgfWiqVWGnLU9+wHMvW3XT1Q/dLyvAwTMR9VcM4D1mvO8prZKo6
	 3pVLGEvz31uN/5JNrdy0ZXzuAlStCY9Ix9r/nZR+2b+UtJLGy0ntcIAuqjFHID+3Lq
	 2QeIJV4Bg1k9xmJrdEM4pwNLeE/AikBANnQW4uzPvULj6WLc3QazSn+TGfF2eOVhq/
	 x8FeYqfY/ARHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3D49D4967F;
	Fri, 18 Dec 2026 08:09:58 +0000 (UTC)
From: Ao Xu via B4 Relay <devnull+ao.xu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 08:09:54 +0000
Subject: [PATCH 1/5] dt-bindings: display: meson-vpu: allow RDMA interrupt
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-meson-rdma-v1-1-274311e2dcf7@amlogic.com>
References: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
In-Reply-To: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Ao Xu <ao.xu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797581396; l=1465;
 i=ao.xu@amlogic.com; s=20261218; h=from:subject:message-id;
 bh=+2LoB5LUnbi4MzZhRHp8I0NprjD9eIoOnf1aLW0y+PA=;
 b=5sTSeDprLoXeptG7P7dswj8QH3vKXEXNl99NG1OLJsE9dH0oD04YfpHJVNuHu9TZaWl7vwpVN
 Iy4Rjb6rCdbDlFvBQPO/yW0gtSxPEFROfMuEKiP02y9NMU9TT5yUJCR
X-Developer-Key: i=ao.xu@amlogic.com; a=ed25519;
 pk=duGfCOpxaKU6Z7ie8DKxuMHm87VSiFTXpNSxnh6xZbQ=
X-Endpoint-Received: by B4 Relay for ao.xu@amlogic.com/20261218 with
 auth_id=1920
X-Original-From: Ao Xu <ao.xu@amlogic.com>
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
Reply-To: ao.xu@amlogic.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ao Xu <ao.xu@amlogic.com>

The Amlogic VPU embeds a Register DMA (RDMA) that can replay register
writes on VSYNC events. On GX and G12 SoCs, the RDMA completion
interrupt is a separate GIC SPI (SPI 89) in addition to the existing
VENC VSYNC interrupt (SPI 3).

The current binding restricts the VPU node to a single interrupt.
Relax the constraint to allow one or two interrupts, with the second
being the RDMA interrupt, and add interrupt-names so thedriver can
look up the RDMA interrupt by name. Existing DTS files that only
specify the VSYNC interrupt remain valid.

Signed-off-by: Ao Xu <ao.xu@amlogic.com>
---
 .../devicetree/bindings/display/amlogic,meson-vpu.yaml        | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
index 3ae45db85ea7..808b00dbe226 100644
--- a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
+++ b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
@@ -75,7 +75,16 @@ properties:
       - const: hhi
 
   interrupts:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: VENC VSYNC interrupt
+      - description: RDMA interrupt
+
+  interrupt-names:
+    minItems: 1
+    items:
+      - const: vsync
+      - const: rdma
 
   amlogic,canvas:
     description: should point to a canvas provider node

-- 
2.53.0



