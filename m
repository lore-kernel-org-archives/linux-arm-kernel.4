Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B39F606A339
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LGZpkC1d;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=RO64ltba
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dW1a/Di9xi3aX2EcS3ASG7TB8B4DZ7eM80Im+Dr9VII=; b=LGZpkC1dD5w9vX
	Ewv3jV6Aw4W/65pxYIMMYWcuNryr580hahEMmXNXc7Odf2BDdxeZoPvPJhTde6nfNe58GtYagr//x
	7P0jgg15gZBSZn+3ZnKDSuKTLR8ngmUzAyDmz7ODCSHFUuQWFqWiBgXeCTIB6ho0LQSwZDnxa/MqZ
	MGJwwBApLE9/FDv7zkArbO9o8ttJ7Y4Hqj3Jt54bhPhyOBBuXre+s+FApNwjr9Vx1t9PkzvPbkdr1
	iodKDjd8MQMaiRan2atbUP7kRucMVJsTSAG1uA6EDQbeA3adbk6csYAhFvn+gYHge2SZU0+J3OClP
	Ey85BepW417FbpklU68A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdbN-0000000F6Hp-1D4v;
	Thu, 10 Dec 2026 12:50:25 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdbJ-0000000F6FE-2txl
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:50:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=dW1a/Di9xi3aX2EcS3ASG7TB8B4DZ7eM80Im+Dr9VII=; b=RO64ltbaFmjinR1QWbs+TmhM0h
	YMCA5ZhZqeyoabJSSSj/SRoRRh5VAGgnjk08iyYx1Ug8pR/J7vG4YQ0Fd5J7sR2QFofJywYYbOd7h
	5MvC1haLjIQc0wNz6qGq+A4tyn31QMV1at6jRPuS+jVhiFz6JCkndPbuF7DZsav5H7pf+kfZS0+tW
	AeuQhzKRp5z+riF37MMabekv1Qesdmj6hkahlXNd3KXSRc5L8PYrqcn2MQQ34vuggCX9KWVKkda8z
	ytRYVkJSqKvXQtljHCjI0g3fjeocdnMtEcAswlxIfYpZaKN4/bQS5s1vyIPtvgTgNCWZnzWfCxjDS
	RbVk3zEg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbdbF-000Xcc-07;
	Thu, 10 Dec 2026 12:50:17 +0000
From: Emfox Zhou <emfox@debian.org>
To: Daniel Palmer <daniel@thingy.jp>
Cc: Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH 1/4] dt-bindings: vendor-prefixes: add FFalcon Technology
Date: Thu, 10 Dec 2026 20:49:57 +0800
Message-ID: <20261210125000.7-2-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210125000.7-1-emfox@debian.org>
References: <20261210125000.7-1-emfox@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_045021_729031_8426CF2D 
X-CRM114-Status: UNSURE (   8.24  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FFalcon Technology is the company behind the FFALCON televisions, which
are sold as TCL FFALCON. TCL is its largest shareholder but it is a
separate company, and the "tcl" prefix is already taken by Toby
Churchill Ltd.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..aad42b2e93f3 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -610,6 +610,8 @@ patternProperties:
     description: Shenzhen Feixin Photoelectic Co., Ltd
   "^feiyang,.*":
     description: Shenzhen Fly Young Technology Co.,LTD.
+  "^ffalcon,.*":
+    description: FFalcon Technology
   "^fii,.*":
     description: Foxconn Industrial Internet
   "^firefly,.*":

