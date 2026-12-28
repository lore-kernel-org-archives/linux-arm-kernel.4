Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 849A9606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 11:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KMfgWpP3;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=4UOInup+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Dwxy1y1pdufBsQmQihJpOxrE2Ae4QrMdnaR3wIconbg=; b=KMfgWpP3btqvKi
	sWSr5LKdNyOSZ24SXS5NrAXdHTMzUzB+kxV88BImVas1yjirPXduguIk6S7U3TAvYR4omxLXk1z+f
	c0QwRfY8NsGz9NzE2ebaUFUtYpZDukfPmYkVaognLCKpe0THOBjbBnwB4RwsDD8dsdYjyfc6eineb
	iL0PNIrNSnMWxeIQDqpJt6okzZjxHyzWc2U3gZ/YAGn8N7iXq3HaEBbDVqSsjRq8HJqwxsChiy3eD
	SkPS+6tZEl85MzodVonRfPpfUfxJ24NeNOnpZbrVyJj7nzIIUpxirxMSfWSTiq2C025NdBKjJy+Lh
	v6vU8Lp0dQWx+8kUAP1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8eK-000000024ed-1uDY;
	Mon, 28 Dec 2026 11:12:20 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8ds-000000024Qx-2TaD
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 11:11:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=Dwxy1y1pdufBsQmQihJpOxrE2Ae4QrMdnaR3wIconbg=; t=1798456312; x=1799665912; 
	b=4UOInup+bS9JmxggBC8ZpqFsABtkkqMXFJLOglZo7mV1EAfaXFmHlKwtKFcwZiwO2pJvN34Xi2C
	O5Dx2JqkN6PaeEDGZku7LJESHiW/AVcyH305mvy0HqW9M2sMRdK/h/Cz9OfxDNhnnWyurKYbvV1jP
	vXh+J2tGDqfl2g/96j4s1e6JwgKp/eWyujNTPN8yiWz/LFPyA2bx1++unfkUVJGuwAvxWu5xV51WJ
	L1eJRz3/Lt1b/a61oF5yBhytimCFOysdvc7el1GjQ8jKvPJuX9kao9d+bMhuRaTTW27fyzslteGvv
	KIZStMD/U4bUjqwhAc7+T4wT69z0d8m10J/A==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 28 Dec 2026 12:09:56 +0100
Subject: [PATCH v2 03/11] dt-bindings: display: bridge: tc358762: Add some
 missing properties
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b2-panel-via-bridge-v2-3-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
In-Reply-To: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marek Vasut <marex@denx.de>, 
 Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 hns@goldelico.com
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1421; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=mm6WGzBpPoCq7wnyizhPhjOayg3LIjayUUIewPLW5nc=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkOYU9vzakc0ATxodmoKqYyspSSXzRmviPdot
 LuPgYWzz8eJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDmAAKCRCEYUX6QCjc
 8WlSD/900IzWyuP+d1A55CxxhJRFE9WhGrmp1bnBEHpd7EZ6VUf6d8W3MYdcfYMmj5V03Ch6010
 Fl2+ScA4WhC/Cjf/FpwTqny8ZeJ0FKnELim/xzfKFX25S+uTchJbBLRbN1/3ahvk/iiVCxMm3qs
 nadK/8xEzWpqqsMX1xhRm4QTzinaOGrGGmSkYfmU/WzI9f2hPkSZeNC6nWHUFrBBayjyQwnfk5d
 3CUNJk01eVOOvPBde7TJx2AqWdqaTQjTne/VU5stkwUkvLPTol/6Z0fSc8BdyVvYt1rLafD2YDM
 LEOHe2O5mLnoun6aUyNziNBDFwR/VK+lz8O94TcjTyPamSR7FD4mvN+aOvurGU6iG44Vk32cyHr
 dZc6V8JTYPhAK6lGJKz6N2UzwCxr1x5S6cZQHG0ByCVfAA5eWRZPe9Jop9VL27KVt1/YIK51b1m
 ZQR5CByROw+3WTlUqbJP38M8QSyOgnZ8znQigRZeT+IG0N3cMsNEglI5FBXFO5ribq9AcuG9jAK
 HckKW5Ro1BfYjMrUqy6X3vkJgUShJM2NHU1Ge1vT61zhT4qWNG+qxMujYXsc0PufXcQm/YhGJ2v
 P1ccQW4dKc9fc4eMEjrIQWZevSNAUlIssRXgqb7pxhaqh/eFnDeeaqy+UnrRh+XHB/a/vl+1UUi
 X729yjNBwLqx85g==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_031152_633932_669B3974 
X-CRM114-Status: UNSURE (   8.69  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The TC358762 can act as an SPI master with two CS for controlling DPI
slave devices. Add a spi subnode for that.
Add a property to describe number of DSI data lanes. If two lanes
are used, an external clock is required.

There is the LPTXTIMECNT register which needs to be set to a non-standard
value on Epson Moverio BT-200, add a property for it. I know nothing about
it besides the required value.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 .../bindings/display/bridge/toshiba,tc358762.yaml        | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/toshiba,tc358762.yaml b/Documentation/devicetree/bindings/display/bridge/toshiba,tc358762.yaml
index 6c1de0b217228..56a54aca00f42 100644
--- a/Documentation/devicetree/bindings/display/bridge/toshiba,tc358762.yaml
+++ b/Documentation/devicetree/bindings/display/bridge/toshiba,tc358762.yaml
@@ -44,6 +44,22 @@ properties:
     required:
       - port@1
 
+  spi:
+    $ref: /schemas/spi/spi-controller.yaml#
+    unevaluatedProperties: false
+
+  dsi-lanes:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [1, 2]
+
+  toshiba,lptxtimecnt:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description:
+      Register value for LPTXTIMECNT
+
+  clocks:
+    maxItems: 1
+
 required:
   - compatible
   - reg

-- 
2.47.3


