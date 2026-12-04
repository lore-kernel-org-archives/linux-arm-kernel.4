Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10601606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4cL1BOxS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P37H5HdP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mKaXGpKQlE06WW54wmNJLqXXaGw2uTrI6HiigvS1X7w=; b=4cL1BOxSln7OAej3fs0UfT7z4V
	9nOFZ4UZWEH/Tgse9NrigT9ThfMSVtIXIHeY+xIUMHSMFiRVcJawjqJqcGHr+ckZQo9bI7pXoqe26
	xBVkKmP3+V42OqiPFC8HGymsekArX7eLcfOiJaV7m3YP6eKSqkRyiI9a70epFk2dIVbw4wBzNPMPe
	JDlghfNZHaXTCrnGVjEkKHeVTvRakX8r85Uv5BlKMDtWCCRE8hIJgK8Hww3dUmMkM3GbXcw/ZE7oM
	dLCgZa4oQ1G+ABhP1BfLkXVBLNJ0xtfvuFCpCvooM0XdHk5Bo4F1nHNMj4xXBKYypgrIAg+DeruIA
	qbbWD6vA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTtv-00000000Wbm-0Epo;
	Fri, 04 Dec 2026 14:04:40 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTtW-00000000WS2-3JCI
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 14:04:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3F79463450;
	Fri,  4 Dec 2026 14:04:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796393053;
	b=iWgup42GKqh8oGofvoNX2nZV56F/Onm6NMkdY566OQiBPAcVkP/dI7dIB+0/BNTjx7sP
	 duixPGnNWPFgeDWGfcOpV62TEcwD9BWu2GIDXuQKd/by+XQqqMUWANn5zljWeU8EsK/Pr
	 WQMqTGWyOypRdaEMhGKmcgsNpDQ/gaPm5xrYhr4ZXtX3YpvYzL91048dhM8zcK3BhZheb
	 m7ef9njDXjX+5GdLXfHJQUEyywzj5LQUw/6MCrFkhjHVSdWoImn9xP/TPXqmpyh4FNTu8
	 YovanZ6o9BLQbS58H+WPb3WBU3qMdSi6qg35xDTH2g74fj2Xd0gtEhpSKmEYwgjXTjw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796393053;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mKaXGpKQlE06WW54wmNJLqXXaGw2uTrI6HiigvS1X7w=;
	b=jcgO2o/LgXiwZBNH3SwQyag+n90jlzGLi91lQcuafDy0uuM2rSpCk4BWMiU97bJslnh7
	 JbfK11utXN5SdTPSUXLLF9Vrd1qdmjLAhNjaGruexiI0NYpJYwvIUSO44mJarDGGwEt4g
	 QGKSD4BQunpoOslhrbd1CYEO2mdJ5LzwRVDj8VdSQYbUJ5M4CEYWVUrJzoo1gAzuMpRma
	 mQ8Fl3W6CqtDd47CE7qWx+CMHhHZmeHEDb6OEbwUmDvCxrYeSWyPYGgCjtKVqPt64ckUY
	 2RJsHuQVZJIovzu7OBCbq2Y9kPcfdIlCzsRnldiok29KaTX3CiuyXFZNJk+IKHxJyZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F27091F00935;
	Fri,  4 Dec 2026 14:04:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393053;
	bh=mKaXGpKQlE06WW54wmNJLqXXaGw2uTrI6HiigvS1X7w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=P37H5HdPyKOUAUuXFJ54b963zKbg30AaG/+RgAxcvMiZDWBJvThycbrQPcsRfS0Ca
	 KD49vlnhOwc7u2btNGrzV2y7LMUtgvi7KCNPa5/nWbgKx6yCwD6j0eaSSjKKaJbfkp
	 SndXcvk7RKjIH3iklsW3GE75rtnOdcOGG1XK6GmM59w0nvLsWOViWUJIX8IbgTK2Px
	 m9tVEowFyVjqdt+0Nav0a4YecoWJizQUeo9xlJgDji2rSf5KDKkTpGF70bQx0XnWQT
	 o/XB4FEr+LxgUfd5Qyq4U2LKMXEX9GespVlw1UsKWLZsCviS9G0gM2u3mH/Qtkdvhv
	 UPT/Z58ChOu6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 34AF74DB38;
	Fri,  4 Dec 2026 14:03:58 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 17:03:57 +0300
Subject: [PATCH v7 1/3] dt-bindings: rtc: Add Cortina Systems CS7542 RTC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-b4-cs7542-rtc-v7-1-21a0bd289ab8@gmail.com>
References: <20261204-b4-cs7542-rtc-v7-0-21a0bd289ab8@gmail.com>
In-Reply-To: <20261204-b4-cs7542-rtc-v7-0-21a0bd289ab8@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796393036; l=1801;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=CBYnw+ri14QKq+zM9m7ntb+EdpkEpptrPaCWKN6GUOs=;
 b=sWjc/QaxDL+Wtg08JNr21EBJderbU0nP6I9XGA/zU2Qt9Tu85hR7CxmroxYwCz4X6JKaHoPtm
 6aSkyZoc3o9BSt+ju2s3+voQLqcy1bPB0Vf9VV/kLuZl+2XOP0Vf1el
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: filipp.dunsky@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the RTC register block and its optional alarm and periodic
interrupt lines. The initial driver supports the calendar without
requiring those interrupts.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/rtc/cortina,cs7542-rtc.yaml           | 48 ++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/Documentation/devicetree/bindings/rtc/cortina,cs7542-rtc.yaml b/Documentation/devicetree/bindings/rtc/cortina,cs7542-rtc.yaml
new file mode 100644
index 0000000000..5caabb2080
--- /dev/null
+++ b/Documentation/devicetree/bindings/rtc/cortina,cs7542-rtc.yaml
@@ -0,0 +1,48 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/rtc/cortina,cs7542-rtc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 real-time clock
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+allOf:
+  - $ref: rtc.yaml#
+
+properties:
+  compatible:
+    const: cortina,cs7542-rtc
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    items:
+      - description: Alarm interrupt
+      - description: Periodic interrupt
+
+  interrupt-names:
+    items:
+      - const: alarm
+      - const: periodic
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    rtc@f4920000 {
+        compatible = "cortina,cs7542-rtc";
+        reg = <0xf4920000 0x50>;
+        interrupts = <GIC_SPI 10 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 11 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "alarm", "periodic";
+    };

-- 
2.53.0



