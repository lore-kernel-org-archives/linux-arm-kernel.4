Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5678606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uKqs4LMf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kiaQX6kY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PeqGRlTa6kFl30bB8ZwYsek8E8ODpTJznR/SwUdHOyU=; b=uKqs4LMfmq+auJ
	orNMtl3TWHKxnvy+u+jNeiifBVOZHrbdn7a5H+2wJ1yQPxXOnpFbhgSGnHnWzZg5CTbYYflKEIsNp
	e6U3Fc2/i/RerIvk/kv2Nh/3JufIAAKR14bB2Pj44kEuy+W23IRDPVapOBGPFc+uPO26XorF4/9jV
	NdKMxpFVW2lLullq6xLab4DDjy09ipEiMK9cTwySlehUlE6CzIs9hCNAmyCYdCkMGttm0khX9YEEZ
	gyqf7AsLWuX36lUFpmbVhNwSvz2Wukh+nsNcAdET75mpVGlxbN5kX7FwV3dHS9o8TAmP33/DOVamx
	WsGmoGehUnLVTEH5qBKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg5i-0000000FkJB-2S3f;
	Thu, 10 Dec 2026 15:29:54 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg5f-0000000FkG0-17Dl
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:29:52 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so579827f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 07:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916589; x=1797521389; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PeqGRlTa6kFl30bB8ZwYsek8E8ODpTJznR/SwUdHOyU=;
        b=kiaQX6kYbZr5RvIroJIEQhc4XX2UafxGIuS+zWYTeYJmOz7zLoMoz+9Fj4TsYqAUuv
         FP8C5PK4fq2xFjf4vvIAOO/M+vsXnTp0cCN8mzllpl/lQM5Gd9piypXxlT7aLvSRqsHC
         JLuW6KgCp0TW/cRznOpCRww7wAPzuEU1ochYhk6oK5N6CigD6v6BTck6FVetT3uNq0m3
         Y5KyRmJtwjBbXHvlK06ikdoBQqksTOS8b39Axmd1iHPLNldhTj2Niv4bE0T11jjeFB2H
         sQUIQ2yc/0vNFSnFFumDfeZJ3Dgwo+FALIrHQu7hSsP8FllJ4pzBmc3+Nhidx8P9L18r
         7jeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916589; x=1797521389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PeqGRlTa6kFl30bB8ZwYsek8E8ODpTJznR/SwUdHOyU=;
        b=E+XyAsixKD7P9THBekaNHHWZxZO+HHeLgaHjzAI1wmIFkJV2NLZ3Wn8xIoKOwKQ2oW
         IRaDM9eWoXVtEvQs156oGo3NCmoLmasSYDmbWTrJiiWlBkgyVU2E9Tvkj9iBVZBrsih6
         emXyc8IDZNnK4iSiRTq4KR++E8Ez5SZIbLmDBWzZ29aFmaifXvjBt/szkCqB12MvDsK6
         lzaAA6jlCYO3UF9z/nAatoDNspiKLRGZik9tbwRyybbuQHii4lI74ZJo5RovaoI9ELaT
         jR88EC0bAiDddqMivhju+LN3y+3A1S+GkS2X3mba4DEFqRRCyM0b8SZGsqY2sCgHWHJQ
         EV6g==
X-Forwarded-Encrypted: i=1; AL+hErEJk1/w9Ky/tW6miY0h8HVAoxhtaBcsz53huTk9O+kbJmSbIYEB13H0la32ArC5/oOUcrbLULW79aLtUIuFdpn/@lists.infradead.org
X-Gm-Message-State: APuU4Z8j+x6+xOa0OQqkUoKlN56ZZkt/Jcx3HzvfW5SkD0oGqybJL4hw
	ennXcep+rjP3o/3ZFnbDWeVSM8z++F/K6t5Ud7FF5z2Mg6X5nIP+u8iT
X-Gm-Gg: AZFdTZf0mh00jCYClKfyFQQL2hRHMzr382xgsA9bfpm1iKn269sDUHgkA3np/EuLGaR
	RjOcFXH2eRgvbVn1agy99xB2z/kKFRoPF88TNB3EGdz/GiodB6qwj5nkbf0OhT7W20veiJWuOAB
	9MaUeYjEBAH7vXJQIu1GDT7Kog61P6Aff0CDn1xyqLgpu8xIvnQZVnvMebtcParzuzQdIRDTCpl
	9p43Qf2tGAIDIvlX8GcSvu17gHiEqomja7TV59nK+PtTLPOmRcjTZcHKmxdNzFb/45DC7huYSmu
	Ny5l7kaXmpxy5K5nlHHEK/qEfSIbbg7rPkXv57agWvVWa4/5fDJa8pBuhFnxD9aIgEUTJLP8naQ
	VwRiXAhabsguXttQNs1YbeMCymtDic6VpQPpDjSBFbjXn1T5fraiBKRZ/NCUNYSotH9+8jplIOc
	6j1pO6QBuna0UxerWrANBXTBKBXIDQfHPu/6NbJAl0/1Hr/t+mnB/XUu3wtIGg0W4rkfwVftvB9
	vR+L9iklrDU1Dc4Y9H6Iq3VXPbPrrk1VP9GXVdK4PhZrJilHhFX+7fbk/z9LudnbbVJ99HBcQ8J
	hlvYp5zUTiHS5do2LBgFft+b7y+9BpTsjqGclNk8gbWV48vOw0t1+g==
X-Received: by 2002:a05:600c:1390:b0:4bc:4e6:6a6a with SMTP id 5b1f17b1804b1-4bc0ecc486amr120985325e9.3.1796916589417;
        Thu, 10 Dec 2026 07:29:49 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm53997405e9.3.2026.12.10.07.29.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:29:48 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v5 2/3] dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
Date: Thu, 10 Dec 2026 15:29:25 +0000
Message-ID: <20261210152926.355111-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210152926.355111-1-pmazzini@gmail.com>
References: <20261210152926.355111-1-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_072951_317092_72EDC4CD 
X-CRM114-Status: GOOD (  10.70  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The A523 and A733 have no PA pins, the A523's PA IRQ bank is not
implemented, and the driver no longer counts it. Go back to one
interrupt, and one debounce period, per implemented bank: 10 for both.

Fixes: 11f25ac56372 ("dt-bindings: pinctrl: sun55i-a523: increase IRQ banks number")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
---
 .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
index 40fd54af871f..651c11de1447 100644
--- a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
@@ -38,7 +38,7 @@ properties:
 
   interrupts:
     minItems: 1
-    maxItems: 11
+    maxItems: 10
     description:
       One interrupt per external interrupt bank supported on the
       controller, sorted by bank number ascending order.
@@ -65,7 +65,7 @@ properties:
       bank found in the controller
     $ref: /schemas/types.yaml#/definitions/uint32-array
     minItems: 1
-    maxItems: 11
+    maxItems: 10
 
 patternProperties:
   # It's pretty scary, but the basic idea is that:
@@ -135,8 +135,8 @@ allOf:
     then:
       properties:
         interrupts:
-          minItems: 11
-          maxItems: 11
+          minItems: 10
+          maxItems: 10
         input-debounce:
           minItems: 2
 
-- 
2.53.1


