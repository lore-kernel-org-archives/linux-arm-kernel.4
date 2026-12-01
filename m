Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD09606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 14:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WRfSgcCA;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Zb0r6zue
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TPl/knaFi4644LB6Gjx30pLUxyJQv1gGfs1BVpPM2K8=; b=WRfSgcCAZYJHKP
	d0P1a9IYdvLCN/9sLIWTB11GTgtk7pa2WN00jipKMEfLaVYHtD0dciNb2cnMfpAA4SQZj5UzWteCh
	LTY5diTsY1RT79OCNwo1EF660R4dH7d7u8rzxqvJQNA6GDwtuZTk4j9thv6KPszVtzEKugzMUhZB2
	FmK26jxecF0WXHvNjd77+4vrpWYxy/rqpNoOWqIvxcJj8pSCwwuo7vjDLNKKWc5QLK8cOIWNpQws1
	8uVXH1u0Cq000LJUAUzrp2j6Qky8dAZmnsbvSptJ0ERV5uZVy4MZCy0sOKPbWhpVakHz7xIwh/w6p
	QjCn84uniZfK69UnUc8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYP6l-00000008Q7A-3NVj;
	Tue, 01 Dec 2026 14:45:27 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYP6i-00000008Q49-1HUs
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 14:45:27 +0000
Received: from dude05.red.stw.pengutronix.de (dude05.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::54])
	(Authenticated sender: relay-from-dude05.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8AEE22024B9;
	Tue, 01 Dec 2026 15:45:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796136318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TPl/knaFi4644LB6Gjx30pLUxyJQv1gGfs1BVpPM2K8=;
	b=Zb0r6zue2xWuWorb7xvyJCs96W9nKv3SG1gJVSaDRO4mkSLtQzQ4wrHzd+NkluMhZr4vHu
	nAtTpItVR21ckl0PBKWnsUiNn4cJaG8J6N7ZdfEbPJF/Keilt3rtdQf37mi6yFtzC2t7Gk
	QDbD9NlyP6nkPaJ4qFNjlMXM0cPDwg34S85oRwWiVNW5YYHoPdq28CxTZWP1ziQlcCnrGy
	wivsyhIIwz0/biIMRVGr4XBlCdmS+2NA+hKEfilZkRMFRfq8COAH2tBwTpzcweJ/XS2yv9
	cnt+n8x4xn0fOgCE0s+BRpqc8L7ATIKMEkEr2JVEdws6irv2rou3vBVGdRkUbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796136318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TPl/knaFi4644LB6Gjx30pLUxyJQv1gGfs1BVpPM2K8=;
	b=XhuJYSJ/SRjq8ssG6v7xpbzJnly6/QeP2lJEzFUSiwGNwan8dNbkVAtEDO9cOHV8GNz9ho
	/5rI98JeWTEjxaGqKHXFn+nufocEmODcpAhpIHyzPMnSDd35zIXkiYh6npXG5cZ1SkOICl
	++pE46k7BmqgkDwl8wYVGT6bvuVbpQKZRsx3qPVhVNhHZHCgCxzxzRob1o9c7UPdN9RDOl
	xCqBBbtP+0aeXvup0cEtSsaVvKSk0SU6zbhiOd38SEmPDh5WvBWu4FMKHR9eM+5PSwGJrX
	ogl91Vhm/ITVjgBcmKTr7A2g4xvKjpQzIxvZ8hsn7i2kUco0T3VZDKS4gaa6Zw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude05.red.stw.pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796136318; a=rsa-sha256;
	cv=none;
	b=RaSD2cKTUfO7nqb8DmjllH4MdAL0NaoOQDpRu5kPt2XX4vgUclYlxSLsPGNKjDD+byBgfV
	c5DXHGShog09j4frgJ6UbrEO8fYdqna9bPa9xnESXwyTR5ajKTiL5KO7OFUPv1vaY2LZJJ
	wN6k8mgpE75qq2+ObK6FbsK6FRj8M7KqPr+tVEJGvz7tcKVUTEevzTRJdwXZUZGWdjkPJ/
	HBH1rgdo2XueHDpWHbgGO6AhqnH2jKz/iVikfTDhdYPkytSK+Ql7Lzr68SKMx5m1Pq/DFw
	TDuCl6sQGMLIGrMaNkg0mwJuOBopf1PF+TweABfmyMhDHijwHQU2yk3Q6jZnJg==
Received: from dude05.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude05.red.stw.pengutronix.de (Postfix) with ESMTP id 73B12740C96;
	Tue, 01 Dec 2026 15:45:18 +0100 (CET)
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Date: Tue, 01 Dec 2026 15:45:18 +0100
Subject: [PATCH 1/3] dt-bindings: soc: ti: add AM62 DEVSTAT syscon
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-am62x-devstat-v1-1-f4ad99454fa2@pengutronix.de>
References: <20261201-am62x-devstat-v1-0-f4ad99454fa2@pengutronix.de>
In-Reply-To: <20261201-am62x-devstat-v1-0-f4ad99454fa2@pengutronix.de>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 kernel@pengutronix.de, f.diener@pengutronix.de, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_064525_456353_05E5C4B1 
X-CRM114-Status: GOOD (  14.22  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DEVSTAT register in the WKUP_CTRL_MMR0 module, at 0x43000030 on
the AM62x [1] and at 0x43010030 on the AM62L [2], holds the boot mode
configuration that the mask ROM evaluates to select the boot medium.
Software can rewrite it prior to a warm reset to boot from a
different medium next time, e.g. SD or USB DFU.

This readily matches syscon-reboot-mode, but lacks a binding for
its parent syscon.

Add a dedicated binding for the register with an optional reboot-mode
child. syscon.yaml isn't extended instead, because it allows neither
simple-mfd nor child nodes. The AM62L gets its own compatible, because
its ROM supports a different set of boot devices.

[1] https://www.ti.com/lit/pdf/spruiv7
[2] https://www.ti.com/lit/pdf/sprujb4

Signed-off-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
---
 .../bindings/soc/ti/ti,am62-devstat.yaml           | 54 ++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml b/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml
new file mode 100644
index 000000000000..1a9b5d2fc68e
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml
@@ -0,0 +1,54 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/ti/ti,am62-devstat.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Texas Instruments AM62 DEVSTAT Syscon
+
+maintainers:
+  - Ahmad Fatoum <a.fatoum@pengutronix.de>
+
+description:
+  The DEVSTAT register in the AM62x and AM62L WKUP_CTRL_MMR0 holds the
+  boot mode configuration that the mask ROM evaluates to select the boot
+  medium. Software can rewrite it prior to a warm reset to boot from a
+  different medium next time.
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - ti,am62-devstat
+          - ti,am62l-devstat
+      - const: syscon
+      - const: simple-mfd
+
+  reg:
+    maxItems: 1
+
+  reboot-mode:
+    $ref: /schemas/power/reset/syscon-reboot-mode.yaml#
+    description:
+      Reboot modes selecting the boot medium for the next warm boot
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    syscon@30 {
+        compatible = "ti,am62-devstat", "syscon", "simple-mfd";
+        reg = <0x30 0x4>;
+
+        reboot-mode {
+            compatible = "syscon-reboot-mode";
+            offset = <0x0>;
+            mask = <0x3f8>;
+            mode-emmc = <0x48>;
+            mode-usbdfu = <0x250>;
+        };
+    };

-- 
2.47.3


