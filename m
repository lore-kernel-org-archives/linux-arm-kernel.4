Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 397C7606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 17:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e24gLumX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VzicH9sJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HBBLuqpxnQ0ISyMVJC91TAS39Sl0E/h2xHaPvRW6b9M=; b=e24gLumXtC1u2v
	ZSoKHBM4SKpuDRmPNM8CvPfLQcqfALQpYKM6XJ2YKpNDXg4JBmX2OcmY+2A1twPpzjLfBOtBWNy5X
	H/Oo5/Yzc6d2nxjR8sACCOSKuxM544/pjKhSRhtTcIm/6fZa2mGn9npYZQP87ds8EHmNvWt60fh/9
	qm8lPxjy3QPCZJ8P1od8T4A6ZePjs9Txs6unxxOwLa2EW2YXowuKxJRRRmt5zCEO8hSxs2+0nMTSi
	Un5nCgd62K83kv02QdUmc1gC24mHl4/HL27HLyMuQsVNaC2KFIpo59/Hpp8DQ2ZgAXMB9KvujoNny
	qfNLfJmFlVmbOSpQGhAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTg-00000002hUL-3nUa;
	Sat, 05 Dec 2026 17:23:17 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTa-00000002hLk-3jyA
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 17:23:15 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so978523a91.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 09:23:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491390; x=1797096190; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HBBLuqpxnQ0ISyMVJC91TAS39Sl0E/h2xHaPvRW6b9M=;
        b=VzicH9sJRwpARzO8CE9N9cu4n3Q+/PrxNNls9IR2OVzWr4rlhTI76VbUxGc/6FTiu1
         vaFZrPFacsetJtBvyuR/nKNdefWiCpejbFZFCQjGpQ7uj9TvIWEYvMTBjN5REU6YbJw+
         Z65QBzFLKyrzTYyfv8v34krV4FzkBf5pgIH7vnTunTDPtSdpUiixrej2yIPcDPsMPCK6
         S7cBsI5t9Pou7kB45wGGYBKqrQ3VoONlk1JRZiTr1U9YdevGX3oKAjLfeqOjJuH8GKME
         6YSuIeg/C/MHEHhJiK1hp9dczEt0pD/6ufAWfxivhBUz1tfjC7Abuc96aQhiCqlNcv7A
         c0hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491390; x=1797096190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HBBLuqpxnQ0ISyMVJC91TAS39Sl0E/h2xHaPvRW6b9M=;
        b=HZEwMUoEApAvArhfQJaB3TNMcFHulqAicVEJbqSr7lJMuV2Sf6QpDgHZFKFdorLR1p
         TYqMclY3ppzBWENKxlXdWrTR4Z66s2MfN8JSavPFQ/+vsbIS3jqs5Xs7Ts3YpGq0tfx6
         MZ4k7+qFaXrhzYOJP3kzk5dEMQwB+brn3T8Ze518sLi6BnVG0cqQ9kVSEWKfeKGO5ZZ0
         8KiIWGOlCtEokaXlNGq6x4BNt7WAF6fTcYgiIQuKWOoH/jHtpWdA20HCzIYm2cIhKZU1
         Vmf/03NsUjHMVft7H43bVURleElxouvUxzba4Kh2TCgKEG5VoqDAVoCZYBgcOuQnXiQT
         lmww==
X-Forwarded-Encrypted: i=1; AL+hErFXW2hjRpRpyHPyqwEu0qmjXm6Set3wOSk91Cbl3ddbSzjzsxDuf/3lSZjs6gLTxlz+QfQwrv3jNId9FX+xdDnc@lists.infradead.org
X-Gm-Message-State: AB4q+uH257CaEYBamFlh2NkOx7lH72iAd8BO+fePbebuCi5rgJH630LR
	e951EuLRbpo8YqDNE+VQfbs+q5FVKGYQcK9xc0ji9q9UdjlB7XowcY1k
X-Gm-Gg: AZFdTZcgegHH8LqKmyVTqsgeTugpeixKvOfjkarzr7qxHfhqocEEW2fAVI9DXXOxNN3
	FLOD6+WXc9QpNZAxyFnEQonTAmYxtbiT6TTvjKtxBIl85Z9P9sOxjJiBktjjp92moVjlTMuuRVn
	KiZ3jT1GNYNtLZL3oRIavYtuh2BwIVfb9BTuKgSuMneGF5Pq+i/4pMQmCtjiS5rLtIfNdSszTE/
	9jUAUMLFdEnVdHfKfvtqFNjKKF9foLLe2KQ197WBlF9RlhdemeqZLunShVBEvzzuH+37Dhg5itC
	Anyw6/xYpPLG7UIf8/lOrSwl2WTNKrjo60B9XxRulPbBAkz5JCe3EuP2mfi4lp2ClmzfdtCF/gX
	P6IVIn/UBnsjKrXGL+yq8hB1SCZBz1IBkSlbMjKpsin8q6TqR6XoR1kY8ghfOwt+JdKgJ3OD8bn
	7iw+YL+xZTugMXuOvY97Sbb1bYHZOiV59IZn5TrtOx+l/fk/L2D9sATzyV6yrYr5Pmiu0MJqWUZ
	7QGXgP9gnO+FBzIMUjHFAzAweLne17B26iPoCKX1ojziv14fFaqY7W2Rbgx0L9RbefJui5xN/eZ
	rvOrTMuHrBPhiJ7rZLqFLA9YTMH5px247GwTodf3OefbU08BcGxsjIQiE658b3R55kfGn6qVS2P
	JjWxgtH4FA0CXPGid3c0wkv7oD+OKh75bFUjXV1jJgVOu
X-Received: by 2002:a17:90b:2d0b:b0:3a8:c0cd:57f3 with SMTP id 98e67ed59e1d1-3b5e0624366mr4969182a91.18.1796491389894;
        Sat, 05 Dec 2026 09:23:09 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.23.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:23:09 -0800 (PST)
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
Subject: [PATCH net-next 10/13] dt-bindings: net: mediatek,net: add ralink,rt2880-eth
Date: Sun,  6 Dec 2026 01:21:49 +0800
Message-ID: <20261205172152.3142989-11-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092311_122147_2FD586E2 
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

The RT2880 frame engine is the one RT3883 has, with a single GMAC. It
also has a single interrupt, clock and reset, and no ethsys syscon or
WED.

Add ralink,rt2880-eth with the RT3883 limits.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 Documentation/devicetree/bindings/net/mediatek,net.yaml | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index 5c3ec3b3a4..97eb4229de 100644
--- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
+++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
@@ -25,6 +25,7 @@ properties:
       - mediatek,mt7981-eth
       - mediatek,mt7986-eth
       - mediatek,mt7988-eth
+      - ralink,rt2880-eth
       - ralink,rt3883-eth
       - ralink,rt5350-eth
 
@@ -445,7 +446,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: ralink,rt3883-eth
+            enum:
+              - ralink,rt2880-eth
+              - ralink,rt3883-eth
     then:
       properties:
         interrupts:
@@ -475,6 +478,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - ralink,rt2880-eth
               - ralink,rt3883-eth
               - ralink,rt5350-eth
     then:
-- 
2.53.0


