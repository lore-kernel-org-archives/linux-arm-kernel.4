Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CFD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 19:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BQjTYL1S;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNY6bM2+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zT0RZKvmx7zn10JFVXVeCDh8eS4pzhbeAhvRUd3uwQI=; b=BQjTYL1SqnukNpGb3o8pW1vLNL
	2j6r5YaQZNzozt1VabxfgYMllJTslhu9X5ZtmnQAetymY9RXf0Mp97gE8ovzuEDbrm5zuTQXGOSPM
	CK2W6Rtf3hcWE8jM1ZIDtvnX0lwXKRC8n0FZrUHvsDsK1oDw0nXF9TL6jt3MMHT027n0hxp9Jsrif
	Kq/MxwPQWpkCY8MjJ6q/yYk37ynJz2qBk1v6CxBlrdtja+aUAXHxCf2vz2N2ggr4JRTHi7Y9ETC2O
	Hb1plAHuX7vbRwey9gJioBSa5mmDz+HSXoVzzcizhONdQb7GJ56l9any3z3vC9Hke5GSZj6JHtgsS
	GztVhenw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCCs-00000008mMw-34tE;
	Mon, 14 Dec 2026 19:59:34 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCCl-00000008mJZ-0tRT;
	Mon, 14 Dec 2026 19:59:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5E1C961370;
	Mon, 14 Dec 2026 19:59:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797278366;
	b=CX0jZoGVpPzKbmcIPEshTlzRjVbPlW8gwd9BmDQwWPE8xR8FaZ4vfOTPpS9zhhRpxNg9
	 1meIgX2L5T1a17hz9z83SOdzGY0oH3O6/NOgFGyMDMo35MLCdckXX9MEaauOJ1Akrf6Fx
	 hj0+d6PlrgLvdzpNzCTGMFFq3cMgw+7n63CaisgdV9aiya58hyBpKMCV19ZHzLttqr9LT
	 if9p/tnzmJ5pkgJrycDTL5rSkJGEQCqo1xwn/DY8E86yGKmsV12SMR6M1g+pjj7dRYOqa
	 vDSrLZb8r5l8sjqzxCSkv/MXxrP8VOLrC3TNoPrG38FEQ0+lDYn2emkMlWd88cOUaZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797278366;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zT0RZKvmx7zn10JFVXVeCDh8eS4pzhbeAhvRUd3uwQI=;
	b=sP0scZ+iKAesALKYMXyW00UXxAzjRnN4XvfKKm/n8k00OvDkhyk0jG5/PdadJlYdpnKp
	 ICP5XU5g21BPrHcPW6oEgWcn3SM6no476mt5Wg3jJM3/qk7dRazY+Wm2NsDJbimmTStDW
	 SooAibCbGNGV1yEOeB4UClhLaN7iiQc+0SCWJsSYM50MG/fGU2LRwiHcRqo0pvQ5PRNd8
	 6zn/uPpfPAOuRGs+KwGUuxbSyW2KiTwAOWO/0iIZ4PZzjPIOhrZc1VhVwoZnPWgbPi9bD
	 nzs5elKxKnykDKYaNUKnOoQdjut4m4P9xqWbF1pbdeadrFdKb/o53MyokR+ZwkOGIsg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8A2F31F01564;
	Mon, 14 Dec 2026 19:59:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278366;
	bh=zT0RZKvmx7zn10JFVXVeCDh8eS4pzhbeAhvRUd3uwQI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SNY6bM2+UXINBB2tcQthC+MEdOZcs3TJhygxLnvNoG59l8lbOZ1cGhKPVmDQpSc56
	 wjOV76EvpFN61k4ELUGoRSOuddy7eLFmv7c/aqYyf4d0lT3mUxLIRTvYIUpzDC2yYD
	 T5DUK2spBlOq9o24D686fILfvkS6d4umPuIgOpiJgHDILYqPxIY9ChmAdlntF+XzWQ
	 XBmd0LsWjB33+9UD/VL0iog58ZlPxt5Te12dwnTRQoGSVOOUTA1YOXCtPgDVs/B1hv
	 sj2ktswJfb+ofKMnGVtEzm0bjlSBOdHvSPsehAPCg7x22hiKJzHtSeQn6xq2cjfd1i
	 UQitHM+zfH64g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1767553CED;
	Mon, 14 Dec 2026 19:59:25 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Mon, 14 Dec 2026 20:59:14 +0100
Subject: [PATCH v5 1/3] dt-bindings: pwm: amlogic: Add bus clock for S4
 like
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-add-t7-sys-pwm-clk-v5-1-72108de3dd4e@aliel.fr>
References: <20261214-add-t7-sys-pwm-clk-v5-0-72108de3dd4e@aliel.fr>
In-Reply-To: <20261214-add-t7-sys-pwm-clk-v5-0-72108de3dd4e@aliel.fr>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2017;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=OL3lsH7L/m1k6xcf3Kd7fX7r8iN8tX6ARFE9/irrWd4=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7aC14x5rnt+V2S9vKpY+ePwCd3avV7pH+3SL7vvfJl2x
 zTgqJVURykLgxgXg6yYIkv/XMsT7y4fPfN1j3oKzBxWJpAhDFycAjCRdU8Y/ud58Jv4vDjKo2U2
 hb+07dTxIg2P/3ZGWzdXRxfO4PQx9Gb4X/Mtxf5I6U6uE+52vdEh4pfCXthmqhrNWuh9vcOyWfQ
 +JwA=
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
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
Reply-To: linux-kernel-dev@aliel.fr
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

The T7, A1, C3, and S4 PWM controllers have a bus system clock in
addition to the two input clocks of channels A and B.

The channel clocks are acquired by index in the pwm driver,
where the bus clock is fetched by name, with optional get
which is silent when not provided.

Require clock-names and minimum 3 items for S4, and devices
which fallback to S4, where the PWM devices do not work
without all 3 clocks.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml b/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml
index c337d85da40f..6d01adcfe897 100644
--- a/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml
+++ b/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml
@@ -62,7 +62,7 @@ properties:
 
   clock-names:
     minItems: 1
-    maxItems: 2
+    maxItems: 3
 
   power-domains:
     maxItems: 1
@@ -143,9 +143,15 @@ allOf:
           items:
             - description: input clock of PWM channel A
             - description: input clock of PWM channel B
-        clock-names: false
+            - description: Bus clock, gates register access to the PWM controller
+        clock-names:
+          items:
+            - const: channel-a
+            - const: channel-b
+            - const: bus
       required:
         - clocks
+        - clock-names
 
   - if:
       properties:
@@ -179,6 +185,7 @@ examples:
     pwm@1000 {
       compatible = "amlogic,meson-s4-pwm";
       reg = <0x1000 0x10>;
-      clocks = <&pwm_src_a>, <&pwm_src_b>;
+      clocks = <&pwm_src_a>, <&pwm_src_b>, <&pwm_src_bus>;
+      clock-names = "channel-a", "channel-b", "bus";
       #pwm-cells = <3>;
     };

-- 
2.56.1



