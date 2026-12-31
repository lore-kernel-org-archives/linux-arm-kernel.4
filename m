Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB00B606A689
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 10:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FKfKbrJW;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=EEci3mND
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bcG5SxVBfFozIKwgonprB+3HlU1yOMuS09vXLksaLQk=; b=FKfKbrJW+GISGU
	33Ct++gZXPAu0aSSG2nYwncX7K+mHHlQui7rko1sL+QnMLNCfdp2sSfrgF/mekzFYMH9A9PwERHmu
	sl09CK8iPJe9giJTnV6SW2ZwNbyVSySRWGrsEytdl9XFgqIfFsKMozqTWQcbuBxmb13UNjQuqhsdE
	+7CsdRiwa+fL1VKwel7x3rZX2ysSpVpQlceYMwHKUsU8tH5q/9HBGJR6HAt1UgY2djC9hDPMqUfLv
	/lB0QztfjWBN6C9hl2ltaXdzPMm0XThZlhtI9VdCfQbjIM0CEg2DPv0dOLrCPn9WvxfNlfHqBz6lb
	QP/5FYevLEM7a/kM2uew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjD1C-00000007B3G-30kM;
	Thu, 31 Dec 2026 10:04:22 +0000
Received: from st-2003b-snip6-8.eps.apple.com ([2a01:b747:3001:200::13] helo=outbound.st.icloud.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjD16-00000007Ays-41Ea
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 10:04:18 +0000
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-4 (Postfix) with ESMTPS id 41D4B180054F;
	Thu, 31 Dec 2026 10:04:13 +0000 (UTC)
X-ICL-RepId: 01a2cb8e-a60c-7e4e-805a-bd2cb6e110d4
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798711456; x=1830247456; bh=bcG5SxVBfFozIKwgonprB+3HlU1yOMuS09vXLksaLQk=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=EEci3mNDbkeSpCVDS+WzyZxGdGxtfv+1pSEBrDUi7DTIt9z7pMxPtd91x6MaK4DogAmiK84cbFZ9COCpxg881f2tgw5pRB2C3KjwZ5490xfFaKsVq2x6QJX2Q5MTjZjzb3Rh51O5NJNowJLzUsOIoGtd/OdjlcMJsYBbQTmqGGI2ysDN/0OB7Fn/rQatDReCsl3FRuMUXffcpfC5Jeh4MfbWNyakOnG10zl32pZ0L6fidLNqlhlJn3cv8G7IfM+GwdSeempRiKLoZNb4jduCNKc+7WbPjurt88K42YhdE5c6awzvkNZ+xylmo3jvM1Dvln5m73mwBBNr4Z/EszT+DA==
Received: from localhost.localdomain (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-4 (Postfix) with ESMTPSA id 3842E18002F5;
	Thu, 31 Dec 2026 10:04:11 +0000 (UTC)
From: Yating Zhou <tingsyscl@icloud.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>
Cc: Michal Simek <michal.simek@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yating Zhou <tingsyscl@icloud.com>
Subject: [PATCH 4/7] dt-bindings: usb: add GPIO-controlled 2:1 USB HS switch
Date: Thu, 31 Dec 2026 02:03:10 -0800
Message-ID: <20261231100313.16933-5-tingsyscl@icloud.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261231100313.16933-1-tingsyscl@icloud.com>
References: <20261231100313.16933-1-tingsyscl@icloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Info-Out: v=2.4 cv=JYkpPkKV c=1 sm=1 tr=0 ts=6b36289e
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=0u88_lx4zrEA:10 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22
 a=6evCNmm64C19iywaAURd:22 a=gEfo2CItAAAA:8 a=v3ZZPjhaAAAA:8
 a=hElvy1eVAupRfXtCeH0A:9 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX6amelog9RP1x
 Niu975B1RxgIHgfLVBQW3TQIRKvQIbVHh2zM7GU4T1Jxbwo9h5s0EvLKylxE2L7KzLrtjYiGwRB
 r7zeBP1ghvxzPCinFJPnDcMj/NK5wCY=
X-Proofpoint-ORIG-GUID: qsBTuNJSfODFxecEJ1z3YHdsbitcjODb
X-Proofpoint-GUID: qsBTuNJSfODFxecEJ1z3YHdsbitcjODb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX047EtMavFDO8
 +PFo6VCqPYCUbSQ/OD82L1vlpPTvtM4dv4LTS5BOUf9AvmH8DVzjKyt93qPNszY93JprPfr5EeI
 hC9CeDY4gQgWyDjlMRb//99sHd2DxGGdE0ly/tz7228mnD6qgzVlaTFlMQF3O/lezIibfVXFgyt
 +dwSH1g3dyA9Bi/OutQsVA6v0509n2M4uoLxlWpSzACHJ7sEyoLqU54/wt0NxZMZcsrOtBFj8oP
 7W+0dtjf0p1m6aulbjfU7XVNpsM8+oQwIy1HY+Xj8nvRIk6ddgvWqZz1VFIV/kMBl8ViflDPQVb
 uORMIETZVM87f6lbac05OzdhoaS5DTp/QnfSgHdw5SxR7J+ZwjQCU298yDq3zA=
X-JNJ: AAAAAAABkBThL2OCKpsKf+38x8ppO3pkaQQbk8XnlR6qS/LQkowYOlR63+2wdn6xhEXN9x
 pnUFATPTZAx36D3njnDre0gz6ikb+IZJPi8gsq/u7a/0crQkexqyGQn+yQPKCHkvyleUb7
 nwQQSYVgK2rzgWTItFODhbvMtwn0oVB4DHiMfjw6sgZpRkgIX+1R/idWHSJcV5jlVdILdq
 M2SNbzMxPmP/4qerIlX3KD9jrIE2mqSCoURHsITdx4LWlJYgDRlJi41mR+Tft7d40DMYGd
 LBWMQmY7giuyoapgzHwvRJ5JBfBiGp7bZ62RXzOCCb8lrdn9eTLvoTiEJR+zy5ULgT8gaT
 cyRnxUljWGRKfUa0bcsDwHususWspRic7NwFQDRrALO6JnhkVM6UCoD3bKYWxwI7aFUR4p
 GFCAUfFUW/j6QQ2qacGf5qTqg9EqVZDu1kcEj1cDYm/itYuBcgTQ7dZ1N4hHB6D23RwXaz
 4WNQSklABkOufnDlQ/T0UNwRwA161fKdUKWVbEKGBSQi0Rsa+y8XJp14F9hby26a9me1Rh
 ECmoBXAhBSg6W0Gb9apWGmuK4xOvRiY6UKdUUGF2S2Vm3EusW+EqXVoGrzDBlFzETE9IWg
 FH1l4ZJarY10pM5JtMiiLaUPiR7H3yExQ5LsOhXmz7HzykkPO2RPjg20klMUj2g+I+Tzrr
 MtG2CEyayibjjmIvtUNmoUgA7rft+weHje5wXkupPs0gsjCZkTXWLX/FDfciTspaIJegZ/
 pPabFL4ReqHRqjit3wrP/3zYmXumhIoPcNhfuay06gPZr2w2YUxbJDsTicVVF6xWBksSKd
 qSHSXxtFZVD/nReIx8BxxEuDoErgyt+1lgvILPHkqmGS+17YJs46YE/wmKnNU5UoHUcwg8
 SnY4D1lh9Z5Ou5/Fli6nCCfU8r8t1/EsZ0ciEQi7dyrMAECsjMO+PPx/MHKFc=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_020417_092292_F9AF3166 
X-CRM114-Status: GOOD (  15.08  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add DT bindings for GPIO-controlled 2:1 USB 2.0 High-Speed (D+/D-) analog
switches such as the onsemi FSUSB30, which multiplex a dual-role USB
controller between an external USB connector and an alternate USB path
while relaying USB role changes.

Signed-off-by: Yating Zhou <tingsyscl@icloud.com>
---
 .../bindings/usb/gpio-usb-hs-switch.yaml      | 122 ++++++++++++++++++
 1 file changed, 122 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/gpio-usb-hs-switch.yaml

diff --git a/Documentation/devicetree/bindings/usb/gpio-usb-hs-switch.yaml b/Documentation/devicetree/bindings/usb/gpio-usb-hs-switch.yaml
new file mode 100644
index 000000000..41537ad12
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/gpio-usb-hs-switch.yaml
@@ -0,0 +1,122 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/gpio-usb-hs-switch.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: GPIO-controlled 2:1 USB High-Speed (USB 2.0) switch
+
+maintainers:
+  - Yating Zhou <tingsyscl@icloud.com>
+
+description:
+  A GPIO-controlled 2:1 USB 2.0 High-Speed (D+/D-) analog switch such as the
+  onsemi FSUSB30, routing a dual-role USB controller's HS data lines between
+  an external USB connector (e.g. Type-C or micro-USB OTG) and an alternate
+  USB path (such as an onboard USB hub).
+
+  When a host or device connection is active on the external USB connector,
+  the switch routes the common port (port@0) to the connector channel. When
+  no cable is attached to the connector, the switch routes the common port to
+  the alternate channel. USB role changes are relayed to the USB controller
+  connected to port@0.
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - onnn,fsusb30
+      - const: gpio-usb-hs-switch
+
+  enable-gpios:
+    maxItems: 1
+    description:
+      GPIO controlling the switch output-enable pin (e.g. /OE on FSUSB30,
+      active low).
+
+  select-gpios:
+    maxItems: 1
+    description:
+      GPIO controlling the channel select pin (e.g. S on FSUSB30). When
+      deasserted (logical 0), port@0 is connected to port@1 (HSD1). When
+      asserted (logical 1), port@0 is connected to port@2 (HSD2).
+
+  vcc-supply:
+    description: Power supply for the switch IC.
+
+  usb-role-switch:
+    $ref: /schemas/types.yaml#/definitions/flag
+    description:
+      Indicates that this switch acts as a USB role switch relay between
+      the USB connector and the USB controller.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          Common USB 2.0 High-Speed port (D+/D-) connected to the USB
+          controller with usb-role-switch.
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          Switched channel 1 (HSD1+/HSD1-), selected when select-gpios is
+          deasserted (logical 0).
+
+      port@2:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          Switched channel 2 (HSD2+/HSD2-), selected when select-gpios is
+          asserted (logical 1).
+
+    required:
+      - port@0
+
+    anyOf:
+      - required:
+          - port@1
+      - required:
+          - port@2
+
+required:
+  - compatible
+  - select-gpios
+  - usb-role-switch
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    usb-hs-switch {
+        compatible = "onnn,fsusb30", "gpio-usb-hs-switch";
+        select-gpios = <&gpio25 6 GPIO_ACTIVE_HIGH>;
+        usb-role-switch;
+
+        ports {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            port@0 {
+                reg = <0>;
+
+                usb_hs_sw_common: endpoint {
+                    remote-endpoint = <&dwc3_role_switch>;
+                };
+            };
+
+            port@1 {
+                reg = <1>;
+
+                usb_hs_sw_typec: endpoint {
+                    remote-endpoint = <&usb_con_hs>;
+                };
+            };
+        };
+    };
+...
-- 
2.47.3


