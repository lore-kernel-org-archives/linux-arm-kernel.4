Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46127606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 17:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G721GJJr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1WAVx7j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Qabb5UQ6yt+4AqPVA0zRO2PNqqRscRvNUSD1hQ36NMQ=; b=G721GJJrIARZ08mNiJLgLobzt2
	75dkl744jj5OCSRkIiu7K0/ooSZ6ZWqVLFvHI65tk+sipv2Q5d/qeGZ0wNGYIlPx5u/zhpZHmsFUl
	EWqBJyWLnjMDxBkss3kngpYpNCT6obPUVAEbPm+eCUBX+w0a7jyxPb6A2NX2LsbsUJGv+hInnGPNO
	dHgpQm8joTc3y+jk0up5LJjW7lbC5aVaWD12FHkzWu7sfxP0HJnHgWHQhwxiNmEZZS5WNfUv4Dp/6
	m0S1ali6IkW9RvHOvz9NJt7ghDlc8if5JB6E7wUfBd4nAUbZ9PlawsqR6slvxtfJ257GnSMniRmbr
	dsZccTbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGBz-00000003sIv-2oT7;
	Sun, 06 Dec 2026 17:38:31 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGBt-00000003sEp-1DZb;
	Sun, 06 Dec 2026 17:38:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 119AC41B57;
	Sun,  6 Dec 2026 17:38:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796578704;
	b=TiPNJHFs7s+DFvWIqiMm6bFkK7AmsNN2Z+XFkYPVB0MsX7j7dlA8XL7Q690XGbKmJBAp
	 hvMgyaN8qf8siAISzJDpBSvYGJlYbDg6KHlqtVbLbR4qgvNzVuAHI3Xhk10LqfEbYbCmR
	 ThSjJ1c5dIrM8z/rR3qYncc8AC6icXwb4L5pOFp8v5DGY6YzdFVdx+HXWetUzqZvaHUO/
	 DFqYZl8K5Go1WkgLz/+IsKEz/CGHopHo3DZvvdBro6CLl3Es6AFKF29f5nIAEYujlKYMQ
	 caVA5z5nRXhx0F+WPlRVp+gLB7dFMbJpZj6YGf/5hsOEPP9tBPLa5+RsPojV2+d6HDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796578704;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Qabb5UQ6yt+4AqPVA0zRO2PNqqRscRvNUSD1hQ36NMQ=;
	b=RiqpPgdqM578OCqe2UCLI5gzoJ3XMRNYPyC6XMuV5+c0zxmHzcEp14QmZhYJRvO+unEE
	 5zd0d+Yy2zWiF2OMArSuL+QJz5XtIhyeXq0A37w6f5fNGoMKoUKucMEzfdXPFdsNBqG4f
	 H0GU9tATYLYlp1iLXCwunOHsMiz7JZ5MrgMVqgXQHsaEWqS+4fdkKNukTGfqpf8QW5WRz
	 5+zPTWbWszWucmpZRZa/rqMjcqgJquvRweo5pDuYW+VHlox00r5BwuBfhEkRBxb50pg4D
	 fVUyZiddIvGhlEDSMMdqCybCGgUgiaH0cZk3UFG2WechgLZSfvjSIwLsG0kd8jSXk2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E7C5B1F00A10;
	Sun,  6 Dec 2026 17:38:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796578704;
	bh=Qabb5UQ6yt+4AqPVA0zRO2PNqqRscRvNUSD1hQ36NMQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=E1WAVx7jsAVRRjFnNP/gQZMQyML80uHAmOxqmP/VetqkTF0qYJ95iNTEuq3qlcL3o
	 BSTV5abr0U+6rvfdoeNzRsIDMAVaBR6Kp/lER3RnV52SflYWXzQORXmJLdwZQzJdmX
	 /fIcYkvxkZnnk0wn61OCDZ9y/Xmcg+Cu5480lwT6+Brs/5kqPeHo0/g34Cfk0a4M06
	 NHqeGP71Ni93dzqGMEqCloceGHifjgedyVnUdO7+fFTWoC57s+x2n+r95ecpZ4IWG7
	 xqwNOwVlvyQjj7zIyf4X7H3zk7fdrebLUCklboWpWtAF83CaNTFaMbylXk8vGORFl7
	 shHwlXwaWdQ1A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 720655082C;
	Sun,  6 Dec 2026 17:38:22 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Sun, 06 Dec 2026 18:38:04 +0100
Subject: [PATCH 2/4] dt-bindings: arm: rockchip: Add Mixtile Blade 3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-rk3588-mixtile-blade3-v1-2-49e5e73f3968@pardini.net>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
In-Reply-To: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=893; i=ricardo@pardini.net;
 h=from:subject:message-id;
 bh=TBRSUCjwozvfeaDYU13ZEARDv1Mpq2sPYYf9kvxgCBc=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrFZ2LD881fSx3pk1E9jEf2qBz4HWzcREby41Cd
 scmTAb9tPSJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaxWdiwAKCRA7Xj/jnsft
 6UavCACHXIwh4t7aSvuUysXUjnnhSbWNNmDpJ9CAOa1vaahaJVDIl8XGe+LHW3eVqDzaFOdcdwp
 qH4XVtQInKlglllWm6+hgPgBWZIPf1EdMAOUtixL+hA63YiPEjXg3S9UJdV+RbaO5OQ5eMjmQz5
 qFXutFYBRHEaYFa6IvTal3S7whFrUlTvCjP5hayVWBoh7bpBt4LvobXsRIqPW19cZb0P1AgyBMX
 Qv/6vauyG4SR+8410VXdKJKkk0Q6hevcx6FtdzB2i6ZWUMGeKeAAk/KB8HzmYkhgJUdWui0DFwE
 CKb7kY3IOsYL43TUOQ7Y4Yb/66vFr0GBNg7hoac/YFlyBiFQ
X-Developer-Key: i=ricardo@pardini.net; a=openpgp;
 fpr=AC18230CF6AFEACADC4888933B5E3FE39EC7EDE9
X-Endpoint-Received: by B4 Relay for ricardo@pardini.net/default with
 auth_id=588
X-Original-From: Ricardo Pardini <ricardo@pardini.net>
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
Reply-To: ricardo@pardini.net
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ricardo Pardini <ricardo@pardini.net>

Add the compatible for the Mixtile Blade 3, a single board computer
based on the Rockchip RK3588 SoC.

Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a24949b163cf..bb418bf56eaf 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -864,6 +864,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Mixtile Blade 3
+        items:
+          - const: mixtile,blade3
+          - const: rockchip,rk3588
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi

-- 
2.47.3



