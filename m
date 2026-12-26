Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC2F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 16:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cIidqnyT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zMS1k3AX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KKfq4GCLd6HUHyFmJD4fbQID4Un01+HtqpJPHb3tBZI=; b=cIidqnyT4BHAa/
	MKn4GZR72nHhDRPlj0Ovsh5GfojRA+l7AEAMuOXymOa6MKzcPaEiQ95jB45Ce1n3001/+2WlvOyRc
	hiZtTa1wEpjdvaxsDvynZ/7LyQGpIz9ak8iDX9bVuei3AZlokH83KEJ7eXEPMqJVeV9UXGnZyKVyK
	FOSAEr+kxwghhtRXzto281KCjh4oSB3fNAfCw2OePI6YKHEsYEEaCYJ8E8iwX5Z6NfXmo+g97gATI
	goiEudhSAva1LSTiNWtYTiKFh64EFlIKUgv2BLuuH3DEFidwfbXTL8SZG/jb6gHeHPUWMBfxtYHfX
	pTrdvaOzbP0K5/pW1SPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhV6o-000000000jE-2ANl;
	Sat, 26 Dec 2026 16:59:06 +0000
Received: from mail-qt1-x82e.google.com ([2607:f8b0:4864:20::82e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhV6d-000000000gM-1vKF
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 16:58:57 +0000
Received: by mail-qt1-x82e.google.com with SMTP id d75a77b69052e-56225046fb7so7918781cf.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 08:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304334; x=1798909134; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KKfq4GCLd6HUHyFmJD4fbQID4Un01+HtqpJPHb3tBZI=;
        b=zMS1k3AXWU3AHIZBmYcPiFzxDWd4Rkgsk4u65L9Ft493EGRmFwa0Zp9L8SkJtm2VzA
         P014IuLwD+M2I9IaYDXjjjSicRGk8wVgSkmrLDyTyH1PT77Q5FUuUe6jg+S0us0HJH2P
         aIl57vTLNMMBQibWZrxAAjFE8PgSHwYth9AqGt/p0VkXBjWvhdXDnJQGtflJJ1yYxAHi
         bWoE2RmYjGU2yEuCfIYmB5IJo3HeDde9cPTtO+Cz/USLktcA3aouNFINPRagUS2ZxedT
         Xlfo4V8XPgpswkqHx+fdwBCNYM/EhWJH2oj1Ob4RUxoF4BETxO2RL/XzpflPc68aLY0Z
         sRYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304334; x=1798909134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KKfq4GCLd6HUHyFmJD4fbQID4Un01+HtqpJPHb3tBZI=;
        b=j0gE988Gzww0J/WQHYfhOuWuVrs+QKMI6aPpErOEaGjlW5cY89NOR9FY9hQJBi09xQ
         F6riQgMcZNNdX64DbEbphSINF5Fx1w6htXdJHWrvxWzULYnyVrbqwAHHau4AD0mf/DTM
         5wXb6CQAe9Nv5reqpMUyOSiEX+sh63ciXWWi8QusIJ30g+mxf9+n7zzyl+ITLQkIoy5+
         CQ4Ndl055oPYNOVBy9bQIoSr9Y5RpTUCMNu6rPKnnMlrvG+HnbwR5OOcxDMYK7EnU7Ka
         Ow5c6kJEFGafWziqqDM2NiCe+jJcAg0fS9TV3N9bHdoo7gYyXA5y2SVoo7yzPvA9gnsE
         J3QQ==
X-Forwarded-Encrypted: i=1; AL+hErGeduZTezAdAIAQHI8YiKgYs2kN8p2fuj3j5Do0XR+KF/hcxRvO9vGOLZ22ixj2BYEArFG5/dgJq6ryrpI+rmXo@lists.infradead.org
X-Gm-Message-State: AB4q+uEpilsRnQ8NcVPBg3L3OuQYAV6UeKU1xLxzTlqwGORQE1kqoE0p
	OWheSNQQfHjYYkcLlaD8wBcgMV+stDZpUjf0uhO4M/6AojdJtX4Zzobz
X-Gm-Gg: AZFdTZc1+GLArKHFRBkBgGTti5AOOGBWiwCX9CKeXFYYhGZPGCHw1eHqtE3mrAV1O4k
	nIb1ae/PgnrAXoDKEvK8tj0fMpTekMryI2i1+86rNG2sihsUuf5ZSQAnJgBDMWizzP5TdLHcJMx
	V9E5nd2W6fwfpFEoi9qF9jjedCTyLYkbA4nP+TMvuAyag23vLgYUsmEuGaAw5JzNBX7omxVpwo2
	UiyjEhlIxx5+X6s2PeisPvvk87771sUZsBKcahOb6Vvk60zxVtaXRunM6Sd+I5A8WmsHr8q64Da
	6HfLiZPqM2wNkCzlsfbvp8sPRoNY+VSeeDFP3L9PAhEc6vNBAAdWG4SXk+NKVPJj3l9KqvqdZqx
	j+U3ioKN9y4PSuGHrfguQdqvTxsb74R2CB0gbOvZrty3Vi9XFQCuxBvBfq/wvdkwhwOeFzVUDUJ
	I2cUUTZ5cx7/sJBZSJuOMRIcfktRsWhFpqst8z5/lLPfI35rZVeC9phR/ssIZuEJKdCnqHvBJ2c
	UBLkAh0wJ44dWnNAjORLWdI1aq6tIePePEt5kjVIkLK8LdC1uyWzpm4dT0/7q+fHQ6Fe5cHEDro
	71HHOKjzJ7+PO316NWnXIWl2iCtHauqPcZlBFTAx3Y5ShkJXMOBN7BjEJSXXXISOGBf+oAOAtzs
	c3HuSo3vMm1TibWj8ONHHgNfAg86KaW43q3VQZIFgN6ehSLYfKbPWhiNnV9B8Na5QmhoLsJFFmr
	ua5KKgc+5IRp46P1Eq61Tfyth/7ao/2GTqs3FXeseFAEDkq0ev0wkspA==
X-Received: by 2002:a05:622a:492:b0:560:2144:8d6d with SMTP id d75a77b69052e-5608f4a2cd0mr207196811cf.75.1798304334182;
        Sat, 26 Dec 2026 08:58:54 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:53 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/5] dt-bindings: pinctrl: samsung: Add zuma and zumapro wakeup-eint
Date: Sat, 26 Dec 2026 11:58:38 -0500
Message-ID: <20261226165841.95848-3-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226165841.95848-1-trijalsaha2012@gmail.com>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_085855_889965_CB9A90F3 
X-CRM114-Status: GOOD (  10.15  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Like on gs101, more than one pin controller of zumapro has external wakeup
interrupts. Unlike on gs101, only two of the wakeup mask registers can be
written, so add a dedicated compatible for it.

The wakeup interrupts of zuma have the same numbers, so add a compatible
for it that falls back to the one of zumapro.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml  | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
index d5200b04a1dd..008981a4ce77 100644
--- a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
@@ -48,6 +48,7 @@ properties:
       - items:
           - enum:
               - google,gs101-wakeup-eint
+              - google,zumapro-wakeup-eint
               - samsung,exynos2200-wakeup-eint
               - samsung,exynos5515-wakeup-eint
               - samsung,exynos9610-wakeup-eint
@@ -56,6 +57,11 @@ properties:
               - samsung,exynosautov9-wakeup-eint
           - const: samsung,exynos850-wakeup-eint
           - const: samsung,exynos7-wakeup-eint
+      - items:
+          - const: google,zuma-wakeup-eint
+          - const: google,zumapro-wakeup-eint
+          - const: samsung,exynos850-wakeup-eint
+          - const: samsung,exynos7-wakeup-eint
 
   interrupts:
     description:
-- 
2.98.0


