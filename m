Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4418606A338
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pf4z6pKH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGZu6w6E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jLvA/G9rIEAtC8cxRVug4VfhAwnUe9VRBH90m1M/2a0=; b=Pf4z6pKHN4y8XMdSXki8tH3Hlv
	p/2G9lcs3kMm/oTjowXiZPZFvfDpGD8mtyOkJe9+wdKYNh6DguZKUgxGkD5J0x/jW2qP5LcykEC4i
	QH8hnqlzEvm2gMTdaIrdXdi5CeS6d7k3VOrG3vt5X1MLua175wfzcqhypqVEmrCaHdrIFYs4YUwmE
	31dlr9iv8N2Xa8xZhzjutYpHLn8WN1zI6n5+/j1rcXw2xtNl9yxNaG/wu4zrFdsJndEqw3oRKZ+Nk
	X7rxsXW5kjSzj3rY4Nr8Xy4i8HvsHulDX127x3TGxbprobkFzs8RiF3saYbLnFDnhgvz0vPijoIcR
	znQ8Dlpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxQ7-00000009UU2-2L0B;
	Tue, 08 Dec 2026 15:47:59 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxQ4-00000009UQj-38J9;
	Tue, 08 Dec 2026 15:47:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6AEFE4172C;
	Tue,  8 Dec 2026 15:47:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796744876;
	b=jchMCeb5Gh+7OIWqXdp0uP+k9csT9QUs8PN+WlY9i30FWRaZBnkkZaqh6GgGAnfXov0s
	 IIXkjVQQxTp1VLepUUo9N74Botge3V65/3o2ekov4VkEhLXdXUNUPE6KxYCudR92CaFZf
	 Hb9HSkIb+O4uozlelCvsIkMQHDDHiAGBoocF6LHVg2rHfgURocBHTUf5ZAB1Hy87P3ERU
	 86Ht5QiQqfPlsC7u1gHGYarGTeeV0zJY2ui+T3qgCGPzBSzcTds7WqcXv+6j7fwJRA4KP
	 fNY2CN9s4KTILuCOriifJOC4Ir9Ia1zaSBoLOoqV2dDpELa93KEZwnHYZu0+SaI8riw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744876;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jLvA/G9rIEAtC8cxRVug4VfhAwnUe9VRBH90m1M/2a0=;
	b=bfPXeScn1y7dee4kLpc23l7xwlVLzmnpbLRFEANz3OAW6EJo4JEDzLrC8M73wtZb1I7n
	 7M8USbE7AyNuDRDkhmJMftwXaYfq8+AQKwa8TOkdJfIf7S+CPWk19tNF6ZYHKI/fCkD80
	 evVVPN6lS/Sjtkwqtf1IGMxKEkVH18WiT4TVPXYxQ6nIsthUDPhgpsYexbem3XGlt5oCV
	 z9WILL+XEcNlti1awd/EPDNRF5X817JtPdSZsvI602Dy+fX86W5X84gPojMSiPpMtuDBa
	 BAp61ZUg6VDxnK+AxVPeDsOe+zT7NsPUU29ZFHiT1AQBYZAUPuLiz8sGYpM2b+Y224g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9E4BC1F00A04;
	Tue,  8 Dec 2026 15:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744876;
	bh=jLvA/G9rIEAtC8cxRVug4VfhAwnUe9VRBH90m1M/2a0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PGZu6w6EPvk+IKsOp7pXrMDAKUliiqR/B/cH5EHrJflb0BYaKoY1fDv/QVFVXsSIz
	 YuBurwREDkl7D727/65YjhgYWaOfV5lERPSsqjOkgUwzsuRKa5xWtD9LXnmiH8MEy8
	 HbvxTyWa34aBpqYkUgYMY+KZKa/kMMNLxTUHlahH9n23LYy+NfKtY4phFp/MQDR4dm
	 3ZLAR1EkRH5qpH06cVK6aRKQOiVVsuJ+q68lxeLbM815OIsuws0YxlpNmcecoIDN8I
	 ml2gA97PemttNyhhkO8bSxEIQMCEW5mbZranFeiYPx9IxKR6IHHtIfCqiS0Lc0aD+S
	 S7qvV0qxj98Sg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 31037513E9;
	Tue,  8 Dec 2026 15:47:55 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Tue, 08 Dec 2026 16:47:51 +0100
Subject: [PATCH v2 2/4] dt-bindings: arm: rockchip: Add Mixtile Blade 3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-rk3588-mixtile-blade3-v2-2-be24817106e1@pardini.net>
References: <20261208-rk3588-mixtile-blade3-v2-0-be24817106e1@pardini.net>
In-Reply-To: <20261208-rk3588-mixtile-blade3-v2-0-be24817106e1@pardini.net>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=893; i=ricardo@pardini.net;
 h=from:subject:message-id;
 bh=Hvv9lSABZCIFfgXoC0ToKY/5u3EBmLqCY2xIrvvhDgM=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrGCao9OW4SX+nyq9XMd/1L18Hd7YENl+YB73da
 kbz7gTx68CJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaxgmqAAKCRA7Xj/jnsft
 6Xb9B/0VoqBfPYtBKgzjjwnmXunZ6IdQKX5q41L7glZufGiuQCmd3wL6G1DzDE7T6sTqWXAgfVA
 WrMwtksclZ9h5b/y5JDYXY4fltUZONs2MXby9A0PyQmgdu9zPEXT4dQfkhcnpXOROPRjQ1z/675
 G0zQPSPJpRF42nMkPlVUiqJdDs+FyKX3wLRkZqN55CwK7XSFeyw7xlEtNnTH4liV5jeiC1uDzJ0
 ieboipXcU5PzH7QT4lL6fTb1qho7yNr0nFi4mPCB7Ze7efdxl2gGoNmssmr/acM+SgaGJcHOru8
 HiwOm8192lLi7Jjgz9TIjqdmg9soEvnksGVdxerLBv5T8eNc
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

Add the compatible for the Mixtile Blade 3, a single board computer
based on the Rockchip RK3588 SoC.

Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 887b0ca640af..33e0ce08f1b9 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -893,6 +893,11 @@ properties:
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



