Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB643606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 11:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3ncix+hC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsECmizs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5hF9sL4TfezINr/4ryU3/crnrVlHg5NRa8ERB8ziUjw=; b=3ncix+hCmuvAkqRf9nLrD5DHl5
	5IvmSJjA1GVk3/zRgRewrhqFbNGXSZLlptpkOTgwef6uU+4VLJVI2OsCrL1vIan4bHXHUby8S3HpB
	psbLlNJESQAinzqktzU2XPfOZ00KiDTGnQnAbVaKJROYx8ZNWepqlxd5ESxNrpsn/pd5OzD7lXMJm
	GoPTP8OFKtHOnwtQP/WmhfQY9Vq+gp9kn89r/P0UH9TM/jtfNwSTRRqL3PVbKHVnPseazSXCoVvW3
	Q8TBNv9yJhmYF9No7DNt+MtlHmiyKb3gMjUaO7H/EE2El+Tbk4YlNbd7sS2HCVW9m7J2i4Y2DyZgB
	fI5mgCig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRqn-00000000BB7-3EYd;
	Fri, 04 Dec 2026 11:53:17 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRnB-00000000ArG-11w0;
	Fri, 04 Dec 2026 11:49:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6EC3363098;
	Fri,  4 Dec 2026 11:49:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796384972;
	b=3PKmc82yj5RWG3dlzB9wsxe7kcEnTVjAluX4PRvADcOwFwVYuBHY6c0boGpmG4AS5StI
	 +KOl9hOXGn5VSpVdiAa4gURwqmVyBsPiyQiZFzkz3DQvaTIhInGFHSbhSKyjnCQ0RBuGX
	 T6ZQ8XpVMNlrt961vrFizqNTOWnTd9LufcBihJjgpvDUcKeb2Hfp3h+D1OHrnjT8MRWgq
	 5kN4UcFYmTrqHo6GmRWkYVZnaVIViLLVFAkPveupTb4GmJJ2txXF3LD5C3rKVlFzgX5iH
	 hgj/M+Y4i/CzbygJVe3lmrd/OkJKcnidXqvvtIxz5I6243MXiH4CS6TiTvcR0Q/tEwA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796384972;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5hF9sL4TfezINr/4ryU3/crnrVlHg5NRa8ERB8ziUjw=;
	b=iq4LcOQ5tCr6pdKToFJ9ZDZe755/QLxIEmyyu6/hcpB0s353Us75nzh/JQbpiniJGO//
	 W7daAvRyuSCvSFjxztOXW+5IjYZxFcZ/3TorGQPQrTyLJZO/SdrD+1WOPovZYQgCgeGIj
	 xZ3HauYYkxPOjBQYonLE6iSTIpWohREcCQucYbXnnrRHyyGmn9lpqQX98CAK7o8HsDssi
	 sZuF0ZMQAuuen/FMEs43UaxsxRD2LqKvc1sMriT+JlS3gJ2dyRjKMiCH/lq5NBz1frSjr
	 19PmamkAmeM3kOXBPrIssGyOTNI6StNoVqJE8trr6H31jpxYeYVrnvJILLGFGzsFtbw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8AD391F00A0C;
	Fri,  4 Dec 2026 11:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796384972;
	bh=5hF9sL4TfezINr/4ryU3/crnrVlHg5NRa8ERB8ziUjw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SsECmizsIa/9Xhbq2DdrJ63Nc/r/VYFUijrf34OTTB0XoRmevRxOg7beNytVT7nDR
	 kNXlDc2JrO3qfDi0WpjLJJKkKOzPoG8Wd+ngL0zCJgSeDVgghQ2/YNJ3QVb/nNMyup
	 ryLrH2+IV9cbmibaf2PTf+9k0coi7s8yevC796d5uJnvINrGisAXNJXBI5utJmwi+3
	 PplFefKtQ105tT+V+L6ubF/WxnQmAlewl9C+zQz1GMVPm1b34nBY2sAag210oo0tYI
	 nm9viM8/nKMqo0XIQy+g2TNS8koqYotB+NwHMpXWh6P4ud348f3dAejp7JHyqp4sJ3
	 9C0tq4M6u1/gQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 174DE4DA9F;
	Fri,  4 Dec 2026 11:49:11 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Fri, 04 Dec 2026 12:49:09 +0100
Subject: [PATCH v2 1/2] dt-bindings: arm: rockchip: Add Seeed Studio
 reComputer RK3576 Dev Kit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-rk3576-recomputer-devkit-v2-1-d44d449c100e@pardini.net>
References: <20261204-rk3576-recomputer-devkit-v2-0-d44d449c100e@pardini.net>
In-Reply-To: <20261204-rk3576-recomputer-devkit-v2-0-d44d449c100e@pardini.net>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Zhangqun Ming <north_sea@qq.com>, Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1003;
 i=ricardo@pardini.net; h=from:subject:message-id;
 bh=cFgv5d2r8WC1J0/sB1273VvTgO3lOmzQAs1/bhhbRdw=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrEqi1WLUpLqy3pGc6m4ilP4EuxAX9J/lvLAgBL
 fmuY8/KH2CJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaxKotQAKCRA7Xj/jnsft
 6Rv3B/9E3GgJKjIK8WFHZHlozXHM2ub4QnIBhG8K7KyIp0sCS+XZTi8Nqges7PN6gSO0wcmuPpv
 9EreAnMG4WOw3hMMPtIRgYoCEeIaaSwkzc8NdYQAPlU7Eco1lp4OFzbnsC4KwLN7YmnWf6Jzdsz
 Ob+Cn4x1bEEZ+nEMK1WMnISeiNnunQI31rhzgd7G20oZrCkQTm2zErdn+wXRwEaONu2zDu8KGPC
 jl4Szf7hE2aYILlWQeo0KqLa5MBWSwpqDkJBieCGjh6kxmaUevxGOtO8EZU0BD0DrpNdrwHgPoI
 yHdrinZIi8SJKGlM30Kpn9WL9VjxcKyabWMirRlkQorfweAl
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ricardo Pardini <ricardo@pardini.net>

Add the board compatible for the Seeed Studio reComputer RK3576 Dev Kit,
a development kit based on the Rockchip RK3576 SoC.

Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 887b0ca640af..124819b94263 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -1332,6 +1332,11 @@ properties:
           - const: sakurapi,rk3308-sakurapi-rk3308b
           - const: rockchip,rk3308
 
+      - description: Seeed Studio reComputer RK3576 Dev Kit
+        items:
+          - const: seeed,recomputer-rk3576-devkit
+          - const: rockchip,rk3576
+
       - description: Sinovoip RK3308 Banana Pi P2 Pro
         items:
           - const: sinovoip,rk3308-bpi-p2pro

-- 
2.47.3



