Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391B9606A686
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 20:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rNV44ze9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cD6iNcDI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UA9gaGvvx/axPHFM29NXCjKQxkxY5XcV8XcK5gjNJzQ=; b=rNV44ze9lBJhm4YV/KQdSnguUe
	VkMreR+tG8X+/BEK7Jf60mVVw5xglr+aOSboZjMuRn4IYoXuoby6y3AdM3J6DXx+3x80WKeg5vXjz
	f48W5eEIv7RXFm2zvSQfLA3wk/2pGuLyJySvfBU2Fk1KVrVd5kVcHhOjcBg2suoXHyj6xI7RzGLYF
	6q3q4Ru2ZRBzfOvoESYjkmdaBzZglPRpxpxEYZbLN5UN56xpVLdCx5GuvfaY2QZtlFYtCAXhVLSQ2
	Bd1FQO6+s61Ughdl7E19uP6IFVCXGm4g5sAJvzrSVfE2FFexqSxS991MhBE69BoildZqBTd/dj0R0
	F97xNXbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZDlj-0000000FxLk-2hLa;
	Thu, 03 Dec 2026 20:51:07 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZDlg-0000000FxL0-0K7L;
	Thu, 03 Dec 2026 20:51:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CF05D4553B;
	Thu,  3 Dec 2026 20:51:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796331063;
	b=dJdx8BjJUilyrb53AKhlFZjA76hJX4POH6Q4fnn680ELERKyHmolpgAktiIjBbbvxoWg
	 +ikcOMcazTCUXCwT4EiPmRPwsO10Jc+CWRs8tmIPrQB3KbDHX6LrsI63b5fitpvB0Fuld
	 S7KsJH3IkPXBuE18hTjvb9YIDKBfXxuOJO5YgE2D8ipxT/a04bW9l9X4Ldw1wOyQG2x33
	 EYDmCP5HFSgPGzqv+BYghrEezoeHjrMfd4Oaj5jqdM9/T+WzZdb5diwHFccIwSMcxpeY9
	 /IvGyDCP8AJ4mYder30jsHFTeNUD85V5xEZSu5QWwrLHnk1rTDBETDoDgkV4Gm7nNgA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796331063;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UA9gaGvvx/axPHFM29NXCjKQxkxY5XcV8XcK5gjNJzQ=;
	b=hakmhcAIgKleKylbuFs9FV0JBZtAqSSbrBnHrkcqSm6EuhLMtBWYWSArlSb0TsN6PeoO
	 +05fno/rzCAWLK29zUn+Mw/oXPRc+AueoTe4ogZuWpRDKES59t62U87U88rN19ea5OF5g
	 6CoaHw21+wSbBKyFICbM6+LwqHjGbflOrG+CuH81+f4d3MQSVS/Ea8ln3bErh6x07mM9s
	 qmZhYEX2DtS5r1wx3WJOxHK9PecBYkUbL68azqaK7fmx97yfQ9uReSWDchHWr3A/oBwQd
	 h7UkFfDNA+Gkj0CCtiDZxGt4fl5AlXqvrFGJ8x3RS+bReV70v2CUOShQNdyJ++1t1nA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 365401F0092B;
	Thu,  3 Dec 2026 20:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331063;
	bh=UA9gaGvvx/axPHFM29NXCjKQxkxY5XcV8XcK5gjNJzQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cD6iNcDIWixNH/J8TF/autvQ5GERy3iowqFgxahNalPzdXzlEy7dOwlmgxz7dR8cf
	 SviR0qvWPrIQO+xtQ3SQco4R9osWAdnbPTwg+whk/AD0yynXFheRsJIrpV9bp0vlDu
	 6eNI0BxBpHsd3chaACCWsdigOZYMSsXcTUbAl8uoji7+mqSiWxbn6LNJf01uljI1aB
	 DkXA4LKsVkCSQWO7v2ZqcdLIFGXNdHCF3woMjrwvpEkFXAL/7B72Lyhn5jOzSBJyVF
	 pN9Q3v8NP85+hfU5CwzcVZ0ga+4vHtZuqy0Er33P+A9rD+hywOIixhagfVqrBb58iD
	 pWAXEB0ZEeb5Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BB1A34FAEA;
	Thu,  3 Dec 2026 20:51:02 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Thu, 03 Dec 2026 20:50:59 +0000
Subject: [PATCH 1/4] dt-bindings: usb: vialab,vl817: Use usb-hub.yaml
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-h64-usb-fault-leds-v1-1-8d2ff6b6c742@iav.lv>
References: <20261203-h64-usb-fault-leds-v1-0-8d2ff6b6c742@iav.lv>
In-Reply-To: <20261203-h64-usb-fault-leds-v1-0-8d2ff6b6c742@iav.lv>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Anand Moon <linux.amoon@gmail.com>
Cc: Dennis Gilmore <dgilmore@redhat.com>, devicetree@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1643; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=cbp23Z0lbiSyf5dHlKkhhEMPNd/gkF1lCnhjVWzQUFE=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNmC14ynrFg1SWd68EffI3Jay5RFP22/zRapWrBsXcO0e
 EsF8ZY3HaUsDGJcDLJiiiwTDmncylhy9a+/h/kDmDmsTCBDGLg4BWAim7kZ/ikF1WnfWXlwfduW
 jKmtcYqfPvtmlZhfbF227U9y8COxzFqG/5Hy60T+Xi1eJ3fMeQlP0aMTVSeX/bC9u/xxvO/5fwW
 L85kB
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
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
Reply-To: iav@iav.lv
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

Reference usb-hub.yaml instead of usb-device.yaml, so that a board can
describe the downstream ports of the hub and the devices wired to them.
Drop the peer-hub definition, which usb-hub.yaml already provides.
Limit the port numbers to the four downstream ports.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 .../devicetree/bindings/usb/vialab,vl817.yaml       | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/Documentation/devicetree/bindings/usb/vialab,vl817.yaml b/Documentation/devicetree/bindings/usb/vialab,vl817.yaml
index c815010ba9c2..01c4acb810ab 100644
--- a/Documentation/devicetree/bindings/usb/vialab,vl817.yaml
+++ b/Documentation/devicetree/bindings/usb/vialab,vl817.yaml
@@ -10,7 +10,7 @@ maintainers:
   - Anand Moon <linux.amoon@gmail.com>
 
 allOf:
-  - $ref: usb-device.yaml#
+  - $ref: usb-hub.yaml#
 
 properties:
   compatible:
@@ -29,10 +29,19 @@ properties:
     description:
       phandle to the regulator that provides power to the hub.
 
-  peer-hub:
-    $ref: /schemas/types.yaml#/definitions/phandle
-    description:
-      phandle to the peer hub on the controller.
+  peer-hub: true
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    patternProperties:
+      '^port@':
+        $ref: /schemas/graph.yaml#/properties/port
+
+        properties:
+          reg:
+            minimum: 1
+            maximum: 4
 
 required:
   - compatible
@@ -40,7 +49,7 @@ required:
   - vdd-supply
   - peer-hub
 
-additionalProperties: false
+unevaluatedProperties: false
 
 examples:
   - |

-- 
2.43.0



