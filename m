Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36DBB606A688
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 02:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=otxqhvV0;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=jnHWbVrs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JK/7loWGeS19XmzyG3J3ARnSxeOtZ36Ww84lkCU3FcM=; b=otxqhvV0PV8C7g
	kXWNbOszHKirihSF9D+q5zP4t5mmU0EtJDEsVq1PJMKA/tCudnEezdHZwwZ6TrUb2zb7sgRtcDwA0
	OXhFaOKLmqEI7nc9IXewhYS+9izFk9OQEthhWk+qSIoTO7/7km4b4qWXoUwsOm6inJR6WctskklDz
	qZa3VRvJkWa7UEnuH5pvIpgS63Lj7gBlgZgUXMBSZuQdOf1pWp2nqlspHb6F/aTyTl6qm5+CSZJN7
	O6jS24XBBL1eIRFsWE6ak0V6dZOpjX5/h9DqJnUhg0s1Ua14plhQtxFNPPXxF4uvUb6kunUsYXUne
	+X+iASSeCAYYsWcW+FpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjopg-000000024QC-41GS;
	Sat, 02 Jan 2027 02:27:00 +0000
Received: from mail-m16023653216.xmail.ntesmail.com ([160.236.53.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjopc-000000024MZ-1F7x;
	Sat, 02 Jan 2027 02:26:59 +0000
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72fbde16a;
	Sat, 2 Jan 2027 10:26:45 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: Vinod Koul <vkoul@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Zhang Yubing <yubing.zhang@rock-chips.com>,
	Frank Wang <frank.wang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Damon Ding <damon.ding@rock-chips.com>
Subject: [PATCH v2 1/2] dt-bindings: phy: rockchip: usbdp: Reference common PHY polarity properties
Date: Sat,  2 Jan 2027 10:26:27 +0800
Message-Id: <20270102022628.832120-2-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270102022628.832120-1-damon.ding@rock-chips.com>
References: <20270102022628.832120-1-damon.ding@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2d4388b5303a8kunm9ac838281da4ba
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZQktPSFZPTk4YQ0sZHx
	1PHUhWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEtNT01VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=jnHWbVrsrtp/DE+ne3N0KIxS3qCUeG/xocGl4WLF3bCQ92EnCbWhJ9KgXnMnvfa0fH8ozQaRQIM/lS0os5ileu49OgKVkWJ6WNpXY+x86VpCgyI1hf9chlztZU0CHPll8bbdMUyJ1k6Qi0X8ydr826Eo79dJKT8eI4zh2ifT1jI=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=JK/7loWGeS19XmzyG3J3ARnSxeOtZ36Ww84lkCU3FcM=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_182656_609425_62E82E88 
X-CRM114-Status: UNSURE (   9.54  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reference phy-common-props.yaml so boards can describe DisplayPort TX
lane polarity using the generic tx-polarity and tx-polarity-names
properties.

Use unevaluatedProperties: false so properties from the referenced
schema are accepted while unknown properties remain rejected, and
update the example accordingly.

Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

---

Changes in v2:
- Replace the vendor-specific rockchip,dp-lane-polarity-inverse
  property with the generic tx-polarity/tx-polarity-names properties
  by referencing phy-common-props.yaml. (Sashiko)
- Switch additionalProperties to unevaluatedProperties so properties
  provided by the referenced schema are allowed while unknown
  properties are still rejected.
- Update the example to include phy.h and use
  tx-polarity/tx-polarity-names.
---
 .../devicetree/bindings/phy/phy-rockchip-usbdp.yaml       | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
index 89efaf005a7b..5595582b43b6 100644
--- a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
+++ b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
@@ -10,6 +10,9 @@ maintainers:
   - Frank Wang <frank.wang@rock-chips.com>
   - Zhang Yubing <yubing.zhang@rock-chips.com>
 
+allOf:
+  - $ref: /schemas/phy/phy-common-props.yaml#
+
 properties:
   compatible:
     enum:
@@ -147,11 +150,12 @@ required:
   - reset-names
   - "#phy-cells"
 
-additionalProperties: false
+unevaluatedProperties: false
 
 examples:
   - |
     #include <dt-bindings/clock/rockchip,rk3588-cru.h>
+    #include <dt-bindings/phy/phy.h>
     #include <dt-bindings/reset/rockchip,rk3588-cru.h>
 
     usbdp_phy0: phy@fed80000 {
@@ -173,4 +177,6 @@ examples:
       rockchip,usb-grf = <&usb_grf>;
       rockchip,usbdpphy-grf = <&usbdpphy0_grf>;
       rockchip,vo-grf = <&vo0_grf>;
+      tx-polarity = <PHY_POL_INVERT>;
+      tx-polarity-names = "dp";
     };
-- 
2.34.1


