Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B18606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 11:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qqfV6uGx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzwPZZ9C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WR5tiYCaaP7FqnkSnETe1Qc+LNgnDPx8oqXcU5wwOd4=; b=qqfV6uGxkTd3A76oe8igFSzKxP
	uwzqOybVSm4k9MRUxmj/qPbptzTTV861CF71FjEuBxWauEVm9pohl7XrtoCZ6wlopIEzdGq4njPLG
	wFYWOt44Evsu+HKYgRfO7F/trnG+GDSW1ltJtlzVhsS2dgMBpPF8PVlGVWtG03Qj+tEUKxcDd4Ypx
	KMSuBJJgEV3shp1joTrrUtM3urawWZMv1f3xoQn62jKvfejIsc3Nt6DjS6gnLwiyusqUvvAFVqr1L
	8ID/p8CRZrEdOXcaYUpsex0ZVKS3SCc+DybTbgFWxnUCcbxuKFKZtX12EIocsos16WrVlEvcaL7C0
	GSQRbTdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaAF5-00000003VR4-03Wn;
	Sun, 06 Dec 2026 11:17:19 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaAF4-00000003VQP-046l;
	Sun, 06 Dec 2026 11:17:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1AD8560172;
	Sun,  6 Dec 2026 11:17:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796555836;
	b=PScMtPrZvATFTPuNMFQKknBimR4QjX0ErdvYR1bZPNbka7szMe/sHrHRStKDyFo0Y6WB
	 XKeRdBo2IoNBFK9OBpIqlbv1mPWSNDoe8FhHKp3CIkPOYl7vTY6Ueips6v+NF2D1g10Fr
	 1pvOvHr6q4tyg+q3+62Y6qHrk6Mi2oc2kF92ZZXjnQQLEEwT0nDs94OSyv/rjI6mXc/3x
	 ziq31tnUVk/GI9eH9FZHbWBvXJhVnCo4ljbytu6W43bFOeDLoYhVihIzc0CdKshJS1Wio
	 CCJWQ+9nD53lonSC0S7XMafsMR906yTItwFVJupXbBXRT0Muvt3RdrAIRgdnPx7YhKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796555836;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WR5tiYCaaP7FqnkSnETe1Qc+LNgnDPx8oqXcU5wwOd4=;
	b=15DPWHB3zNsXdzOgeSMMeghEXs5MYRqVA7t14kcz7oRpEVYbx4ONjEZz0YUDo1MMLtM5
	 0livrOKY4njn2FRfpgVYmPvpUQgn/6UXqcB+r1fwBk8e/DwtYFpTZmEnclUCBvUks9kZ+
	 65tCYilpQHU2kcIh6rh+KBl/KlK5LFkG6Qxu/6SrDeBy0C7luKJC0/FbgqbP/7w5R2LhY
	 4qsnFaHKw7ADS53eBfcSy5kG+69aNQYGgpU6+13X8X9+JmS+gMsiNI37MlHgwxgAFyPRS
	 BL6MDAn6umu+nibD885PMl164OcSjBqfHO58oJtZPGS97VzgyNKS9tGoxlMQUSrLMaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 52E981F0092B;
	Sun,  6 Dec 2026 11:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796555836;
	bh=WR5tiYCaaP7FqnkSnETe1Qc+LNgnDPx8oqXcU5wwOd4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=DzwPZZ9CyTdD+YiUrWhXPRlpL1TTjJDNprvHBaHPbZ/4/ZAYDBmwD2HQWpa+HgqbY
	 OnveT9TnuGmzL7z1vsx9vsPoQ0321+TCIoypmdqxiVvCEI4cNPuGQW1u2WX3xwCq5z
	 Xquo8wFZEXPewlaC105cUBaJEszgVOvrYGjpJDX1kc52G0oHlv/dIw3d1q9tqzmYwB
	 W9ENfmv/mOWrmw2t8t857csEttoriAvcQPA6Z+hrP30gQYjKxEHRKXemlqI0BK/Rpg
	 2MK5HD66x3lfFrmciL7VBxpytd7nCLpUQMIQSF0mRRM3OUMD4rZlSOfPQvlY4yKW6Z
	 NWFI8GGygd8gA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D4E4050734;
	Sun,  6 Dec 2026 11:17:15 +0000 (UTC)
From: Chiyuki Akatsuki via B4 Relay <devnull+thesnowfield.sakurapi.org@kernel.org>
Subject: [PATCH 0/3] Add Rockchip RK3308 VOP and RGB LCDC display support
Date: Sun, 06 Dec 2026 19:17:09 +0800
Message-Id: <20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADZEFWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwMz3SQT3aJsY2MDC92y/ALdZEsjA9OkNMNUI0sTJaCegqLUtMwKsHn
 RsRB+cWlSVmpyCcgQpdpaAE3MmCdxAAAA
X-Change-ID: 20261206-b4-rk3308-vop-c9205bf1e294
To: Sandy Huang <hjc@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>
Cc: Yuanpai Zhang <ssp97@sakurapi.org>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chiyuki Akatsuki <thesnowfield@sakurapi.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1143;
 i=thesnowfield@sakurapi.org; h=from:subject:message-id;
 bh=m5xpNu1aVixnJtFJpBiBIrmFBjTjn2WaTCXnQPHylSk=;
 b=owEBbQKS/ZANAwAKAf0QWRfOSKdCAcsmYgBrFUQ2XjtHerYmB2wzB0BqwchqBvDw6xL77QGs5
 iwceMVULwqJAjMEAAEKAB0WIQTMQFercuRbcSOsU3v9EFkXzkinQgUCaxVENgAKCRD9EFkXzkin
 QssWEACDdlFXAaqyjyx0IjyW+QHZwP4Xxwyycc+Y/WsJk69LgfvGYPQuqbAj50+DOUX3dqowo7A
 bPl/haJoczKPtPv6RpB/l2TEUVYwyO1toJJIUFRnJJPvqYGWbJIo4vX4fh8LImb3DA1RuYI9/09
 0dW8NxE1kmcDUYIR2I7BAJowfvJWXdqAOSGiAPDhhebQAxY4ivP4cza9YsinnrYcy5AyTfy9Y5j
 kfJ1JsxGsYSTQMBq/yovarbD6e/nVTo9f9iFq6GEVEkx2Z+IUTLto9EjM3baG+ejnYP/Scszwc2
 nlPWOdI3M5iARaKLKtK6kh7vLuK52mZfkIAUHBo+9WGch9vwNOdcALJO1juhuF8GaPetWChqh/R
 QTZuLEr2Sj/iiXjqDFk+gl55zQTepvYs6zy698aqYo6463Plk2Q6NCwyxcvSFIY6hrkBrMOD0Dq
 BOPFuBixR+LJowqi1eJvtAj9rSk9dOo1nasdqVvyP+QN9QHAOtrI1iuGOh0VhwtsjopU+U432aL
 QnSCgHf9kCwDQON0DAqHdAexNw97Dkzv0wiUXYMe49z/7vBgVFUI597HgmM8y7nVfVZ+kOmzGzX
 PcaBJhp/YJuRtg3h7OYRT9my5XQ+c1sf7IqQhvXUO+HWCnHnnWy7JIt6hmuhgkYUDpM9UP54+C0
 M0neC7RUbWAHaMQ==
X-Developer-Key: i=thesnowfield@sakurapi.org; a=openpgp;
 fpr=CC4057AB72E45B7123AC537BFD105917CE48A742
X-Endpoint-Received: by B4 Relay for thesnowfield@sakurapi.org/default with
 auth_id=1762
X-Original-From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: thesnowfield@sakurapi.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds Video Output Processor (VOP) and internal RGB LCDC display
support for the Rockchip RK3308 SoC:

- Patch 1 adds the "rockchip,rk3308-vop" compatible to the rockchip-vop
  devicetree binding.
- Patch 2 adds RK3308 VOP support to the drm/rockchip VOP driver, reusing
  the shared VOP 2.x (PX30) register and plane definitions.
- Patch 3 adds the display-subsystem, VOP controller, and LCDC RGB pinmux
  nodes to rk3308.dtsi.

Signed-off-by: Chiyuki Akatsuki <thesnowfield@sakurapi.org>

---
Chiyuki Akatsuki (3):
      dt-bindings: display: rockchip-vop: Add RK3308 support
      drm/rockchip: vop: Add support for RK3308
      arm64: dts: rockchip: Add VOP and LCDC pinctrl to RK3308

 .../bindings/display/rockchip/rockchip-vop.yaml    |   1 +
 arch/arm64/boot/dts/rockchip/rk3308.dtsi           | 102 +++++++++++++++++++++
 drivers/gpu/drm/rockchip/rockchip_vop_reg.c        |  40 ++++++++
 3 files changed, 143 insertions(+)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261206-b4-rk3308-vop-c9205bf1e294

Best regards,
--  
Chiyuki Akatsuki <thesnowfield@sakurapi.org>



