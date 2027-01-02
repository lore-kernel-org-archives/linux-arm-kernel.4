Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB62B606A689
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 14:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FeXC7Sse;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbjuZWhg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=U9G1h+t1NNyp0CdRuv/f3ejGaTsQOVqt7rDka0EcL2I=; b=FeXC7SsedzlMdu
	xvDEagB9nXCjs/2X3e0IRykxsgHPFE8uO6ibsZF+OTeC/de04ThncI7q11v7W/k7WATXIoDpeG4OB
	4GSbTPZlTlJaO82YKBsqemAwpXUNR03+OiKFMVMMezFLvewpDNj9AURrzCkLgyertszjRDkiX3Fm7
	t7ZJNQJL4rPatAhWT53xQzIXEB4QTMi72kKi00ZsEvymnNbWuKsGwZsi4uM7DZ/AARpYwbMBQmdQw
	CzKjrVX2VwP0q1/TwSIbQ2PvoG0tcil1vdUJHhG3IHD64VhBAkRaTPe4q9RwMPs8hc778DqVJdesQ
	go488U2vzS6r3swCl3+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzjX-00000002atz-19ka;
	Sat, 02 Jan 2027 14:05:23 +0000
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzjU-00000002atQ-30BS
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 14:05:22 +0000
Received: by mail-pl1-x62b.google.com with SMTP id d9443c01a7336-2f715e64388so53951095ad.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 06:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898720; x=1799503520; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U9G1h+t1NNyp0CdRuv/f3ejGaTsQOVqt7rDka0EcL2I=;
        b=rbjuZWhg2dIKiDvNYHBVbeRxuVOulNx91yK1/JV9G/NRjKX4YKLXa6PPj1IrHkGH24
         UigzTrTQHaaZOCiw6cGFyag9gcS4HwSkcOG9hVujvpVincJDy42tBHGA9Zq+AzjDsTzM
         PiZCkPvdbZX1uHqC+tWuKYCGh5MWx8PiPR8DuTw9fAO9xfyoFbTfBX0qUi2sPvpfHkoh
         pnzeC0Q9U+eDVXmWROUpYImLJDDuaOvJ5yXQ0U/vJyl9bAaCAJZwpQ3TKwmaYxtrmhgP
         /vB74IuJkD5c7bg5tX8CKtACWuOj7ZVSyFxvcksQys1l3Ikm/Vs3/c+YCg8uQ8rktqQ2
         ri/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898720; x=1799503520;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U9G1h+t1NNyp0CdRuv/f3ejGaTsQOVqt7rDka0EcL2I=;
        b=wRU79Gr1plI0tJUy3oQXGVd6s9bLJJmRgdnICYtL58lOxS/3KtziMF3ccECQbsKy7f
         vHeFtQovBjojsAp/hi/8UDbfqUGX9COu2ArDWG8OwbsLGwOhb4uWs6FDueINSaziOUhJ
         aH/HoD2+OerennRMi7IlqsLi5PTTVrn4686IhwhKMIm232LZtzUFC45UnNbNEg4KvLu3
         6cAWt8FYbvwNIn4wFeU5NQzKwz4Yt/yyeIcd7ZuL7Og/7dQhQpryAq572SOzmeFccany
         MVG8gSmSXniSH231vI5mRvrQ//gRXpRJCDBWz1LKWdcmDiemM0PY86SaBhbkWM3DjAjA
         lvVw==
X-Forwarded-Encrypted: i=1; AL+hErEXtvuB9ymP8Gx4hDsztUuomG1ktCbXE3/TZVqafNt4RdgWqLAgWW//oMyyUx6SrJ32dFIdifEbs/ISA7Ep4s75@lists.infradead.org
X-Gm-Message-State: AB4q+uFJF6Cv/4MIEyazlvzsxvaAevJya9U6T/k57t10m+ZP6xU+P8MM
	nFBcDrljAQJ0JXh2yzltCy1ikxpDAi9VrPTSg3BWvID6sOjIbT+JpOSv
X-Gm-Gg: AZFdTZci+rYhvo6Gs/GwhKn2VFGvNeXOyQH6Fg8OCblSkIF7Yx8RSO/6TYe8yVk8/hK
	/AgWhtAmgvkspWyZ8jjlw9UyLkn/fhwlCCtUIb7uTcMCPnwxkgFBQveieLQG+KZ1EVuaZli80FZ
	wWGw5tLjOlHYVlRcFKE3F8UVQlXEVn+lZoyZDr9Nx+P7XlwVYEq8cm9DTJwd73xvGF0+k8Af+fe
	+skO9yvAsgA5oUzew58bxpZjMVbmgs7SlYRdIvDKIquUanFxkQ91rGg21RBC++cg+I5E9JT7LsH
	v1o+oivAMwOI88WuT5hhmyQgVg9O8tnvvXrghp6JEEWU6ywm9jwQlpe7FN+tUbIlGYwqPfl7XeR
	7Cwy9U58F1KzKNZ8K6GSMQeg+P8Hq+Frij0qq60ao3ZEnKybS3w2SvJGAA9D/2v1giTSSTvJ6Bi
	hdIolraZJ1Z5WtbbTogGtxYJrhIz8bP2fJ5D98gkXZVaoXAe/kzi/boD/6cxcf4G6g8aDlTdpZi
	cOuRIrW7gheUS0pRzoW/saxuiPm1hKiZAD4dQnqcpiEJSVT3tXDVVKgDArJA+tO+EXn6lFAyo9U
	UnTT3Up+3UfuDlSY6Gkj9hheXxQg5fdn0IcOFl3rfZ75JolgWJlJQsdswRVeSxMTHctpEMAO8OA
	LL//eua24lvuqRuMaH8JHKJjrvR0upsfPfjAWdyi27n3BGbEEbg==
X-Received: by 2002:a17:902:e84b:b0:2e9:5714:608b with SMTP id d9443c01a7336-2f7722c9b9dmr288973445ad.34.1798898719467;
        Sat, 02 Jan 2027 06:05:19 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:05:19 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	"Rob Herring (Arm)" <robh@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2 1/7] dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
Date: Sat,  2 Jan 2027 22:03:56 +0800
Message-ID: <20270102140417.1204477-2-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102140417.1204477-1-hjf3108@gmail.com>
References: <20270102140417.1204477-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_060520_780769_57B2DE6B 
X-CRM114-Status: GOOD (  17.59  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The BCM47622 has the same PMC3 Power Management Bus as the BCM6846.

Add its compatibles, and BCM47622 specific data.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 .../bindings/mfd/brcm,bcm6846-pmc.yaml        | 35 ++++++++++++++-----
 MAINTAINERS                                   |  3 ++
 include/dt-bindings/clock/brcm,bcm47622-pmb.h |  8 +++++
 include/dt-bindings/power/brcm,bcm47622-pmb.h |  8 +++++
 include/dt-bindings/reset/brcm,bcm47622-pmb.h |  8 +++++
 5 files changed, 53 insertions(+), 9 deletions(-)
 create mode 100644 include/dt-bindings/clock/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/power/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/reset/brcm,bcm47622-pmb.h

diff --git a/Documentation/devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml b/Documentation/devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml
index eb01797f8262..fbeea0a01e17 100644
--- a/Documentation/devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml
+++ b/Documentation/devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/mfd/brcm,bcm6846-pmc.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Broadcom BCM6846 Power Management Controller
+title: Broadcom BCM6846 and BCM47622 Power Management Controller
 
 maintainers:
   - Linus Walleij <linusw@kernel.org>
@@ -18,7 +18,9 @@ description:
 properties:
   compatible:
     items:
-      - const: brcm,bcm6846-pmc
+      - enum:
+          - brcm,bcm47622-pmc
+          - brcm,bcm6846-pmc
       - const: simple-mfd
 
   ranges:
@@ -46,7 +48,9 @@ patternProperties:
 
     properties:
       compatible:
-        const: brcm,bcm6846-pmb
+        enum:
+          - brcm,bcm47622-pmb
+          - brcm,bcm6846-pmb
 
       reg:
         maxItems: 1
@@ -74,13 +78,18 @@ patternProperties:
           resources required for system operation. CPU and PLL blocks use different
           register layouts and are outside the scope of this provider.
 
+          BCM47622 domain IDs are in dt-bindings/power/brcm,bcm47622-pmb.h:
+            BCM47622_PD_CRYPTO: SPU crypto engine (bus 0, device 1, one zone)
+
         properties:
           compatible:
-            const: brcm,bcm6846-pmb-power
+            enum:
+              - brcm,bcm47622-pmb-power
+              - brcm,bcm6846-pmb-power
 
           '#power-domain-cells':
             const: 1
-            description: Power domain ID from dt-bindings/power/brcm,bcm6846-pmb.h
+            description: Power domain ID from dt-bindings/power/brcm,<soc>-pmb.h
 
         required:
           - compatible
@@ -97,10 +106,14 @@ patternProperties:
           are defined in dt-bindings/clock/brcm,bcm6846-pmb.h.
           The PLLs and crystal output use a 50 MHz reference clock.
           Zone clocks require their associated blocks to be powered.
+          On BCM47622, only the PVTMON acquisition clock is provided, with
+          its index defined in dt-bindings/clock/brcm,bcm47622-pmb.h.
 
         properties:
           compatible:
-            const: brcm,bcm6846-pmb-clock
+            enum:
+              - brcm,bcm47622-pmb-clock
+              - brcm,bcm6846-pmb-clock
 
           clocks:
             maxItems: 1
@@ -130,11 +143,13 @@ patternProperties:
 
         properties:
           compatible:
-            const: brcm,bcm6846-pmb-reset
+            enum:
+              - brcm,bcm47622-pmb-reset
+              - brcm,bcm6846-pmb-reset
 
           '#reset-cells':
             const: 1
-            description: Reset group ID from dt-bindings/reset/brcm,bcm6846-pmb.h
+            description: Reset group ID from dt-bindings/reset/brcm,<soc>-pmb.h
 
         required:
           - compatible
@@ -155,7 +170,9 @@ patternProperties:
 
         properties:
           compatible:
-            const: brcm,bcm6846-pmb-pvtmon
+            enum:
+              - brcm,bcm47622-pmb-pvtmon
+              - brcm,bcm6846-pmb-pvtmon
 
           clocks:
             maxItems: 1
diff --git a/MAINTAINERS b/MAINTAINERS
index acaf7ac989b7..5c61a65f0645 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5465,8 +5465,11 @@ F:	drivers/hwmon/bcm_pmb_pvtmon.c
 F:	drivers/mfd/bcmbca_pmc3_pmb.c
 F:	drivers/pmdomain/bcm/bcmbca-pmb.c
 F:	drivers/reset/reset-bcmbca-pmb.c
+F:	include/dt-bindings/clock/brcm,bcm47622-pmb.h
 F:	include/dt-bindings/clock/brcm,bcm6846-pmb.h
+F:	include/dt-bindings/power/brcm,bcm47622-pmb.h
 F:	include/dt-bindings/power/brcm,bcm6846-pmb.h
+F:	include/dt-bindings/reset/brcm,bcm47622-pmb.h
 F:	include/dt-bindings/reset/brcm,bcm6846-pmb.h
 F:	include/linux/mfd/bcmbca-pmb.h
 
diff --git a/include/dt-bindings/clock/brcm,bcm47622-pmb.h b/include/dt-bindings/clock/brcm,bcm47622-pmb.h
new file mode 100644
index 000000000000..53eece780500
--- /dev/null
+++ b/include/dt-bindings/clock/brcm,bcm47622-pmb.h
@@ -0,0 +1,8 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef _DT_BINDINGS_CLOCK_BRCM_BCM47622_PMB_H
+#define _DT_BINDINGS_CLOCK_BRCM_BCM47622_PMB_H
+
+/* PVTMON acquisition clock */
+#define BCM47622_CLK_PVTMON	0
+
+#endif
diff --git a/include/dt-bindings/power/brcm,bcm47622-pmb.h b/include/dt-bindings/power/brcm,bcm47622-pmb.h
new file mode 100644
index 000000000000..62ca88f27b37
--- /dev/null
+++ b/include/dt-bindings/power/brcm,bcm47622-pmb.h
@@ -0,0 +1,8 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef _DT_BINDINGS_POWER_BRCM_BCM47622_PMB_H
+#define _DT_BINDINGS_POWER_BRCM_BCM47622_PMB_H
+
+/* SPU crypto accelerator (bus 0, device 1, one zone) */
+#define BCM47622_PD_CRYPTO	0
+
+#endif
diff --git a/include/dt-bindings/reset/brcm,bcm47622-pmb.h b/include/dt-bindings/reset/brcm,bcm47622-pmb.h
new file mode 100644
index 000000000000..4d53f16b564c
--- /dev/null
+++ b/include/dt-bindings/reset/brcm,bcm47622-pmb.h
@@ -0,0 +1,8 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef _DT_BINDINGS_RESET_BRCM_BCM47622_PMB_H
+#define _DT_BINDINGS_RESET_BRCM_BCM47622_PMB_H
+
+/* Process, voltage and temperature monitor analog acquisition reset. */
+#define BCM47622_RESET_PVTMON	0
+
+#endif
-- 
2.98.0


