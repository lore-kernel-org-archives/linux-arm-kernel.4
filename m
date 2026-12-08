Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39359606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 07:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HYovkIv2;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=jTdErArZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=a8mx/TxkmZEJ0Kb3rVUA0irk3SwyAc74SKODeJsAfoA=; b=HYovkIv203/efq
	ER+wPY0J3J9NhlQ7HECdTlm0E1Q3GGMcwxb7BYtede/xmeFY27wrvspurJt821qlfdjkkqPwzcELo
	rXe59B6ed1FufusYOZkVUPCfXTImK+m+KWkjPELvB9HLWLQIkX08b9ptyXsxPMx40q28DgSJUCNQF
	gBaiEF25bK+N8xNLRq+eOOWBHHqRrpXU0fHf79jQ5ZYt7o+HOyMSreKoisZXRgqlQ26EFYMJIBsaM
	R2I5HlqGFv/eQtAYbZhKTdU4P6rWX/zGgMhaCG7BToPfKga3V3O3jpMuVqyOau4HqVwxGfWeMNv42
	21rBwJrWe4q1q82jaq1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapgE-00000008Ohw-0bdG;
	Tue, 08 Dec 2026 07:32:06 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapg9-00000008Oh6-3SNs
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 07:32:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=a8mx/TxkmZEJ0Kb3rVUA0irk3SwyAc74SKODeJsAfoA=; b=jTdErArZ+sSNfUZmPch2Av4WQV
	XTFPke2UJ6AvBe7jeteJJ5QJGzjRLbOifff3pN2IhuF/z6Tbki2Su+sGS1bO/OFrHVkHNZ2gYvS++
	A0TJczyPyfF5uIiLFgsbZNlfD+OzDJAOsBNXIVi6Kv7Unpk4Oh6g2q/J6YjPkZolthMEFP+Z5SBhz
	NbRtkGf3dVwLb0iwzCjYjdGhQU4WZmejaZnvJOhHpemKnlIFBeAKkOzudHJUmhQZEt/8kSd2saxhB
	uYmTu6ipukbHMz+qZkHpgqjeTTexRU2+8VsmEu5isnhqC167z57verGSM/n5K4Sex/X+7GtbshNsa
	PNHZxMQw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xapg7-0061rC-38;
	Tue, 08 Dec 2026 07:32:00 +0000
From: Emfox Zhou <emfox@debian.org>
To: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	arnd@arndb.de,
	daniel@thingy.jp,
	romain.perier@gmail.com
Subject: [PATCH 1/4] dt-bindings: vendor-prefixes: add FFalcon Technology
Date: Tue,  8 Dec 2026 15:31:41 +0800
Message-ID: <20261208073144.2257688-2-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208073144.2257688-1-emfox@debian.org>
References: <20261208073144.2257688-1-emfox@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_233201_876658_3337445D 
X-CRM114-Status: UNSURE (   7.69  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f9..aad42b2e9 100644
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

