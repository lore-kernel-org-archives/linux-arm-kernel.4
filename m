Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89AE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 14:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YKFe/zLF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VpX6v+xw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HE9Iu9eWiuL7a0ETlRZXvhaidLZLwYzgHoVqDb4bajs=; b=YKFe/zLF19P8RH
	GNHfZQs8Mvn4WkjpMUGWnd+vNfKC99IiZE8lnW8Efta6pBoNQXVk0u+ECbbdxOTfZ/3bKpGNVvULU
	Et8uIdiDipYVWWoRHdPgAcOfcPQVyqqWng/8EmmOHI+6z6leY7uaDiDKOf+0EQfgBIJTfZQ9GMLAB
	cEIFFSnZCScHpja4cD0QB9f67qXFlvDvIPnWXHTsW5dzEK7niwEqw2VEW3OAoayao79XQ5b5WrPWk
	wBhjxBLdLKjs7ItI3VvjgYHZf7cErC4UzxCX1f7VVoMIVWBK4GwzkSI0RoUEdtaVr+fACDSP7wtHF
	ufOXqnTNQfGsqgzVb+JQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkGZ-0000000FJQm-2gEO;
	Thu, 24 Dec 2026 14:58:03 +0000
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkGW-0000000FJPp-0oaP
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 14:58:01 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1394167b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 06:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124279; x=1798729079; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HE9Iu9eWiuL7a0ETlRZXvhaidLZLwYzgHoVqDb4bajs=;
        b=VpX6v+xwITTMskVFXV4MRut48PFu8r5DmljsjImMm+rmTqzjpcWp0zmttczw+UJQos
         1eN+KNSMehJCDxzxN4WYEOfrZo8mcvopNOFNm/+p0bL9vJ4LIN3ubBie+ZTIiN33hdzT
         ykpMwXneLcA0wT4aWGh/TtaKRYAFl/UdMDNDFqE0xhciCIDb7YKynrhe4+BleDHEBtAO
         Ywc1xHu0WcK4zEwHfSgJyTSfKLHLSJGzkiZHQlmT1CyqWhW/0LMZkiLpDj5qqf4aY7rZ
         FYylSc58bmHfExjxfZ6J6Eo+bjJvMtoVon5sEiHCe39w0IM+3mEogqkA616IVECFsL9u
         XYAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124279; x=1798729079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HE9Iu9eWiuL7a0ETlRZXvhaidLZLwYzgHoVqDb4bajs=;
        b=UK9aqruxXyuCr29L4k2zicDCgNfMRZ3OFcjnNRvRs+jckfsGpWfSxgVYyjnaiK7CWA
         vby9VgxSsPNtfLn5c08flraizIs5TSzlbqa/nANROSTGkk6r8loa1eQeePFlyJ1/Kwv6
         KR/JWRrIR8jmikH2iroWh+mhyWq0nTk8p9arvl5GhhJk2uH2exQmEvvyJCH3UBAmhgTv
         SpqYWMdWjncMzNheheG8wj7r3rbybA6MwTEh8L7hVPt6mwSu8jWGbywTofSTjeaWxkWu
         Is/cjdHf32/u5gBHIpPCsTyY2YHVsIl4gxsH8Bd4FNMKHfpXZmMKpiNaMAFzca1ZBuMt
         Je5A==
X-Forwarded-Encrypted: i=1; AL+hErEprs3sbkOqRMPIi5lGnWNXNHDmuB4+kG7748xdnby5MbasPQXvqBINheMDIJZxtrpABfyuhWNg12bQpP+Y1Yho@lists.infradead.org
X-Gm-Message-State: AB4q+uHPqL+dieYHGsH2JnXlDjYsju3DB438ZwPuW8xAgBN/BvExOpyz
	pbHRoaYl4tjZfd63zUUhIW9+IgH/qEwb7XlPK2Lf+cjn7oED2VkG1Im/
X-Gm-Gg: AZFdTZcFjd9cDymDIb1BSbBkEzb8qg4IGiHXQ5r6i6C1Qbv5PezOhNNu0eGHnOpceE3
	aeiJIwvCX0qmWhoDCa7+seQS5sFS1E1k5AaR7UeFiil9r0VHeUgLZP4puZKJWX7ayBOZHcgDSPo
	xpo96eX1s9Kl8nDhP0EUHh5meVwg+t0sTV6w7QHO0RJLdtfncW5FNi2xENQg0hFOEyUMyci/B79
	jHdHy9dN2jmSnsWcPnRokjhI1TN11JIKZA95FisEFu5CAxdpF5w99htfIF2VqFubyv324xMRCCk
	n42F06B9FLvW7wo5cufxtT/pF6NSr48Gb0YEigp1462es4NgZkRKVyNqFXrO6SgsOOh0acUesPT
	Ws3daXfN9+VMLzjyaXPcn5o+vbjddEtNsLoTaPJA9D9LVrnqF1KdrZAnFC00aUJvJDXT26M9oXu
	/fSaoSfdajZre0vbSNiJA9/Y2Dk1i7dYfFNPQGeGKWdMrKJMDWbsrkIYqNRYVDM+8+KVhdkvmQz
	Tcwa+YOI8j6Squ7/muchv86mR8bJJZYqm4yq3sKl7aeVdg8+pax2yPr5nNQRbS0mdlagrshTyGr
	a9lF4lhGuEEWjnNanOvNr1+UlPdFmE2jnNfe6Rm8aoadNYEZnYG5dlPqFGekIM8dtTUYcMcO51F
	h9TbyJ/YBvq7asfRr3ZoN6eRlVEQr0wgw+meRluqwLOg9JTtxJSdcVFjoAlo/alNt9+lUvAg=
X-Received: by 2002:a17:90b:3851:b0:3bb:884c:a563 with SMTP id 98e67ed59e1d1-3bbbaeb4882mr7697879a91.1.1798124279119;
        Thu, 24 Dec 2026 06:57:59 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:18ea:31bc:2e02:6ee1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm20644037a91.3.2026.12.24.06.57.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 06:57:58 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH v3 1/2] dt-bindings: arm: mediatek: Add Google Tarkin
Date: Thu, 24 Dec 2026 20:27:44 +0530
Message-ID: <31a0a6a0840ee72855bf6fc915d4533f1eec4295.1798123859.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <cover.1798123859.git.sinha.aryan03@gmail.com>
References: <cover.1798123859.git.sinha.aryan03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_065800_260635_FA1528DA 
X-CRM114-Status: UNSURE (   9.88  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tarkin is an ASUS Chromebook (CM1405, CM1406) based on Google's MT8189
Skywalker platform.

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index c9390d2a8..7050b97d4 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -391,6 +391,10 @@ properties:
           - enum:
               - mediatek,mt8188-evb
           - const: mediatek,mt8188
+      - description: Google Tarkin (ASUS Chromebook CM1405, CM1406)
+        items:
+          - const: google,tarkin
+          - const: mediatek,mt8189
       - description: Google Hayato
         items:
           - const: google,hayato-rev1
-- 
2.46.0


