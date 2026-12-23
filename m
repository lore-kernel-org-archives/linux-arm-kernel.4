Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B61D3606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 09:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b0NiecrA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VlX4QViR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UMJIXRSHxgvLTWoQq7pq0iU7goHK5ZcngfrBGuVEje4=; b=b0NiecrAv8F0zX
	+DicLIdn5ZoKgI9bxIgDvkingKUZI9FunVlQ39ZW3vWLvPO3OAtj5nXYSLStknOTMKnNTkuNQZO6F
	psu/FFaK6xx3Zz7FBvsf6N8YlxvqFzPj8nx3RGT1xTaZ2g4GeYhSSZ3x27u/OVGCrtDtn7oNe7IsB
	NR8VACBmCdsKuAhmqK3XZkGH4999mdgqDdJdGU0rcBMlCORhhzOYRnzLSvPDY/QpN1fbmNOI1KeFk
	vjzYGGg9be5t5ZYm3+ZAgdtcnXR0thrbU4Tj7OFdCfhEmenkNPG2KPgI3+8iOj+Yvnf3lwcha+t8u
	Ql90DACry7BiGasrDrQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJ5u-0000000CvwG-2Uxg;
	Wed, 23 Dec 2026 09:57:14 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJ5h-0000000CvqC-2Fke
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 09:57:02 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8f2468a852dso862379b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 01:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798019820; x=1798624620; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UMJIXRSHxgvLTWoQq7pq0iU7goHK5ZcngfrBGuVEje4=;
        b=VlX4QViR2qEfly3i1f3UkEG9SpJZB0zEkkPXRb+egI0Ig/ApfK0rFjAQZEgFwOgjM+
         OIYezPz5cYWOP3EgmjWqNBjP6Hjpd4RJ/jaO8cKJeB1LGfyATuRAepqNlIulNUY8GW/9
         Tqcbx+AdCzKQBgtDJlcJsAWLW7ADLkRTyjLfWKoEQmP0hkFRS1X6v30u1+KzlJG9gZAG
         Ucyb6r7oX9hetPkKqSiOq6gJsglVEpxuG+Hc4cSsYCisyPSvxzk9QAEdjI0ePS0plPYw
         xvjetN+iWvnw1NX/bd0FhZgnSVJsuIYwW4Nu7NmCObS6dOfJ+Pv4cDp2TXM+OMtqBwzf
         R3RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798019820; x=1798624620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UMJIXRSHxgvLTWoQq7pq0iU7goHK5ZcngfrBGuVEje4=;
        b=eoGnkZU/04U010Z/175JL4dyYCg8UbsTKkMOojDlITi98La8O7BfjCyv5xAgY3XIKP
         C3SPOwLjd0iwz8vmMDEY1/0kLCwiC+N7nAMAlP2p8ifeESqOJc9dVw6xYD0X8mkTZB0L
         9lxJ8B8yr//oI+IN+U1zmKu+6p6aVQpUWqj9wk4/GtzcK6ksX5tVdNlt5/7FJ9Riu3OP
         UBvXMKXh2+jjUOD6x1oP3EAhCZ/6JbWHdUBV4piOuvaIl0xgBu4RyWANE8K6/ofB1k+O
         USzZukoxVX9MKBiGbrLpbVuBmyBglOE0KNfe34frCh96xL4u2OVNHgbR+27raPU7XBBr
         4f3A==
X-Forwarded-Encrypted: i=1; AL+hErF1yMf1a8rg42kmdPZINJ2dbDSVqi3AeVac1+IVwhZYLV902V8JsTfIcB+KM55tztO8T5GV185FZUaQeIIlsPWl@lists.infradead.org
X-Gm-Message-State: AB4q+uEHMq/AIY5V8EiPidQllCs/iQsQUopxuN50j575gYH4fKRr2ZuP
	YW39hh022u+KzdwDRPDEX8fhthyQtz12b3lmPGvRQeU4VN+wuISeFdzG
X-Gm-Gg: AZFdTZeih26L6DMzKG27JqYZjjR/GB/LSq4KHt9FmPrRO9oaTpvmifu2Y6ODVcjtsMk
	RVJu3Xkdbj/kZpE5v94mPxQAttoaM9Ta1iqyqLZ8t1qE6LRg7fipkbrTtYSRMl/8VUN128J1OtE
	b3c+4knquPcZcl1WR0o2DtBgtwo1sO098cz3UHRBm693NXXCQ9pOY9+5/QudYB6C+1HHWAMniRg
	U+AzFF91pmmviLGFlRhIRcvF37IOxk+K5AEFQHnWl+DT335tp0fhx6eqYJYShTks44kmCktY+zG
	YXiIkaWhL3pHz2KR6xNyuvOxqLHcyyObCKDOpnik9i/le4RnZbjJ4ruW11j2nWUjboH8WCRXFUy
	ejx80bMNcIX/pKNBeWOJhoSWsPqlmF5JUFsBnzuKk3JjUyxuWSdMjakTjV35wvDlUWJcJ2Ulef3
	y6sW6FSwe+RlklAN0bDr73YyoMGhnHKD0+kqQ2uaj0qY896oJjQ1ococ3VD6TclIWgVlSuUmVgz
	UWfKbXrgtzzNzcRMeeXL5jwRd7IxHmMiqihTXvCGSGKG8h2Jf0zB1hLjlq4NdaXXyvbBUoXStNB
	/Sbh5G49SlFIrtqxOz4ymCBpazFN1lQvTxnqRExUc16cXmgsN0HemgB8stRIhvoe
X-Received: by 2002:a05:6a00:f97:b0:8e0:89a7:201e with SMTP id d2e1a72fcca58-8f274e29aa7mr4298827b3a.52.1798019820442;
        Wed, 23 Dec 2026 01:57:00 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm10315005b3a.5.2026.12.23.01.56.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:57:00 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>,
	Chuanhong Guo <gch981213@gmail.com>,
	linux-watchdog@vger.kernel.org (open list:WATCHDOG DEVICE DRIVERS),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	linux-mediatek@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	Akari Tsuyukusa <akkun11.open@gmail.com>
Subject: [PATCH 2/2] arm: dts: mediatek: mt7629: Drop MT6589 wdt fallback and add reset-cells
Date: Wed, 23 Dec 2026 18:55:29 +0900
Message-ID: <20261223095529.953352-3-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223095529.953352-1-akkun11.open@gmail.com>
References: <20261223095529.953352-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_015701_588322_D94CFFFA 
X-CRM114-Status: GOOD (  12.59  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MT7629's TOPRGU reset configuration does not match that of MT6589.
Remove the deprecated MT6589 fallback for MT7629 and add reset-cells to
to expose the TOPRGU reset controller.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 arch/arm/boot/dts/mediatek/mt7629.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/mediatek/mt7629.dtsi b/arch/arm/boot/dts/mediatek/mt7629.dtsi
index acab0883a3bb..6ec10a295f0c 100644
--- a/arch/arm/boot/dts/mediatek/mt7629.dtsi
+++ b/arch/arm/boot/dts/mediatek/mt7629.dtsi
@@ -141,9 +141,9 @@ topckgen: syscon@10210000 {
 		};
 
 		watchdog: watchdog@10212000 {
-			compatible = "mediatek,mt7629-wdt",
-				     "mediatek,mt6589-wdt";
+			compatible = "mediatek,mt7629-wdt";
 			reg = <0x10212000 0x100>;
+			#reset-cells = <1>;
 		};
 
 		pio: pinctrl@10217000 {
-- 
2.56.1


