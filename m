Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0203606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 15:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GoB0/aH+;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DrlLVT4S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W0aO4ipShtITlNldVfpZIWLiBYSwfztOwd8OiQ3Wk3g=; b=GoB0/aH+J06G20
	S9Bno2UuJHb9KmV46O8Jw2ZP8ymuXfK4/e3bNjVA9jWY3EGIXvjro6w3lAJ2aMl4LvXB+F7qx5nW8
	cOa15NK8zQCLG9ND+6VCDy+Yr+HXKoLl1HgsmCzjm+icAu2LjrWVQf67vXu1KtDNlrr7A827tnSxw
	PvcC2KSrlyZfYXBSdcPxzPR36cX6i3Mc5fINLxyY2+byp92LMasB/KosexDuZeHxBQBWnxQpTR/e+
	qrU+VKu5eEsCCHKNDdNx82PS0NKSvx8QuTWDkH1MkI414TPeCJNdjMvNP5IzHtZ9j+31Qj5KxKVfN
	hto1ylQHUbw/LhcIXwCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrEc-0000000EE4L-2RPl;
	Wed, 16 Dec 2026 15:48:06 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrEI-0000000EDuu-1oNl
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 15:47:52 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1345666f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 07:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797436064; x=1798040864; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W0aO4ipShtITlNldVfpZIWLiBYSwfztOwd8OiQ3Wk3g=;
        b=DrlLVT4SMVXSOYe8xD+qbZ3ctlBpqzaTtGb3cYnxQAenpX0ulztL/H8YRrKC+17wgn
         Hnt+dUDWoQeBPNrhNuTff5WFxIa9aZcSxlK3iv2/x/mwBFLZhX919b+WPCG4RcbkTVnD
         XxKTC+qEYBOIaG2LLOMeaJBfQoLgjqTM/5hVZ9BsIRwwSG0NzlHSBwAjPP3kSPS+m0nO
         y3vq0u1HIQRtjdET/jMvwHt9q38n7+/+QsEB8ajXlMk9+bwP+Gs/uURqktu2aROwyRqq
         dFboiZl/RJ2VIOiOUAHp5jH8XaKZdFZi0VoOvSuEHe7+7yt6TSywA0EwUFuKsOw+bAT0
         Zyjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436064; x=1798040864;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W0aO4ipShtITlNldVfpZIWLiBYSwfztOwd8OiQ3Wk3g=;
        b=zZE0wo3FuZ2l+EF71d3N0K1XP9zbmedoKfY1NPziP6gISLQOrfTqUCVByf2Z7VBOkp
         Y2eTaDfDxCKy0AWgQLlczqXD/u8I9ColrhzrvTv6A9mCd0WLG20rqD7kvjIScO8N835p
         pQaEA3Om7yEIyfhucoEgVtbAwBybJLSPAFaaMnjDQKc/jnAzP+Fup9Ext8eD8PVAllUa
         2ocJsy1DPAAdPAgympZB835uNApdX8xpD2dfW2F4eFUwqNk5BIdiOCN2NZr15au3w8ml
         Tvto05gzRcN/mFe2y5VfwLoe37dLHQg3NxAy6tWih4Lp5ZgU/I1I79aOE9jo8lBKACmm
         AaCQ==
X-Forwarded-Encrypted: i=1; AL+hErEjWv3t84zD/OpZTRhyyEEjf1gv4C9QkyPNtRujuaDTpazbPv/RONBx2UlmZQTg/UnrV6mHzh8wtg5+i1omu0uU@lists.infradead.org
X-Gm-Message-State: AB4q+uGmB7SZiLWTI5GaEwJ4MMPBxluRCQ3XdwDiQLJNGwuOswJxwnZf
	9DSyX3Or4Rs9mC48tnJt+GDV2FdRBC6nA4HVhau712aLmmei4+mRZSyQiqNZg+OW7SQ=
X-Gm-Gg: AZFdTZdTRgHwikKy09iqF0nh+k0vRDTc3BMMRTmJ7ogwpH4uuJbXVeiTuhteLQPlNZQ
	H62zul7pWN4J8gJJ7bIMT34zcC9s+Khij/pK6ch5AFoXRSOUlr4/ET/eb85+Sw2JrzwvO1THhpZ
	Mu8nDGJh8eVPEOL/5T19uYQ6x/iP/voIP/n5TSBSH2nxkSmH/taKeUPn1WKKUvY9WK/0074TKtI
	a4Iy5eYQSo6AlZG+CapWgZ0lBBmNCwSYD9Ct5DNb3DWXGOsLvQmPAvEqM4RdLJAfREdfnogT3Dv
	KbHwlVmM4Tr8cZgtWaQM4hRxTB+SBgajoCHR6zK53b27KpriEnC2usUddcA5QTlpoqu05F5jS9F
	YVizz0iOKjv7JVPWJufmd/5Tr6qFjhOYkbsbfkYd+dnRuyxhnJ36u9+lI2mmaPud7FGiPPZ+PEl
	nunw2LMhiwlkMVn2DDjAKOV7hhjbc3H5eeY/cPb1br9ct5fuCAuMUv2v+T8+ikLn2QETvfgLXn+
	X0ET6CHQpCC00RQDwttzIqngL8f8Ql2VE9H/y+Y+6D/MWJeJGTtnKYE5+ebhTZYyApFFXFr7nRb
	Jy6gxFLh8obMtK0P5xEp5IUD20L14pr+CVcwIpuGlL+IW5/cev5fcaoWVYBekLF8TPOD8zLf1NN
	lWq790x8oeVmpI+E4nXZsHKU=
X-Received: by 2002:adf:e19a:0:b0:4e2:157d:9ec with SMTP id ffacd0b85a97d-4ea7d9938b5mr5036801f8f.43.1797436063830;
        Wed, 16 Dec 2026 07:47:43 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm6529341f8f.49.2026.12.16.07.47.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:47:43 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Wed, 16 Dec 2026 15:47:38 +0000
Subject: [PATCH v3 1/3] dt-bindings: power: mt8196-gpufreq: Add
 #thermal-sensor-cells
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-mtk-mfg-thermal-v3-1-46e033a34aa2@baylibre.com>
References: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
In-Reply-To: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, Alexandre Mergnat <amergnat@baylibre.com>, 
 Moudy Ho <moudy.ho@mediatek.com>, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_074746_838592_1DC0E21A 
X-CRM114-Status: GOOD (  11.27  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Moudy Ho <moudy.ho@mediatek.com>

The gpufreq binding does not allow #thermal-sensor-cells, which a
thermal zone requires in the node it names as its sensor. A device
tree therefore cannot use the GPU temperature that the GPUEB reports
in a thermal zone without failing the schema check.

Allow the property, with no cells since the node provides one sensor.

Signed-off-by: Moudy Ho <moudy.ho@mediatek.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml b/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
index ba7f506dee9e..173a5a72ecfd 100644
--- a/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
+++ b/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
@@ -89,6 +89,9 @@ properties:
   "#power-domain-cells":
     const: 0
 
+  "#thermal-sensor-cells":
+    const: 0
+
   shader-present:
     type: object
 
@@ -133,6 +136,7 @@ examples:
         #clock-cells = <1>;
         #nvmem-cell-cells = <0>;
         #power-domain-cells = <0>;
+        #thermal-sensor-cells = <0>;
 
         shader-present {
         };

-- 
2.43.0


