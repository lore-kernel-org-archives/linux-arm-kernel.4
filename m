Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429BD606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 09:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c3fUUGWJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8v6H+lmJER7X7wBXX23u1Ahmri/p17AHL2BWdmu3i08=; b=c3fUUGWJlTgk20
	TGFYEBC9VtrITDit14T5jLjSXBduzYMXFvMGPWwCMGR+EsPWkRlrbZFHeavesc4hVE2tEoulu1Auk
	td0KKw1ICFyrxASMBRQBFvufaRZUejCVIU8O8daNqf1yeIdEnGXXdWQXc3HIW7abtzEckIvDjerBW
	E4F762/mirZ1kvGPQWiImGD0XIvfg2y9sm5Tl3Xeq0eNZjCFjL3VKk+ZGbVlv4DzHByYK9V39c2H/
	FuYF1frAlKCMvlkS2xHlMQReerGk0IYIMI6JBXfSO2vudZaUBROO3HJpMJOT9pxizccWtKFLMszzF
	r0lLAQwwovr6+Pn4RRlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqtn-00000004XsR-0HV2;
	Sat, 19 Dec 2026 09:38:43 +0000
Received: from mail-wm1-f46.google.com ([209.85.128.46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqtb-00000004XlD-3369
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 09:38:33 +0000
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd81927addso21793525e9.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 01:38:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797673110; x=1798277910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8v6H+lmJER7X7wBXX23u1Ahmri/p17AHL2BWdmu3i08=;
        b=f3KLJLp3DUDEM787svfgunq3d2ghvHs1R9zSHp0QYuB8JxA9qCJuRSvLRfq4mSyVLT
         6cpJc0nz0bugltnjH/ptjJRwL5dn3qP2SsgHxFPStWoyr7qZxoNNJ4VRvBP/PwZ6wS9C
         P8wEAIethjkbk6RSAvxq8WH7OVWeunZsyPRt+y055Iw366toGLfD4TqqmfCyLl66td1A
         75i9J+4dR2wB7HGfRze5SlWPn9yDeW92lMrkSB+M0oqnTo+dVKUmvFBLG1m+dKsX+PYL
         GkrhIiw3Gb0G7OeRzsXjXWKQSPLQaCNJ/lbD6x/PN+0GwWsPX8XSV+WkJHoNdPikp75v
         WR7A==
X-Forwarded-Encrypted: i=1; AL+hErENfc9mL9vVzl3ZMYwgQA3JM6z5X6jqfBXQYeY9pgfNwKiSOr+CE6cTlusda3FrkS8RpFoCT8tn7SywPlqNGpjc@lists.infradead.org
X-Gm-Message-State: AB4q+uEAePkeiQvLEgGA2bWsdpaNpnLR+w6M9zi3HcWMsRV0poGp2Zrk
	FcK4uCQrJmPoWN1++tsoLJ+Yt95h0gO5WclYkWH8HOquSJ/G9ZhMAeRU
X-Gm-Gg: AZFdTZew7BGEhbeUPbU9o84w31ccRVb8IWLz5HhLWsChnqoo/RsGXNW3W46Vfk3A+mm
	gaNee2SzeZyKkbbLOTMLe7hJ0svTue+LA6mAzcDweXR85qGLBjL83/xcbRHkqUshVqLcRDHGvE5
	D0xsnZIaX6EJuZVTBO80bApoO2liqSgkXBh7j5N9ue3QeGlJBEsr/ffOPf2k+w18FScVOBP/FZC
	nRYsN+QqC1Gpyuf2ZyUeMbqfF08k2fF94CNzog47Lr4reLTG49quk4mQbhlTu3J/hVJx7pZnjjM
	uT4n/cvtuipHk63b5YqgL17KybBfCyr900w8hz68jmIOt2YCxwd0evmWCe3LwpeQxvJpj9HQMbD
	95ndQKHTHP5Ib96LWJLy6A+Mwa4AhuixupSicLif+YjgT51HvsVN6HXgGj4yyUdu5IbRnz3xZG9
	WBIZ/kMzEm/QFb5gja4yVNw5aCUUgqMxVXbezrQ1mZLshfdY6pntGW2wg8oIp19B0f+67gTzzHt
	sprV30BuMtL/yEFmkR6eZpQDixunjYI9L/bMVe7ll5/hrNBnr4ssiAbGMnnObJkzLwHZRDeYYdy
	OK7BRN9W3U0Rd6ctPIYx7cVUcPv+cUWb4RjZebQAznmasnvwy8kWkGKwZTBmlgX1yhNVtNgzMoR
	61hLNKVQuqT91lD8ghyZMQ/oMKRbBg7t87WtaLas6A1aPISU=
X-Received: by 2002:a05:600c:4f16:b0:4bd:8751:8a4b with SMTP id 5b1f17b1804b1-4bdb256a457mr17272525e9.22.1797673109800;
        Sat, 19 Dec 2026 01:38:29 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm3079595f8f.26.2026.12.19.01.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:38:29 -0800 (PST)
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
Subject: [PATCH v2 1/3] dt-bindings: soc: amlogic: clk-measure: add the bus clock
Date: Sat, 19 Dec 2026 09:38:25 +0000
Message-ID: <20261219093827.1038690-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219093827.1038690-1-tanure@linux.com>
References: <20261219093827.1038690-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_013831_768999_999FAF29 
X-CRM114-Status: GOOD (  11.16  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On several Amlogic SoCs, the clock measurer registers sit behind a bus
clock gate. The binding has no clocks property, so the gate cannot be
described, and it is turned off at the end of boot as an unused clock.
After that, every measured clock reads 0 Hz.

The T7 measurer does not work without it, so require the clock there,
and allow it on the other SoCs.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../soc/amlogic/amlogic,meson-gx-clk-measure.yaml  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml
index 16893f427532..fc5dc5314e65 100644
--- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml
+++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml
@@ -36,10 +36,24 @@ properties:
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
+          contains:
+            const: amlogic,t7-clk-measure
+    then:
+      required:
+        - clocks
+
 unevaluatedProperties: false
 
 examples:
-- 
2.56.1


