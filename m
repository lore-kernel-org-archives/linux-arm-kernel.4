Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CDC606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 03:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MoWSgUZi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C91ymQOA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kgLJ0irRZ/M2ZKTABdDbQdvYBZIGlveXRXHp+h3xTGU=; b=MoWSgUZi8RIdDkuyYVfIG4MRxr
	l428tBe3N2Ge9RNy94c7PGOP1+QzaVe498Ezd9rfiyzfaewQWo/r45Nf+EJoUMHboTuH0QJ1zH4fw
	pdFH4GPzdRbo1Dr/dXu5Smxx+b4pCRWLsXmaNjQhBEXmOvmX3b1CdZ7/E3/1Yf19emuqVtjfQORUS
	g0ePN7tuekEmSKMwcx/YSkDp+BE7OOBEDD2cMXOEXNJ3wQuhQnouWfYf0HqqYaOToC3m5abCmt8aY
	Kni/nfe/KY8o3jsM++tEct7sYf1579EJQ7ofW0EEIbu3E1DT+pwiHjYs8hSogJFzCHgjfqckrsZzc
	C5JyOwXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2cB-000000039pr-0j2Z;
	Sun, 06 Dec 2026 03:08:39 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa2c9-000000039oy-3Ybh;
	Sun, 06 Dec 2026 03:08:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 11EBB43AA2;
	Sun,  6 Dec 2026 03:08:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796526516;
	b=iSJA5GUUKMAcU8wDPnwufUnNxh8X0TEXadl57U0u2cfTPRkzsIAzWuDEqZB3hlG+lVjD
	 TBdMmN0gQ6mhPkewUklSylS6hcdkQ+X7oiVik9Vvya2tyL47snqvyLR/LkHp3B+hOwNXx
	 3wRONXiOqi5BV4BtRi8fV23LWTUtXYSQ7Phq+o5EM35fEGAcvLdbHLYlFOx91rwuAAgbd
	 SyE03WqWP2ujG8yYGiKIafoUrcTQJmiyaBWll+bPVygZAB/p7UOGcgkmaN9C22lB7vq4h
	 Mdv1wDj8BMjwC2wloDWzu5iPgxNGsAAOngjVp3tBI3r/Pbwnh9nkUfW9wyiKqbr/ICA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796526516;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kgLJ0irRZ/M2ZKTABdDbQdvYBZIGlveXRXHp+h3xTGU=;
	b=fm1xJdgCAqzqegbqX6PocOFbtUznTCDvqK04k8GF5Oe3vl0t+E++EILHy0Cdj3ZSXcS2
	 hdkTIX9RPiUGfwqLXsRVwm2VS/EG6t9xdaJZWyESW7SM/vX+qJ48vPm9YwD7N3ITkNF0f
	 B/cbhrbifLtJIZXIWvMq00gCbMzoGSK1wsyoNm/kfKX2ukRJ0s2SAIEz+DvHXmKnD9O/6
	 W2kWkmMggGuaoC87h1mdWgJEWf6TQb2i/r8QY8sE4ZOxwRnhqQQULCRLQ95fJhMikBXM6
	 jomF7xul4MVPPqlJxgVNCZpdWHuPQJMXiuAsdpPWt9oFTmDy+TXIstzpKs8IOxoo/3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 39D2D1F00A14;
	Sun,  6 Dec 2026 03:08:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796526516;
	bh=kgLJ0irRZ/M2ZKTABdDbQdvYBZIGlveXRXHp+h3xTGU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=C91ymQOA3CfwFvPv9D5BQOS0ub1nLG1YVqv32pMPKMhFf24gOLJdOKdjXcHZ15F+0
	 lOdVRZ8rwDNS4mf+jl93ghoiu3QLxDGQzium5lI/iE7RCm5Gz1SHeXEt9OR01m/etU
	 QgpXrfuDirW8RFjjmvvtf+bWIeZAwB7m8j+xnvTTRlcbQmlYeFNAgcKXWJfxQ7Fr8S
	 HUui++TrZzXu8XFLRRoEwi8kGTATTTa3IXek2kiP/8xEnNoArvIhFmoNxDkillHyVA
	 xFCfHv6SwWH4urbrMapIPXb7Hmit9ob38wqtxcqzDkmxME2zfi60NQfu/go3vBniW1
	 5FshUlU83ALcw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BD99D50594;
	Sun,  6 Dec 2026 03:08:35 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?= <devnull+matemolnar88.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 04:08:36 +0100
Subject: [PATCH 5/5] ARM: dts: rockchip: rk3128: Add LVDS node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-rk3128-lvds-v1-5-09543f8e1e9f@gmail.com>
References: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
In-Reply-To: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Albert Esteve <aesteve@redhat.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <matemolnar88@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796526513; l=1422;
 i=matemolnar88@gmail.com; s=20261206; h=from:subject:message-id;
 bh=VZ6xGUchpOgeiwxquJioiSpJ52QuirGDPfqMxQ6tztk=;
 b=IF/REAjmatHdEy//+2Fv0QRo/pdGWsKODlLvr6P/KtBdlhvWXNrp5bZuuD3GxDE6g2AUaLt1k
 WOGnmbk0cc6CYZ5qDO7nncvvx11bWhC37mZ4m08kNZ7eccv4es38Mq5
X-Developer-Key: i=matemolnar88@gmail.com; a=ed25519;
 pk=o0eaP3d+Tu4uOuWOIB+3z9PU2PVp44IJx39jgd4q4F4=
X-Endpoint-Received: by B4 Relay for matemolnar88@gmail.com/20261206 with
 auth_id=1759
X-Original-From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <matemolnar88@gmail.com>
Content-Transfer-Encoding: 8bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: matemolnar88@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Molnár Máté <matemolnar88@gmail.com>

Add the LVDS encoder, which drives the shared MIPI/LVDS D-PHY, and
connect it to the VOP. Boards with an LVDS panel enable it and add the
panel on port@1.

Signed-off-by: Molnár Máté <matemolnar88@gmail.com>
---
 arch/arm/boot/dts/rockchip/rk3128.dtsi | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/arch/arm/boot/dts/rockchip/rk3128.dtsi b/arch/arm/boot/dts/rockchip/rk3128.dtsi
index c49099954..8a6be7eb7 100644
--- a/arch/arm/boot/dts/rockchip/rk3128.dtsi
+++ b/arch/arm/boot/dts/rockchip/rk3128.dtsi
@@ -127,6 +127,32 @@ display_subsystem: display-subsystem {
 		status = "disabled";
 	};
 
+	lvds: lvds {
+		compatible = "rockchip,rk3128-lvds";
+		phys = <&dphy>;
+		phy-names = "dphy";
+		rockchip,grf = <&grf>;
+		rockchip,output = "lvds";
+		status = "disabled";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			lvds_in: port@0 {
+				reg = <0>;
+
+				lvds_in_vop: endpoint {
+					remote-endpoint = <&vop_out_lvds>;
+				};
+			};
+
+			lvds_out: port@1 {
+				reg = <1>;
+			};
+		};
+	};
+
 	gpu_opp_table: opp-table-1 {
 		compatible = "operating-points-v2";
 
@@ -312,6 +338,11 @@ vop_out_dsi: endpoint@1 {
 				reg = <1>;
 				remote-endpoint = <&dsi_in_vop>;
 			};
+
+			vop_out_lvds: endpoint@2 {
+				reg = <2>;
+				remote-endpoint = <&lvds_in_vop>;
+			};
 		};
 	};
 

-- 
2.43.0



