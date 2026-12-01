Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265AE606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 20:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Io3DGyuh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xr2T/kqB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YQ8N9lrkCBm6g5O+8A22MhXclICDJr3w2WLdfhFanRo=; b=Io3DGyuhpUzIA5
	HoQoioVHcrbnkigo7pyDHcg2NnXkfm+xAGMjgy9C4xGKt9Uue1fu3HULgGitMvX/0hMRA0NElUQE8
	VGoVRJwFL0Thh+0gXR4+wIwhO/S6ReL1rIEINo+yq3kGUG2LWoymGbQ+XMKD2jpaPqohBphp1o+gb
	TAQXLGq3rZVOxn/aVW/fO3DeMnhS8UBi5rwsQSev6Xt7H1oskZjUO4BVAB3Iv9wfo3xu20I/y7ZVH
	g9ddhtpdM6PWPvY2c0GXNW3hEkeyFQl9wqMuzlnqaP6BJd8O7SAzo6h3MVDV9qq2Tb46SLUfKmJNv
	/+8TJv0w7DwcIfzS+G5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUBE-00000009ImM-2zmx;
	Tue, 01 Dec 2026 20:10:24 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUBA-00000009Ij9-2twM
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 20:10:23 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c5235be7be9so17265866b.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 12:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155819; x=1796760619; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQ8N9lrkCBm6g5O+8A22MhXclICDJr3w2WLdfhFanRo=;
        b=xr2T/kqBpgDjTPG/eCJeRUgiIp5RpXFQ0jgEx4D2Ho7+uZyt6r5RF82MdIEMShVhpT
         XNQzMV1aiFf/nO0TUsYbyhohNucM5UfRj8/vssPzEMrTnEV4HJc/0f0+DH4UHxwODMTs
         ZzQn3c6YsHugjBB5M2nF4UJ6ZeYCP28DwhtpM0Xp8CsUwavPKya/M8eo6H4HaUvR3wRJ
         ppEYuLbLiRTyKw1Id7I+BH7mzgY//vtsP/mP4/3EXNhjILhyUvMTRm0nxcbuVvemYg4f
         9139nRWPDFj+MNWRjSfcJhFjfrgAMvrTbXdV6XowUppTt1o77g9CB5svjEhf7Iol9Jo/
         I8yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155819; x=1796760619;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YQ8N9lrkCBm6g5O+8A22MhXclICDJr3w2WLdfhFanRo=;
        b=Gpki+N0mOS3UDH73m0h+QSy3I5akyXQ8AnjXYSWxDhP+sza+u/9bLxtTpiF1WUFqMw
         NCP7UP9AGm0gZhhAJlapC/nhpPRkfgdgiwQ909nd0YmBZcqdXUD5plrVv4ghpzzsajoe
         iU5HbH08b9s0wthnfBddwHp8rVXt/EApUbe5eHJceZXLeBvJcLN/07nB1+wDsJNaLLXK
         d0dECFZc7xtR0mgN+tdNSktIazZBw/KHjqb+E0z2kXlFKn8YNAyCx1GampHwrhFJ1+oq
         S+rdBb1JeWOH6jhCnPqLBowTMx4TZHAqVyw1U9oyatKgHZLLsxDK2BYSAB0hfmaDc/lM
         E7Qg==
X-Forwarded-Encrypted: i=1; AL+hErHzbaY0gatKPufxFVXy2Q1OKluna4bXUXMettFc2yaIatKUzwfRRF7Uf9vX+GqeroTPz4Opz5YGSBCUzqynyPzp@lists.infradead.org
X-Gm-Message-State: APuU4Z+ghQ4wywRwmMfY8LcjT83VwqUzT/RJ0Rm6zj0Syo3ovsPJTbL5
	eXLiEnOc9cins4QE0hutarRNG6SfI5hO2RJ7cGCdtoQxj4x9oL6JIb73
X-Gm-Gg: AZFdTZenJFHWmGYB72KnYGCD7rTNX20NBnBFaZymJ2+HvMt+NrVYPl5t4j/z06y1szQ
	kxiiftTU6DFKiwtgX8arzw7mErUMOR70rLWYyapnB6ssDjitJI169zgkB+4byVj7Kjy3XhBmcnG
	k9aXL6KXyyOn9C3qfTY7Kh3oyJ9CCUuk+sCLAO/eIW2Uw5PD+nPl8KrPkOqxyrrb4X5fc5XEwiL
	wEjsy6BZsUt9fF0yIpD9q//0oKuEnBE3TnXS1t/xafXcYtxuvk0V79DMWbvMuppCLVkMF+Nzig6
	9oGS1i9pca8CQhceb9HbYfy31+Uybbgz6azva8G9Iddwgi79dMndjHBFUsIRs9jzRWA0LQsjUAd
	kmnv5fGd7FveNuV1+CRRPramSFCdhIVyL93foTxUk3WG7fOQL1XaWi6920W74lWhdpADqczgIxd
	Kvmsp43JVqbRlBPrMgwJDPWld0hoZ8i88BP6Utr59dnbdK10h2YKmuV0Z/FYH5jmhWJ2SYCB+DR
	TbwvmFrGccIrXItYWvMUggMb56+p/s9fVHTak4lPleN130gZefsU9MClPYN2kOoQhIsUa0UOHbh
	fgIXaDV/vTczfBhtRmpxt/7fjWcwEqIuf/kQoJ2ewBW+muIEOLx1udscGBDsSkN8VQ==
X-Received: by 2002:a17:906:6412:b0:c51:24eb:e5ed with SMTP id a640c23a62f3a-c513aabb094mr2216652666b.42.1796155818722;
        Tue, 01 Dec 2026 12:10:18 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:18 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 01 Dec 2026 23:10:04 +0300
Subject: [PATCH v4 1/6] dt-bindings: arm: mediatek: Add MT6895 and Xiaomi
 Poco X4 GT
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-initial-mt6895-v4-1-a7079f1d94db@gmail.com>
References: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
In-Reply-To: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-serial@vger.kernel.org, phone-devel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_121020_749187_806D665B 
X-CRM114-Status: GOOD (  10.41  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the compatible for the MediaTek MT6895 (Dimensity 8000/8100) SoC,
along with the Xiaomi xaga board based on it, which is sold as Xiaomi
Poco X4 GT, Redmi Note 11T Pro/Pro+ and Redmi K50i.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index 26f096587631..13e5c31cecba 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -72,6 +72,10 @@ properties:
               - archermind,mt6797-x20-dev
               - mediatek,mt6797-evb
           - const: mediatek,mt6797
+      - items:
+          - enum:
+              - xiaomi,xaga
+          - const: mediatek,mt6895
       - items:
           - enum:
               - bananapi,bpi-r64

-- 
2.56.0


