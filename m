Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A0E606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gF0YxrJq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/RkOt4A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iE1a4tEgX7Oj/oJNxY4BqoXWhFO6lWhOyxTPlE0Bt2Q=; b=gF0YxrJqhzHwEk
	GiG5w0DvBfP7uyxJhSWdY3rTC+DONyU5isqH0oIwk3zQC4H1KrxWR7s4dKpc0E+psq7EcQKnWfRqh
	orZ1kbm+jx/dD2vY13X5fwsTks4KsCB/35vsaLNeuaVwLw5Yg+Qh7wo34+LmbaN0YuigvnHS13Kwe
	n+JCxOuyjqvMfnwU7G2K5QqMLU355/zEBH34tKaxZ22/T+tPso6268Hy7DoV4JPXwmjJ49tUPKtFl
	9MSKcJUdGosOCrAg9MzQOCvCr+tiGnAXUiLlxyoaiO0uESuaMdQPm+Ha8XWH8NbXCiflHhVhU13cf
	Rst8heV4w8Sa5bTQ5x9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg43-0000000FjDC-47sN;
	Thu, 10 Dec 2026 15:28:12 +0000
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg41-0000000FjBT-2SiH
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:28:10 +0000
Received: by mail-pl1-x62b.google.com with SMTP id d9443c01a7336-2f04f61282dso4426385ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 07:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916489; x=1797521289; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iE1a4tEgX7Oj/oJNxY4BqoXWhFO6lWhOyxTPlE0Bt2Q=;
        b=p/RkOt4AcN0zPd0bSUUfSqzZ/86K/b1+tfJ3ix+FyjkVscNDawC3jmD0RMs4HUPhae
         ukV5ORuH4QU+wemEopZFe+OAqxcDB60ATMIRvRkcDcKtmEPVyYV9x2xblifQEN0zaE12
         mR8gaAlLGIzh6KrlYzJeZpb4rKEZ0zBd6QXkGKL8T75IKKYNTuIW0fkRkpWIw+ndKO1v
         QAtpLDaq5Beak5y/mmdsoyUTHOXQdt2Rp3qAE7qznyMw0XvXARF5RcM4gxv4ce87w2/R
         7sM5qNyxpCJLn1qP0TmePH1tQ/c7+UAXxpFeq9HJ10JGsc229L6o3c+BwVcpyYLRDuH3
         lE5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916489; x=1797521289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iE1a4tEgX7Oj/oJNxY4BqoXWhFO6lWhOyxTPlE0Bt2Q=;
        b=ajUNcFH2tVxDPu67blw5gqXtgcAxNObAVaWpK/Jt6qbguWPN2jjrCLiRgU4mi95atX
         Vnxg4JfAVoGAowdyeGDEBDMYHAeEbgdE9UqmP2+M720haYK6Q7I+Xq8R9nOGPJU4MKAE
         aCk4vl8/v9JEqw6tgduvTTfLs6LiWKvMi4hTT93WfsQLwYmNyq+c8qgOzF3F54iBA/AC
         10naP4k7Xmj09kK3qz23Xk7XW6bZbja0Hbv5oXm9PpnPiEgsiG8VV03R5K5pVacQQE8Z
         ToZWjOPSkVWQtD8mhYANqY3UR46zexFJ4K2edPEJIzN7vjjlWTqXsU0GROd7RIu9ozbF
         1ikg==
X-Forwarded-Encrypted: i=1; AL+hErFlPQ/tByAvcOqNMfLo6YqQ4ZKAdfDTEx71jrb0NcvrpdeDVJ3ea9vElHLtB8C1b3xi1QncBdFbk1ekqsjGuVXR@lists.infradead.org
X-Gm-Message-State: AB4q+uHhZtgjYrmt46ce2Symnsn3woBSRQT8AtiJFBCNegf3z9PgUFx5
	HNHecd3fqMpHLLzmTROJjlsGJ4Ohwpw7OKATXjg7xH6DdCLx97YtrB/c
X-Gm-Gg: AZFdTZeAMooviWXqjrwI87hZX2k/Dz/peNtKahEWf/e2yxQ9YAEW3nQsgIN5KPe/ULQ
	wCvmVMwP0yOpsEYlh7Wecg4rAdYLVi4y8qyA+yd05WKoSCtl0twb5lp0fBFdR7UVL+hNYQgKX9V
	RiaatlGoNZFN9BjpOL8K+VTk/2LtBgLDezoXCSGX4JRSulVB0NGH/7xQGDEzeSGYPVzhZe4pgkg
	nraINyVA4Ps9PBrwePL51f7wqo9eqSVH7vcoKaPr3Dg7CVnyYSNdqZphEzCWP4yFNR9+4eyNm5o
	siYD8IB+ewCbjU7M9gz+0SjQTYbbrDYfPLWfej94mgndbcybtAnU3Hk50WsB9g7P2xEk2XTI7hr
	GatBE/+8TBruLM/SsSwXs42PtMDvxov5ArnimkmbP+lTTRe4d+Ck+uYqRO8Se5/9onFCV8U3FmZ
	qz5Y1djMnSmvLnuZjoj0EsmC0DfrTbhRMWPFj2yh9B7x0dlOIQMDghHBnPRyd4XscgpmVhSmuyY
	f4pTeQLntet2CDy42t8mV97liHdilivQnZi6sXfjZWcdCl9QLu3uaffZG4DcfmdYiBQAyNr+fe6
	0bV/wUMgbbOKqWbatWmp7F8=
X-Received: by 2002:a17:903:4410:b0:2e9:5714:6079 with SMTP id d9443c01a7336-2f42c43a86bmr71624265ad.31.1796916488609;
        Thu, 10 Dec 2026 07:28:08 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:08 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 4/9] dt-bindings: arm: add Phytium PE2204 platforms
Date: Thu, 10 Dec 2026 23:27:26 +0800
Message-ID: <20261210152731.95070-5-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_072809_630520_B95A5711 
X-CRM114-Status: GOOD (  11.61  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the top-level board and SoC compatible strings for Phytium
PE2204 platforms, starting with the Phytium Pi V2.1 (4 GiB) single-board
computer.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../devicetree/bindings/arm/phytium.yaml      | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml

diff --git a/Documentation/devicetree/bindings/arm/phytium.yaml b/Documentation/devicetree/bindings/arm/phytium.yaml
new file mode 100644
index 0000000000000..a66b9b52c5c30
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/phytium.yaml
@@ -0,0 +1,24 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/phytium.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Phytium Platforms
+
+maintainers:
+  - Harry Bit <idleassetsd@gmail.com>
+
+properties:
+  $nodename:
+    const: "/"
+  compatible:
+    oneOf:
+      - description: Phytium PE2204 based boards
+        items:
+          - enum:
+              - phytium,pe2204-phytiumpi-v2
+          - const: phytium,pe2204
+
+additionalProperties: true
+...
-- 
2.47.3


