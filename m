Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D8F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 00:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j+caArn8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVUcLQxK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=; b=j+caArn8aOejbW
	/VKqPQD8aqycCjSjPTrtE6eJn+z543bNSHC0lIPFoz1/idaQkwt0Td6LbktcdSWh+xQtpgRCCr1Bb
	AU3mWrB4AqmIxU4xF/EnNPJ70pCEvha0QcMh2WfIPjmWzFcgA+w0TXQ0xK3pGPEwT79/3PHyCYAnC
	oZRXpRLXn8K+BDrlK5x+BRwgZbbbO7DY7sTEzpr95kE2ErGt2/wSR3Z6v0a3Atn3ouAQfArX74G30
	tgEi+4cix5jHRvW8Apx5XPUb6LtC66F2wYDdb3k4t/DY0MCIaBGSZP4XZzkjFfjiRsXTbrJXrUFnU
	09PNDPVjXQgipkZntcjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRde-0000000DTQA-09Vv;
	Thu, 10 Dec 2026 00:03:58 +0000
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRda-0000000DTPM-3kOY
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 00:03:56 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso31526b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 16:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861034; x=1797465834; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
        b=pVUcLQxK5D7RcIAzJCe+lu20Ub69zsz0UUMfPY2Ds4rzZHafnt85s6IOFoCifx5PIj
         K/rWfAk42EbEDA1u7oUlLsTB/RSjkshCZynx5all8F8ML/X2UOTgslr4IICHOMGSM27H
         n1pShEDFV7haNXwLeLaCOM70BhR0avr1DXRJKdwKqJxG2CHQtWHBG65egoCcjYiuvLv7
         vDj+Vjci0Aa3II35fo35ge/xs8waIo+GP+EKP1VXmZYmPHo9OJto0f8ZcH4Ja/QX9u+6
         SgKzcoWNljp1pK//kIG5jIqtVqUE1E8AgGkO4gmGHoaVtqMeArDCCfnAPzl+ZOZa/eqa
         y7WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861034; x=1797465834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
        b=BAY49BH2AwtlXYV5qJD5Z2O7rtHb33uFR0CTyZBBXrmWjgisRN4jtoQbgbJKssqiYQ
         jYExj1xjJTYEwdIQwrvB5AUB+XgFJ4Q1MWaK1O4WAg99pquARg8b/F2XLcu5iKXuCzbs
         QIj6G+LwNH5ezroNmMHPQtRFRzjWHJkZrSUq5S4x5xYfcpTZFh7Z71QX+AcLb7T/Boro
         KtrK+vuNTxZg0ZwsgB8ZNJI9nNoCq/MYuNHQdWZvJI0mYADFO8XrI/V9bgtwXYOKKc1h
         Thpuh89tP4fRfPlTkT7p/0Hiq3RZHijWrupsd7ql1UZlRRDBoFAmWCW9EXdDLjoT7A2L
         3yCA==
X-Forwarded-Encrypted: i=1; AL+hErG1uTUuo0ngEQYWo4WSCaqdjhXNRoptTlitdudAeJioklCuBOCWnn4M2/smK07auvLPIpqA1J9oTFk3UJgQh7sw@lists.infradead.org
X-Gm-Message-State: AB4q+uF0ofy/VJex2cOBYrTcv2AH0namvZpC1ROQ/kZbcC/vRdafaDbc
	47O6RfgC9IpRF9/x91jeIFBwyIXF2JgEWAgYWsTu4ifCYWlbEVbDOFtP
X-Gm-Gg: AZFdTZcAnBUzWXoGWk+yu6BpwzCXHu977quhYqwl4AoM1SuuBhfyEvlbi6xAGNdBzTI
	urqovkukqYnhl0+BmeoJJbl7AW+IZ66RwwzJoWL7hdmKaG488MstK/BRftI1RNUW/dHCeA/kraa
	c52X7FlCamTx5YfcEMTYtqBuk6lZBbBr1lvU3VaPAk8QXpaMCJxOHKopMMiFdznnNfBY/mcbyfe
	iLHytLg1ypl6qQE88fryyXzuBMmQqnqn0dmcFBuNLFNRSnJ3P4FGwiXrZdnt6+ySPgDTjmfvY9B
	XQlnw/DQMFvHJPLAY4RY+tZdoK09yf/A3cYF0EBMq7+nwEbk6CXkehQ+N7b336VP/GIvCMospYm
	dhCd+RgKE3k+3v3VZqOsEV6Rz86o+6Vj7lyluiPD85KPMCS9OBGALSvzaZmmOqC+s7aDBgqI+Vc
	rqcRPcW2XUcWD8HfOZfLb6bMtQjxYpyJddhMuxBLKl0s35a879jMvYWVFQuNuCaMatJfaaUWTTR
	PE+AV1vK4Q3p6NpYZte6pQfJBV8AsGlNKVpxmwOe+ka1ezQKPO4RhnTWMLaf98Anp7dvc7B0f3P
	kZo5d9EgLiDEBAA+1vMIIn+q8/FI8QpSH1A1UMymgdxYzw+1QXQDrjtAw92GnA9r1ncHTHEvTM+
	GHu+oDhJrDdcwPTo=
X-Received: by 2002:a05:6a00:94d3:b0:8e3:ff18:ccb7 with SMTP id d2e1a72fcca58-8e5003a2f40mr5136314b3a.51.1796861033712;
        Wed, 09 Dec 2026 16:03:53 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e63e9cb7ecsm845569b3a.57.2026.12.09.16.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:03:53 -0800 (PST)
From: Shan-Chun Hung <shanchun1218@gmail.com>
To: ychuang3@nuvoton.com,
	schung@nuvoton.com,
	vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	kees@kernel.org,
	gustavoars@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: Shan-Chun Hung <shanchun1218@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v4 1/2] dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
Date: Thu, 10 Dec 2026 08:03:41 +0800
Message-Id: <20261210000342.1841100-2-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210000342.1841100-1-shanchun1218@gmail.com>
References: <20261210000342.1841100-1-shanchun1218@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_160354_937959_D4A669A6 
X-CRM114-Status: GOOD (  12.10  )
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

Add binding for Nuvoton MA35D1 PDMA controller.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Shan-Chun Hung <shanchun1218@gmail.com>
---
 .../bindings/dma/nuvoton,ma35d1-pdma.yaml     | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml

diff --git a/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml b/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
new file mode 100644
index 000000000000..d05971662a5d
--- /dev/null
+++ b/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/dma/nuvoton,ma35d1-pdma.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nuvoton MA35D1 PDMA controller
+
+description:
+  The MA35D1 SoC has four Peripheral DMA (PDMA) controllers. Each controller
+  has 10 channels and performs memory-to-memory, memory-to-peripheral and
+  peripheral-to-memory transfers.
+
+maintainers:
+  - Shan-Chun Hung <shanchun1218@gmail.com>
+
+allOf:
+  - $ref: dma-controller.yaml#
+
+properties:
+  compatible:
+    const: nuvoton,ma35d1-pdma
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  "#dma-cells":
+    const: 2
+    description:
+      The first cell is the PDMA channel number. The second cell is the
+      peripheral request source number, as listed in the reference manual.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - "#dma-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/nuvoton,ma35d1-clk.h>
+    #include <dt-bindings/reset/nuvoton,ma35d1-reset.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        dma-controller@40080000 {
+            compatible = "nuvoton,ma35d1-pdma";
+            reg = <0x0 0x40080000 0x0 0x2000>;
+            interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+            clocks = <&clk PDMA0_GATE>;
+            resets = <&sys MA35D1_RESET_PDMA0>;
+            #dma-cells = <2>;
+        };
+    };
+
+...
-- 
2.25.1


