Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4882D606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qjcGIR6D;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pammtm0u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FsHYVpUIgpbFXJwVlSKrxb5oXmrJVKANqVqzncPuom0=; b=qjcGIR6DZLtYbZ
	dsd2KxoN6Y3dzdfUF6CL5zZ0YhgKghV2JY9XK8+ssIAmUaTGIzPdRb0Zr91wxc0UPSZc3pel8VBYp
	zZ96FqdpIPWOOBcBvjsmPHmHTZuyiEbLU1q54/3Ri6MdShJhsjUEPIIRKvXvz08yDUo76SnNNTSKH
	Reje9Irg1nTFGmPEK6SuCl+Z+d4p/TWoRyHSr2D1IgxsRzXgNgm2vwO+3YJjXD5QMpRAple7bbzTO
	fHmW89K7s0eizRebEQwIYAlEqu0babZS9xrr4LsYsEy0kFItDjx+KURRyjMkWLWUA3fHE48AkyqUq
	oxzCUuvaDsCkjUc6zg0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgZB-0000000FrzC-3q9a;
	Thu, 10 Dec 2026 16:00:21 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgZ3-0000000Frid-2gMd
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:00:16 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso9188345e9.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 08:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918412; x=1797523212; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FsHYVpUIgpbFXJwVlSKrxb5oXmrJVKANqVqzncPuom0=;
        b=pammtm0uClpmkGS3v4NdqIEo0Lr48CUQLOH+iDdaB0p75aDLhszNPlTLoj8gbEFKts
         9tIO4JHw81dToaMFKn2gT4+ncyJ9aEGNZXRF+Adm4/HtEWS4vm7uvHRZpv2GdaCwEc/9
         4Bt0wyvaiMdpfQgKxM/vRBhbnTSZRpxwKUnDiAlcH9fK5dE3cmdvl0hrm7nnR9rZSClQ
         EWBAgdibhkzKjoQkV/0n2Y/ZfsafxJ932ER/JNro898qZS9O528+/86El38fL65JKsT3
         RBOJWIgGObi3xQCb7rrUUrPXMbu5MuvvKsp+2jsbDpAbtbJLadzHoRJke7r34C7naY3/
         19zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918412; x=1797523212;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FsHYVpUIgpbFXJwVlSKrxb5oXmrJVKANqVqzncPuom0=;
        b=Ej5L64FWlRUitaugYmffhx16J2H8PpOh44PR86EwWrX5/EcRhrezGClEfQnevPgQjD
         LJE1PGdqgo8u43y776SLfzgYk34aD8gP3rBnDvQiOQfy6DcGNwyaUvyP48+o3k7kfEnW
         9nLtJEdFSqEtoP8xXad3ez6GiX3IPmL03d8mnQoUXwe1L3j4IPwihgidiohZEaFpfgU3
         X7BA/wpMLIIPWSdlJPOrMuQ/bMIkUiBDiZW0c6dOJX3iPr1Ldm1/+mBye12MeyoOzUKs
         +BAXrgjchvSjx5AvBb54Qtz4x0d7OPkB9+1v5Sx4Uk7T7eAVvEJm1Gbn/KbfIquCPgMy
         th6g==
X-Forwarded-Encrypted: i=1; AL+hErHoxgBl4F+E1+b39UqXLGqBkmEmqUyMcxeLyARhEag2hg8UXljoyskX4y18aWA7vzAL1xc1gu7gsAstb9kjvx1p@lists.infradead.org
X-Gm-Message-State: APuU4Z8OJ25h+9YoCO/QukIaqTOjINzBet9ethGUZqkM5S6ZxJivoTRs
	MhX1k9mw+j/Y+/t1iw1NOedWjQ/2XtM/XE9Bt3zO34Kz1xLFHWNe1L/A
X-Gm-Gg: AZFdTZdo00TniXcpuWh7Q7njMDrMhINmia1XAuLWmaJQgRiR8+d4MxxmfMXPjFYTSq8
	5+FiHdUuUa7KkuKO2HP4aOsauXq8wzpdqN6IWXf9MNdaHNQgkSW15Ngr5n9nRLyEEWM0K/XLKhQ
	2GWC/v4a8Gop0agla2cgxhtBmfvakiu7H3nLuOyryZFb215fHnwW0Mxn4ZV2KVEeyb1aDs7hFND
	IQSD6BOQy8Fx9VJcLqKdGKoUzNRfiVah2t5SbEY0iW5og34eZbeHvL5utGtgx2CGKKC5mxTaf2S
	NQVyCHFv5rzxvqWv5vcFaRdrF5BlqgPQdmCn3psXpl5iaudYTSyCGtx+D++rAQcnhmuFeac/aVG
	fy/v1Z8QFMZAsx2QFeF/Y4gfANgyQ8DU091Qie6UNLoYf/fwa8dpBl3J8xfm/iqpcbgauNVJdgz
	2kSK5BWmok7FRn+TVKSbnVuj/C5dVq4Lik6DlPJyrK/finnUr8EjAUZef4q6deU8V3JuNYxa2Hh
	ucB8HqmkKb8bs/hHGO27FK54OC8JXtzkyrxQ82mqx/3aiDBvl07BfD6ImQexaF9CXp++dsw3ogF
	ICbrrNZiNMRtJ2ApunNzM7TkUK6V5Rr2U0Pu5B+0Rc9XhjhnEviHp9nEWVUewiMKDnEN/lV7Hws
	vGndX1v6b84PUuBCoKqzsbO9Xfdenr1tA5S3WtuHBudycsmqUoXI=
X-Received: by 2002:a05:600c:37c9:b0:4a3:5a7b:6002 with SMTP id 5b1f17b1804b1-4bc0ed447eamr113807525e9.28.1796918411503;
        Thu, 10 Dec 2026 08:00:11 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm13936067f8f.43.2026.12.10.08.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:00:11 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Thu, 10 Dec 2026 17:00:00 +0100
Subject: [PATCH v4 1/4] dt-bindings: connector: Add Toradex camera
 connector
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-verdin-imx8mp-hmp-camera-ready-v4-1-cdd99c8793e2@toradex.com>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
In-Reply-To: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_080013_715877_2546AD81 
X-CRM114-Status: GOOD (  13.50  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

Toradex boards route the sideband signals of their 24-pin camera
connectors to different GPIO controllers. Camera overlays which name
those controllers directly must therefore be duplicated for each host
board.

Describe reset, power-down, detection and power-control as
connector-local GPIO functions. This lets an accessory overlay remain
independent of the host wiring. MIPI CSI-2, I2C, clocks and supplies
remain described separately because the GPIO nexus does not abstract
them.

Link: https://developer.toradex.com/hardware/hardware-resources/peripherals/toradex-camera-connector/
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
 .../connector/toradex,camera-connector.yaml        | 81 ++++++++++++++++++++++
 1 file changed, 81 insertions(+)

diff --git a/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml b/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml
new file mode 100644
index 000000000000..27fee3defde7
--- /dev/null
+++ b/Documentation/devicetree/bindings/connector/toradex,camera-connector.yaml
@@ -0,0 +1,81 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/connector/toradex,camera-connector.yaml#
+$schema: http://devicetree.org/meta-schemas/base.yaml#
+
+title: Toradex camera connector GPIO nexus
+
+maintainers:
+  - Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
+  - Toradex Linux BSP Team <linux-bsp@toradex.com>
+
+description: |
+  Toradex carrier boards share a common 24-pin, 0.5 mm pitch FFC/FPC camera
+  connector carrying MIPI CSI-2, I2C, clock, power, and sideband GPIO signals.
+  This binding describes the sideband signals as a GPIO nexus. The other
+  connector resources remain described by the surrounding board device tree.
+
+  The nexus exposes connector-local GPIO function numbers to camera overlays
+  and maps the functions wired by a carrier board to their GPIO controllers.
+  GPIO specifiers contain a function number followed by standard GPIO flags.
+  A board may omit functions which it does not wire.
+
+  The function numbers are:
+    - 0: Camera reset, connector pin 11
+    - 1: Camera power-down, connector pin 22
+    - 2: Camera identification, connector pin 23
+    - 3: Camera power control, connector pin 24
+
+properties:
+  compatible:
+    const: toradex,camera-connector
+
+  "#gpio-cells":
+    const: 2
+
+  gpio-map:
+    minItems: 1
+    maxItems: 4
+
+  gpio-map-mask:
+    items:
+      - const: 0xffffffff
+      - const: 0
+
+  gpio-map-pass-thru:
+    items:
+      - const: 0
+      - const: 0xffffffff
+
+required:
+  - compatible
+  - "#gpio-cells"
+  - gpio-map
+  - gpio-map-mask
+  - gpio-map-pass-thru
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    camera-connector {
+        compatible = "toradex,camera-connector";
+        #gpio-cells = <2>;
+        /*
+         * 0: Camera reset, connector pin 11
+         * 1: Camera power-down, connector pin 22
+         * 2: Camera identification, connector pin 23
+         * 3: Camera power control, connector pin 24
+         */
+        gpio-map = <0 0 &gpio1 0 GPIO_ACTIVE_HIGH>,
+                   <1 0 &gpio1 1 GPIO_ACTIVE_HIGH>,
+                   <2 0 &gpio1 2 GPIO_ACTIVE_HIGH>,
+                   <3 0 &gpio1 3 GPIO_ACTIVE_HIGH>;
+        gpio-map-mask = <0xffffffff 0x0>;
+        gpio-map-pass-thru = <0x0 0xffffffff>;
+    };
+
+...

-- 
2.43.0


