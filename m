Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA2FE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 16:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tv7F96Mz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cHIhIn8i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FM/k5rCXVDhu26g3og5kMlWbs8dTeOCt2dhussF4qYg=; b=Tv7F96MzXLBobYisjjTO0478/h
	B3jvHz1QKcpC4AheBk8BdlviT+ozLaCicMVlM0gW83COqCVEjlQQWuvvLsPAr0yQ6u5BSHYWWngLV
	4rxJOcT7S5cADV4AOCOCPVjbZH5IDdCuZ4/MX7JhK4LNZCg+3OIbpQzwzN2IUdD/CG9r1IVBYYKjL
	9mOTpCzDOGAp0dnTaqresThafUlkQZBav6dFDfKjliQXZzlT/7HdtrhlKI3u7w6OgO/tpSkDjb/+j
	aA+s/ddVaS6irzpRmf507VkOCLfkUKdPHhVcy1u+QPDwZyCbea9vo6kYqH9q4ZOXFYyQr8/XBV5U4
	2lHUZmww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhqsw-000000011J8-06ak;
	Sun, 27 Dec 2026 16:14:14 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhqsu-000000011IT-0TAa;
	Sun, 27 Dec 2026 16:14:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7BA6D605CE;
	Sun, 27 Dec 2026 16:14:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798388051;
	b=wKQMwhHMfvYwzio7wgyBKGb4MGiqmX/+X9NekBbNh8RB3AOSSyF/9NkLrbGzgrZ1fhoV
	 dn7Dz/+qju18V5Z75Ezr4MpwgncvXdGXu6rc0quSdW3SVL6i2qQr1wi47g/kcqyDSVl2o
	 o9dwGkC/qPedgabqu8iJA7/E8s89fjvUPw/gFZqwv0J4ojzmwDystNulYsT/+wmX06w/s
	 dQPWb2/arjutbq1Bk1wjMnY66MTF6b8A+13NnsGGsDnzDPqHMImrJK0ofQPn4uUscTWYq
	 elllQwxXqZ9ARLnCd41HBSEVkJrVUMjIPZu8+H+EbJx/UTtuSvSIdGcbdOOAS+DtBdQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798388051;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FM/k5rCXVDhu26g3og5kMlWbs8dTeOCt2dhussF4qYg=;
	b=jIO8RTwI0v+j1KGK16TbaaDxdNSGr1HKBFZ7Y2H8D6WLuLQOFtPQJLIcUT/eQwrLbMU4
	 3TIlJkCIzSXRFYA+74rW77i17jMihxNRqMaoCIOzBx+XFrF5jELQYawpk1r1GT19KoLd1
	 e+v979lF5sEd/8n4tVqNDFdMrN234Ko3K9S1D+H1D3hQG+XXc3jYXi6LafROMhP95SMgo
	 GyPcFYTvx0dIBQQniAhQiDzhLgu+4vQBEUKYnraSuChqtfS400Yiy1VjqtC5L/YsRZ3BJ
	 9CJKXInbmHuJfQKj/KyVwHpzF15h16fin9E+VOry1wZlCW3QYSN+ptfFHIl5xSv4wjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B1E551F000DA;
	Sun, 27 Dec 2026 16:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798388051;
	bh=FM/k5rCXVDhu26g3og5kMlWbs8dTeOCt2dhussF4qYg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cHIhIn8iQSLL0xCiYOp6nWVCrr2Jl0lvcmjbDaobBGBQA9/cNILkWUSbSPoBKCUUo
	 1rTE1yPUB6Uik8QsJHKnkLSoyQevFiSqdM44NA9qJ2x8AtpvFomemOR+DosnRIZXK0
	 S0gm/pFzQR0qXa8Bl0YW7e7khpHjx4BMH/k64rJoC3dfHmAm1uB12RfXNtTv0yynWt
	 SjN2hwF8mzhdfyOT8pxXKxgF2hOOOuZcfAY2N0nUQTE7FHp41WY64n7/ZtsqL/K7Ja
	 lTsWFg1sI1Ms/RkJuO0wXla/0ef4W50SNJdrelIdmnLFdleUZAkjpv4H9bI29HtIDx
	 8iwbOkhnVmBtA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 41F1858147;
	Sun, 27 Dec 2026 16:14:10 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Date: Sun, 27 Dec 2026 16:14:11 +0000
Subject: [PATCH v2 2/3] dt-bindings: arm: rockchip: add NanoPi R3S-LTS
 board
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-bradfitz-vop2-endpoint-interface-id-v2-2-5b0e8bfa7c11@danga.com>
References: <20261227-bradfitz-vop2-endpoint-interface-id-v2-0-5b0e8bfa7c11@danga.com>
In-Reply-To: <20261227-bradfitz-vop2-endpoint-interface-id-v2-0-5b0e8bfa7c11@danga.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798388049; l=1065;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=cTInGGqInKx9qGRO+i5+9CLuSQWwpxjEnx5BTBsUdjg=;
 b=Gn0hbt5DeJXO/3jQQ0Z9oBW7NaKCd0vyNjpDk0T8TA5Q9dgZePrxFytvbpF1i31PR84j+nDRs
 kd+XefXk0YXAXyLG/+aLnFCTEgeQnJXlkZNCpzTzl7I8hccEmlI4pAH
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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



