Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA62A606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3le5L1Dw;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aAWMemPW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=; b=3le5L1DwG40dDh
	E/Rrrgk4lHh8pRKRtPcPFiLYg+/LN9dTqEn41IoV3CztmucUUVk/6gauOPNfc7RMgUdssMIF+2gav
	WJbyMoZ4RPn8ho7KecttSf/cgCYEdtBCHK2Y+pHe6704M3flF9hb0w6WSvp7etrPg7hvDHLzb4C96
	xMtH7emkaoOuxGbNNnHI1ZWqwuiypznsVUotfl5SFcLnB8HiftV7W1O/sAlT4Xb0CGLFZUnmsbPaM
	5gho7du5klmzWMCsQ4rszwgyeiq/C9FUQ0LS2HssuE7etxao9g1IG/SMK9K+b234GM/ifohFKo7V5
	xFnYCb6JA+aXj30ludfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2EQ-00000004qlh-0icD;
	Mon, 30 Nov 2026 14:19:50 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2EK-00000004qhV-0TaB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 14:19:48 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so72986835e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 06:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796048382; x=1796653182; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
        b=aAWMemPW5A1+sHw/QoFlVgNKoWYs3dLmQYpdnUE8cDd6TPOodYytlF816LPmX/c0mS
         cTKeaEvca5LgXzSgBIEJoCswX7yGzdOuv9SdJun8ZP53rNL+5EuJ5Gic/7XwGbHPxG7k
         E5OAiYl+6rH4RYww8YscE23imlqYns6F3JuZNNhji3TQbM3T44uFmaGxSvUY3hCoOQmo
         iFQuO6DrQ+osxFJpdlyvv4me8aqK5I3Eu7X6wzmknHqbXbW20AI12yNnaOiJdRn8A+6O
         OpU8WbbCu1uiH99NwxrwoXb3vRVS18DvJxObDYLwjpGa3w8nB/ndRAKwiii2kJu0PYkk
         kagw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048382; x=1796653182;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
        b=LyJRWLu3Ey44hekj/Ia1wtoZl9kUSy/iR/MZpyko6omZ5F83eWgGZyKtTUxI5HOmvd
         e7eroebzyEge18DL4KbftsUu5T/dLaA9efLZGyxmKh8Ef8+3n7N8z8hcNsdWtvC2tqvd
         mJtqOvbCJxcfGo4EEG4hcAqQGs8sD+fTUWsaRX4gDFECG5hePlgKJzT4mB4wVnfPWvi5
         iMPJDA5EPDkjKM8s2qx5B6nKhHQAFiLc/nXoH+76vQrnRPHUTpIsNW9dCB3F8RCn7B4x
         F91tAjM9Dlj6FS0BviOkqsbYHk6Q8wFH/60TEkQcNzmJN+wzHEL05qkm3xcRHI+lkIBq
         8HoA==
X-Forwarded-Encrypted: i=1; AL+hErFhTs80SF97SAIoAy7PUh4g7OdAoWoJoDYoID66hIYpP40yJDpOS/MmvYQcojzthbTAD+MPNbAOKCsRW9ygt/JC@lists.infradead.org
X-Gm-Message-State: APuU4Z8+MTeIP8BXEgmzfRLTsXL90L9NtaYMkNcfRCwo3f6RLnUjT70/
	XWzji+X21G1hY5h+9KguDeNhAOlxBDhdNHTvtTCvx//miCQrFIZxk58YknFyAXjMZIA=
X-Gm-Gg: AZFdTZfPPP2jbiKemsCbweV8qVx8Narlm9ykG8vKOx184gU/J8I2FvnU+fuD2h1qW53
	Enc3NbBL7kURdgi3xvKEn8EWyP9N1r7kKufoHMqV1KmstS9MIbjRiQO1oLB41UowgJFu4set0i1
	wDHyo6ejXV+u4HKgfCJl03KyioFVxkxTftsrOuutFbxIe65V6r6oY/nkTZdEYUFKkI6EMuNIKG1
	nPpXowbaxy6Fcg/wwOU4MrHT86M07BgEfz8iwHLwuuqFPJDzFAPO9uj9g7Ih/gGK/xR9PvepiBE
	hjm0x+bZ56b8t6xuxeRCssviCw9ZoGDkJtX/+EGhyJZVlhLhGd4xlY4mj3WrG8WPm8pKgX5wf7n
	Rm43z14zi3ZUe/WkbyJB8bAc/owLBAvKWOjhIVd60ahjzdd4lGeSTqWAMOGrs9cuBT7gmEnQJiY
	2NYqG7cHt8HtROp4WauGR++SijZ4H+rO+DYXpmBGfiZ8/9HczejyL9jtCi7n9MY/ZqH33cgZ6QB
	XMm1uzblVTWLydHICh6/7tYRwlviVxbRImXMjpZcy4xG5GB6Mitg/RgiyySE/ZTOhDNBRurNleX
	IER2qKclXvD588vby+GGcYwLEkGnCUoknW20umraQOEsVG/XqnysEMkZ
X-Received: by 2002:a05:600d:1c:b0:4bb:9dbd:feb7 with SMTP id 5b1f17b1804b1-4bb9dbdff35mr396998435e9.9.1796048382128;
        Mon, 30 Nov 2026 06:19:42 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm624295435e9.2.2026.11.30.06.19.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:19:41 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Mon, 30 Nov 2026 14:19:31 +0000
Subject: [PATCH 1/3] dt-bindings: power: mt8196-gpufreq: Add
 #thermal-sensor-cells
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-mtk-mfg-thermal-v1-1-e0617e26f902@baylibre.com>
References: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
In-Reply-To: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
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
X-CRM114-CacheID: sfid-20261130_061944_163140_BBE2CCA3 
X-CRM114-Status: GOOD (  12.23  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


