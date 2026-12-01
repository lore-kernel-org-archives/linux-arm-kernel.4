Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36FD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 13:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q0/vGwqx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ApYIXSvR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5hF9sL4TfezINr/4ryU3/crnrVlHg5NRa8ERB8ziUjw=; b=Q0/vGwqxfvAkaf9fZe9qnt6noz
	aZn9cnB8v5nPotYoQenJAdpAUD1Tn7Xj9i49em2CQcOlR6W5TKTzQ9MuzJLEdQhbIh98Re9VYl2LR
	qMYJRi33Ijn7X+5J9hCbRIUh9eH+n3dFn6A7W/svG1JWWVNyVq7WBam+CvBbHQVsVuVeJ0GTGfxNf
	68AwEwYY+llkNrW9CD+20/HBXzAjQ77fzcIYQPz3nNakiTiDeoIXRbqsEY+92h3qMR9UBPAFRVymy
	kcZR2cqzhpEZPcn1wJpwxAip82g+HEpzz/bNx9py/xH/AqWdvamh9AuOH5lbj1JMDvX9NtLxddfSI
	evVZXB6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNlq-00000008DfB-1xSD;
	Tue, 01 Dec 2026 13:19:46 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNlp-00000008Df1-0U9Q;
	Tue, 01 Dec 2026 13:19:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 939244095C;
	Tue,  1 Dec 2026 13:19:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796131184;
	b=QI0iIBmuHosur7iaeRpSVLvdRCdE5wF2m6KQQVAUfs9N6yrbMdnhLdAQ9D2VWx2uYam0
	 XNNvVqxhsH2q9QTEqefeJSBf9YMmcCIUhUnJ9tTEQUxyTrH6QZhHgX/7W+O/tw+v48NAy
	 dY7dvkKKpI1u8zpIwCdqZla8Zi2bu1Ss1zsNEawCmQZWMmcrtoqFjEEmI1lgZwXIIfm4t
	 wcUM+qBJXGMj3x/MogzmOJB7D1bxbEi/wEZTLXiLsMxeydiYvCjvUv++5KhoCo1+siPWn
	 6Ym3KCwwXce4SaJ0GymfgxWFz5PQKMbbscxvDotJ17EiSljLWyH8wYlMQyc6rHIgQmA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796131184;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5hF9sL4TfezINr/4ryU3/crnrVlHg5NRa8ERB8ziUjw=;
	b=rEwqmmMPPw9ctzn4855ttQfg7m+USvHEvWGaWtgGAn3v51Tvi+cP9HQXXzwGDmC101xH
	 6i71KL/cXV8Kngk3kWVfS1hv+n21Ly5cGFg1WK/c42pzywOKHgycopEEjsWaZU0pjD6Bj
	 23B7B3DMIwfse/1EzbSKcutqGGUxBxEMubWKkL98N+XTltuO/dHMbMHPScML15SRPnA+i
	 /yNQO2bHMeWAwCvjP8jeREKf/1w2Sf9uK9Es60X4zyl3HXVlAkNIy+JJu9hS6YYoVDeeJ
	 X0cAl+TlHDwkWFEdP+p4TQ9S1Q/z3IPzB5uLN8dtiU3Bjw5equGghjj/7iI0HNE01Rw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0B1901F0089C;
	Tue,  1 Dec 2026 13:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131184;
	bh=5hF9sL4TfezINr/4ryU3/crnrVlHg5NRa8ERB8ziUjw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ApYIXSvRITyVjcQboaxFz+Tz79y0xdBaJok1ExXd3JXj8yy7AjMPoxRd9mS8K8QX0
	 Mm/Lqqos3excz1CtQ7XSoMMZLJbOp4DcrcB/LtJn7nh5RMo5VRQTZHn5Ic5dqzqB3A
	 DbCyxZkvlb13FiLRJ6bgPHupYPagnk1OxVOSxsaaCz7S/PNYYE4gZebazgY11XJMm5
	 A8trgoe0dxJEjDF/hqm8WRNqf/6qW9nflqYyYhQ1/AjHqrMMEF4T8ySMWPf/wPNI28
	 FCCiZmWkl0kefsmBNLLXhtju7u5tJZoo3e6gvo2bi9mg7/g8bdqEcqs27NuIyRulWk
	 VVGJfXslJipxA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 876A84EDCD;
	Tue,  1 Dec 2026 13:19:36 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Tue, 01 Dec 2026 14:18:54 +0100
Subject: [PATCH 1/2] dt-bindings: arm: rockchip: Add Seeed Studio
 reComputer RK3576 Dev Kit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-rk3576-recomputer-devkit-v1-1-afd8fb9d7d4d@pardini.net>
References: <20261201-rk3576-recomputer-devkit-v1-0-afd8fb9d7d4d@pardini.net>
In-Reply-To: <20261201-rk3576-recomputer-devkit-v1-0-afd8fb9d7d4d@pardini.net>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Zhangqun Ming <north_sea@qq.com>, Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1003;
 i=ricardo@pardini.net; h=from:subject:message-id;
 bh=cFgv5d2r8WC1J0/sB1273VvTgO3lOmzQAs1/bhhbRdw=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrDslnUWTEJptL+bm4cMCDSzAhW+HbxSFuHnXVy
 CD3FlsWO6qJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaw7JZwAKCRA7Xj/jnsft
 6T+4CACGTZnDsqoYwUqR+qHqq4la2xPZRLsE0wGqdq9wVQz+T1bLhS7TkLs5WkEA0mneK549s2k
 oIRiZWSKvJm5vNksT2IuF8qwiZRq8Cf8rHhTnnF6g8KJZ2f1LADX2jKehM6WNtWiS3wtnKyRko9
 gKgvRUoz2N0akeV0AkkVNYuPf7yHI1Z4P+BUjLsEOHS/3HBGnAJVgUiHuqdJo2BQMBmKGTGzCDN
 W/olxCbeDSbwDBBIgqQ+wB2eP/lII/SgKf0jVjDLtkjPgCU9E2A0cKrSalIKvrujojoz8BTIZps
 u/S1KrstX7VK/Ea731nGg4O1NA6KT4MDfGWyDUYisBO9YO08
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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



