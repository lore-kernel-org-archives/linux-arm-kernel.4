Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C55D9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 05:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yJALc2dV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyKU4Be+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=eanwvxKstrEDgtvPOlU93z2iSGEc+9XPPAVjGQTpx5U=; b=yJALc2dV5WtllIjdEMIkPAkeL/
	KjhF0kljDCyBdXuclXAj6TH9zgj8c6gBcZ+B6aWLIU0jNu2ZaebgFATmghrFHuewXLYD+88wFWjza
	MK1toSXOEM0el1/uFxptoE9UGsl4jXl+JT7zAZckK2LjLh4nlNGetbrC++bJCMCnjBM6DRoIZcyHo
	5UvriOGyM7BDMC4zvdD2BO0kNgksEbJZB2w6HTI/2wO+lF2xvHpaGz5Rgh+eJL5W932JY3W/Z8DkY
	u9Vi0n5HnARt/vSsqNKZg3IrJ5zxyed94ioVs0EMDWkEoY5k4HiJb56hXqhoivM9IWFL15nVdqX7m
	MpnhqKZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhVP-0000000CTID-2a2L;
	Wed, 16 Dec 2026 05:24:47 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhVO-0000000CTHm-3B8H;
	Wed, 16 Dec 2026 05:24:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A6E9360E76;
	Wed, 16 Dec 2026 05:24:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797398685;
	b=GJs4rLPWC7JAsycOdIc73jSAxQh52fSgeztjlPXcJkzEGlJ45Dq3OIHh49VJOZwDCVSl
	 HVUTGc77XMxDPgw91K7rhCKnHKOmDzShlRwWIyIwort4m6fn3N/BVSuqlNJdKyXIWmlHk
	 ueDuYCivC2EjYaKBwb8y/Wy/UO2/7JsC1R6Hati5QwniGRnOO7fycQIn9VHI9cGD8WkKo
	 sdpDDcZflMeJrhi4VlV5LKpd8PvGxlTgViWMgSvVbfWI3ad0zzJVapNpVZI5Nxc0rz5Ca
	 iA5hSMoEATqs4FG0Z7BuAl+7wX5Xm2fht2Sw5/ybXBgTvmzNUFUmlzc/MVmLApQQEvw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797398685;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eanwvxKstrEDgtvPOlU93z2iSGEc+9XPPAVjGQTpx5U=;
	b=CIoli935siBvlEcNmdOY5ywjFjT0SBPGOlHuUgPqge6uNyC5a9HsnsXLupn8vANjDYDp
	 feRff37Uoa1dAVsd/Ma8vH0f6f6zhxFYAiPhMc20eFBQ4ds8jKFngXGqIpTJT6an6KBtP
	 TzOYnXjoklo7G5yz/egv6K9gn6Fb8GLXW1J/2eso8C/PbJycnKY/BnpuIYVgcXLk9yR/7
	 TIJTNjij6jOYO/1IQ+syKs3Hj5H7YfQtybu1SjgUXjcgtXPMxpuZ1D0IlNOJSQKvHPaXF
	 GjTcggWpRcc6AEgQtEht14hTbP8yOKxiAHXsPTjNarA4iloVe8N73XlhmSdjFG5opug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E2F811F01562;
	Wed, 16 Dec 2026 05:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797398685;
	bh=eanwvxKstrEDgtvPOlU93z2iSGEc+9XPPAVjGQTpx5U=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QyKU4Be+CUGBC18eW0fJBJ5pWB6qAdL2LbmODdFjk+r/ZUnTl89QI9dXAxdm9RgiI
	 pWzNbFeg3RA3cCZ/AZtrwr8hZhbWG4Cujmf0/TKJ/33GXtG06m9KEW+6wcl89+YeQa
	 gvKoMyFLQS0ZmwugMtslbr51b9P+de0DBvGhcMmWZsk4VK9TaBuyIyyrRIl+GLX6zl
	 q52WSUbPJ/Puzb1d6Rt1JXFX7DfAsP8ranGVcy/QpRRZseLYhU+PQFCnrBHqRqr4Bt
	 NVREMCAJxa1t/HG5Id7Z/UXmjRvOx0kyhaaxeDHZgY6Y0aKf7N4TSgLxQJeqrDMKCy
	 MGOsg+7TN+VAw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 73A04544F3;
	Wed, 16 Dec 2026 05:24:44 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Wed, 16 Dec 2026 05:24:29 +0000
Subject: [PATCH v2] dt-bindings: mmc: rockchip: Add RK3572 controllers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-add-board-ok3572-c-mmc-v2-1-073d367b09f7@qq.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Nyw6CMBBFf4XM2jHtNKC48j8Mi9JOpRqotEg0h
 H+Xx9blSe49Z4LE0XOCSzZB5NEnH7oF6JCBaXR3Z/R2YSBBhSRZoLYW66CjxfBU+YnQYNsaLFW
 hpXOuVMLAcn5Fdv6ziW/VzuldP9gMq21dND4NIX638ijX3R4RRP8io0SBohbOnnOtJPO1748mt
 FDN8/wDp4/c+8cAAAA=
X-Change-ID: 20261216-add-board-ok3572-c-mmc-936a1fff930c
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Jisheng Zhang <jszhang@kernel.org>
Cc: linux-mmc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398683; l=2001;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=iC8z2F9R8k7ZcdOqr49+ptJeqSv5NS/8zK6mZh8M7sU=;
 b=vCJRRpz+60mAT6AFVM4o2vs/Ru2xDgHGmES/5fr+o/41emirb4YET52jnGZqehdmIval2rLTj
 y3Sq//Vo9JUD7+/hMHirF7xtJpNI3ORBfVdhKk5RD8vlCRsCnVOGnfl
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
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
Reply-To: 1579567540@qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Cunhao Lu <1579567540@qq.com>

Add the RK3572 SD and eMMC compatibles using the RK3576 fallbacks.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
This is one of the subsystem submissions for RK3572 support.
---
Changes in v2:
- Split the original RK3572 support series by subsystem.
- Link to v1: https://patch.msgid.link/20261022-add-board-ok3572-c-v1-0-0b0fd85a31ee@qq.com
---
Raw dmesg: see the v1 cover letter.
---
 Documentation/devicetree/bindings/mmc/rockchip-dw-mshc.yaml   | 1 +
 Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml | 3 +++
 2 files changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mmc/rockchip-dw-mshc.yaml b/Documentation/devicetree/bindings/mmc/rockchip-dw-mshc.yaml
index 21ecfaa454f4..08db29af3e96 100644
--- a/Documentation/devicetree/bindings/mmc/rockchip-dw-mshc.yaml
+++ b/Documentation/devicetree/bindings/mmc/rockchip-dw-mshc.yaml
@@ -50,6 +50,7 @@ properties:
       # for Rockchip RK3576 with phase tuning inside the controller
       - items:
           - enum:
+              - rockchip,rk3572-dw-mshc
               - rockchip,rv1103b-dw-mshc
           - const: rockchip,rk3576-dw-mshc
       - const: rockchip,rk3576-dw-mshc
diff --git a/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml b/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml
index b5cdcc6e8f38..cd0a68d3c0f9 100644
--- a/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml
+++ b/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml
@@ -13,6 +13,9 @@ maintainers:
 properties:
   compatible:
     oneOf:
+      - items:
+          - const: rockchip,rk3572-dwcmshc
+          - const: rockchip,rk3576-dwcmshc
       - items:
           - enum:
               - rockchip,rk3528-dwcmshc

---
base-commit: c688a972baa90e00b3a1d0a58433cda484c885a9
change-id: 20261216-add-board-ok3572-c-mmc-936a1fff930c

Best regards,
--  
Cunhao Lu <1579567540@qq.com>



