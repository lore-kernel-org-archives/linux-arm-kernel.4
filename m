Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 971C5606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 16:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xP7mM3M/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3/fTmqEcem4uYsptCOUwHN6Bvh7Ghh/FVWnBWTuF1V0=; b=xP7mM3M/Y7+XZP
	62z88wsjjOmi9PQyMVZv21YGlMV9lEB5ODhyccYP+iaHBxRAJ1KSoV0b5eZi2niLQzQQLb2MD4y8b
	o+bV4QtOWdeypS+Ro+/ADTcbhWTpSsNfvS3Ln17mYWpOVsZFMgOxYg6r1BnAdyhQulU6hp6h7KjXX
	crUqePt39cK/VE1zCM8B88iq1YKVtEP9tEdtksiTuWnvdKgSZAL1AOpcfcsdeH61SUb1tX9r2cYyz
	Ie4eR8S60Y53g+jLu53aAh3tf+lIOnTiaSroi1KnQpKM2nxxqGARBkIHgmK8STURhUrryczaW11qY
	45V+ydnF+GPSBkqQfmFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrcv-0000000EKF7-1xpo;
	Wed, 16 Dec 2026 16:13:13 +0000
Received: from mail-wm1-f51.google.com ([209.85.128.51])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrcm-0000000EK9l-1DNb
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 16:13:06 +0000
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so21510295e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:13:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437582; x=1798042382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3/fTmqEcem4uYsptCOUwHN6Bvh7Ghh/FVWnBWTuF1V0=;
        b=jASTdJCWALi0lr4mBI8gjhGoCU69+EJEgYot5pMtEZkR4k+a6QkZg0YpTXezbsa7tz
         9iuo037H/WZuFVVnRNKowJFxESGBtoIT3aAzojqke13DhFjTkxHUeQHVKBleUd+CyiUJ
         0AS6QjpE+eOm8E427ordvFlkQ+hhllU/X0llFunsWXyy00s5lTyux0xZucvi2sRK45oo
         GvUYsh8VHSZfTSTD+0YLQiXF6x4PSq2u7bZ+4QRDIHj1+fnMdXJF5Q81JfDUilWkzt9E
         /WkvmmUEYmD0BW7c/C21h9nf3eG7o3t6koT4Wf4qIMygUgTfFWieOsp7rqCf9uACglHD
         f0lg==
X-Forwarded-Encrypted: i=1; AL+hErHh+X9QAr8JyXPzI7HtZd4S4SkjMM9p21uSFpLYqsnJK0Jp44wDU99o1hz1FbZgHrb6GcZhqC1e1kL++B2rL2bu@lists.infradead.org
X-Gm-Message-State: AB4q+uEzUKXMt5BFOyInTTO0sOBElv9RHGDQfyK/QSRNSzymna7+qNka
	oUE9kKM+C0zbMxo4VT9PwUqMYZJ2SNvZiQeKGK7xIrOrTuoQRPpHZ7ph
X-Gm-Gg: AZFdTZfiqZXnYdfMDPPGuY/MxUmDlnQZJ/kNeJ5h4cFF7CEHfzzVvyKbVE7YQlWZ/cV
	qvCKx//Ns7QtsQP6dmp50HOTIxh52Bv7a8xZlM+1F+W3iVb2pQSLLLvO7KdRlC++eoIIlbAs6c/
	2kOmHZQj8LDcBZ1ZxhtCzYID4DU0iwKGVTvVqdQD1NqULVxY/VvsOtsfGdCa27JbdlrA2fFWQMx
	X0NjI82HfgB4an4jzCgOTFVicsxDaM1tkRxPRFpCD/bC7qSte8UN4NTURg3+zNxOGLCHlLUhYzF
	wTjCAPjtiGoChVMH+55ERAHcZTCgClu5jTTSzQ+miAfTbjIx2DBbGg1T2ArHid3IIRdSsxsFA4k
	FNkztVVXJFCbAu0yGuLWVVX2RMMNZ2rERKgkQzsXtDgyewBFyFAhQvbb1eX3Cw2YsiEJgbvi98V
	sZWa6J93dmIPb4SewxB/mEnrdgy2c87m9PisrMzMDw5NURchWJthEGRi9qo0GlB3IKBvK/mxM5K
	YXfvIOcLZ1esbqk/puS90rqf2kStF5W8cspIc2drymuZCvu8NfO3qKFboc3kGY+/jgnUHBaEBVA
	vvyH1AIvTlyGr70wc8CND31YNCgf8t9w/iKVt++ltH8YI8/o/TGlh2Lj3TIahH6lKmWSPqARiU3
	4fbXvWzrmCzFuLgDOA96VcczlDYI2uPTFAAkXNG4qIO5oVA==
X-Received: by 2002:a05:600c:83c8:b0:4bc:3209:9983 with SMTP id 5b1f17b1804b1-4bd93488a6emr50150615e9.3.1797437582217;
        Wed, 16 Dec 2026 08:13:02 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm146677675e9.0.2026.12.16.08.13.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:13:01 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 1/3] dt-bindings: soc: amlogic: clk-measure: add the T7 bus clock
Date: Wed, 16 Dec 2026 16:12:56 +0000
Message-ID: <20261216161258.1715473-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161258.1715473-1-tanure@linux.com>
References: <20261216161258.1715473-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_081304_329397_BFBA893D 
X-CRM114-Status: GOOD (  10.00  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the T7, the clock measurer registers sit behind a bus clock gate.
The binding has no clocks property, so the gate cannot be described,
and it is turned off at the end of boot as an unused clock. After
that, every measured clock reads 0 Hz.

Only the T7 is known to have this gate, so allow the clock only there.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../soc/amlogic/amlogic,meson-gx-clk-measure.yaml | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml
index 16893f427532..be5955e14559 100644
--- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml
+++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml
@@ -36,10 +36,25 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    items:
+      - description: bus clock of the measurer registers
+
 required:
   - compatible
   - reg
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          not:
+            contains:
+              const: amlogic,t7-clk-measure
+    then:
+      properties:
+        clocks: false
+
 unevaluatedProperties: false
 
 examples:
-- 
2.56.1


