Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7474606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 15:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3jS2tgBw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5f4fvPp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=L3k3l6MaQggOR1tTMaVBoS1x6Qsd3Czw7ZzEyMILawQ=; b=3jS2tgBwxg5Qy0
	E1PW/6XgcIaTtwBINZzfqLLChZHgouqADKHQO0vID0fiMsTK9nTcuknqOA/tYFL6eCg7MGGZbFHnh
	mljBYAA4IyM/SULMt7PNkFtIYdbIeLL7Og3shT80Yh8ZdT4oxmRpReohPOnXpW86wM5Hx4ri2vAS7
	yNU+j6REqM38+q4sZk6xfLzpqbpF3BjgSO+HSe3YceUPOD8J7UvsdSFoxZn863LQpkFFeL3krXJjZ
	tznMZzTw56+0mp9WdfiWELzAEFnlF0jQSq5gxdBoGeeTfNSwqjYOxCZ26G0d08mFn8IgrBmLk7YHN
	v0QRUQ2Pu8WjrcVum14w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewm1-000000054My-41xH;
	Sat, 19 Dec 2026 15:55:06 +0000
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewlk-000000054Fn-3lse
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 15:54:50 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b970c6b56eso1418943a91.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 07:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695688; x=1798300488; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L3k3l6MaQggOR1tTMaVBoS1x6Qsd3Czw7ZzEyMILawQ=;
        b=c5f4fvPpNUA+LzikHEssmkSVcFhDguKbbEpRXZaMXud3yvL6jFUa2tBlhhDtm21Aex
         rRPzn1oHEhaJL5nVUdNOJvwk13P5a7AuHHrzMSmTltuMkBIUrjW0+mN/9fOkUYF72JZs
         dR4krHuP2GkyTpZzL1RtJX8HwwBp1lEJ5U/h4fLKJBFEiVhbzU6NdnZJl37WDi9wAfpH
         2mY1ljVkj0JanD01UKlMILXBiATuAXxcAX6CEaN4jllPOTDLBYbN75zhqYps4X8VNIsE
         Hyk7TWjROgQcl+WUTYYYXMslsV9XPa1sKNKicpxM4fW+LikLisr8KXS+XWqannntRtPk
         tw5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695688; x=1798300488;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L3k3l6MaQggOR1tTMaVBoS1x6Qsd3Czw7ZzEyMILawQ=;
        b=2rsQpQJH+/NovWBNMSQjTlAEoJSo4auLtRxpoqS8GJ2nKtL/FqxUuw5ZfO6wchXTvX
         hsJ/qm3/2n6ToxLVmxoO32Kg57syR8xwMU4kvX1AacE9VWdnHej5ttKRB4JoVdLwQriV
         nKcS3DDk9q/I1N/ZdyDFkhIq1RQQeWiKiOakfNoAUe/kyd2d2JNXgTybei51joeoViUV
         T8kBQYH7KHuyYL8O0NxfXkjUBsWV1A0MhQvcmLmJpMJ2mlKM8io3aD1hlLXjaMixjYKR
         4L5FvhVug6EnAFviVzF+LGnGp8qlstsAiQpjGBD82Kz2XbGmhZ9xHgDtwNAziq/wPdsz
         SeNw==
X-Forwarded-Encrypted: i=1; AL+hErG/bwD0w9Nk9fk1iHZr6uB8hO0ujtz/PI5VAIrxtOwTu71DaxjXcj4DNzUMSHPHdcZNNvGnawLEK++bVSyR55MQ@lists.infradead.org
X-Gm-Message-State: AB4q+uENj6Al5GaW7gBK0AcB1T12AoXyDWFUwx2rZMbVab2/EJuD72sr
	R9WKBvyaiOhzHVaJ6PjR7O3O5y1xKeO7RSxr44zcU4i7u3lKdTJZUSzP
X-Gm-Gg: AZFdTZeaFq90jpnaG2hC9m1AUrncPvms4qbYN18ekiBtORy9Ba7GcyeKuIVr4NL0cUY
	cVah5ud6Hg8vtbqOgrl1f7qOMgKVrBJmpzAKA6lqdkwxcgzXmqBSkS45JwYThlSS/kbIFRyK5G7
	25f/SU1FDmJwIYZSbUnQJ+ilHQWPqEpWzyP9+6aJSn6jdgmZUSEjwsIRit9VMrB0pCAXXYp5Yk5
	RjvrzzmX9f79L9ZwBFM/5tC3ixlJOlzJMTKCwCAz1mwPsol56gvbUXriQ7TKZl/tPhDXv4PJdGw
	PeK59ClX7ISm5jTNkDjvmmbx0jBR4rU3iow/jNFqiFh3TMagMeQ7aSZa6eAYpqoqLyEMNnn2f/B
	ZBL/2cZ1uy28aXlzTAZibUdr9mwBVn9t/MwPiZpHwffQHLKFgYLo6xGqnM9PQVkxndCTfnl1jff
	IxXodxZIRdBKmEf9P9jVot5tPIpFWNog5uBd4D80OCBDLX4ib8g5G1Vrcy+tsT+kjqurPW3uNXR
	2iWhEhHyKISAVGKAjgeC+hk9xl8WuwuGLcOJN/ZaV1rErWJFzRGoiv0Mc9dze3/eotbT6SVPe+V
	paaVv6cf2rK2EtGtjOglgTCCDkVuAQTWGR/D9E+0SdE6Rz9W+ZHt8/UEQI5x
X-Received: by 2002:a17:90b:1d4e:b0:3b9:730d:678c with SMTP id 98e67ed59e1d1-3b9b3a8baa8mr1457926a91.20.1797695688090;
        Sat, 19 Dec 2026 07:54:48 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:47 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	soc@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 3/7] dt-bindings: arm: add Phytium PE2204 platforms
Date: Sat, 19 Dec 2026 23:54:01 +0800
Message-ID: <20261219155405.37268-4-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219155405.37268-1-idleassetsd@gmail.com>
References: <20261219155405.37268-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_075448_954652_9E83FE5E 
X-CRM114-Status: GOOD (  12.53  )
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
PE2204 platforms, starting with the Phytium Pi V3 single-board computer.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 .../devicetree/bindings/arm/phytium.yaml      | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml

diff --git a/Documentation/devicetree/bindings/arm/phytium.yaml b/Documentation/devicetree/bindings/arm/phytium.yaml
new file mode 100644
index 000000000000..d2cbae8acf20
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
+              - phytium,pe2204-phytiumpi-v3
+          - const: phytium,pe2204
+
+additionalProperties: true
+...
-- 
2.54.0 (Apple Git-157)


