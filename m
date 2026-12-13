Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D76606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 10:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d+0lovrU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CZQUhN9TkjkUit1aIVub8JdXJn7w1FAWqYuRj9r/ZU8=; b=d+0lovrU9HzV1r
	jMpX9+pY/SRyG26924MGzw66DV2nU3E49iuHkmbff8VWXREwGqDt8Nn5K+QJU5gfRZn9h9u0tgnkO
	peNc7Mvr24eC4iGMqkWDvvSgsDlecTd5eGEE6LFBEIMB+/2FmogJ2zS4lcQ2B3taw/BfLXnJhuVaq
	WTuuJS0wz4lMMFosKK8+XvPfbvrKpElfSdEulnbyej/2zao9okGWHehExWtlDWhCisSzFTikdPDHD
	0aQYCBxNx9oE/c3Y6VMqR+L1InVUK2oSI6G954TLcHV8p3q8bX6pseMAys1qzxbaZrspI4Kf1DaKA
	H7Hj23VZnB1g4MhrjgxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgTD-00000004Xvv-403Y;
	Sun, 13 Dec 2026 10:06:19 +0000
Received: from mail-wm1-f43.google.com ([209.85.128.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRk-00000004Vhp-2wgI
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:54 +0000
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so202325e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 02:04:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156287; x=1797761087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZQUhN9TkjkUit1aIVub8JdXJn7w1FAWqYuRj9r/ZU8=;
        b=DlHr3NwJX7QWh1iAeeVmV7dPJwdIL7Hcfc9Fn2tZ/YKjpyt7T2Fq1eEf6mjRoPSKOW
         c6XQ6EKaVd0vOrW2iM3C+78IOcMVXS10eKj3qnEWa/DHQoFPYOMFdlwHmcsvn7N+l2P3
         tk82tkcNMu5ywPIPH5isdvnXOjL58F3arEiaDfsrft4D+DpyDBzxSwV2ep8WWNhDTPt+
         rEiL6Si18x/avu8DT0ktNzePqWwaGIa598ukuJcd4Ubbik1eA/Ln2ONjwFf+h3t0a0Yj
         OLXOLH5giEp6hSwQkeUZYvbvnmrVoUjEAv76Ev+q9jVCpfYfHZIFCzV376yUxrAjtcY5
         knEA==
X-Forwarded-Encrypted: i=1; AL+hErGghAifAgo/lFGMX8NJ3lY0FQ7XPjI+Gsp/jKLX6T1034sd8OYFE60QAVLw6s5kG/w9kVoI8xNs5GEXv70jWfDs@lists.infradead.org
X-Gm-Message-State: APuU4Z9/b6KyOQbKnvR16deYHxByALb8du163wXqUBHOQDrKbJSgobWL
	DTBEs8teQv7m9oGqH5F/O1tirvy730Oi6gSs8lHGcPGGsxM7kgeGpzmQ
X-Gm-Gg: AZFdTZfCKBIXRLiqL5RduGHSq0lTqqcYhNkta88AeIZGx8r1cCgFtu3nm1fLKEK5+s6
	pSDtRD/gS/qOiBY+lytRLhrtxWrSE5OxpohNqb/vKL3icbu2yCNGLsb/zCL8H+/1Rln0Eltxa0u
	qMqeLZLuBqHZG3eXb/JCgG6mfZUD1ki1YXZZkQ786EZdVMyUa3BJF6wlFZe6AiOmtCDv9lK3vVl
	5FvxSJrQ9fY2EivofAIhcPPFeqmBTeUHaBKimwjGmnhzTPBvksWgjzrnp88qx5IjQkVf0qO5nYp
	n0jg65nU2THaf09NcggvSatp4AYRR5A+ek9+NEdcQmtqywXlHMTBkhP2ynMBCAPI8V8K9kMBmeo
	RXw2L91ZHhWygSNXqU0jOamhzxV3iIh16puwCgUVqBOCjcsKm2koRlpBqEk+3Bs2OILJCYIMgW3
	Pj6HXwkLRcSwJAEjirxjB3t21HxW2IkwF3UG+isEzpgOdmX4GKuQHtqQUIaYhOuyzAN2BKRp/54
	NQpfkFV3JUZHCeFt/NBkTQa2xEMqSk46EMs8ICiZn7rAz915ndHrg83anLdgU6giPRSKh3guAKh
	9u/5eM7m3SATz5g5QsTnE46fukX0fLknM1fyjcqWyUcieIkagYwOP9qXSut0TjuQ6kag4PW3AZG
	K0Yg09NbWcxHfqg+csoxoi6nW
X-Received: by 2002:a05:600c:4513:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bc368de066mr57707975e9.31.1797156286957;
        Sun, 13 Dec 2026 02:04:46 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:46 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 20/22] dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
Date: Sun, 13 Dec 2026 10:04:19 +0000
Message-ID: <20261213100421.907799-21-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020448_794576_7C821039 
X-CRM114-Status: GOOD (  10.57  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The T7 has a Mali-G52 GPU, like the G12A, and needs the same Amlogic
power-up sequence in the driver, so it falls back to the G12A
compatible. A T7 compatible first in the list lets the driver handle
a T7 difference later without a device tree change.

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


