Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08C7608ECBB
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 17:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SIZC+GVS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kblomGqPN7IplR/lCG/Mc7o4El31S+MMHEFB3xO8Jjg=; b=SIZC+GVSqZU7sR
	D062YVZmOuOnscAUF+P5yzAI+H4tDZhOyHK0+cvzUNSAjePulwLQKZvETYcU+LHVWS7X5Pqdp4uGd
	BlVI+d28mEMjwOCEWE8NwZZl4Md3rJowzhbUsOkrXOPpiuuqOROI0bZLw1M61YnahSneg2gHrIteO
	Cm4q9nKzddTB9HUYH3VxW3kUeae98TObBXDySNpjKhWTL/wRyJarriIct8xJ0Zos0T9hVfezN5vQ6
	On180TCKDW3uBv3OONcrjdlT6INl5nLX0SfYWKvLLxURr+IWpEe0WKPzTW/3vrS3/vaFw9P8wtJoR
	z2SLFHIHrnZgK2ywXRzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhWW-00000008qQg-3QHV;
	Mon, 21 Dec 2026 17:50:12 +0000
Received: from mail-wm1-f45.google.com ([209.85.128.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhWN-00000008qGs-1BPA
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 17:50:06 +0000
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so268075e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 09:50:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875402; x=1798480202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kblomGqPN7IplR/lCG/Mc7o4El31S+MMHEFB3xO8Jjg=;
        b=ZuY/UFvWn4i6lD8jsh6cEqkG+tvezXvmpMlKWuqZrNcgjwtAJ5ULHfMQKN1Y1lWySj
         ZRZ+V1Y9pXkTmvkiQYl0HJRxk2orLYeKVEeihEvi/IWGadvh+1T5T1MtlvahLi7rMRvb
         2MCQsC9yWGuq0g5AE6ZK8oUAmortkfMqJ+6zDufk6NaelioqkjZCfCIn9aojCeEldsTr
         hWJsAjvDZrddTx2vcpXh47Il31jYP5qWtuhVKBavSpA0ECs3HADWK9/Rk335aa5bKiFi
         ng3+ZZ9a73HvSWTYnyZRSy3aM+AGb/5RpXdF8oNnu0GfJxL9Es/XPw3uhRnYhTYxa9M0
         wp5Q==
X-Forwarded-Encrypted: i=1; AL+hErFiG/kVZrui+hsWrzPQg+DzZRMXM1KLFqsmtBOv4z0vU1UvIm7RBT17QY6lZGFZ0f0u3SeIasnS58oduCSjEBq4@lists.infradead.org
X-Gm-Message-State: AB4q+uEV0n1OuLR/su+T1pp3tG7C0NGmIyFd69hmBgqgZdEFku2Oi9eq
	pOSqmAbIMiFHDnEIWj6uFEtHMtjbmbcVOTrA7QWcK6j43enj6pNuzOUh
X-Gm-Gg: AZFdTZcxzZLMdk5n51VUoxstZR4FNkqe77A0q8eidkJi+DLN2lzKIK1pUl2DLd7MP6T
	U2TRfqs6tO91ymSTlvu3B396KuNR9FzU6s7qgEgBFZC4aXotxOImaSPGHrodCtKTlfrz6ZCPrKb
	LMTWm1kMRNmubyGgyWaFZ0LqejqiSLTdwIfacIhqBUtCTJrHbrh1/dRkdbvFTgwHQwtipXiFasE
	/au9aWSeJBidMgMZCm7lR1wCaepjpQCQpvEZdAE+zCSQK9rEFfatySCk1elviePjxduqAywyJHH
	c03Tl+zdHRmzn84VlwlWoKiJblCcy9xy+yNwtgJT/CH12VGXTTHSrlcHI/DxbQ1CzVv+IvENONM
	vfe7dxai2Pn53qrRyMkYalr8uCVjbL0dcu114YFcErXHewdFK3rP9/KpHX5Xi9jCAXnjtWHgtae
	y7ptE0MQo0vMcoOcVt+BnoA84/qfg8H1zBPQLVRnejMXpstZITo2DD9yaw3ErGTfQPGhDHjfhnP
	vRr0y256HQu06Pz+6/fR6mc7ZoH32HuRGjG+BR5O7jQVAWP63c0+N3Nue07M/APIj3fZkIezUji
	QAT+xTVh6AICzFhH1qibpgkO/2zj39IpHgpWceJSYGnj7KrdDc9SEmBUOZs3EInHtM63J3/84Oh
	9H8nIqTfKrlKrnXFdr9vxy3HS92hpiu5NoemjZljn9IbMrQ==
X-Received: by 2002:a05:600c:e54d:20b0:4bd:ca55:7194 with SMTP id 5b1f17b1804b1-4bdca557424mr26984695e9.33.1797875401509;
        Mon, 21 Dec 2026 09:50:01 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm13643536f8f.58.2026.12.21.09.50.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:50:01 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	Chuan Liu <chuan.liu@amlogic.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v2 1/3] dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
Date: Mon, 21 Dec 2026 17:49:56 +0000
Message-ID: <20261221174958.478862-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221174958.478862-1-tanure@linux.com>
References: <20261221174958.478862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_095003_398422_021E78AB 
X-CRM114-Status: GOOD (  10.58  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The T7 has a Mali-G52 GPU, like the G12A, and needs the same Amlogic
power-up sequence in the driver, so it falls back to the G12A
compatible. A T7 compatible first in the list lets the driver handle
a T7 difference later without a device tree change.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
index ece2b637cd41..dc26e2a9871f 100644
--- a/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
+++ b/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
@@ -36,6 +36,10 @@ properties:
               - rockchip,rk3576-mali
               - samsung,exynos850-mali
           - const: arm,mali-bifrost # Mali Bifrost GPU model/revision is fully discoverable
+      - items:
+          - const: amlogic,t7-mali
+          - const: amlogic,meson-g12a-mali
+          - const: arm,mali-bifrost # Mali Bifrost GPU model/revision is fully discoverable
       - items:
           - enum:
               - mediatek,mt8195-mali
-- 
2.56.1


