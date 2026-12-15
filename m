Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F314606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 19:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IQ8nBrtc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7HT+UOj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T5jNGaT60JT484tVyRQ3oCtFrJZ0VS0t+62Q3Hr0Sss=; b=IQ8nBrtc5SlV/PcX/119CWm10G
	47B92GU8WUxjhKtN/rkJv2YojgnwaPEd5Vmc7A6ktiK7Ff1DlxqAj/fY7y2ItoW1cpdOWmQstKcJH
	1uonEwV6jB3kEgBdT1L8Lu79GUm51Jz9H2/Gnf4DrsVv+d/d2Clkk42D/pMwZF/14t9gP/O42qaRj
	vihEYWoB5HQkryg0Z4eBBUeXi+BKasSbHgzgJvu1Uf+zMLATaTDXyhsXqspQ4E4YGDtVYEPaR/IB6
	olc7AQwltFWOyhEObORnM5KqqNn1w51n7RRYYMFe34gFWPeo3uiN3oBjsyFGg/U80tpDZZ7eLx6T5
	8ahqT0Yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdY6I-0000000BRu7-30RB;
	Tue, 15 Dec 2026 19:22:14 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdY6B-0000000BRr3-2SNR;
	Tue, 15 Dec 2026 19:22:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0474B444A1;
	Tue, 15 Dec 2026 19:22:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797362526;
	b=u1+z6OJC/W9EBt6ATn+WxENG+nx2+VmsYCd1F2d3HkHFQgRS70M7UOCYIJ2Mxg+yEvn0
	 uPguaaaFDE1E3f0j6IitfWmVkS4QxHbY0i9q/0HZIE2sGxFP+4lBZDHuedf8oxucBwVkf
	 lMbTol9HaFlxHaurkugsxn5sscx1if5m9Uyq4vvP8S32FAwx/GJCbM0zV+h2P/W9Etj8S
	 /Lwqf9bVFgwHM0FmKhYxDebLZoCE/cjOcNl6pUQhwFh0QVE4KBvNt0H3AwELDmVWxpICU
	 T3Un3ruvXk/+ApstnvdAcBTBbtj2McKzu70Zoc7g8yw32J0VAhQSxZziv6U44gZnqcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797362526;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T5jNGaT60JT484tVyRQ3oCtFrJZ0VS0t+62Q3Hr0Sss=;
	b=FkVUnM9SFcuoX6675d2QLTUdYrRYZcDWB2nh7/xGp7ytsvwrcG/WPz/98+9NHq0TjdtM
	 oIBkDebpPSeggAOug/bZq6JDJqU8cYS/Mvc3w8Cgrtrl5LASKU4Mkm8BluV2gzcGB9b/m
	 k495BRxoRwcGrdj47SNN9tYijJBYGF6u8eVwzLPK3PiV1kZoT3Z5pIt8JHBzxfcc+jcHN
	 jTPdJAiIjOkbQFyVIh2HUbklqUo/FOThZ+5OZit7EuuIPjVHCbHFduUO6D0OEfG4n9tc6
	 HYpJrsoaeXWyz/zP7wh0o+la04pJe6nK9eKlMogm/hR/LWkMJEPU6rsOhQ2zRBBI4lg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6412A1F01566;
	Tue, 15 Dec 2026 19:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362526;
	bh=T5jNGaT60JT484tVyRQ3oCtFrJZ0VS0t+62Q3Hr0Sss=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=V7HT+UOjG0591TKWc0wbMR23G3PJR0APn51/fp8AI9j4Se2ofcWRfubkwJWHA2p8f
	 q6PG4tHltrjqcueyYFZZIlmtDvt8KVQ7yjv1h96wJYBSJ5e7f/8R8e2pwoVzbGi+Ug
	 jRETQMFUfiIYdHE1YSGRYdoVdxj+u9T0bvSjUABDRtN/AsJ7DfS7hXiyrp8oUsDfeC
	 RyRu8yIh9jH64IkBAKZc7GlIwCBHkDogzHDdkPzlVTtoKl1cEHQwc6DH19oxO4WueH
	 mMj9oq6v9F1sDctro8EH62tHxSaf+U0XJnJyr0iJoNclsJWoli0h0ym/e2t8FRQmYE
	 Nv2D6aZiFn6WA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E69CD54313;
	Tue, 15 Dec 2026 19:22:05 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Tue, 15 Dec 2026 19:22:00 +0000
Subject: [PATCH v2 2/4] dt-bindings: usb: vialab,vl817: Limit the port
 numbers to four
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-h64-usb-fault-leds-v2-2-2ec9f8eb7b14@iav.lv>
References: <20261215-h64-usb-fault-leds-v2-0-2ec9f8eb7b14@iav.lv>
In-Reply-To: <20261215-h64-usb-fault-leds-v2-0-2ec9f8eb7b14@iav.lv>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Anand Moon <linux.amoon@gmail.com>
Cc: Dennis Gilmore <dgilmore@redhat.com>, devicetree@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Icenowy Zheng <uwu@icenowy.me>, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1004; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=isYBgje2zJ2gawjY2WEyLvFNCX8RjM26Bp9ESoP6jsw=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNmKk6N9Pv39eksv9KzQ9G3ivGzzTzg4XLdSV00+/1Jh6
 sF72/1KOkpZGMS4GGTFFFkmHNK4lbHk6l9/D/MHMHNYmUCGMHBxCsBEZGoZGR5tX2AqIXk1lCcu
 6BzLRuOYo91PnCfz37n59a5J0crynycYGWb7ab/cdkC1OP+gI+vfe8ICxefKwmNMz321iTZq+Hw
 ylg0A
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

VL815 and VL817 have at most four downstream ports. Limit the reg of
the port nodes to 1-4, as genesys,gl850g and terminus,fe11 do.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 Documentation/devicetree/bindings/usb/vialab,vl817.yaml | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/vialab,vl817.yaml b/Documentation/devicetree/bindings/usb/vialab,vl817.yaml
index a0653b1d5566..61b0dd99191e 100644
--- a/Documentation/devicetree/bindings/usb/vialab,vl817.yaml
+++ b/Documentation/devicetree/bindings/usb/vialab,vl817.yaml
@@ -36,6 +36,18 @@ properties:
     description:
       phandle to the peer hub on the controller.
 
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
+
 required:
   - compatible
   - reg

-- 
2.53.0



