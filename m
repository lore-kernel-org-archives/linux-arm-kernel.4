Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61AA9606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 17:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XarhejFj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8BvmD3u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d4qw+hVwfxpRYmiHE3fDqak4DOe8qoQG75cXd/ZVNgk=; b=XarhejFjrJVZicPUOs1IItyIp5
	ATxilJ7/+pjxuA2zyOS5fBaV6ZU2sfnsoiXvL7hjs+JxbXuQrSe6IiU7Y7oz5TG+aC5m3SJBDIGPf
	ZaAYsGIsiq0dCDNGmsyX4BngrhYLrpcoY2bRuSgBABI2VpUkrQd2eBkQYAlZ/02tJWbGbSLMgSVko
	EtszbRYZO2Nn7VyWOG/i71mU3/s+oSvQxJ9zOafI9Czh9sVsx7XGjmig0W3qqpoPtNY+KmQVUTgCU
	HGsivJ3yz9DuKJiRFr6p5DZZscN62VfGzTl2KgmVbfzmTj+ikq6Ret8XrNC4+eYHunH2pOwvmoxe0
	72oMttig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEYt-00000002emE-0fYm;
	Mon, 28 Dec 2026 17:31:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEXT-00000002dUN-41q6;
	Mon, 28 Dec 2026 17:29:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2A90F60EF2;
	Mon, 28 Dec 2026 17:29:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798478978;
	b=qboy68lXLY8HH1SpJS3hNHq1UPxlqk5YHs3BamiFgURDzfKEavEwAHoToxsvnWRVFK0o
	 DgLdJoZZXhfNG5K68xeEJF3itpKBVYmSvJs7HNh10xu+V5ol/vFRCI6Gth/esTwvG3VaP
	 A3JW6+RurwvDb3QvEV3OB+0REX+UPrtMUj2AuYiuPveexkoG0cjrAevQ+oJ6uk93/cQ0p
	 bAxzEzCDn+RkmfyO4sn1ZF5Sr2TmTq1pz12I2eK2P9Qp/9u55NmZxRnmxQj9tkSc2YSuE
	 uugdUpDUIAKuipIHrfnsb9o9CeYEUnTGHMJoeKXWNO5DMw6w4X6LSf4v/cUGz1oJFwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798478978;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d4qw+hVwfxpRYmiHE3fDqak4DOe8qoQG75cXd/ZVNgk=;
	b=oCrxIpz/5/uWbHAnGftFIUji+MaMl/vFthwjEygb32KVH3EIANBSWagm3f4QISs0B0FF
	 bqNKR8MT4oVj08E5r3gLqk4gbvSHIheSy3UAh5NhHOO6GpJMK7EMeCwv/rxYd+rUtOTBa
	 mq0NdHcemzp51xsKJTBZN4zVb0rynaD+c5AAOlXmP6n0npmUzoOYg6jSWA395pKjWKiGL
	 e5W8dZ08ddUmB2y+e3jQkIc08xgXWHg8C//puA0Qgweo952VVmsCZt3wiFjm+mIB9yE3h
	 3IKaS91aKRxChoD60BC4SKFzDPeg3+nmNNEa7vqCInHbLxT4AoznvMTAIUEu9A1bTww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC3811F000E8;
	Mon, 28 Dec 2026 17:29:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478978;
	bh=d4qw+hVwfxpRYmiHE3fDqak4DOe8qoQG75cXd/ZVNgk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Y8BvmD3u2xKqI9JgMIkx15I1K3TzkVFAbPm3VOG/YRpG1Rzx8t/SdkJlWXgI0UjTx
	 xsn2+3t75l1uFgkX8sbNuQE+TmldrZX4GZ1eXaw5KSlm/Tt6H5kv3NH7fwQL+W+C11
	 xqt5ZSF2D5S5h/O8tLhaOfKjZjlhHN9cBuZwy/KEGoS9YZmEkt0mnqZB666j1kfNND
	 jsloQ/LKFVMi+sAXQWz6BUkz2OCNg+I8ocZ5eACucfio6dwDcdMesWMAlqCRaNLPBw
	 R+wKvgHwKPgrqa2WW65lEgRHR/iqNLEFzs1YDv9z04b4qtWkOOK0dj97Lafq1HJ4Zt
	 p7t+wcpsC8J1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5060D5842A;
	Mon, 28 Dec 2026 17:29:37 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Mon, 28 Dec 2026 18:28:43 +0100
Subject: [PATCH v7 06/11] dt-bindings: display: amlogic,meson-dw-hdmi: Add
 phys
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-meson-drm-create-hdmitx-phy-v7-6-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1328;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=q3swKaqZOO8UHP6ZxV4FGyz8li12DKcn4O7EQ96DKN0=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bRnMrrR26JeHIoGH/xXfM2Z/2pOdIWXfOk3z/5lr7zY
 4PQyeBbHaUsDGJcDLJiiiz9cy1PvLt89MzXPeopMHNYmUCGMHBxCsBEDDoYGZq+Ljv7aJH44fM8
 AeUJSyZLzIpgFQ13ZyjrmPHeuim0fCojw5G9c6uPy9gV/fhhYCZ6OHvHoYeKbt/6CxisNpT/+OU
 swg0A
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

The HDMI TX PHY now has its own binding and driver. Describe the link
between the HDMI TX controller and its PHY with a "phys" property
holding a single phandle, and update the example accordingly.

The property is optional so that existing DT, which do not describe
the PHY, keep validating; the driver falls back to creating the PHY
itself in that case.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 Documentation/devicetree/bindings/display/amlogic,meson-dw-hdmi.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/amlogic,meson-dw-hdmi.yaml b/Documentation/devicetree/bindings/display/amlogic,meson-dw-hdmi.yaml
index 416fe263ac92..7ece4ea262bd 100644
--- a/Documentation/devicetree/bindings/display/amlogic,meson-dw-hdmi.yaml
+++ b/Documentation/devicetree/bindings/display/amlogic,meson-dw-hdmi.yaml
@@ -108,6 +108,9 @@ properties:
 
   sound-name-prefix: true
 
+  phys:
+    maxItems: 1
+
 required:
   - compatible
   - reg
@@ -136,6 +139,7 @@ examples:
         power-domains = <&pd_vpu>;
         #address-cells = <1>;
         #size-cells = <0>;
+        phys = <&hdmi_tx_phy>;
 
         /* VPU VENC Input */
         hdmi_tx_venc_port: port@0 {

-- 
2.56.1



