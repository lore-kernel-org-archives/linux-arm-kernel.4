Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED551606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 09:01:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4SWplANU;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=ZyiFzwK3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/Sts4bBh0XRQC7BNUT96Wuv3Cgwhlwv9jAaDU3qL2/0=; b=4SWplANUI5764e
	EvHg9pQM+fg8DymoEsbvGg9UhfHKEGifGF2L69ajL6yQF5T0p3nQvmCEpkXCHHfqTgI4rt/4mOMz4
	ZHy+rteOi7U6iHVUAmGjzBLwQ3uJFuyiSmnUYeJr4XROiqmJ2OL+BPwk7QRo95our68lk2x3YGa9d
	TEYd+y71kXa6pMTBl9plx+fyW94pZDxQ44o5MrPqJVCjv9X0kU2EFjevf53zylSZey9COS5yXMfiY
	K44Tn904YdPgQhJ7WT3GiqBeASRGv6aUVyrIowjfUrHxFgVPSu3dpTpDg095F9P71kCOa3ophiLUH
	IOb2JWwW14U7WBPTTdhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipYM-00000005I4V-2sSr;
	Wed, 30 Dec 2026 09:01:02 +0000
Received: from mail-m128187.netease.com ([103.209.128.187])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipYI-00000005I2L-3MK2;
	Wed, 30 Dec 2026 09:01:00 +0000
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72b9ff516;
	Wed, 30 Dec 2026 17:00:54 +0800 (GMT+08:00)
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
Subject: [PATCH v1 1/2] dt-bindings: phy: rockchip: usbdp: Add rockchip,dp-lane-polarity-inverse
Date: Wed, 30 Dec 2026 17:00:11 +0800
Message-Id: <20261230090012.347079-2-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230090012.347079-1-damon.ding@rock-chips.com>
References: <20261230090012.347079-1-damon.ding@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2c62e525403a8kunmc015dac67e778
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGkpDSFYaGElCGktLTx
	lDT0JWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=ZyiFzwK3iPgGjcELXjMaC96GwBvS+i8WihS84O6wx7Z2jOC1/PtGiZKeh6G6JJ1pNlOGxvuV4uBRk2IIta906cspgfG7NVFZajYJNXBndxC2AOiANv+DQv3X6wMljkURTZVIe0mejvNGcWAEx9Oj8VyQiBBc579fuSHaJAgvDzw=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=/Sts4bBh0XRQC7BNUT96Wuv3Cgwhlwv9jAaDU3qL2/0=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_010059_450153_04955AF5 
X-CRM114-Status: UNSURE (   6.69  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the rockchip,dp-lane-polarity-inverse property, which tells the
USBDP PHY to invert the polarity of the DisplayPort TX lanes on boards
with inverted DP lane routing.

Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
---
 .../devicetree/bindings/phy/phy-rockchip-usbdp.yaml          | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
index 89efaf005a7b..25123b9ecb16 100644
--- a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
+++ b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
@@ -67,6 +67,11 @@ properties:
       phy lane1, DP lane2 on Type-C phy lane2, DP lane3 on Type-C phy lane3. If
       DP lanes are mapped by DisplayPort Alt mode, this property is not needed.
 
+  rockchip,dp-lane-polarity-inverse:
+    type: boolean
+    description:
+      Invert the polarity of the DisplayPort TX lanes.
+
   rockchip,u2phy-grf:
     $ref: /schemas/types.yaml#/definitions/phandle
     description:
-- 
2.34.1


