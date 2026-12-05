Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C2E606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 07:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ge2xwMhm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOvW/2Tk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mKaXGpKQlE06WW54wmNJLqXXaGw2uTrI6HiigvS1X7w=; b=Ge2xwMhmQynwja1vjVkBu3NfkQ
	F6ygiu7f2utTMFpJ8uptTsC/wO9CGed9jaupIQzQQkf8tddz2G2Myg819Y+cfrVn+7LsFECbnCllY
	mRjmSJpUQyjvAaUQT7gCaQk0Mwh3jnensixaK8PJulI2EmY4D+vXvEnOUIpoBsr3dMw9NL/VCnwE5
	bJWmJC8KeRX+FEwPle47SdRACWjPKy/0raJ9HokMRSq9u/7o3I6oRYAm5QUu9ny1wKMJ9rAjU8lry
	j2xxg2uq78dGdOiF0Gm6axPoH0nzn7i4w+Qsho2+bFCZPCAmVDwCeWOBNTYmM8hr2NgeNkatiLGYG
	UlLS6T8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZkIG-0000000279Q-14Mo;
	Sat, 05 Dec 2026 07:34:52 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZkIE-00000002792-2gzI
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 07:34:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B3BDD60F9C;
	Sat,  5 Dec 2026 07:34:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796456089;
	b=dw2nxbKg8TxWq6AQFT00zU/zwB7/xljj0/wLhafM1V6OlX2JaDi8GWnq3/pGOF1y21Sc
	 3OkSMCWo4Lm8nFhPbfSYrIrbTj6xu9BnlPNI2xZ5unFJlv/nnD5xH/H4vrtWjlXkiwD5d
	 cvJfBvjPyKY9UuLPzpX4rmafDhhyaqPvypUo4prUl1II1wO9Z7xa2vJEglRBrftNydBrw
	 57f/Sh2YGZh/vxWFTKMTTUKCCkVC47QyHb/c3ohcslrFpfHIG/4a9MOefBLfOwv6yIYOf
	 11fJQyuE1fbAt0hXpYg+ZPAn//B+sfrSV9OujytJEi+KCFVtTl9GyVImENZ8BaTQaiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796456089;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mKaXGpKQlE06WW54wmNJLqXXaGw2uTrI6HiigvS1X7w=;
	b=HWh9DTwMSRDdwHb8bCa4du6vvzOJy829UGo/aC+lRI4wg8shAYYlDs+Q3p6be0PRD44m
	 Iqvb9no3Uhy8mTSlq9pbzTHsQ/3W4sfikxrVVz5QrI0kD3NbnxXwcTjQKDQRe/dogc/Xv
	 1n8crO+R7mgOy28BSL/YYM+BXHETihuF4eOtMzm3MwO66e8AL7WVyh+/g+lWc7yIuLFIM
	 1KQO4GJV5hO4GS69lFZMY9oOzv5ZtoXxh5qqiKOmXgwxtVwqYY9n83rhCemOxsRw7rlwy
	 8BnM6y8PywFyDjXMWQGjCfqA75kS0CBnHjQeew9Vyt0ISXLOBBTsp4EfT1RyU993PPg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DD1BE1F00A13;
	Sat,  5 Dec 2026 07:34:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796456089;
	bh=mKaXGpKQlE06WW54wmNJLqXXaGw2uTrI6HiigvS1X7w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oOvW/2Tk9rcLUMlvIqAJC9u6N/tVBswrBPhnqKXOy7jvuvSeQhnm/O+KnMq+bshnr
	 JaACL78GtiNlthVOUBzesn4sUvsfFl8UHQUJhLYrP2xyooVoRQLL1vklc9TQirz66/
	 oWONqTwRS4B0DMSHMJnjiVN4Gv53z5fbkg3Bqr12NdaOr4850RcTbM4VTFfAVraznx
	 KrToujaXDL2H4KoDKy89VQceITTpayRtb/mflYjaGfccHSOPJilIFyyprWtq02oWCJ
	 r1JeU/hVU2kQWLYQdkyO2s9exm/oQUJgp/LiDo2nGEmSm9NO13etegjCkK5/QAn6MY
	 clT1mktioDKQg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6CED5501F1;
	Sat,  5 Dec 2026 07:34:48 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 10:34:47 +0300
Subject: [PATCH v8 1/3] dt-bindings: rtc: Add Cortina Systems CS7542 RTC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-b4-cs7542-rtc-v8-1-b3ee34c6cac8@gmail.com>
References: <20261205-b4-cs7542-rtc-v8-0-b3ee34c6cac8@gmail.com>
In-Reply-To: <20261205-b4-cs7542-rtc-v8-0-b3ee34c6cac8@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796456087; l=1801;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=CBYnw+ri14QKq+zM9m7ntb+EdpkEpptrPaCWKN6GUOs=;
 b=PbtCzFZjOjXyvmwedhlDosTfE+HsNy9SFW94VbFewC9kJMELqBisPrHtbjkznheHju5A8hka1
 9gKATOxcgdVCjfyFCdx+1OXoQZuMdQisR/TBGDzUWVaVVPHCtLdJDIL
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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



