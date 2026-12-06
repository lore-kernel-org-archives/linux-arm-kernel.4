Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4141606A336
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 18:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mS3sdnUd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=emccgjCV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YkKJ8vovRzlJqcyjWuSv5T7og+V60QgLLie7Rpdufe8=; b=mS3sdnUdJc8hS/
	aPeqzWh+2xlAOTCGqu/DF9yiY21Mfs7fgYBEVe2V2xzhOb/CMsr+P7AaPPQaixUpQYOEqOl88O79F
	0Tbb+5h4tHdfglSaiFHRHRGuyhyeDqDXr8iCHs3C/KRZDagJKsZHDZvsJEWW4AktUVlYQPI0Xxv4T
	JMHWmtYgWMEC0HIJe/QqqW/gmULHFH4kCsoxC7bPbSKU+uR9RWGH2UFf1jJRJsJ/2gIqOpygEwg4I
	HwKX+uA/l/VeNxUz/ykRRu0oPDC9JtQiXSJyByIdD9nrnc9KZ/7uHni20m7O9O3ygvkePpy5xcPbP
	2IVc65FrzQG5KRL25Zmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGuc-00000003vju-3DPF;
	Sun, 06 Dec 2026 18:24:38 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGuZ-00000003vhR-2OTJ
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 18:24:37 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-3282db206d3so2291913eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 10:24:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581475; x=1797186275; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YkKJ8vovRzlJqcyjWuSv5T7og+V60QgLLie7Rpdufe8=;
        b=emccgjCVu3Om7Pt86NngdNKZucc1o1+aONG9lSOZksNIGIsK/DrbmS7zLveP1VANKK
         GhsHJofUNpr+/wJQ4+whcnqTbOlxOuoA/MP9UeZioTpiLDWChw+vKlBCwDuGk+O7xhD8
         89xNjUtyGhRE4+NNkH/HqjmebvtXk/Ej1bc7wwxyyTP2/1+orEkqJ5DOMOOI+TvAteBT
         lI+BknDQY5DVPnKjeIA/q88WZfvNy6xZRLYSmzehq8bGpkyhYxsmPG4Tjzl79BFxGv/i
         cZ1KUOS3lIbvDPJ3rIZbJWSLtg4ufewbEvdj8EkzcVPmYDqaE7K1gWRhWD4mwzE9jMuL
         3/SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581475; x=1797186275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YkKJ8vovRzlJqcyjWuSv5T7og+V60QgLLie7Rpdufe8=;
        b=GUB5F+WEJFeK6bE3axzl/eIFhDClwVVzMIatICLimgKLET++9AqmYXxk+GOkVCl9Uz
         eM+wo6QmAhYsJlx4TJBvnwZ1OGJ0g/dI8q1EHjI9oMMoBxSeXOBN1bJBhLT/rgeICv9r
         fyKgqtziVjnyk+gjtLE/oGfFsa9jkw3P6Z+tIzRQ1R0vXiE67U0ffMeCxbOS6Tkrs6r6
         /ux9A9DFVoLF3g2+jnFEhH5/Ywcfkx5iJ7yaXXSj03dLfa1xmPJEhM07JsVtukINC4FC
         V4MLbVpQmpxDeQ0DBmA+v4FVS0BOoj4Npe59GAL9vi6BLqQJ36B5SCs+UzcSvn7Moo2z
         fW0Q==
X-Forwarded-Encrypted: i=1; AL+hErFzxKMylYToorc4WhwZ4MqWifyxFPd8JmhKd98KlkuEz29WOKjM+QlW3gZw+bhLF+fgymg/YYt95iFgnWkJ+pR0@lists.infradead.org
X-Gm-Message-State: AB4q+uGsDicUdy7Qn4rMY+ndNn591r0whM1RwmYe19ygmARIBBddC6SW
	5jN7M+8Of4qmiysMX8q4hNcBF0wBVBcxNlKuSQZDYmOwKIfhFwZpC4yG
X-Gm-Gg: AZFdTZfx8KOO/nQubONHBgZhjMQ2CWQbRzH7tAU7R/ZudMNWI+Ejc0FBLmaiKhZPGYq
	eJgSQseU/M+s017sb013N9xtcEQVrFu/ucrJuOnOyBailAVcNQ0QyIXQy8GatkoXEpTUMsdu0++
	rFRtHniZD+01KISXAvkS635fqzEH+0ojifgcLU6fDpB4t85LejTsnch75c6mWNk5Cr9eUWJAly9
	IM01DpCMIjbaeUtJYzyygp6P+/JBr4JvlJVzT15De97+xO5CG59l8g/bMQP6MUIMn+op8Y+ZnSZ
	I1KWA7yWeWgkxG+k9jSSe2pAuweD6xVX1+l1YRXZhAPpNUu7C76Rvo/KPj9Wbo1caMoGB69WrJ5
	/RCPitqpUAlCAN31Ad7B1M2zgazacCqL7D1Xtr633IhMTQ47UwsPaMxFiLiSnA8wzOUxUwCFCzC
	lMNof6/82t3TLLc9eeqj4aznesvLkuMnzDzEbSfsPIUJ9wultS9lBrI3i6Ods85dXf7fijxVBXX
	fs5qpBkngCZgfqqU5K2QT/0VAdztAZfjfSFQKo9AoesGvZFX+fsFljBvSi8aJxPxrXdVNCsuhDu
	EwcgykDcGhaPvbOeuy8QEaq7XOPTd9A+LPonFvV84l6xfsI=
X-Received: by 2002:a05:7301:9f11:b0:386:9a67:3be with SMTP id 5a478bee46e88-38752144578mr11233378eec.23.1796581474617;
        Sun, 06 Dec 2026 10:24:34 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:34 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v1 3/6] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
Date: Sun,  6 Dec 2026 23:53:01 +0530
Message-ID: <20261206182304.105150-4-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_102435_622540_7A78D6EB 
X-CRM114-Status: GOOD (  11.16  )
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

Describe the SCU and reserved DDR resources required by the AST2600
Secondary Service Processor. Keep the lab firmware layout and window
size policy out of the binding.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../remoteproc/aspeed,ast2600-ssp.yaml        | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml

diff --git a/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
new file mode 100644
index 000000000000..abc9496f022e
--- /dev/null
+++ b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
@@ -0,0 +1,35 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/remoteproc/aspeed,ast2600-ssp.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ASPEED AST2600 Secondary Service Processor
+
+maintainers:
+  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
+
+description:
+  The AST2600 Secondary Service Processor is a Cortex-M3 core. The
+  system control unit controls the core and configures its DDR window.
+
+properties:
+  compatible:
+    const: aspeed,ast2600-ssp
+
+  aspeed,scu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Phandle to the AST2600 system control unit.
+
+  memory-region:
+    maxItems: 1
+    description:
+      Dedicated no-map DDR reservation for firmware and data. The DDR
+      base must be aligned to 1 MiB.
+
+required:
+  - compatible
+  - aspeed,scu
+  - memory-region
+
+additionalProperties: false
-- 
2.47.3


