Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E65B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 17:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WLTscfAI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GsK05Gt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jP9o6IpDz+yextEh6hahLwCU1nD2J/Unmi6ZOagAQ0M=; b=WLTscfAI2hl4Di
	rrgP5gatCISqp/M7RT+2caafLAEN3Kg0gDGgomZs9EgTeMjGwysqz4avUcYQWjiLYJTTpyT22iCY2
	dBCE7C+KhXtjztWFzx6DiboD6VYExV9+kbyCzJuy+yBxkBfUFfsX3mjx8Vnd/Hi9Be9JAgP/mv+sd
	jXRBwwglFO5k7kRCJu77ayGg3KL2Fo2FS79BG9BH4Jcd3r6lKhocTrYmT3ZTSkwAZBe01LhAXNunm
	klP0yrTwErjoro5586kUtX2RWQsQzEn6s+BeX0iQn9xJYeQmlgF5wE81+4lLD0/rygbHsw0683jIS
	jdljuzisx6lurPmiXCeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTv-00000002hjG-0ZlJ;
	Sat, 05 Dec 2026 17:23:31 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTl-00000002hYT-12lD
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 17:23:29 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so244232b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 09:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491400; x=1797096200; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jP9o6IpDz+yextEh6hahLwCU1nD2J/Unmi6ZOagAQ0M=;
        b=0GsK05GtehmPbZ1tneTkWrZ04lIIxtevpnXYObzFjdlH5wmWU1W+zCwHp1e3cQ0cUu
         lF8TQ/NgJ+YaBxcNklkREUbPn6rxt1tTX1zYYrjO95TESt24gGUbLCPWhOYu7ZPEcZdU
         YAqpkyy6Mh7fCrMclnl3CUt4SuN0bzekgOHZ5C+JHw3di6S2yUFrmRggYT39RGCN9RZZ
         V6Ja48xiLxbWi2wGIuws8+6kTxYpKMUwrhLPKlm4dPM7HrzZydKhjguCGXzxQi5t5iGJ
         ruGR75dyWSrd6ZQQvFQNbFWzObrEBKFUV8zm96dieSHMzgQVvYf5cq9aI/4oO17speXv
         /hAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491400; x=1797096200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jP9o6IpDz+yextEh6hahLwCU1nD2J/Unmi6ZOagAQ0M=;
        b=eS1lq0s4zO1YgntKg5mpr38S+0zcupdiU9szV6ugHYklE/1M27if8cfJ8QMrcbaUrR
         MBNAmh5DiYnh3/739aydcdXP+PMCsU7SwY5Y7MISp6xTuhRWfVSP4DdivB32/7Cmi2rJ
         5O+wSVaqfBsb2zCMeWNH7xtdM/2fUzGBsuPm0zpuN3WV18qhJwZJv8fqKJDV8E9Rw9TM
         avFz1Egj37MqdKcdJapTRYvl6RR4rwdJ9PoyyCtiWJR9Pt3BPn0tHmJ+5nC2CwDPNhWW
         68AVnTk/t4q9K1epLWkgJPqu6b5vjFIeZcQqlBEuIbT7yeWFLnVBe7E+ejkDFKRimlre
         znog==
X-Forwarded-Encrypted: i=1; AL+hErFhMSOkMWIjpeJFuL4CgNO70zaPjFMLVdzilPXNzDYdYsrcve/Oirt+BhR8JZfLPxQMu33SMQRitmZ+I5BiU7OJ@lists.infradead.org
X-Gm-Message-State: AB4q+uEj01JUna7pQY35yPseSl7fcFUR2i4aRwYPTjCJ2MCSMGI/5CxH
	9VgApDmQBHnFVpY3wh+BuALrYb1O+W8tyqgvl/NZC0UIz9t48mOB8vBK
X-Gm-Gg: AZFdTZev/UAi0AmAeOtQgKUhk4hEsGd8cyzlaBAKvsLSiviKJZZuB1hSVKDV3Vyd4d4
	p/8gVAuXz2/J1OSvhztqeW+Zjv3SAZyHibS5OPi3AqDuP9Ci5FQniU7HZP2m7vKT6ul/JhryEaq
	V968ZpeialGrquhBc/dliPVrMk9+YHOh1iu5if2/omTGmeocHP/5qSye+qBLIUiaPCqeyaz0vk/
	eGfheti9axk48r/c2ueC+yBpkC1pB0oDqsqOjCg2qoovi1DJ9w4giYP8FlK9EidlrpRme5pCLBO
	TPVC2h4/aq1EOvVLbEKloRZ4CkbaeVpBqh01406Gncf815QiCBNgGsjhH5V80M2FyAKFfg/45ZK
	HC73Cm9OA2CnDfdtESdNt5x4oW8vRZQ6ha//SohCvhZIehW5F7mvNTaaj+WsZJRsJivQgdRNg+4
	6xMiC4XeNYpT+Aak9MI41MKCLK+/5EXWoY/x33C36EiCHi8dYbmHY/xXmgYlZgv1ILf03Lhw5LF
	Se1JVBpj/zMEvJtd6x8IyI6y1EGhpYgmQy3fbFDlRmGE1U1ZfNWjB5LSylwv2s7XT1hAkMTKliW
	OXXXmK5eqPlgSlxxKdem1qyYUTWMX53d0XD091YM+YtmuRC+jTDcmBHw2LKmZ8Cwr03IuemjBXS
	9dgSGo73rvwuFcelNpyj3P2VPxh4ELhuZzaNMW9MeW2b1Dc+z1v00efxQpADJFoCFVUs=
X-Received: by 2002:a17:90a:d2cf:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b5e0692d36mr5361194a91.18.1796491400206;
        Sat, 05 Dec 2026 09:23:20 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:23:19 -0800 (PST)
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
Subject: [PATCH net-next 12/13] dt-bindings: net: mediatek,net: add ralink,rt3050-eth
Date: Sun,  6 Dec 2026 01:21:51 +0800
Message-ID: <20261205172152.3142989-13-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092321_361795_6560323A 
X-CRM114-Status: UNSURE (   9.31  )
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

RT3050, RT3052, RT3350 and RT3352 have the RT3883 frame engine with a
single GMAC, which is wired to the embedded switch. Like RT3883, it has
a single interrupt, clock and reset, and no ethsys syscon or WED.

Add ralink,rt3050-eth.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 Documentation/devicetree/bindings/net/mediatek,net.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index 97eb4229de..ff228da558 100644
--- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
+++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
@@ -26,6 +26,7 @@ properties:
       - mediatek,mt7986-eth
       - mediatek,mt7988-eth
       - ralink,rt2880-eth
+      - ralink,rt3050-eth
       - ralink,rt3883-eth
       - ralink,rt5350-eth
 
@@ -448,6 +449,7 @@ allOf:
           contains:
             enum:
               - ralink,rt2880-eth
+              - ralink,rt3050-eth
               - ralink,rt3883-eth
     then:
       properties:
@@ -479,6 +481,7 @@ allOf:
           contains:
             enum:
               - ralink,rt2880-eth
+              - ralink,rt3050-eth
               - ralink,rt3883-eth
               - ralink,rt5350-eth
     then:
-- 
2.53.0


