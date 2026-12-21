Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97F0606A332
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 09:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Muw6ttsf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5n7OkoT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pLkcyr/0qdDNBoy1yeE57Fvojcam3TCCH2y6clMB/KM=; b=Muw6ttsfqdKuaSuqgTWPnOrZPY
	dMF2ghWl5L8MNosC5vQOZXVlmkTs3vhktdg0xSiCdjl5wCu68AMZ95IxI+yhSDVHDZ0LQF6qipfjn
	sD4dpiiv8OMm7hLxvvQgh30/aLuJr+MG2Z4mNDPc+2tBg8+FmToQJrF3LtpHJSrwiaMnA4KH5V5jp
	VQ1FAp+rbbZu4eRlY40DCcsGIfXy/GnbsKbtwiHwzTu0i9YLu/ZWTdJFBNuqrFa7QuiCJ4HOeGn89
	nVovpsXPZS/fb8CFdxLDsS8Rjd4b3F+2H/1ye0eCxSCmOhmNluADzw8F1JZRGGJoAG5u5CZLgKxpq
	rY7DVM1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZqc-00000007e5a-2dc9;
	Mon, 21 Dec 2026 09:38:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZqb-00000007e5L-47xA;
	Mon, 21 Dec 2026 09:38:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 23E1A60A4E;
	Mon, 21 Dec 2026 09:38:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797845904;
	b=q1w5oqN8Xm7pTky3x9HpVMgRS+afzFM7MLwP7e6T7BACe9tmU2GIftj6sXANEpvIl104
	 TqLAM69mU/tLqUp1OjwcmuJGwiKBqYbnieu0SFSAAzMzhuZxPSk5wNxnY3hGrnjnJ2cw8
	 nPI1RcInxeJRzLkqha46+186kDYcWxklQAwoPdOY5atksHa7unjV9R1/OFHOaqTHOiOPw
	 iJD9jv1xXulTp+47mGzvthQ5uBYBvfjdiHWfl0gWJ6g2raDTUbuzS69c3jHvov6TifVEv
	 N1QR6SNXBshR/S/xEbpAVrNLDaO7N3biNGshSrq81ph2yXj36N/5sQmRX5fnat4MQvg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797845904;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pLkcyr/0qdDNBoy1yeE57Fvojcam3TCCH2y6clMB/KM=;
	b=X3j+scCxZ3WaFrUSYqL8Wpb25UJ+isfiC87/LA31ulgIxqVIxbUrnoORUOREvQRzHIeR
	 f3lYR32OQkNnZa2rjp6TQenU1Cbvv2dnhdBBDfUdWorpxdLShGBNWVb1ncynkiX590HY4
	 4psFKU3Icn0Im8jqRVaClnsmxE1SQ0pbz5qLIgKhL780MZxM5HHclQjU9O9nS2Md7QLEd
	 3tAA5Unj5yLt84scOUqAv7ydgMi0ygzZEYMyZeBWAJr5MjsXltvOnVf2/H6ipwctVvtKx
	 MdkP9isZ/bKIWKQ7vpmdqSjS8LsQgzfLtWTf/ZDpFuBZHIceqqXTFzRLFC+A+K5oPAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 519A21F000D9;
	Mon, 21 Dec 2026 09:38:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845904;
	bh=pLkcyr/0qdDNBoy1yeE57Fvojcam3TCCH2y6clMB/KM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=V5n7OkoTIpdKEoH2q4HDz93vw/iE5j6jmXp++nvksdPrHShiowEfnP/KUNwyhkUy1
	 f7Yv3Cn3R5AWh3D6uiX2TlkgzGhCcbqgLlarCEo6ZrapnPIYRs2MHnOIn74+rhd1eX
	 Ogm+zshR1olcAkrYStXO9tG0ZBclKxDIKw41O+R8D5klxSPpOE+VyKHs+k25JqPBLY
	 2NCXDcTqucdv9afcWT0UaE05K2mELcUQVFfotrU2lJEIzHPIm0dGYMruGqDbtxaavd
	 yFY355xKDYwG/a6LGbfIsF/4AtFkwmQI4mszY+x8jFPmRLn36wfHw2gEPWSvj8RIsI
	 3XKpsnD/z9v3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A38FE56148;
	Mon, 21 Dec 2026 09:38:23 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 09:38:20 +0000
Subject: [PATCH] dt-bindings: serial: amlogic,meson-uart: Add Amlogic SC2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-sc2-uart-v1-1-8e735643e1c2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAIvzKGsC/yWMQQ7CMAwEv1L5jCViCCC+gjg4rtuGQ0BxiipV/
 TsJPc5qdlYwzVEN7t0KWb/R4jtVcIcOZOI0Ksa+MtCRLo7IoQnhzLmg7083z15ESKDqn6xDXP6
 px3Nnm8NLpbR/MwKbYsicZGpTK4UzJl0K7nl3hW37AZ7+qKKTAAAA
X-Change-ID: 20261221-sc2-uart-5d385a5ccc2c
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797845902; l=1794;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=huqfURNs+2fqXcKXBNHOA/X13vwoYqZvcCPoDF7OoH8=;
 b=XL971UlDl9NvMYmecj0Yx0hRueo89Fpv+PUgAfuZVzOR3JuwWI79ftMbn8x5wjV1RKwbhXkd0
 0oUC0WcN8woAe7z78LanacL1rtEavrR2dG8iS6g8ZawVt/OOfa4453i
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mayank Raut <msingh2127@gmail.com>

The Amlogic SC2 (S905X4) UART supports the same divide-by-two mode
for the crystal clock as S4. Use amlogic,meson-s4-uart as the fallback
so the existing driver can select this mode for baud rate generation.

Link: https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/drivers/amlogic/uart/meson_uart.c#349
Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
The Amlogic SC2 (S905X4) is a sibling of the S4 (S905Y4/S805X2) with the
same peripheral register map for most blocks. Mainline has no SC2
support yet; this is part of a set of small series adding it, ending
with the SC2 SoC and Jio JMSC200A board device trees.

Testing: Built on next-20261217 with the combined SC2 series.
The revised device tree has not yet been booted on the board.

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
builds, hardware tests and drafting these notes.
---
 Documentation/devicetree/bindings/serial/amlogic,meson-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/amlogic,meson-uart.yaml b/Documentation/devicetree/bindings/serial/amlogic,meson-uart.yaml
index a2702319685d..037d73e38c29 100644
--- a/Documentation/devicetree/bindings/serial/amlogic,meson-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/amlogic,meson-uart.yaml
@@ -60,6 +60,7 @@ properties:
               - amlogic,s6-uart
               - amlogic,s7-uart
               - amlogic,s7d-uart
+              - amlogic,sc2-uart
               - amlogic,t7-uart
           - const: amlogic,meson-s4-uart
 

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261221-sc2-uart-5d385a5ccc2c

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>



