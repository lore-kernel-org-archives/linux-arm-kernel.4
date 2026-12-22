Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D67A2606A685
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 15:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZvG70cdm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CktqInjm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X62+8Q9jek6M0EjlQO9kKK4I688uGA8PqbvmDFww7F0=; b=ZvG70cdmXNo5vqr58NmiYgVzBj
	0ZmsTAObQI3+xt/TW+CMy3s9RwpoQb1UmXsoemPCIwA1m71aDi0v56FoRjxyDJ0pLIhp9oC9+oWpC
	24zoW2x+MeddLeysBJSW5dTcmaQY++RAiPd7R2Qn+Ti0/Dwgl9HwKv6F2Lec+7sqytbeU40hGqq+K
	PV7RM/h+EVqGBKOfqP9sLGBLVQX58DMPsTzq1rTe2sgnsudq0FaOtjCDJY4j7XInxeesNfE1XyDty
	PXcqdAtJBNT6f1oiXloK+Eh6B/Gb+d6KL/jqjiELz8tgLjFXa3073ezSijzRPikgv7bGRK0f2G0E/
	kQu/z+Jg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2CB-0000000AyXQ-28yo;
	Tue, 22 Dec 2026 15:54:35 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2CA-0000000AyWs-1yqy;
	Tue, 22 Dec 2026 15:54:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E1AEF42A5E;
	Tue, 22 Dec 2026 15:54:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797954873;
	b=nGPZD8040S76oviB90c/7xDO9T/1p8zQcrDFASBSRn5ps1boyuHHCv6h74+7LLAFpY7c
	 QKjCpTCm2z+soBOChJC8z2UI98sQs3Bm/cyIaXP10RDO9JimeCFHVdJDVgOv3i6RU8f8Z
	 0a1sa0vKcrmn+fYr+G46dZpGND1jb6mCjiH9n9g0eOKIf4R6Z/NvOm36pvgqfTwLy+AGq
	 qJdEpM+mauCqaQ1kYAmPMDmoy2xJQKlWmC2pPJ133b/Rqnsiban9WBGEM9hjX+F4V9jXb
	 VWSTxN4BYSmDxjKXu0pC/AggCByTAna9BYd4WXQozpFngspEaLW42fcxpzJBf8TueOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797954873;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X62+8Q9jek6M0EjlQO9kKK4I688uGA8PqbvmDFww7F0=;
	b=GAUXIrGs0mBSLsW97e6fMc5/d4dBH/FzDpQg0OQVRlqttWo6IZmOlzNxhw4Ocb7xYgBY
	 ITNjDufOEZj5OAqk/vKnuSSbFtL1xXRKM4Fs94EtDk8xCaiXlVIK/u1eDL9BDknP/Ps4M
	 BtsQqjxpDzgqwbNIdbT1tO4jr+rDuvagLOLtdKMnZUg1+4nrQP3x4wM8OvdY6TnAFfmzW
	 BcEHiPLIxS1IM0aGB68qnfjkGS28K9/diseynneKwBXZlsrEPcY4hKSxDYjZtfQfuhVcO
	 oNrUVyQWmQjj4Vlz9u9q1HXX0XAciKGMpO69IvqhHCxhVyAbGmjP+PAF4scbjvhNNNw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 500F81F000DA;
	Tue, 22 Dec 2026 15:54:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797954873;
	bh=X62+8Q9jek6M0EjlQO9kKK4I688uGA8PqbvmDFww7F0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CktqInjmw36M8ShnVoLJqEd06d3LR72Co+qtcsEaFVYDa0DNYYvClpQRIsTkFbjr6
	 idduPDt/wYYLygb2iJxJjKD6+mfoH/Piz11RDao2yALNfvPBfp+ML7TBPCcQ9icPiG
	 j9rDoBerD+jRsOW+RPEFlUMWtR/hxbwlcngMhOeo0ngde9wBlgygxDEptp225dPVXW
	 KT45pHHf4KeREDfRjHc2/kM1rqh+VWaLcdqZwQziYWehHA1bO9kbdgsUyCLzP8lb0d
	 Eo86O58ODP0mPfmJ8AWl3JbHPzdH62c4tTK6gw41auiSMfVP7rCHzl92JIfIdkQhR7
	 asD1JjxIbqOeA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CF9F95685B;
	Tue, 22 Dec 2026 15:54:32 +0000 (UTC)
From: Liu Changjie via B4 Relay <devnull+liuchangjie1228.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 23:54:27 +0800
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Tronlong
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-b4-tl3506-minievm-v1-1-c48bdb63d136@gmail.com>
References: <20261222-b4-tl3506-minievm-v1-0-c48bdb63d136@gmail.com>
In-Reply-To: <20261222-b4-tl3506-minievm-v1-0-c48bdb63d136@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Jonas Karlman <jonas@kwiboo.se>, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797954870; l=895;
 i=liuchangjie1228@gmail.com; s=20261130; h=from:subject:message-id;
 bh=IQOhMkEQKIGLkhzGKPRX3sluJjcNeprgrZsJSNTG7iE=;
 b=a+OrAIwgwVbLEszcB5of0IuDmCeVjvq02wBta7xNrmqoKxX0MpXs1XfH0YaXc60Yo1d0oqGP6
 s/rJjW24LV6AB7fFqkwZlRuU5k8omy6Ys0bCrtbH7IzOE6D19aKpWue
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

Add a prefix for Guangzhou Tronlong Electronic Technology Co., Ltd.,
a manufacturer of embedded modules and evaluation boards.

Signed-off-by: Liu Changjie <liuchangjie1228@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2a..b939d50da 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1813,6 +1813,8 @@ patternProperties:
     description: Traverse Technologies Australia Pty Ltd
   "^tronfy,.*":
     description: Tronfy
+  "^tronlong,.*":
+    description: Guangzhou Tronlong Electronic Technology Co., Ltd.
   "^tronsmart,.*":
     description: Tronsmart
   "^truly,.*":

-- 
2.98.0



