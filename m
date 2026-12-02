Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0AA606A337
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 12:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g4b8NdkK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6wQwYQH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DiRbfOZjXTGq+9OuGojy3b375mToHkVFIUQk2Gd5mJ4=; b=g4b8NdkKdiYQDe
	IZg6yYNfltFk7eLn7ea464lK+k1e5gbJ5N0VIUoxR0AZFAGm4b/xulH2OhGyB3JGHRU73kQLNiEKh
	q9wj04w+GCL0aBq4b9yJwykIiDmfkep+a5doDSm5xE5Kfqh3KhpqsTM1OfqTIq4HjDMSTR45zoWIY
	H9h+UECYRwmeIAOo1ae9c2xiAV76u6DPGzq9AQ30KoMY32Zn6vHsnbxWSr2C5SuHCbjciVqhB1+6T
	3hOwt0818OuyRrfL2iT3lwClLIHRgxunxHU07W+mLl428JritXzAOSj4eD9e1xLlThP2k6zhrCikC
	zdQFxdcnmws7qVoC8oNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFJ-0000000B0ZO-2RQe;
	Wed, 02 Dec 2026 10:07:29 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFH-0000000B0Vc-0z1a
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:07:28 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c40e30c26a4so2379862366b.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206045; x=1796810845; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DiRbfOZjXTGq+9OuGojy3b375mToHkVFIUQk2Gd5mJ4=;
        b=Y6wQwYQHaRXCW1rzYsXak4j1o1JFIvO9qaGq+RRXZcLFRc3sNgFjNkZVqcgxZXENvn
         iECRF9m6VYEi0BxWNNwBTQ3w73ZjaW+S8LrsUqdM+IlonO6eO+DQ2hpkU892PQqfICeI
         6gZWfR0k2VBWZp07XvmM/e2oRnJtpAgPRRwEPpYTyBuPHi/06yelJe6Cz6qUR/7mWSb2
         y+P3fRMZPhBNXBuWCezJQiukP1/czkW0NHtk4SSesVM/hWRM5B8eRJQRD22xAM5DN9q7
         n8nfg/1H9dKMROchxODIsrlHdBCIRHnORvqF/N/PwDnEKgEQThTDeCKjrDBWD7WJYfP2
         dnLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206045; x=1796810845;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DiRbfOZjXTGq+9OuGojy3b375mToHkVFIUQk2Gd5mJ4=;
        b=cfgQvFW73VzfPLS1C/7+hJ2v9W87u4aiz7faZrtY4MyPZwd1l4lHOqQoPNTq79JpTy
         IB80hNHbrrGCYZNIvLgPSBLMMpQix+SIVC+eGjpykD9lVXts6Q+RtreuX+v5IsYAQdpa
         ERfpx6GWJinO9X2YMiWudzPBKN89Hc7va7NwHRx8Lb4PAfk/K3O7byqGF/tEygA8UaPh
         tHM59nOqYhtWfScomWdu8HEjAh0EGE/Q8y2cUyhma1mQL85p7ic4oLtQwJtZQTXDaN3D
         QRLlLqFJypXZ9DPdB9wsbgCZQbQN1fYD3NKe9f5B9tHZ+pnJ9vfWwByH2yyzZkLk5bBW
         oSwg==
X-Forwarded-Encrypted: i=1; AL+hErHS2XjQnvMKeOO7OOA8IQT7nCyg9lG6j+b7VKANrb43H7Hi9pVJ8mAzZRyYq0q2OZXMLl6e9srjjNvAlQrApW5q@lists.infradead.org
X-Gm-Message-State: APuU4Z+jR+2xc0pnnyVVzyphnhPjtBeSnT+1SV29vNU4o8N+Ouar2gSp
	jHQwNJ4//XoPckXNiL8M9fVA1wxYrLOs12O4gbBfP0fjehBctJq2BDnk
X-Gm-Gg: AZFdTZeQu0fL13512mUiITRfIeaStBVCWEz2edxd/hZrZ0bj23mrNKp+HPXkyAnfbcK
	O/sGzcDdRCvF2lXluC2//I3wVRSzgHoWwRPiUBSdFZKTCo6IvFe9sSxD24X+i0A+ZeHhnDFZisr
	kp/5v6raPCgMs9qKd2tzO4UBi2WOafN1A2Ozzg/YM1A0sSFvXq1O5qQHC8ThwrkHJvaFbhq3J8S
	QX4IRVToH+EVQ1ewyEgh7pKnMBlS2mVLrmSbKDmRXZi/sixBDD54gO2l9x8eZohSCvfApPaEw4e
	OGX4IxUoI55yXPExxaQTJLqEfJcrfxCL7EerHrLZdT4sLMZjvElP70ce2p82zAX5CSfEN51m6y6
	+K56RYE7rzyCs0dkAHbMr7LEj5s9luNkI/6MOnWBrhdqLD9E5cYqg1WotsBXwsnWsEWcwh/aJ1N
	E5IUD3SrEmGyKO22h4S0zj3UODZXFhteb4UJWGiq4Nuo6oVAsYI3JoZ/kgdHGiZ/wCp+CKkWcOC
	1mhhSRrjT77Qpvg3onU4smbRzKRA/UfrB2OWI90vg4ZdMrnTNcjKM1W7Pw1dxn5ZCHsO4V1abMd
	a9D8cypcBXZXh88NNSwXgLDk8s75aquDkVvI6rYnIOA3IkQeUCT4S3nflKvfXTfU0Wo=
X-Received: by 2002:a17:907:7b8c:b0:c42:4557:4532 with SMTP id a640c23a62f3a-c51317e487bmr3186028466b.5.1796206045011;
        Wed, 02 Dec 2026 02:07:25 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:24 -0800 (PST)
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
Subject: [PATCH v15 01/35] dt-bindings: crypto: amlogic,gxl-crypto: correct clk and interrupt lines
Date: Wed,  2 Dec 2026 11:06:40 +0100
Message-ID: <20261202100714.115460-2-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020727_345862_EE08C10A 
X-CRM114-Status: GOOD (  13.70  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexey Romanov <romanov.alexey2000@gmail.com>

GXL and newer SoC's uses the DMA engine (not blkmv) for crypto HW.
Crypto HW doesn't actually use the blkmv clk. At RTL level, crypto
engine is hard-wired to a clk81 (CLKID_CLK81). Drop clock-names
field from schema: name "blkmv" is invalid and "clk81" is confusing
and sounds like something global.

Also, GXL crypto IP isn't connected to the second interrupt line.
This binding is useless, there are no users of this line.
We must remove it from dt-bindings.

Fixes: 7f7d115dfb51 ("dt-bindings: crypto: Add DT bindings documentation for amlogic-crypto")
Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 .../devicetree/bindings/crypto/amlogic,gxl-crypto.yaml | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml b/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
index 948e11ebe4ee..fdc39797a2a9 100644
--- a/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
+++ b/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
@@ -20,20 +20,15 @@ properties:
   interrupts:
     items:
       - description: Interrupt for flow 0
-      - description: Interrupt for flow 1
 
   clocks:
     maxItems: 1
 
-  clock-names:
-    const: blkmv
-
 required:
   - compatible
   - reg
   - interrupts
   - clocks
-  - clock-names
 
 additionalProperties: false
 
@@ -46,7 +41,6 @@ examples:
     crypto: crypto-engine@c883e000 {
         compatible = "amlogic,gxl-crypto";
         reg = <0xc883e000 0x36>;
-        interrupts = <GIC_SPI 188 IRQ_TYPE_EDGE_RISING>, <GIC_SPI 189 IRQ_TYPE_EDGE_RISING>;
-        clocks = <&clkc CLKID_BLKMV>;
-        clock-names = "blkmv";
+        interrupts = <GIC_SPI 188 IRQ_TYPE_EDGE_RISING>;
+        clocks = <&clkc CLKID_CLK81>;
     };
-- 
2.47.3


