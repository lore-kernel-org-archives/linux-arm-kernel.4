Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBEC6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 15:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DbIBXvTm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fBqIFrML
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MbtBXyjCJ9HeFf0xcy1DmMjwFUt1YGWu7OXyKrcJDxA=; b=DbIBXvTmTSkZszMyfwtoPTbP/2
	A9fYmxHClQqtIuHIJnLoXxpgurm9dpZv3PFEtZP9hlwi3BbnsBB4EdQVK5jDzeEvZ8xq8cLOcxOfG
	b/SN7kUmnQ7acK9GRJKAu+SSaWYVtxLtXrxB9KnE98oOq3Grzh4NuA4bS/JhfY9WaZhFyGpnzXj1g
	+CLqrhELHCTSxSYJgWbnfv79IouZ5OLy+ANqBgxey3xShRKORGmt4ExxVmWzJYbuYe6KPJ1uvYLy2
	XptzQudBIHlHYLb6kgpqdoiVDi1Dmy7Scq3WjPvtujvEZnwq6NsdFUblOFJkvpqzQXEFLVshJ7MqR
	llZ8O92g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2CR-0000000AyeU-3uD5;
	Tue, 22 Dec 2026 15:54:51 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2CB-0000000AyX3-20wi;
	Tue, 22 Dec 2026 15:54:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 859D460D7D;
	Tue, 22 Dec 2026 15:54:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797954874;
	b=y4Cx8LW8zllet9IO1PPJRUxRPxIUWlUi3nCM0jomohsFmJqog3OWNwb8b8y/NBXGo3SX
	 NSuv9YLSKRyWJq91oeMEndO7dLEHg3mDiVRxS2jt+P3W3kwT7z5TybP1YmZDpakflJVN6
	 U/0Ke7+K9YJ/7HO1xBGdjoBszMPQ0siuvHxAtp6MBHX8QjjFuxGpsqgDutV1vY/9LFlvv
	 3vr5p0rhKu50X55O9/PbPU4bS7tdIphJ7HEi/XJiej7okFtFrKLw/G9TdK0rCMtpHn2oQ
	 1QmcyhKXNGHPRD2JMF8vp/lbpbT7jHDNQivCrOVqeivZLrxEeLT0H196l3+aPWwbHHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797954874;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MbtBXyjCJ9HeFf0xcy1DmMjwFUt1YGWu7OXyKrcJDxA=;
	b=Nrh7LbdToxs/ZS8iQ2B+nw1kd7G81AQd+3H9bnR4sb69bBRJ3wlVnCg2QURfVWxN+ygx
	 QugH5Hsqhez+afOQ0HaH6MrTYWe0t7eJW5GXv3xXKY4thTZRvVG20pTKzc5/NU/McgqsW
	 KQ887dZJ2/guizsMNMDcx8WBjRZg7kkoS+WXEt9QsmC3jPYNu/hGe43yOhHUE5rHCcRun
	 Kx6sxoSZHh0nhkJV5UwEexYNyolVi/EA4DLlF/h+4KheIN7R9q6x4h1JzErIibwLloSFD
	 NIMu8poE0Z/2Ii44deE7Pe7zoUxKsxitfPoymAmGFcDbkMxgvrWhF7mov8CRbbiD3sw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8668F1F000DB;
	Tue, 22 Dec 2026 15:54:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797954874;
	bh=MbtBXyjCJ9HeFf0xcy1DmMjwFUt1YGWu7OXyKrcJDxA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fBqIFrMLqrBZk+uoHBdJF38y0Na5O+RUpnw/T4T3DLFRsgLdAk8lyRQ5JR0B94ZKl
	 3N4ddOpNTK/OHLbg6apKUfNthRGjFMU/qeIah7pVTUG0OkdsAHV2VvyV7R+3xh4/N+
	 t0Z1rycjVPs/kmV8MfzlsxhHFI0lkZWPMngxVWyJWZtKKEobNa3B39ERgOeVGJfFID
	 hwlgOQTJHd0hO2wen9KWeju5HLfIGMSI1wb49TmnnmrVBLaLuictOgTkPkarhAXGwF
	 o7knpDhHOSdR2WQ8t1rxw/DNt2tPJrdtufcWBjdE8wuuhRGlAF8w/tEpZmr7YCqin7
	 VVoYw9q9pGcng==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 124A75686E;
	Tue, 22 Dec 2026 15:54:33 +0000 (UTC)
From: Liu Changjie via B4 Relay <devnull+liuchangjie1228.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 23:54:28 +0800
Subject: [PATCH 2/3] dt-bindings: arm: rockchip: Add Tronlong
 TL3506-MiniEVM
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-b4-tl3506-minievm-v1-2-c48bdb63d136@gmail.com>
References: <20261222-b4-tl3506-minievm-v1-0-c48bdb63d136@gmail.com>
In-Reply-To: <20261222-b4-tl3506-minievm-v1-0-c48bdb63d136@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Jonas Karlman <jonas@kwiboo.se>, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797954870; l=1114;
 i=liuchangjie1228@gmail.com; s=20261130; h=from:subject:message-id;
 bh=V38WwMLaxBtO2J4uehhoTr3ERRcN+LUYu4qP+ilTl68=;
 b=fXg1ENkbic21+GU6JUr0q4AMCY+X+2wRPaJ9d49dZcUXow9y4NHkQXD92MnYNhFpMLlhqyGjG
 8ksZI2d5ZI1Dhc6qf51zmzKEemgR3HElewjml90i7fJeit1yl3IONlM
X-Developer-Key: i=liuchangjie1228@gmail.com; a=ed25519;
 pk=i6BFrdiJNG0UOwuAiyXtF9ecxYEuqwWBjlQd1+CLrx4=
X-Endpoint-Received: by B4 Relay for liuchangjie1228@gmail.com/20261130
 with auth_id=1931
X-Original-From: Liu Changjie <liuchangjie1228@gmail.com>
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
Reply-To: liuchangjie1228@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Liu Changjie <liuchangjie1228@gmail.com>

Document the compatible for the Tronlong TL3506-MiniEVM with SPI NAND.

The SPI NAND module routes SDMMC to the microSD slot on the carrier.
The eMMC variant lacks this interface and would need a separate
compatible.

Link: https://www.tronlong.com/productinfo173.html
Signed-off-by: Liu Changjie <liuchangjie1228@gmail.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a9f196c26..6c3ebb377 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -1411,6 +1411,11 @@ properties:
           - const: tsd,rk3588-tiger
           - const: rockchip,rk3588
 
+      - description: Tronlong TL3506-MiniEVM with SPI NAND
+        items:
+          - const: tronlong,tl3506-minievm
+          - const: rockchip,rk3506
+
       - description: Tronsmart Orion R68 Meta
         items:
           - const: tronsmart,orion-r68-meta

-- 
2.98.0



