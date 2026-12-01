Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6055606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 03:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JKjpfneL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOJE8A57
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e/uXeYSaxcOUT1FJ4OAWhkaf6Daua7GQxEZtnEpy6UM=; b=JKjpfneLTttufgXndlgpUfsrk/
	RgBGquHSDYryVWoUiC+Xej9om6zavI4pAxPnu6ClTxYWIujSxZbhTwC2hNVXFc1R0mYE6+9v3J9z3
	YA+vFebrfdo9nHZPYllffOCaLV0sDuCRU3AHPeq3WAGIWJSDmR45UNFs18zNbIMp4iIHJ+P0ND7g0
	LVFQ5OJBO+U3SkBUnyzu+xpcs4KA1FzAHHUfwOvzoMpolpvQn9udLk2+WEW2AapWTOwt/0u/rhFV9
	ZWd9yLC6C4IYFPS1n8B9pL0LyYD8mI1jjreifl8dwOrfNbNeZu+W3xsP03URmTchgAikCcs5QxEIu
	EQY3tK+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYEJz-00000006QDT-41nT;
	Tue, 01 Dec 2026 03:14:23 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYEJy-00000006QD6-1ywI;
	Tue, 01 Dec 2026 03:14:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BCD6B60D66;
	Tue,  1 Dec 2026 03:14:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796094860;
	b=lq6TGqx10EODsCBclgxkWjUNTyJYhgvQLBYx2hU3qSCEXypRHaa8GMCkVRgEN/msLkJG
	 FUKepfhYirGHrQcTaIcf1liAj7zfFJzjubN0vFHqPcXfhqiD3Z0tkVF93J4j3l18l/BNz
	 TNCy5Y3RX4pqX3s83PBB3gOHP5Bi0+uNcSub1K2MiAcwwnbcGbCmDT7aSiiG21rKoqw5U
	 XuHzLM19WajAb0/tNpCm5aO29pCeRBY/itymYiiyq5J7b03UEtQD6rk/hrsest8WSJand
	 V2uabS31PogVOwqHrbss4qO800rYI4xj/D6OL7UnFHksC/A5Qun8k/h8NdkRP6YC+Sg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796094860;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=e/uXeYSaxcOUT1FJ4OAWhkaf6Daua7GQxEZtnEpy6UM=;
	b=NY7lk5/FaT3WewAcJ+hINjjYzQIJEWVzGMbxyKp37PxVYUE45d8N7zXGVZaNHHvf5akR
	 Lf8SI7jnsbOi/kPtjbpudZNaUutT0sdu9XJ41bCK2wtVIXk68AVbNCBiX2PEe2wwdzzpX
	 Ta5KTR54RyYMME/nEOXvcyA6KMdk4dEvhKRJxr2HH+BpIZMvTH39wzluUSLIkAp8cEsaL
	 K5SiwdLM/hllPo0DCw8JV31sFJhrP0xGMvxFxHDMlJ0dKoWL/cdQ+dDWRjBEaIRv0bBVS
	 DxRdOkrpJA/EYJUxXRM3GPlAHfLUDLsjSTfefqslFyT2g65xXpIXAVZzd7FfPFcfGVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 049001F0089C;
	Tue,  1 Dec 2026 03:14:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094860;
	bh=e/uXeYSaxcOUT1FJ4OAWhkaf6Daua7GQxEZtnEpy6UM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bOJE8A57hP+V1Wq73t3ikTuEPQHgoJLg0VCog0AeRFjbfNgiqYtlVM+jgJ62Zn9ce
	 8zuw32tiTMxLR3i8u2Pmm2oChXUk5CtUM0ZmJThPiLnwZ1QDY+8dK6KopS4Y+9AB+I
	 9UokIZUNqlRmutogf/RI4o62LtVft4rD/kSVDAhpj7KeibtxZXK6mh3PXuXrh4qQyU
	 1U3CYYpUEg6WXPiw9+eiaRJlgAHPV2eiwRnYZRWR0jvnRzZIQyCaEXobdzuR9Jotz7
	 SBiF6KlIx/WmCcz7ZH9DPRJxq4JBMe9wgmpqaXFAdQ1RfPQgXGktTBsn/guoAYDd9d
	 KTSztkhsjBi4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 852304EB78;
	Tue,  1 Dec 2026 03:14:14 +0000 (UTC)
From: Jiebing Chen via B4 Relay <devnull+jiebing.chen.amlogic.com@kernel.org>
Date: Tue, 01 Dec 2026 11:14:04 +0800
Subject: [PATCH v9 2/2] dt-bindings: clock: meson: Add audio power domain
 for S4 soc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-audio_drvier-v9-2-cab2614f3807@amlogic.com>
References: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
In-Reply-To: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 jian.xu@amlogic.com, shuai.li@amlogic.com, zhe.wang@amlogic.com, 
 jiebing chen <jiebing.chen@amlogic.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796094853; l=1692;
 i=jiebing.chen@amlogic.com; s=20250110; h=from:subject:message-id;
 bh=BW/1bhJRBKJ+S+HnCcBUVMZVn/6fLAm2uHf+E+YrLB4=;
 b=wHpeayly3isKwm8AFGXiN19MePyh6s1aWZ89m4c07iGMvAuHGqXMwiN54v5XznBSv6L4Evv++
 TknjRukyBLsBAxg8fCicIr0osYJUer1Zp5llI0drHEfEpRe+jo3SLnf
X-Developer-Key: i=jiebing.chen@amlogic.com; a=ed25519;
 pk=6rFvvF45A84pLNRy03hfUHeROxHCnZ+1KAGw/DoqKic=
X-Endpoint-Received: by B4 Relay for jiebing.chen@amlogic.com/20250110 with
 auth_id=316
X-Original-From: Jiebing Chen <jiebing.chen@amlogic.com>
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
Reply-To: jiebing.chen@amlogic.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jiebing Chen <jiebing.chen@amlogic.com>

The audio power domain has been found on S4 device.
It must be enabled prior to audio operations.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Jiebing Chen <jiebing.chen@amlogic.com>
---
 .../bindings/clock/amlogic,axg-audio-clkc.yaml          | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml b/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
index fd7982dd4cea..75ddaf8d8091 100644
--- a/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
+++ b/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
@@ -20,6 +20,7 @@ properties:
     enum:
       - amlogic,axg-audio-clkc
       - amlogic,g12a-audio-clkc
+      - amlogic,s4-audio-clkc
       - amlogic,sm1-audio-clkc
 
   '#clock-cells':
@@ -100,6 +101,9 @@ properties:
   resets:
     description: internal reset line
 
+  power-domains:
+    maxItems: 1
+
 required:
   - compatible
   - '#clock-cells'
@@ -115,6 +119,7 @@ allOf:
           contains:
             enum:
               - amlogic,g12a-audio-clkc
+              - amlogic,s4-audio-clkc
               - amlogic,sm1-audio-clkc
     then:
       required:
@@ -122,6 +127,18 @@ allOf:
     else:
       properties:
         '#reset-cells': false
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - amlogic,s4-audio-clkc
+    then:
+      required:
+        - power-domains
+    else:
+      properties:
+        power-domains: false
 
 additionalProperties: false
 

-- 
2.52.0



