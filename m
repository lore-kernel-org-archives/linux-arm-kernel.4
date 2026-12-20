Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87EDC606A337
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 07:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bjhE01SX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKcZgd05
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Dno6YdXon0jNsrWO52jr41oaAToDX2QCmdvC+fBV8no=; b=bjhE01SXpKUiRy0Au+oyNd1BaC
	u8yvGj4aJ2xZxJLg5/+VoFM0u5HWASOpLV+LqOK65cYHWuipW/tcxFNgLWw1cq1PY4K2bRgCeWRz0
	Gi8saZoRkBNRhWymYhT0VID5v3flj8I9PRzn2T1PDWBcxZsCIlPJRXLhL0pkV959U3ErsCl5lYUY7
	8MNRDCB3cPo3vrUJ+7el8Fi+IostGNCRJLinrBt9IrnwfgqhbPdhn1WRywJLIIrtXaphBHiKL8Q+Y
	x3NeijG0zhrG4MwcKro2bg9XiUKswL82vtGlJ3mXrQAaaV4CF6ERqo7CYejyMhJ7UPljUPrAGSV2i
	sMRpDVWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfAwO-00000005lfj-0WZi;
	Sun, 20 Dec 2026 07:02:44 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfAwM-00000005leo-14d4
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 07:02:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1951C42B9A;
	Sun, 20 Dec 2026 07:02:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797750161;
	b=ItWmxPxmgoMQ8tVo8dPtE9ICWDMf+v7LIwHUxmJMZmFdlNlB6J0oBbFB5ScElGzxee79
	 9yQvUA7eWgeuYliq9WeJe+fAlg4TFnaxo5ik4WdipISAkRRRi2XOx/t7ngqW9I1EmZy2V
	 E4o793utomWEwtRehnjl6Khen5D6P8lWUxsNsQTB4LjoJl74vbWZ1194PVBUT2OyWScIi
	 lGTPKMfwJxP6EiWQgN1m66Gaqnw4Uxe4XBF3IjupxpylOgiqFaES4qVbQgIFRUlKkPd5R
	 RF7SIA0jeDuQx8luPhpqapzyVO6ylGF9UdL7uF74kd5PLqlasFP0/sDz01t7v0ZigQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797750161;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Dno6YdXon0jNsrWO52jr41oaAToDX2QCmdvC+fBV8no=;
	b=Kb3o4D9TZMz/bmsJC8lGDf3O4d1E/jS6ezyKVK2m0bY9TVO3aCN7EJXOD9hZyz+a916U
	 gQDvAd7WkFPRjWFo+H4A4PuULx5RM8+ZdG6cEb5WPg0T81Xwj58BnV9pwriPUiBsOtQMr
	 GdRFtzj6OTT9iqyf1rBO9TDQd9GqOH62p25+J3QFqBPrMQN+XoNoIgnFyuc28hL+rekG5
	 1ZM+oi+G02dE2ASnQZvXX2vJYyXSoZB6/aRz5lKC/BW/yBspDdW6M5Upi22h8LZh6iySa
	 vWBguOqzPJ4DNDWKpkSe/xrEb2cm9H380Kxnkwfe9Dhq9W6emxxzN3fGTrcPL6HW6kQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BEE461F000DB;
	Sun, 20 Dec 2026 07:02:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797750160;
	bh=Dno6YdXon0jNsrWO52jr41oaAToDX2QCmdvC+fBV8no=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IKcZgd0516bjDTqsFBhLosBdJ1y3cODmqlxZwErwA4QfS9aZMSEId2xVNQwObrwx9
	 Z2J0QUP6xQC0I5jj6ogFwNZupTcdfZEjRRmqRt72DGNIbrshfAhelGkaH8g69wSrvO
	 PySxylQxOW7wO4CZTJKMcbBoBRupT5rUoPD8Q6QLPz9fEDPdqADLTpH1XEJJSzYiGY
	 MNWIgVxUBcwxH9Zu9yisazpPxG7Q0YytBtbVca/DLuFX0a0yhoNpdHezrfT6yHzFs9
	 fg8TcJSzW/MtCTvIRWU8mSJfXe0keq09nquXur0oQiYJFaeav6nIYmaXm2pMjkv3wZ
	 Zwj2CCndqXVMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 49B2A55B62;
	Sun, 20 Dec 2026 07:02:39 +0000 (UTC)
From: Yuugo Yoneda via B4 Relay <devnull+yogo.0917.sabu.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 16:02:32 +0900
Subject: [PATCH RFC v4 02/13] dt-bindings: arm: add SiRF AT550 and Yupiteru
 YPL514si
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-at550-rfc-v1-v4-2-15a6f2a10d4e@gmail.com>
References: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
In-Reply-To: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
To: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Ulf Hansson <ulfh@kernel.org>, 
 Adrian Hunter <adrian.hunter@intel.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Russell King <linux@armlinux.org.uk>, 
 Arnd Bergmann <arnd@arndb.de>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, Drew Fustini <fustini@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, 
 linux-mmc@vger.kernel.org, linux-doc@vger.kernel.org, soc@lists.linux.dev, 
 Yuugo Yoneda <yogo.0917.sabu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797750156; l=1613;
 i=yogo.0917.sabu@gmail.com; s=ypl514-20261117; h=from:subject:message-id;
 bh=oTWW7C8LNvrBLMu+SxYnhZaZqTkEn0NaUocQIPGH7ho=;
 b=2wFatadIo71sSELDPEDrcaU/gzGbS5S4zr8LQLqOWnkWn8rp6mspnnUHqw4vHrvxRUlhHJnFx
 8dB6QdDZQ44Dy4YNgOPR5X1ec+N256v+vTsOgSBCnweyk1HUXYZLk1n
X-Developer-Key: i=yogo.0917.sabu@gmail.com; a=ed25519;
 pk=TIQ8Tk4xQrxyn8rmk3GI2f5qg/kO6g2KZm7YOOyBHeg=
X-Endpoint-Received: by B4 Relay for
 yogo.0917.sabu@gmail.com/ypl514-20261117 with auth_id=1550
X-Original-From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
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
Reply-To: yogo.0917.sabu@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>

Add the Devicetree binding schema for the SiRF AT550 SoC and the
Yupiteru YPL514si board, and create the SIRF AT550 PLATFORM MAINTAINERS
entry.

Signed-off-by: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
---
 .../devicetree/bindings/arm/sirf,at550.yaml        | 22 ++++++++++++++++++++++
 MAINTAINERS                                        |  5 +++++
 2 files changed, 27 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sirf,at550.yaml b/Documentation/devicetree/bindings/arm/sirf,at550.yaml
new file mode 100644
index 000000000..0234324e2
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/sirf,at550.yaml
@@ -0,0 +1,22 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/sirf,at550.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SiRF AT550 platforms
+
+maintainers:
+  - Yuugo Yoneda <yogo.0917.sabu@gmail.com>
+
+properties:
+  $nodename:
+    const: '/'
+  compatible:
+    items:
+      - const: yupiteru,ypl514si
+      - const: sirf,at550
+
+additionalProperties: true
+
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index d73899016..a825b3bae 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25847,6 +25847,11 @@ F:	drivers/gpio/gpio-siox.c
 F:	drivers/siox/*
 F:	include/trace/events/siox.h
 
+SIRF AT550 PLATFORM
+M:	Yuugo Yoneda <yogo.0917.sabu@gmail.com>
+S:	Odd Fixes
+F:	Documentation/devicetree/bindings/arm/sirf,at550.yaml
+
 SIS 190 ETHERNET DRIVER
 M:	Francois Romieu <romieu@fr.zoreil.com>
 L:	netdev@vger.kernel.org

-- 
2.56.1



