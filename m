Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 501DD606A338
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eHmWv8Gr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaTUWNRE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VKQSA/CTuGRgV/AmAeeNmPlxpsG/SuYTtTEMkkTMq2o=; b=eHmWv8GrkKALne9Jal0auEiljI
	iwhuqIk5/GZ6+J0iNrA/ec7q7jrgacoAPd6m/yAP8pj7GqA1FbO1NjiZY6ni89/7D7gj0DwR3ViUU
	eia81GGa3hdhRYz2B9oKFnWE2vErdC6znsMjL7Zyxsm9CDA7t42f5J4ALE0ZHM4uc8yHROdo80dl6
	JtoFu2FBNXfePdYssMue/zOz8RaNmcnqvgkC4/AI1hAWmaYLxWbyFibh6+7lg4ASZPrfRwvnsG8bb
	mACUFeetDj4mkA4ATLcD0rt0CxmuVFj9uT60BHzGntfKAH1G4ZtkZuxZqiSKuUemB8iXG4NtCfovZ
	ReB0FOtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxQ8-00000009UUy-06mN;
	Tue, 08 Dec 2026 15:48:00 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxQ4-00000009UQi-1T1P;
	Tue, 08 Dec 2026 15:47:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1FEF1449B7;
	Tue,  8 Dec 2026 15:47:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796744876;
	b=uDtpkb45UxZurfwiVJNte2izcY91zYXIKpP5kldManeI6UtkhpxdVPyX4vVrCBA+F1y9
	 7Pf0ph/i+ngdkLsP6iLTdY1uHK1X6mpJpuFYnbQDZSMy7W1nbhMjXRO57fF0OkL29X6Yb
	 UjMUtIAtUno0CIeTxHzh+MT2eAgcrfve46fXGn6A0Op1x2zi2pJvI05+4ZjXZOpWcOnzg
	 /Xo/+rXENXEPe8j7UJERa/3LrfNhjpryVo7J5ZqnXe27Acwu4zgtH/fARfYorKj0OF7QJ
	 eh6Xtskb1VlqmQ64QnVeYRPZbBIB+Zvw7nGkj7N6n2T+7NeMOQS0DqnzYNT19BVcRrA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744876;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VKQSA/CTuGRgV/AmAeeNmPlxpsG/SuYTtTEMkkTMq2o=;
	b=rtmplx95hUW1i4uRvKGl1QtY2OHEBWeVNehlsKoIXDja8Xq8vU9jXulKsZA4FE/ZvEEq
	 5Jguied7wrw9PJW5YvC/nCWInzQW+b2j1xBuoCz7hivBXEJND3KenscSeObffVcWtCliA
	 90haVhWDFqBBdfKztzGiFBIQguOEeC71Y2lwNAWTno/t4afmEOH+U4bo4x1buVOUMC+jY
	 3pxlKTD/aHZ8iLrpJvKPX2wpYyuUJkE4kCJ1i7ax/TW/5FdNcbeI5wsTrkYgZadaUKR1O
	 9wmR/S3D0OEzY3RUwOP00z8zWT0Cx92Yg12LS+0hFgecKUjtatT/dxErtKtdInhpUKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6FE9E1F00936;
	Tue,  8 Dec 2026 15:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744876;
	bh=VKQSA/CTuGRgV/AmAeeNmPlxpsG/SuYTtTEMkkTMq2o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YaTUWNREJ6SPWdCIaiOpHN4nDvIHpWP9jcTYAZpQRedmZMFqc9tCLPLhEpUpjan2I
	 BGsKHK+vUL77neB+CwIpcIOEuUKhjMdj2nUjjsH+njzTDbMeYz7FAcEz2pxis2kmJ7
	 pQp1YEhiytM75IEN6oeP3mPHzjoAkX0xlg1BsdfWplvq9Jbyqxk46949YC67TrUE4s
	 DO2HKEvn+X2OM6Xh+1BIjYUx89p7ehsZzfANeN2xAK6cNi4ksrdjMaFqP7BwfgH+vq
	 XSsHA1WKCz09uRtALgRtF0YB6dF7dXjzlM2CXHssPtRbZzimSMm64qVgYiQS/4n3E7
	 U3xCgJ7vkKjkg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 03570513ED;
	Tue,  8 Dec 2026 15:47:55 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Tue, 08 Dec 2026 16:47:50 +0100
Subject: [PATCH v2 1/4] dt-bindings: vendor-prefixes: Add Mixtile
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-rk3588-mixtile-blade3-v2-1-be24817106e1@pardini.net>
References: <20261208-rk3588-mixtile-blade3-v2-0-be24817106e1@pardini.net>
In-Reply-To: <20261208-rk3588-mixtile-blade3-v2-0-be24817106e1@pardini.net>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=842; i=ricardo@pardini.net;
 h=from:subject:message-id;
 bh=oKQwZpl7qKDJobfJvHYUV36QV3JZxVMsSAcKK2tTyfw=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrGCaoDy/kPI/rlrMsBy2jWRea2sgFTGko4YdXl
 T6cUDN0cIyJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaxgmqAAKCRA7Xj/jnsft
 6VZICAChzV+32+Rpfbj/VFgUYWu/1EoiVL/ntT1vo73OCVj60Vcc1GqBWQ7aSrqRNEYqu7cowxH
 WGTvmvJuVPlxu7ei94AFA1gkmIvX444KJxs6upfdZM0WYUOhQpP0vb3sV6oNatl456qpq67Pvpu
 GY9cN4BHbN0lMYobSk4Ny0b7AyAJaMkHi5cvdU22UI5YQmHuLUWz3wfphk3X36ia294j3ihJs7P
 9K/WWXX+163HR2NmXa7B1OnJK6hgQWhGB8dvvFfv+xha4HOAG+uMBllITdnthqria0wrLFgw9AL
 7tljHp93SkiflWzsWuznFq+9TAA93BJ/FP1AqcyJPBunt/4+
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ricardo Pardini <ricardo@pardini.net>

Mixtile is a manufacturer of single board computers and edge devices
based on Rockchip SoCs.

Link: https://www.mixtile.com
Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 0c7a61cccfd0..1b9b0984da64 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1144,6 +1144,8 @@ patternProperties:
     description: Mitsumi Electric Co., Ltd.
   "^mixel,.*":
     description: Mixel, Inc.
+  "^mixtile,.*":
+    description: Mixtile Limited
   "^miyoo,.*":
     description: Miyoo
   "^mntre,.*":

-- 
2.47.3



