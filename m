Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0557606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 11:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z7P1LWvB;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aS4RKumB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PpMXwDKWN2baQm81m/Rra8Zwp4xAXRJoGbFYzEow2xg=; b=Z7P1LWvB8mknEM
	VdDlaK1OwzmT52SWiOxtMu+jhJDRl7nxavCJzA8ge33ZDhEjKS4jNnwT7mg1dWe7rhCByFtNbkWlP
	XBHzny5wOHi+gd9c93kC+5grVbh9cDyP6rtpOWM16eLrDRXzguF3UqBEiN/TPbzzzveOQeOrv4LFH
	99LniXkwDw8EgTnk1arI0cQSUO6Ojobwv3I+48aLvRGYxP6fbBb4sHV8ktmptt49Xkd0RxjglJczB
	kPost2O6okuMyT3GwWvPJiAeaok1vlSDIDCYxAI1WxzK9OFPKJcLJTacxi9YRd7CT2GSxgdtp0+0B
	b31BGZKI6qAaZFztOU4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVfk-00000003tcB-3e1C;
	Tue, 29 Dec 2026 11:47:20 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVfU-00000003tQG-266l
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 11:47:05 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4f16f23042fso803725f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 03:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544822; x=1799149622; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PpMXwDKWN2baQm81m/Rra8Zwp4xAXRJoGbFYzEow2xg=;
        b=aS4RKumBz0BXiPEEeqSeYVPw1R0mDTe7Htgv394jZHninVDqEcnRFK4bTn8HpbwUIs
         371a0g7p3D+r6UuZPzWq/MQvlhsa1aHtyM5yPyDy2bbIdqje+uh/KvtbtScVAtLu+A3l
         +B8N7A0HZiDhvZiJJNSQDjTZc6PoTpFlJEpgYxqMAnaBC28arNAerKMx566YT9aMqMXQ
         5gWXv1ZyzyUg7LUpQUwH6lA0sGP3lLUZMk6UBHZF8Ln3vWUeC/8yrp/LnCemeWjIqwMG
         nDcdWtvskb70kZJtFqc9XQbn9lxN/yklJ8L4QwTr1IzmLTDlRO2gq3tpDDPrsHuBGpJq
         u4VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544822; x=1799149622;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PpMXwDKWN2baQm81m/Rra8Zwp4xAXRJoGbFYzEow2xg=;
        b=quwSrBtoNhB5y+HaeoUkj9KIcQ4ohxmHpualvvul7T/sQNVwvv1aAjvddyxWnMq0++
         N4HIhBlBDQtZqqc6heNHCa7ggvTI8aaMmKB9xqR95VK/1RFAPrerMHzXC3suSFPjaqWJ
         qjAmxoqT6zfhGisb/11gsCteoavaloXoqKgA27nPHnRfmCQoP/WjKv5dnDON2eEwFV2e
         o4t90JJKxdnULKrK17vkgbya0CojYJOsarlPj7sA0ZlIrfFlLkshqpafioigbUpfOE9D
         ErqH33ARRCIuL3t5w10OXbByRhnNrm9zfnr5aeFZD4xe+xqoOdY2ht2dVuM0eUM13UqH
         ARsQ==
X-Forwarded-Encrypted: i=1; AL+hErET0BJO5KyGW5QtKL5AZ+gp1oYCJlGmTkTTEkmsTHKydRRaXFVkqhW3YHLMFAY9ggWWCbggXbo/6LSfjtbcX3ha@lists.infradead.org
X-Gm-Message-State: AB4q+uFxXghCQ+GZXKoDgwQMaQ8g3W8VGLKfoa40lrRJ4R1kTZ4HMuNo
	3fqk7sKIh0+Pq1jWmrfhTINt/dxULbA0dn03J17ygUgfvAcj4K/BJarm6A7uOgzjtUAbLadzX2y
	6os6/nkA=
X-Gm-Gg: AZFdTZdLJ7EG9sgEFvBPd43YWfrIXXzcrlB8Jt2Bx/vXMh8jWdR9OzULansF24YD9dX
	adBGU5HlILlTwUnWAkhzRUcBy83sU+j0LzwYwBC0w3/f3L3zsme77vKs9St50L5mb1ajEPkD+f1
	zQSZe1g0nvBq1UzOXqCn7sD3ob/ktY1Q30IrbiEpSrH0uBcB5wdnB8/25wRz9fbcbLDqn86u2dP
	gtmPGRkFkP50h8pPufT6gakHdzFyWya6k1LApjE6f04OlsPIDHc6+aHhfB35/YT9toWLccVj2Fn
	O8DQyUgByhODDfKDxTN9KWWnU7l7A89ckdO6ektc/U69MXvdao1zeeqQB3Nb2hr0y1rSs5bNum3
	x21n6YbdBZD5ksrLNQaZR4Btx8V0YrQ6V/GH1xHCEzJ/AGALtPk4uDRpNJ/DVaey2XVB2kdICRA
	1TpEl9PETFHt/GkR/cERUvQwRezGkpSvEj1wLCm4bsg8dvtyBfcpbPSyOe5ZRJI4R/+th0FkSHl
	6MgOPp3OgjioXR+Qn8JpV4M9z+2/IAsPyN68O1ePnXwsMmUj1SwGX9T6iCNp/KBRr1sTkDXppid
	fv0k1EdRmjJP87ikrqcGoK9cn+NPj7noJCDA9Yvh83KDg1aJLbGitCLZyp5dpx+qhmOqiqdrWzE
	1jwMNvE8e3ZAR1NpAVWN1nWHuj9bYS5rcj3KM10GYnjI1p4r6ZiROFrZVGw==
X-Received: by 2002:a05:6000:2c04:b0:4ef:f799:cea2 with SMTP id ffacd0b85a97d-4f00e1e5afcmr34497004f8f.46.1798544822586;
        Tue, 29 Dec 2026 03:47:02 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm52680858f8f.54.2026.12.29.03.47.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:47:02 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Tue, 29 Dec 2026 12:46:51 +0100
Subject: [PATCH 3/4] ASoC: dt-bindings: amlogic,axg-spdifout: Add S7 SPDIF
 output
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-upstream-s7-audio-asoc-v1-3-b92dba53f52e@baylibre.com>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
In-Reply-To: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Jiebing Chen <jiebing.chen@amlogic.com>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_034704_665851_8E1BBFAF 
X-CRM114-Status: GOOD (  12.17  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The S7 SPDIF output enables its channels in a different field than the
AXG one. With the AXG settings it outputs silence, so it can't use the
AXG compatible, not even as a fallback.

Add a compatible for it. Like on G12A and SM1, it takes a reset.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 Documentation/devicetree/bindings/sound/amlogic,axg-spdifout.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/amlogic,axg-spdifout.yaml b/Documentation/devicetree/bindings/sound/amlogic,axg-spdifout.yaml
index 15be8dae9398..5be598260ecc 100644
--- a/Documentation/devicetree/bindings/sound/amlogic,axg-spdifout.yaml
+++ b/Documentation/devicetree/bindings/sound/amlogic,axg-spdifout.yaml
@@ -12,7 +12,9 @@ maintainers:
 properties:
   compatible:
     oneOf:
-      - const: amlogic,axg-spdifout
+      - enum:
+          - amlogic,axg-spdifout
+          - amlogic,s7-spdifout
       - items:
           - enum:
               - amlogic,g12a-spdifout
@@ -54,6 +56,7 @@ allOf:
           contains:
             enum:
               - amlogic,g12a-spdifout
+              - amlogic,s7-spdifout
               - amlogic,sm1-spdifout
     then:
       required:

-- 
2.56.1


