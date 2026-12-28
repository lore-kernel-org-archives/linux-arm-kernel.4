Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F171A606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 22:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k7jAvvmX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3v8poav
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FM/k5rCXVDhu26g3og5kMlWbs8dTeOCt2dhussF4qYg=; b=k7jAvvmXL6isdiEaHCJ/5FHBpO
	xyBqSivEihSkrmD8Sf1oi+NZiCqqhmICk9wGjry019qNQ/OgIR3Yz7z2T69K2KpsWROkYsmAEHWOK
	CdgSccjLPcpuCIl8HH6UsncVD+7He+1+G2GBprmPTgTjGKnMPnmxHxXmBDcDLwZvMfGnh8xD4mDuj
	iyupkDzzMFm1MPU0BVWRESm1xAjtBFpoWGl/bWX21V9c3e+2U0ASxMK00MvXttIunETYTPHeKZjpd
	YwhvYIqVOP/B+CjseFh7CNOlCkc8IvwMLoWKxepLW+stsNzQgSSK2brpCf1BtWrFDnmkycYb4KqZK
	BpWLVOag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJAi-000000033qV-0BKm;
	Mon, 28 Dec 2026 22:26:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJA8-000000033kl-03P7;
	Mon, 28 Dec 2026 22:25:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AA3E743A0D;
	Mon, 28 Dec 2026 22:25:51 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798496751;
	b=lOsZ8yGlY0qzCDl1UTY0273Slwivc2l81ipFiO97HyOHEvYQOduNZB9I7E6R2a31dk7p
	 Tvn1gWKoDCObgC9aVuZV6JrhDx/lhTS4IFh1k15XQ0XUAGYaPqPZGprDjA7U2kYReZzts
	 4cfgIzp3Oaj6buMroraftIiqcfCqBI/3V/UE0JLHw6arZJy7oiJK5tUGeLpbbJ0nWwnIz
	 pZftvKqguP+CTTr5e8gVcGuf9v4q0q/xq8Qrhz621ZXOST0xVvpVuj2+g7fvtVDw9GPzc
	 VB6xvhxONdcIRWO5XeOfeDG8WFHnogSiRqG5osHNw5UpRGcTzHhlwbgZoSxoEJn/wGg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798496751;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FM/k5rCXVDhu26g3og5kMlWbs8dTeOCt2dhussF4qYg=;
	b=itjcFmkWRGYN4Ku99IISkighrf5B2x1mizn1dhSgYX9ZMBg4m/S6Fm0wPMOB+o6xxEZs
	 GpuVpG6dv+uCB1glyNRXuGW3DLlR17Q4s0pK9u4Fr91y+OXQ1Fj1MuAGxaH36Mk/YSGRZ
	 n1kKPPLhUBRH/alYvQn+rFQK3XT5L5SQEKR6t3l1Ak1AVwCsMJVK0MDi8SDmOGNYVSajY
	 HXrvbNmKoTN1zaGTmDt5PS2aYUMizD28qeOU3XVUOk2Z6RkrMNzTvpuxpEvDQzDiounNr
	 P96fY74M81EKWcBVzB1VZLRcacb89lw37VdQy13vDwnNYH1wphENQlJEG4Gou3Oq5Kw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 110661F000DB;
	Mon, 28 Dec 2026 22:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496751;
	bh=FM/k5rCXVDhu26g3og5kMlWbs8dTeOCt2dhussF4qYg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=V3v8poav21VMjHx6InceGH2mVYIxjrwqP0w8idO3pXGyxlxcDO7MuCi8dFiQkJdXf
	 HLzc4DWTSLkRy7xVdHpQHOaUwWQ623fjxi4XV6wKtHbvAzenO0t8EMDxsRjqBTEi/B
	 ePFNyhsU1Dt9qOZvza+tJ6L0Z+HJFHiTr0PV17wz9XaMrNlbE/EBYMu/JcsBswpL/e
	 rmrNbomCuWfY81HVm8trrvhKDAvyoIG+rP/z/es0h1Wi6O69CHnYnkXOk+PJTh1FKz
	 rvKSS/8Hn3syFmHQQ9Zg/hic+bw7WgUAZtTRj+jvCuWIcT0jQC2z17ahijuqXSr0ui
	 pKscdd2aDe2Hg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8D200584B8;
	Mon, 28 Dec 2026 22:25:50 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Date: Mon, 28 Dec 2026 22:25:49 +0000
Subject: [PATCH v3 2/3] dt-bindings: arm: rockchip: add NanoPi R3S-LTS
 board
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-bradfitz-vop2-endpoint-interface-id-v3-2-71187a4b0368@danga.com>
References: <20261228-bradfitz-vop2-endpoint-interface-id-v3-0-71187a4b0368@danga.com>
In-Reply-To: <20261228-bradfitz-vop2-endpoint-interface-id-v3-0-71187a4b0368@danga.com>
To: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Brad Fitzpatrick <brad@danga.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798496748; l=1065;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=cTInGGqInKx9qGRO+i5+9CLuSQWwpxjEnx5BTBsUdjg=;
 b=jW5XnCcI8hFhWkJZrPX/K3eRBICThSzvLZeveI+NqirAnAmPwTp7Zl3Cs/aHRjMrbrQ/yO4aK
 o+Qv2jeXUIsA1PLG5jcNS+P3lkmaf3R7FPu17E7R0yKUfIgT4X/AN+9
X-Developer-Key: i=brad@danga.com; a=ed25519;
 pk=RL25YdOUenVJzQaiZDrw/Aqu9ZEwUQBon30yMHGsIKY=
X-Endpoint-Received: by B4 Relay for brad@danga.com/20261011 with
 auth_id=2018
X-Original-From: Brad Fitzpatrick <brad@danga.com>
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
Reply-To: brad@danga.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Brad Fitzpatrick <brad@danga.com>

The LTS revision of the NanoPi R3S is distinct hardware from the original
(FriendlyELEC's comparison shows it gained an HDMI output, a speaker
interface, and a third button), so it gets its own board compatible
for the upcoming board dts.

Signed-off-by: Brad Fitzpatrick <brad@danga.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a24949b163cff..a79d938d361c5 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -364,6 +364,11 @@ properties:
           - const: friendlyarm,nanopi-r3s
           - const: rockchip,rk3566
 
+      - description: FriendlyELEC NanoPi R3S-LTS
+        items:
+          - const: friendlyarm,nanopi-r3s-lts
+          - const: rockchip,rk3566
+
       - description: FriendlyElec NanoPi4 series boards
         items:
           - enum:

-- 
2.43.0



