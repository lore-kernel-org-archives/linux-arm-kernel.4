Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2466A606A69B
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 20:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uQ1Avwjg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUofdeXa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y8B3yYureNWw/gPn5TmCorzbaVWuAnwa7i0qf1DFZYY=; b=uQ1AvwjgdQ06RTHiMOp6qb0t+F
	aiczA4CpVQWHwSN+LmcTi3yaAMyd4rpDu0eML+qsjHNkZuFsTxzVHB01wug6yLFZDkbadBePzyt8z
	m56pWxFJw7WGXzYuzAgACbrZnUg6f5325eLFWdv4t0hXtZqCispeYXeQduNJAR6KdfHHkSlG2OJpA
	bl7IHRkoLemUNDVOQhj0Wi95z7/qjg2j17OWB7ieyW6EOunXSsaPQJAbPcQ1/ohCT16IxGy2sDIhk
	nqItYe4XH8uZzqSRtuBlsVqFYDxaEndqetQpQZr2nPD2c8FGbcmseJJFW2Ubt6E165NlarNzsogt1
	UKWgJNdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUEi-00000009Jvw-0El3;
	Tue, 01 Dec 2026 20:14:00 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUEg-00000009Jtl-2TMR;
	Tue, 01 Dec 2026 20:13:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E76DA60A81;
	Tue,  1 Dec 2026 20:13:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156037;
	b=gLv0vkc7THaHteXvCBPg3/geerjR6cmnRh3VDbQWOe/FuBxeI7/7/N2xb7xCwxLOtK83
	 LVLvzc7QTlm7muXV8659r4LS8t+FvCngC89HgiYulT6c18rqKAFNSahQS1DN51Sgzqg5x
	 VnvyoeK0J8wjMzdAyOv+NShxXgSM/Vi4sm8x/ECdEWGi4B7KuFY7pOQCW/b0Gsx1vzIql
	 8sPx5XKUXgrkP6L3gLDpjFF+TkYAPwLfSBEYZBBnyBN8LulyTgr7GiBmVWEL6OtL4DRs5
	 sncyUif/WSPPzHZaxzk4FDHal+ra1fntHYWfInXkFqXxZ+1IfXn5bvSEwYhlYQmFyHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156037;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y8B3yYureNWw/gPn5TmCorzbaVWuAnwa7i0qf1DFZYY=;
	b=y34jTzJzjR2LK1IDiQk9xFhWZli3t+8rH6Y3d2HLj6FmieJVZ2Cq0APJCZazHtMFA7Zt
	 QeocK2NfvWCBuTbV3UcUk6qzV8zvuc/Llj6XY2VeOv18aie1WYPdgIt/wE3Z5c9hnqoYW
	 MB59EqPw3SoOmZbOPAHFACKXfPFCO6H9m4JHxLzHOHS40iMGDp7rD4Lib9IzPmPmmNieA
	 Yr+bGDpsuXxFcGGTKzLqDph9zUUWIF3FQl4XUk9TL7RsPZpHphndFTNab1rFefxmWTPQE
	 N+Dc+HHwmQkiyWCcvV95Cip2FgQzNPUlToQOTWduTiJwTvmnmtYaQi9kO2fQJ6jGCsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A46531F0089C;
	Tue,  1 Dec 2026 20:13:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156037;
	bh=y8B3yYureNWw/gPn5TmCorzbaVWuAnwa7i0qf1DFZYY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fUofdeXawgHmbjAiZtlTYu/vwHOv6IGkj20ExkVGywNU7jif7qsFDuDz+xRigULxm
	 6DqbTC/HEcQj3IZ+OJwP93q4vzrggHRwYwMbVZfwYSDClGfEld7ej5IWSoNVgx1yn6
	 /s1tS6DWBtOUu8abJ0y0ArahnndH0MkqApfyW1CeOfmnOS/y1Nt1sm1iSBbPhhR8E7
	 /OPAOjRUwKyFu9ksXAWlNLj3X2mPgeO+X802u32K3U0X5SY+cbvJEl4FCKF8f0rzY7
	 qvfAxnzq9pAeXMdeMP3Yy6eVpn1G4pOFpXB2CH01jKAVkmhJqq676c2ESSzbWGZmW5
	 st/69yl3x8Keg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1663B4F080;
	Tue,  1 Dec 2026 20:13:42 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 01 Dec 2026 21:12:54 +0100
Subject: [PATCH v6 06/13] dt-bindings: display: amlogic,meson-dw-hdmi: Add
 phys
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-meson-drm-create-hdmitx-phy-v6-6-5ccdf57a6cf5@aliel.fr>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, linux-pm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1278;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=gEM9bIkhQe1Q+n5KKc7w/RzPzlM5UABBv5gf7bLSb8c=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQza/VvKB7XwCQfyHzSZ7LGIUWnlDQ+dnb0/aS+e5akc+y
 uW3rJLqKGVhEONikBVTZOmfa3ni3eWjZ77uUU+BmcPKBDKEgYtTACZif4mR4cvpyIYS2wC+dxX1
 711/1Pwwi/15/5CjlsDsum1KttbXfzH8rzAJu/14v0vixWPK7/9zf3jLwrvniF0Qx4zJV42Vr2/
 T5AIA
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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



