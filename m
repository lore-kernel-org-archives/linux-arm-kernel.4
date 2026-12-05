Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2151606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 17:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3opr8pua;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AGwrJva3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wuLNB5/fRRUmbi9fgOOiJ1DVX6gHoSfklU1yVrc1tFo=; b=3opr8puagHAKGk
	iGSCVdvAboIprRNyGm+W1fNFhnSGD7cOicgrKUojbW12yvuJJshWDAPmgg03YzR7jV33E2CSFGYl9
	q0ddiqDu7CSpb+3koEYEFS1HFH9slAF8tBP475vuKTvg45a89b9OEdS4pocxqKBexc6WzyeZ1PURc
	u88i063CMTs6b58yajvUog3qdFpTxtq/Y7itGIkXKvhixqunhRpbxJmm6mwsCq8YgN6OfVfrDwu/7
	9O7KsrRFttOKDARR8RXWv4jdp2QLvx/3aLm6vXy4qxUjl5FZhxKIhV+sPa8K5lPmOh9mbuQoyjUBu
	vpJhQoX7TrqOrdDh+MvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTG-00000002gzS-1fIl;
	Sat, 05 Dec 2026 17:22:50 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTA-00000002gsX-1865
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 17:22:49 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso1451652a12.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 09:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491363; x=1797096163; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wuLNB5/fRRUmbi9fgOOiJ1DVX6gHoSfklU1yVrc1tFo=;
        b=AGwrJva30XlH4dKqbnJnM0oeEX731eAmR792hicj3hzY+Frk8kZTrCpSxSwrhK0mFo
         0tgcVxiIxsKcpjaiAM1JTI2uL9gRyJMEu2Ovy9R3usSfjfekStfCzn8Ytas8krsqTHDN
         0gwu1ntlfqBjs4yxfl8jBj2nA0okk/dCCh5Px+NelqwQRCWvvP80ZqgeFxWweKvK6Mrh
         Jgrdppb1i9vlPCt3qa1qt3kOecxT2g2Mdqoq5XLBDNHotHUpjTsR8PdwgkvUOHgJjW8z
         4xYwgv7LGo74aCkMhHSvm0dLBLvF5oRLHM9wiX1ZFwO48Up7fXIiebrKISC570iAEtra
         W67Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491363; x=1797096163;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wuLNB5/fRRUmbi9fgOOiJ1DVX6gHoSfklU1yVrc1tFo=;
        b=VFPG27yOmOpU4yupR0JCUs1URkR9a4rVLxvXtw29kRaLytqhLFGc29Yzj3MsUlAFUd
         peUf3qjQHjnLl/DMqTHDwzfOh2N3MAt3YPZ6lGoJJL/H1mrL46JML4KAcwZEQfIJHZVU
         JUzFtM+DoSPhe5THBL6H6vyijver1KSAislaeF1Nw6D6UNIjuMl4/kv5qg99KzdiCKOU
         lAhf/HR4V2z+Sxn6+BRq21/Yzoe1bfZFp3E0POZjk0Bj9EY+znoUGigz6G3WIGdalWiU
         o4VVUEuW12BUy/bMegGKPLnPkrkZGbzRNsDMh3UNzMXe8ge3O6Xc1mbGvCzUXZqjCZit
         xBUg==
X-Forwarded-Encrypted: i=1; AL+hErEcMEYovdCwUC4leNv1lzLfg9zNaQwYwcq6HjJ52mYXVfQixCNqBAhvYg6tdj5xDWqbVx1aBbV7dZUEWoO+i48I@lists.infradead.org
X-Gm-Message-State: AB4q+uEELNq9r/LY24K304egwPNumrFRk/4CGowAfBoSdxeJs0WGX0mN
	9gvGS2GglFfGlYhKWrMZlaEx0awf8uI/srnGZ5er/xv9H/4Ec/JyjLDF
X-Gm-Gg: AZFdTZf02IQFrrJGT0e+AynRe0un+yZknX0hnha61U60tP9JkDIHKKIg/pvUR0yWNeL
	MsXdTOCULFl1zwEhoSeozZHVKWpCQ651WsvEhcLlCU7slEZUWHJRPeoTn1J5ovtFNss8GdF33/g
	hGmwx5tRraGOC/gmQFXDXUDS2c1bbOXa9+LmAxYVqNottdOEi/R3pn/e+mzwZAjoiVB6dwsN6oI
	rT+PcnPtpR8jg2vD4R08OKhxYS98y/F2Sq1GUEk1oCcx2dOOtFWBBcGBoaGX1Y5/RP5s9dpeZYI
	35gVslA+DS5PFUCmEV/oHLnJwg1Km9huQHTlHar7sgkkzjwfpP2rgb++MzQLR87rKn91K8BArim
	ZB/v1tujcPf6NvRxzrY5nQlIkmQ2HC9piNOfhZpbTmKAtScWqYWEPbvXuiZ+1KKNy7ykYxIYF3t
	zkCLr0FXw8roOcLBHICi8P5PTb6Il+YVsf88Df4S0aWciC8+1lRQzykqu8YSI1fUiAlVDDtbD7g
	IeI0mrCTJnTS9pxSHN0dIk7zF1MTWMNo0dXaca/BaKHnQNmfqRO840Xzm1zGTXSZG25scjrNh9I
	8rOUUJVYotBxElFBxZKioWOOs8okWrXbaU5+aMZr5349+3URS9VBzgcyJqaBjOdLMuQS/mSCm96
	Q9/K351RrSXKwXhyFWwVYbb8yCLX7znwTVsAMwC36E5pf
X-Received: by 2002:a17:90a:e18d:b0:3b3:ab75:c940 with SMTP id 98e67ed59e1d1-3b5e0653237mr5283185a91.18.1796491363304;
        Sat, 05 Dec 2026 09:22:43 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:43 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 05/13] dt-bindings: net: mediatek,net: fix the ralink,rt5350-eth constraints
Date: Sun,  6 Dec 2026 01:21:44 +0800
Message-ID: <20261205172152.3142989-6-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092244_368807_87626571 
X-CRM114-Status: UNSURE (   9.89  )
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

RT5350/MT7628, under ralink,rt5350-eth, have no ethsys syscon and no
WED, and fewer clocks and resets. The binding still requires
mediatek,ethsys and at least two clocks and three resets, and allows
mediatek,wed.

Only require these for the MediaTek SoCs, and disallow mediatek,ethsys
and mediatek,wed for ralink,rt5350-eth.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 .../devicetree/bindings/net/mediatek,net.yaml | 29 +++++++++++++++----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index 6bbd83c6aa..a7291852bf 100644
--- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
+++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
@@ -31,11 +31,11 @@ properties:
     maxItems: 1
 
   clocks:
-    minItems: 2
+    minItems: 1
     maxItems: 24
 
   clock-names:
-    minItems: 2
+    minItems: 1
     maxItems: 24
 
   interrupts:
@@ -58,9 +58,11 @@ properties:
     maxItems: 1
 
   resets:
+    minItems: 1
     maxItems: 3
 
   reset-names:
+    minItems: 1
     items:
       - const: fe
       - const: gmac
@@ -442,12 +444,30 @@ allOf:
       properties:
         compatible:
           contains:
-            const: ralink,rt5350-eth
+            enum:
+              - ralink,rt5350-eth
     then:
       properties:
-        mediatek,wed:
+        mediatek,ethsys: false
+
+        mediatek,wed: false
+    else:
+      properties:
+        clocks:
           minItems: 2
 
+        clock-names:
+          minItems: 2
+
+        resets:
+          minItems: 3
+
+        reset-names:
+          minItems: 3
+
+      required:
+        - mediatek,ethsys
+
 patternProperties:
   "^mac@[0-2]$":
     type: object
@@ -473,7 +493,6 @@ required:
   - interrupts
   - clocks
   - clock-names
-  - mediatek,ethsys
 
 unevaluatedProperties: false
 
-- 
2.53.0


