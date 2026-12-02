Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4029C60A6F5E
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iVLOhd+7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0CDwktfE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xnIclJCg1dODuaL5Rb9LtavMvY/G7TkpSjjLxXARS/8=; b=iVLOhd+7FEluMW
	IWDVEUepuC+UjuXKOj+90aQinbXH4gH4illPUWqK3P0o73V1pgBYBNZdKq8E5/zL3dsVE4NV/Li1b
	AzoqP8V/RZnQN44D3fbUXUNthZAROsfDAZ5ueZaET1DWDDeDPbNQN63jV4s8WhNosEn/HPI9/uUSS
	u3Kf4bhL3yNjMxpqJ0Nlbgnz+WmAeqSPD4KhGM8htScUJDv7jzltkXzNBFDGP3EsKL8GPuvM4PlCG
	MHX8sbD5xRwU/wblleAAhECrlSrMNwl40URPCfLpKFo0PJyXlcPM48uhw7Yj1x4ZG61gwoHUoiQsz
	feHc/ypqqW2svtyZUYtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFM-0000000B0cT-0Qmn;
	Wed, 02 Dec 2026 10:07:32 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFI-0000000B0Wl-2dIY
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:07:30 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-490d59c3edaso8783948f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206047; x=1796810847; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xnIclJCg1dODuaL5Rb9LtavMvY/G7TkpSjjLxXARS/8=;
        b=0CDwktfEmU4Lb9UjXhFaluG/N1UjUvdG3pBx3UUkY+bJs+3d6blCIKv6k9PLKTNUb1
         N/cZdWOlMns9JQ0x4IwcFuX5kcQNvPuwtfQaZtfKkVsElJ5IK8iH0oiuHPjPSjtfzOA/
         CKUuhjIZ5QWIdXKYyNQy1OUO5b4O5xZyRn7Kbb+TflFSQXoVIBhKs9buP2cQkOZXuuCH
         sHXD5yLKSet/rEH7BiKfBoF+ArWyPH+8N9ALgYHajvs6ZRgsYrB2bbsJ4m1Qpmln6Q+g
         LkxzezZYLSeQdCRG9OAZT166kz+q2p1VPlQAy7d2/g/ecvP8K2jUD8asgTapT4q5VWXu
         PXuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206047; x=1796810847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xnIclJCg1dODuaL5Rb9LtavMvY/G7TkpSjjLxXARS/8=;
        b=g6q6iHlodD5dvZwtNe0YblKWCnm4EZOmG/EC+2k0uZOhGGafjkrAp1hCzFKH7+wIto
         bz5G2+jVVF06YrSxRjsBDhdvqrxySFR9r99oMpT9PTbnqJZ88VU+AU3jIKbTSNTdQr5l
         wZu8Y6urklUvr0rYdgz7g9uIua1J0RMjHgvJvx7KzCJ9dklkN1xMompOTiu4yCb/6CGi
         eTQuo80+GlxmzZ93Z1hOfKtogA7ThPOefCEOjiIUJzEsNF5//YFRWV4WwMPALi5vxEz7
         wnR4DwJ4oxWFaugITvuFuJiSVbo0fM1JlPBj7oN03W4VfZIuS5Cn9onKV+2NujKDygkJ
         07tw==
X-Forwarded-Encrypted: i=1; AL+hErEnVgqeRbpsF9r9wQ4u5HTEplDfQwbZBRSQ3lzZj3L1e6VIrIEmTG6BTgNwamEdQm+Jaszzc9sRul9iZ9CoT34a@lists.infradead.org
X-Gm-Message-State: APuU4Z/fVcNFFkBneMW9OuUrZLm+DqJVOfthB2/6XGo3WziiYkS4yZNc
	Ii9THVwFLyCm7n/u5acMczSHBY3hK/VLvvu3sHxunbN2/vcq10TJR13y
X-Gm-Gg: AZFdTZdU9dMlretTwKqjWO2uiZ2AZxykbSuB1noAaME4JMSaVlHwbQ8SN9oo4eYutSt
	gCh8W1kgPTeYRnrjYjlM9jFINofqypRecCMGZRGK+AaOtGvcg373AZqqK8F7Ft0eflZwInOpF27
	CVk9S/bBZK83c7i77RGOR9/uZpxv+J4j5ihW28J0irIhCiq+VSzKPsXmKn+tQJiAgbeYFXRpzJU
	cMXqZTMZF0CqqSEvPg/9M6OMdKu8oQBUD+xiRLuKuha4awQOQG377kJluU+3zN0zhmzgcBS0E+q
	GCmTr4SnCUIjFvvSQbZgjE5u5thR+rJL+0B9fSQfSE9uaTfX7X6AKdfYk7VwdKgqECcwOsmVVEw
	XoeYhzDMB/DE4xyUBKcdKGDW4H+Wnn2Udm0NGcL7qU247ybAN9vRKldO7Pav8AQBE9G88ld3Fg5
	/8N6AdKl1aO2/xMJh2rY6HSnhw2lPpjX6iqx7uaDWFinlCzxkyTxqBOUVm85a/fo6t1HcaGHO28
	XBKcfWN3qr9PnRnk09+rLsW8zqrRAyxGIyWzusekVQxBneWW31/dX8bfu7uDc4Bw025ck/bg6s8
	KR/A20xyIZUZWd2XkPWGZX9MlbRVCPyVmJGqlwMOUu4D8//kysA3ad4O1/jqgQjulDw=
X-Received: by 2002:a5d:5f92:0:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4aa590a4fd2mr88592864f8f.24.1796206046574;
        Wed, 02 Dec 2026 02:07:26 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:25 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 02/35] dt-bindings: crypto: amlogic,gxl-crypto: support new SoC's
Date: Wed,  2 Dec 2026 11:06:41 +0100
Message-ID: <20261202100714.115460-3-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020728_726015_F46F8EF0 
X-CRM114-Status: GOOD (  11.35  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexey Romanov <romanov.alexey2000@gmail.com>

Now crypto module available at G12A/G12B/S4/A1/SM1/AXG.

1. Add new compatibles:
  - amlogic,g12a-crypto
  - amlogic,axg-crypto
  - amlogic,a1-crypto
  - amlogic,s4-crypto (uses a1-crypto as fallback)

Difference between this compatibles:
 * Different registers offset and the number of setup descriptors.
 * GXL doesn't support hashing like the others.
 * G12A/B and A1/S4 crypto HW don't support 192 AES key.
 * GXL, G12A/B and AXG require a reverse IV key before processing.

2. Add power-domains in schema, which is required only for A1.
This is specific vendor design: in old SoC's power domain for
crypto HW was not configurable, but in A1-series it is configurable.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 .../bindings/crypto/amlogic,gxl-crypto.yaml   | 24 +++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml b/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
index fdc39797a2a9..106a9d1fed69 100644
--- a/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
+++ b/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
@@ -11,8 +11,16 @@ maintainers:
 
 properties:
   compatible:
-    items:
-      - const: amlogic,gxl-crypto
+    oneOf:
+      - items:
+          - enum:
+              - amlogic,s4-crypto
+          - const: amlogic,a1-crypto
+      - enum:
+          - amlogic,gxl-crypto
+          - amlogic,axg-crypto
+          - amlogic,g12a-crypto
+          - amlogic,a1-crypto
 
   reg:
     maxItems: 1
@@ -24,12 +32,24 @@ properties:
   clocks:
     maxItems: 1
 
+  power-domains:
+    maxItems: 1
+
 required:
   - compatible
   - reg
   - interrupts
   - clocks
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: amlogic,a1-crypto
+    then:
+      required:
+        - power-domains
+
 additionalProperties: false
 
 examples:
-- 
2.47.3


