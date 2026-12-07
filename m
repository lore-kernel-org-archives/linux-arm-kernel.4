Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C3E606A322
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 15:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vy9iZ1sd;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=U+wFIPin
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=; b=Vy9iZ1sdMp4xEO
	4qe2Amoz2sz7He93LAvg6ks5/4ym2T3uZXtajtnNH8LZYunuQw6oFMXELDQgmpzHNe935KDlodLuE
	OH5Mk2F0KTlOhN8hTrecZP2d5g6rF+hPKhkXFcLoF6cogHJ1Vjf52E4zgQRjqonlHPrzp0zPQ88v+
	0Kq4DnjT0q37NeAxcJNVX7Aads8kOQ/7e5DVpmNE+ZqzlizlL+beayAN/SzqJzksEVj9PYDTfGmoa
	d00uSSn6Hrhi36wxnUYpJkuKQ2yLo7XErAZLtpXyoMY6BTsc/DyrjjW/cuaubtOk5QiexHNkMs5Uf
	v2F9MhEEyOUZWJ8sYeHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaavH-00000006HqN-0Qy2;
	Mon, 07 Dec 2026 15:46:39 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaavB-00000006Hle-0VSq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 15:46:37 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so27608315e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 07:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796658391; x=1797263191; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
        b=U+wFIPinnDG9f7GjA60SGP5e2dJZWPejmfXzdUM9tFdxRdB3WulqSLDMNThnRyYjIt
         +X/n0NQvGKFUrlqRbt/S3uJ58Y5/BmLaP1yize7UTo20IP+cFkUhVO09pOpYKh+CIyKt
         /5ZPdmq7v0MvYgPCfMMSNY2MyLaEBtjy1ZttfIUs/I1J7nPEmVX1SHdufPPBcLWiBSaP
         2dvaqLafMC3+b4O9j22UiZQCIkcuI13UdHgf57DREgB1VD0fiPyNW17QaOTJyHZcMiZG
         6yfbEn2f36TxkQk/A5nSTJ34oTjDbvCRchUJKy/W3fpBitbndSdWBldnhZ3i38WL+fzO
         sa0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658391; x=1797263191;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
        b=ZKHugDbh/OMOzzmnl797TgenJBqW8B2WXZ6GNKDZhN283Ra6V0kgp3kM7tZ8I5oW3E
         zw4tf4TktIeHoiRxm1CAkNaFkpvqYwsCTCSvxcQbVjLw//Umcb90BMQy055BNc37zroH
         4VjfYC8MgWJRyXBP3oZAmP/zzPXaa6YlVSX4fbcUrfgTYysSuMwyer4/yEQsZgl1/8HQ
         otGie66d2IS+xmzgk22iJVZl5pN0IvMsrBGB6vyt/E5hJnnS7OFibhKTPZ/cv/WkIMHo
         5Vi8nk9vh/RvvEtOCXVZ7/orDDzXsMEcBZWc3+fIcFXO3sWBdq5q3BUleP/f3Q0Sr8cf
         wv2A==
X-Forwarded-Encrypted: i=1; AL+hErGLQCd9aRRm4nKLo6wKk7XPGyIxBVuYTr8zp+3jnJiHDzopaNwhlacMwrRAaYAZRmYhON81fwBRUXmGQdk2fnAv@lists.infradead.org
X-Gm-Message-State: APuU4Z+JpPiXvZkVcGedTKGWz09dDqmnMRdpNeVglv2lF1eBhd+sAo4F
	RTfOGOliO6JfAG5uWxVwlferYuIkX1BOp0Ymf/H1Y1Mwxm4KPW1dbi7AXA9+3z+oisM=
X-Gm-Gg: AZFdTZcE7U4P05IH4jbjSWb7S/pBaWLioJpEUubWU780DCRr7VN5Wi+sJyy9wW6dGpo
	ZsJSrTlJteEdNA0XTh9PIu8dB8vY59xuMzFGH7MEa5yh3kg96aVkLcib5WEB92ME7CU/JSWCuLh
	p06AbGtAsW5flAnRGYZvBnYzQjKLZWhJwB9XSlEDoCjFWh9hAZ2pbAwUBNPxHvxmwG6AHNcWtUN
	/5sT2z1oFB7IyTKunZjODzauAIz1ByWf44V0CFzqBqFP68y5ELbKYJjsGnrda5b5ZBz8N8EXqsa
	kDTdZJzLoXPbqTFdnNsCcDOZNPDx1yVDCcfygPM9s3MpDju4WcIdXoBSiuCPLpWhIjnV5k22IAC
	QSDdMEz3SUVtOaL2282x7V08BBR6FljiIj9pKyWCWxfJlb7tCHwSdY/Kxwr8nPQ9m8cSdBWD1RJ
	RdZ1SZ+SfR3rPRjPQwSjuig3ibsQRvKKvpXdInoRk8lk683rkuT4a/sgY83YstAZWgE7DpqIKgf
	BOkIt8JzHjcjfxcxRc6xdeoqnbU2cBiV3W9PrmUo3wM70CtqSlw3fHMYnFRuoF4j5gmgoL/JMZe
	6AhYI1zIfwTBR5k5j3ByXkSpasZHC1qWCsJRn3q3mbptw6glY8AmEIHMcWGOag++yAMYuwwpQg7
	RRA==
X-Received: by 2002:a05:600c:c08b:b0:4ab:cc03:7f60 with SMTP id 5b1f17b1804b1-4bbeb8d1104mr160174325e9.18.1796658391155;
        Mon, 07 Dec 2026 07:46:31 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm306915845e9.11.2026.12.07.07.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:46:30 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Mon, 07 Dec 2026 15:46:20 +0000
Subject: [PATCH v2 1/3] dt-bindings: power: mt8196-gpufreq: Add
 #thermal-sensor-cells
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-mtk-mfg-thermal-v2-1-794816882aa8@baylibre.com>
References: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
In-Reply-To: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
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
 Moudy Ho <moudy.ho@mediatek.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_074633_204713_367F2E9B 
X-CRM114-Status: GOOD (  11.51  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


