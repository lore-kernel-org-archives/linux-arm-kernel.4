Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61986606A687
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kIzWKc2F;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=QqDwSEkD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z0j1hM/WlLO1PfRJRAr5bmpyEVVUF72X1UUeec/ykWQ=; b=kIzWKc2FiZyZpn
	UvWDea1SWEik5XRYq2kRtlxZgDzWzq+s0ZEYzV8OSpf+1VYFw8GyMfJdef7nB+TH72wqc8hSqeokD
	2FaaWSgUf+uIu0vxQrRbRBu3NY3FB/wP91JSiDdG6wqXVfeqTMuVp3gBjnq/ZmNVekvjPMjfIZttp
	wUifG1Azho7yczpPOXYRVlrJLQ1+SfdIncEFlbqcrtDUagO2qC94Lm0FHxEutXIY1jkmZ5/W3khSQ
	23dnZpMVR6N2VRFyZR+0dGRmjcoJTnv/2UXFzR2G1wq3hBQ/yFVa9HAIm9CmXLcFVrRFQjk2dXE40
	Y7c37fHS42ksx2JmRBfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyAy-00000000TfQ-1MyW;
	Fri, 11 Dec 2026 10:48:32 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyAv-00000000TdO-2FfE;
	Fri, 11 Dec 2026 10:48:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796986106;
	bh=hAXzeGf8/uTrX9X16yUcJDeHWjPsBeOAlZFlgd8JscM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=QqDwSEkDbLG1cfTDSXS2rYqsEZiaxgu6yMapvEMY+gQkH794BMqjwW8YbYPYSqbFu
	 2WZCGSepJ00OgiPgeXOS+kVlzriMld5y2eFA6+QCvAHV1IDXgoOjV7EVQKxBDN3tfi
	 RRsCFywSW976EMjhVkuWUn7aTq/bAYQbQkuVqX2GLMWdWTM12wQPmn6MsuvHBOA8cT
	 2XOZtHhYkwyxrp+5Kown0DuK6fvfTlszreYUb+LDAyIU8+LhHgULXx2dWAxhB3QZwq
	 pdn5iyU3bH3zOWM42GPyU0hQlu0r19eL/+UbCjn1TdEwNOqT+HvbyRTv4mKHZKNQ8a
	 DE2u01CI2o+Fg==
Received: from yukiji.home (unknown [100.64.0.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laeyraud)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4E54217E0B2D;
	Fri, 11 Dec 2026 11:48:26 +0100 (CET)
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Date: Fri, 11 Dec 2026 11:48:10 +0100
Subject: [PATCH v4 1/3] dt-bindings: arm: mediatek: add Mediatek Genio
 520/720-EVK boards
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-add-mediatek-genio-520-720-evk-v4-1-4f5a980f5f61@collabora.com>
References: <20261211-add-mediatek-genio-520-720-evk-v4-0-4f5a980f5f61@collabora.com>
In-Reply-To: <20261211-add-mediatek-genio-520-720-evk-v4-0-4f5a980f5f61@collabora.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>
Cc: kernel@collabora.com, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986105; l=1623;
 i=louisalexis.eyraud@collabora.com; s=20250113; h=from:subject:message-id;
 bh=hAXzeGf8/uTrX9X16yUcJDeHWjPsBeOAlZFlgd8JscM=;
 b=MonbUuHZjJRWNeqlkuk5XmRfRq0PjbFn5czfFwHG3xU2dTImjFYSOCXsGR2I1OSfmJAaS+OXQ
 RxLE7PSZ+JZAN40olutDsWIQcCFggLiOc8S23ZOywSCvBQoaqu+eWfQ
X-Developer-Key: i=louisalexis.eyraud@collabora.com; a=ed25519;
 pk=CHFBDB2Kqh4EHc6JIqFn69GhxJJAzc0Zr4e8QxtumuM=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_024829_732739_678490FB 
X-CRM114-Status: UNSURE (   7.80  )
X-CRM114-Notice: Please train this message.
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

Add compatible strings for the Mediatek Genio 520-EVK (based on
MT8371 SoC) and Mediatek Genio 720-EVK (based on MT8391 SoC) boards.
MT8391 and MT8371 SoC are less powerful variants of MT8189 SoC,
with identical hardware register maps.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index 26f096587631..c9390d2a8fc2 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -445,6 +445,11 @@ properties:
               - mediatek,mt8370-evk
           - const: mediatek,mt8370
           - const: mediatek,mt8188
+      - items:
+          - enum:
+              - mediatek,mt8371-evk
+          - const: mediatek,mt8371
+          - const: mediatek,mt8189
       - items:
           - enum:
               - ezurio,mt8390-tungsten-smarc
@@ -452,6 +457,11 @@ properties:
               - mediatek,mt8390-evk
           - const: mediatek,mt8390
           - const: mediatek,mt8188
+      - items:
+          - enum:
+              - mediatek,mt8391-evk
+          - const: mediatek,mt8391
+          - const: mediatek,mt8189
       - items:
           - enum:
               - kontron,3-5-sbc-i1200

-- 
2.56.1


