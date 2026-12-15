Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AFC4606A321
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:36:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ySGtolMs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CZQUhN9TkjkUit1aIVub8JdXJn7w1FAWqYuRj9r/ZU8=; b=ySGtolMsc0zlVU
	JOZiiLINakMHlHgRJoahObiy1pgXPRzxjFNev+ClpQ4c6+1L64eAaUcqqCZbBj3YIy/r55mzHlBHP
	0huzPLZu4bgI5BO19tuV2dYDAUCrVJea2pnpxd8HkAzJ4lXJJbwTMWw0ZSZFg8FYRky5K11kbPYsU
	2UBTLdhr396fjm4fW/xyfkZgFjvs2133UWnCza7WxJyDceom2pOhvFplkhgFDtOqqBR/WyklxPVcI
	eW8hDI+KsBw1hNtDvu8hOhOMiS3N+kfwiBFLTwdxNWdn8GhoCS4Lh8ffz426Q/44X5XiPWKXUMfdj
	0Yn6wkGXfSmGvLzAd29w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPtN-0000000AAz2-03mT;
	Tue, 15 Dec 2026 10:36:21 +0000
Received: from mail-wm1-f42.google.com ([209.85.128.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPtJ-0000000AAvv-2xl7
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:36:19 +0000
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso5376185e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:36:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330976; x=1797935776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZQUhN9TkjkUit1aIVub8JdXJn7w1FAWqYuRj9r/ZU8=;
        b=KxDbUnICrqi9SCezpkcD22j9v6cWLzDMN/JCSC5kW7J5dpMfX06mvZHpJSLn4YaxrK
         XTiyvYWlgE5W47BDQ1D0kRFU5wSopBM2l9njllourFE+8EsJN95wSHhRTyeEFX9rkq2G
         KbFvk+ZjAIqnNOOkOLB/i/iS2/eFtWop9YBdkPwZ7zfqq7j2z0vgUoiZ9n5Bcfam8X2j
         82+uPqFfcqexmS7RT7mhyLOMMHwhkRwBqkqvk8C6jJJTFv6wu2XVE7BKnJR0kMqKoo3j
         dlF86TMOC1+rGrdxg1PwxmUwyckcIatryan9z6DOzLK4oh6rnSewMFBL3DX36C0TNch5
         n3IQ==
X-Forwarded-Encrypted: i=1; AL+hErGQdQuw12cyrijzqsKduAucR+XrzvI9g7tFhAasM+nO2/PQK2rlYqoevLB7f9IBdXlpdhvxpWCp3xfx1cVC831M@lists.infradead.org
X-Gm-Message-State: APuU4Z+I9pAIuoR4KiXnYMdjXtwt5Iz5P8qrhu4ojFtU+nQM/V8IM6wg
	ZhRjxhyU2UxObdoua1TwN1vAK8w6YzvTTbcgWJTIkav9Ptio7iXqP//r
X-Gm-Gg: AZFdTZfjWwsWeNXg+c+Z5iaY5Ostbyk6oATZWyLG2QY7sVARCr2Msszk5RQBk0Pg4D1
	4H8m7glmIA/M+xuYL92I6KaExOxoKzCXrdwC83fCbcfukzKbTTEJiB1sHhQO2sxeyz2+oUShmvq
	l5lSjGz7ajjr/CtLJbR625rMiHPr8Nmr0pnObA5sl7jqyUslLpZUkbuL4avMlN+gLLjaxuzOTKk
	nkOqOwqbSXZqsXs6fD6EbCNP7w0AEmSTMmVtalakZNrwFNdqIEta0QShNjg1IUjqQAfb/m9euGX
	xdT41V99UjudiZ+61eBnVH6TqxPEIPN8uDtCJSp/o+PzxLS+1ET7X7XLu/YRltIc1MP+Yui3p6b
	SZvy0E3NTWeiwfkQJDPcnxTQ1nfNj+EpNawQbNVSZrS37rha9V9YpT6EzFveY1iT5chu+Kz1cKB
	STai9KyQzMZ9gwF7bEwwvV9TOIXnwgUPSPL3ZkZkQKfxrAkRtomd70eSvysIKOzCx2nOatTNzfF
	4REmIWNEqVMTpiNt+927PpmY7tcn5DWu8xa/wbcFLXavoDFnFgo3oKwkdZ1vwcNlPqjgpiTBAPf
	hGDuBQuBgaNB99p+a+b07JFAcDTnEqVWTvLPH40iGONJGManypwooCODxT2SdF9N+sWFgw9TN/v
	SOy6Sr9p2N5XdxyuF94MYI2iW
X-Received: by 2002:a05:600c:8b34:b0:4bd:7f88:421f with SMTP id 5b1f17b1804b1-4bd8b933cebmr36516855e9.1.1797330975555;
        Tue, 15 Dec 2026 02:36:15 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e977cf782asm2611452f8f.6.2026.12.15.02.36.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:36:15 -0800 (PST)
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
	linux-amlogic@lists.infradead.org
Subject: [PATCH 1/3] dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
Date: Tue, 15 Dec 2026 10:36:09 +0000
Message-ID: <20261215103611.49320-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215103611.49320-1-tanure@linux.com>
References: <20261215103611.49320-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_023617_757700_D2DDD384 
X-CRM114-Status: GOOD (  11.32  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


