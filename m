Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D13606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 09:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Di0abHlB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAhxKGZG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4bXK1JFfdpxPUok863MnFlCme3o0jYofp8BrsTV+vGE=; b=Di0abHlBMEVoZxjKabTJXrRkAS
	Z4yvGM3RVBwX9lExGiQuciswZKletIcDPt8J/c/d6TXEZ1hYogHDxZKbHRPnV9ffXEUPoD75TapT0
	+ghPsmDVuykD8xwsIG8DnTyp4Nk+ShF1w1sXcmfU5bXfSAWPKrAgWJ/MuvFPEMkMYLnZV8uE8hYYK
	ncUhiOR0LS89kPXT1r5KI7t1Z4DudNridYns8CQS7PIzXf7qGrlJQ8WkDmFC+7rq0t7IwWxVJl9g1
	UKQyUngKq1z/lPVFT0oNpQvCH+jgA3pJ+djoCDjZB5JHVtUhhd9wMVM/lYcNZVw+D5yfafHQGmkwV
	xjG8OOmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZfm-00000007bOT-3Q55;
	Mon, 21 Dec 2026 09:27:14 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZfl-00000007bNn-06lo;
	Mon, 21 Dec 2026 09:27:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7875C40829;
	Mon, 21 Dec 2026 09:27:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797845232;
	b=R8Edar8ule3uzUlEn2bcFyGSYlV99Xy/gyOZN9fitfbjIJmZCJ87nJXd56ZvapyBB+Dj
	 7Z/TCy6LzMfSC2Y7O8Op9gnQW5RxkgqCGGsV8FtIyZoUVO5fj3AB4fd9mr/+s+jtR7yis
	 ELei6pB1cngfW+dCFwGfMP8yx2X8VPaZ/qn30Ah+R87nhtmHgCJSy8WpPJOCXeyJuHivO
	 6GOvJK+XC5se7n226OcFgHIsDIGoGRXIKbl0ip2BS3P0qA9+3Syd0iqf+d8s3Np2N2lH7
	 qd3zYWPaN9wanlakZla5N2tflHn1Q4Wx+7eL3jC+IpM2px9YSowZh0t92myCm08fCwg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797845232;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4bXK1JFfdpxPUok863MnFlCme3o0jYofp8BrsTV+vGE=;
	b=X2hoS36sOzyDZdDOOMYCG4G7tsVGR/1BUU+lXH2jCRVu3x2HkxErzynM+nBBQzGLt+PS
	 IAg6W6yiwgpTPXzPyOzj/6W1M9pVeKBEq1EsujYL7DzuR8ycleOHkUSh7E43WAqQ2kNe/
	 VDMVr0OlhO8XNE79UUhNlx/85yvzqfkj6l4r/QwEA8AY4Lj1mS2GGjjAwQ0bS2JNy3h3V
	 MwPWaM3abisVv7BiYzG2optXupe0Jy6OTiDCcWQ/HWjaaqVbsAW4FJTTEoXIOHD5sIhFj
	 HlZfcQ4HXm8cKRPzvd2XHAU+DLLBEJN/nvE8LHPKuvDwif33QVo1F6Db3oXtekpIxgQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D6B491F000DA;
	Mon, 21 Dec 2026 09:27:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845232;
	bh=4bXK1JFfdpxPUok863MnFlCme3o0jYofp8BrsTV+vGE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TAhxKGZGtscsP7pG2YtcwIHYPFMarAMscvN0vaR+XGpUQhhw2v5f/JfHko8rx7MQb
	 1kqGeDaoyD5nKcaA4js0KeXrMu3QSmCmgjr7Y2l80dgw9tjLX6KO94PX5oH7hhNqdf
	 0PJ6cwipbiaUZN8JjQNS6ZkgnMw0yEzJr40Gq+SHXtwk7CWpLXCpqvXXq2z9uRLLq3
	 LLE6V62MbVoNrOyDxAYGG30iKbgETrHbM8UdpwkGfe9NjUbhZq/66PtU40bLFXG1pQ
	 JH0LYtZyQNXHZbmBhwe9stbcwx9gt7q9ilaCQSayxyExkZMFL8zQtEYzuWICpmv0Ci
	 72moc445XVsSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 38C0E5613D;
	Mon, 21 Dec 2026 09:27:11 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 09:27:07 +0000
Subject: [PATCH] dt-bindings: watchdog: amlogic,meson-gxbb-wdt: Add Amlogic
 SC2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-sc2-wdt-v1-1-390c13a0ef4f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAOrwKGsC/yWMSw7CMAwFr1J5jSXHaovgKohFPi4Ni4DiFCpVv
 TsJXc7TvNlAJUdRuHYbZPlEja9UwZw68LNND8EYKgMTj4aZUD3jNxQchj6Q0IWYAlT7nWWK679
 0ux+si3uKL+3eDGdV0GWb/NymFnI9JlkLHnVzhn3/AfW/t6CSAAAA
X-Change-ID: 20261220-sc2-wdt-554d0e09020d
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797845230; l=1772;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=4j+J/8iXuzYoWTpFjqfrakktrECc4bF0SLttvebqob0=;
 b=R2r3dHsPv33pbgBwsnGiY6JkXiF5Nb/yX1zvNr4MLWQIU58SZLcJ1Bu/c3pdnjvY4YB37nxYb
 dfIe6YnfmaAALY0Fr+HFd1WilfqsP1XP91Of45rlaAwcMui4ds9y+2b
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

The Amlogic SC2 (S905X4) watchdog uses bit 22 of the control register
for reset selection, as on T7, rather than bit 21 as on GXBB. Use
amlogic,t7-wdt as the fallback, following the S4 binding.

Link: https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/drivers/watchdog/meson_gxbb_wdt.c#162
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
 Documentation/devicetree/bindings/watchdog/amlogic,meson-gxbb-wdt.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/watchdog/amlogic,meson-gxbb-wdt.yaml b/Documentation/devicetree/bindings/watchdog/amlogic,meson-gxbb-wdt.yaml
index d0eff1ea52b4..ba4e2ec71b51 100644
--- a/Documentation/devicetree/bindings/watchdog/amlogic,meson-gxbb-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/amlogic,meson-gxbb-wdt.yaml
@@ -24,6 +24,7 @@ properties:
               - amlogic,a4-wdt
               - amlogic,c3-wdt
               - amlogic,s4-wdt
+              - amlogic,sc2-wdt
           - const: amlogic,t7-wdt
 
   reg:

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261220-sc2-wdt-554d0e09020d

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>



