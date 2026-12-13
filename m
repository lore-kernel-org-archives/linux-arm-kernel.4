Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29BF1606A6B6
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dkgEu38r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ld2EVjszuDjAL0CXULv2izihqkE2nbLNmLBM9QPIIgM=; b=dkgEu38r1O0t1a
	Jawx6muZBG71MlFo7LHhiSeHrwrI4WveCejgwDUyN6Q6sSvHxPvMRdDz9Q3QK1W8xpf/yflDEXk3F
	3Gi90S6/e4Cgbhw2lqLCCnTwEcZPnczwNl6EGgZGLvTOkHj/HtO716bedB7WxdjR31GeP5z9/Umzf
	HpZtnCCXsH4jTGe9rHIY7ERAWmUr2VenofYUH2ataYPqBisQ1yUWIx413XVFK3AlnUPGWAMEAdDRp
	7CI6fdLwIIbDvy71gFEgMdC8Dyr6S2cvDcoDPOfx225ZHcRiTccR2ubFtuImIF/xIYAPfQlcT/k/9
	rySxZRbt2yuosOOuONfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRf-00000004VXL-1V3B;
	Sun, 13 Dec 2026 10:04:43 +0000
Received: from mail-wm1-f51.google.com ([209.85.128.51])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRS-00000004VC2-28q9
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:31 +0000
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc36c77d2cso5764295e9.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 02:04:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156269; x=1797761069;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ld2EVjszuDjAL0CXULv2izihqkE2nbLNmLBM9QPIIgM=;
        b=XSZFvo3Gd1uBkOMedjJZnbJdchqlx4s1zlNYdPgy2osGiAK3AIzO2S9J7LYgtBI7ka
         7htd0DbfbxE068KO13O6j/3OGfEW6OEyqiDnOLB/YRS03wa129Ay8MLbyLiXLevGZS3a
         m6Sn/YnYF71KRhFe6z1HAHIs4BUkXidJuYKwqiegtQzuI5ys8kTPnDslzTBXJjZeR9BA
         LvzKTYsVau4WEVm1pMsp19ZGqY2k+Yic1p4y6hFb/bjaQwDRcA7JlhUkh7+euvYf2nYI
         9miASH4Q9GkuHvsNIz81CGZ3VGUWwmnW9lYLnZ42TcIlnNj9W7jinDiG+SgycBwbwR2t
         3Lzg==
X-Forwarded-Encrypted: i=1; AL+hErEoPG9jJyB+6bXILrcll9GxEqR0D7Bvz6bjBO6sikN0RBmvK6lmrELg+ZQvExm4PZRuXlIi6iQr6ZjfBFQ2vTwl@lists.infradead.org
X-Gm-Message-State: APuU4Z+t8gx5HZYzz163SGjkvcAXHHobdtoB88wq+kcX3fGTvi89CgCa
	vKQe1NyXoem55H/ASuYQkyjaZ7Zox1qdX/BS8Ug3ltTWCQc6FhurE/Ty
X-Gm-Gg: AZFdTZcomcG69Ze6ZfkiCS/q/jW3AMKdIxzrdgO7B6ueZcunrV2oaDOi7/PgRBiydjK
	6F+bFUHLiVryDrIxOupXIY2t2x0gD7HJiRs0t8JW3scrOmgDPGFAIeOWJRbWIGCisWfSZ99QfbP
	mpaPhMLMLCgW2ToK1iJZU7HtvRgwh7IhgTuDkCCzm2ryWN+snYYcyXt/h9ErkntwfltKIXlU5vn
	dz7VY0XXCQSHxyeEoDn5hiA1ZR+AJ4h8EUT94KHIylo1rnaEK8u2KrXh5UlxCemgj53T/9REK0R
	fWwphRyTy+CR6/cQiJycEI0HfQdR+5QzFCLvrLWv3U7Bt4eAsSJJnJLDjZBLWYceh/4KKlftcFV
	rbD/4UeLpzPmwlbAqWsINTewUrGPYRZYCfUE851wWSt2zneqYcWQ3pZrtwzhPOJMUD2YH98/joW
	mLih0HHROx/JZdy8o1siIxuFcD6HLBNW8OV8laAkV/jSN+LY2SgN8a5R6hmVw2q3jPPTEr8ipWI
	Nzui3wrrqWDHMO7av2+m3gtZPvSVXZ2ADOGbbsKU8CP/k0eyc2PC5z6pSKFcpWI7s2PmAnaVUTU
	RsHshTP1wvZg1CNLCLjsabxxQcTp7p0lnbYtk1omSDhpEBnPjjxKNqqt2hI/89BZvRC74ZiwvYY
	Ihkrg5Gqz+196NvNfIcOkYDg0
X-Received: by 2002:a05:600c:8887:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bc39e5d217mr28081225e9.5.1797156268790;
        Sun, 13 Dec 2026 02:04:28 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:28 -0800 (PST)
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
Subject: [RFC PATCH 03/22] dt-bindings: power: amlogic,meson-sec-pwrc: add the T7 power controller phandle
Date: Sun, 13 Dec 2026 10:04:02 +0000
Message-ID: <20261213100421.907799-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020430_575805_8628816F 
X-CRM114-Status: GOOD (  12.48  )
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

On the T7, the secure firmware switches the power domains on and off,
but it does not touch the memory power-down bits of the domains. These
bits are in the power controller registers. While they stay set, the
memories of the HDMI transmitter are off, and the transmitter does not
work even with its power domain on.

Add an optional phandle to the power controller, so that the power
domain driver can switch these bits. Only the T7 accepts it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/power/amlogic,meson-sec-pwrc.yaml | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
index e608a0c75961..a28455910532 100644
--- a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
+++ b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
@@ -32,10 +32,28 @@ properties:
   "#power-domain-cells":
     const: 1
 
+  amlogic,pwrctrl:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Power controller registers that hold the memory power-down bits of
+      the domains. The secure firmware switches the domains, but leaves
+      these bits to the kernel.
+
 required:
   - compatible
   - "#power-domain-cells"
 
+allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: amlogic,t7-pwrc
+    then:
+      properties:
+        amlogic,pwrctrl: false
+
 additionalProperties: false
 
 examples:
-- 
2.56.1


