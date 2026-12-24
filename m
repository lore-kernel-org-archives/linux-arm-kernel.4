Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0E7606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 04:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wvM0IP6r;
	dkim=pass (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=PQI9dpSV;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=GLx+nPjj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Date:Content-Transfer-Encoding:Message-ID:Subject:Cc:To:From:References:
	In-Reply-To:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kUEBP2d95oA+SsPKrm6W4dsvw2lTF5+KVVwXfO4FJjo=; b=wvM0IP6r6anJDu
	eKuhAEGefR+wjOcAh6WEL3Df9OXwubIrU1/la3ScP+egmLAgkGcIYYCHN5FpGUEO5ojGOTgfM4zyB
	bKYHFW6zl4b89e0V9y98r2cqrXu/skFW94YOAjNP/fjvb2eW/eD6qR3iP37dEj+2PFcbxVpjqVYB8
	vvs1LFKPmTU536EU1OciH/jvSpNudNb6InLu/ZmiWDQa8EqJhWpx/Le0ZTAkT7wObkz6LO6vCJDgn
	xgIUKFyvvJLB0Fy5lW2VphD2TlDxGbK7dN0CUyAZ7geISYU/t5pNUZK6vC2XMXik5pTuFa6nwY4XY
	jyO8ZsrVCrxhZDcPJkPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaS5-0000000ESLI-2ciO;
	Thu, 24 Dec 2026 04:29:17 +0000
Received: from a11-30.smtp-out.amazonses.com ([54.240.11.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaRz-0000000ESGK-40yV;
	Thu, 24 Dec 2026 04:29:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1798086549;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=yY2WOLRFqz5ff3ZeioWS2VK2gjftTNb8w1nbPDowRlc=;
	b=PQI9dpSV3U9mDYKrZ8XB9430eTRmotLhAW7ja9k5FCOCFxj9S4DTGyAyAJdL0OfU
	MzYR2M8VmzV1B0xbnI3stoNOFiJenCsjOxnCE8z3WXm+QZN/vnpyMSDWvZ8jhJz8+ar
	pgx8FAbm4qIQzwiz/iugeaJ1TRu4aA5JhfN7GysA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798086549;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=yY2WOLRFqz5ff3ZeioWS2VK2gjftTNb8w1nbPDowRlc=;
	b=GLx+nPjj/DLDa4M8ZV8hp//pQ/c78QBcF4PYyTLA2w6SA0x+Zr0Y5vK09Eb2q9jo
	jS7Mu+QVoqO+2YVVSLnE3SKHMEQoLykPf013MvfsOAXhH7To/DBTtyTfmilzkk6TVOo
	QC5HXDYVaClQENvic2XuYVquEb5VKggZcHG89z48=
In-Reply-To: <010001a2a64e9441-0bd207ee-6d99-4bad-8090-9d66c85ca223-000000@email.amazonses.com>
References: <010001a2a64e9441-0bd207ee-6d99-4bad-8090-9d66c85ca223-000000@email.amazonses.com>
From: Arthur Saylor <me@asailor.org>
To: heiko@sntech.de, devicetree@vger.kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	shawn.lin@rock-chips.com, andrew@lunn.ch, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/3] dt-bindings: arm: rockchip: Add NLnet XiGuaPi V3
Message-ID: <010001a2a64f5e48-bb5cc635-f63d-4f02-805d-a47402fd5e82-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 24 Dec 2026 04:29:09 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.24-54.240.11.30
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_202912_074874_BB313594 
X-CRM114-Status: UNSURE (   4.34  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.0 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the compatible for the NLnet XiGuaPi V3, a board based on
the Rockchip RK3568.

Signed-off-by: Arthur Saylor <me@asailor.org>
---
diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml =
b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a24949b..623c821 100644
--- a/Documentation/devicetree/bindings/arm/r=
ockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -879,6 +879,11 @@ properties:
           - const: netxeon,r89
           - const: rockchip,rk3288
=20
+      - description: NLnet XiGuaPi=
 V3
+        items:
+          - const: nlnet,xiguapi-v3
+          - const: rockchip,rk3568
+
       - description: Onion Omega4 =
Evaluation board
         items:
           - const: onion,omega4-evb

