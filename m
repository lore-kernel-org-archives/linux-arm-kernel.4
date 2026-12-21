Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C7460795B2
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 18:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rKF32V2c;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=WiwOr1dA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dW1a/Di9xi3aX2EcS3ASG7TB8B4DZ7eM80Im+Dr9VII=; b=rKF32V2c419PcA
	OCSooKA4xg+xJnXPbRmrMvpRIa2NTFOCofb1PCLmQKRAr4ixVGTVWJpCWJy5N/PdJXBWHnAKXcJsG
	B/rJrtW4G5GTkSN0RpAWaNBTHmtAV8R2iC8quPk1Ys8aT73zsHwYdQWEO46d73ddeZOuoitATi3Aa
	jL+k0M1rwnWhL++iwnR3+QY+sGd8Y+/09C5ssLAiaO/CLL9iLa6jG73PV/XoYeTNDXb/5kamjnq/s
	/7TTrKLfy0JYjjtnLFWuBUpM2dVWy3xX1SqyiZxglrUrF4uT8sllOjq5toMH7M+NKdluX2Oz4+kCI
	Nr9QsGKKD+gmZMH47qAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhgr-00000008seg-3TR3;
	Mon, 21 Dec 2026 18:00:53 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhgl-00000008sbq-3rXE
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 18:00:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=dW1a/Di9xi3aX2EcS3ASG7TB8B4DZ7eM80Im+Dr9VII=; b=WiwOr1dAuwDwgm/fBUNsQ1f90B
	mfFnIgtsel33T9OuYxxwHsL3vStA2EQ9y8mn7eZtjOTE7zbSAAUVk3c/TSOuyD5zfuRjXSV7Yxk7I
	mzGggvdYBFdfrzMT36ezRyaRy2mPTNzlddBuCAVr3KaT1sOBzjyuEEAzb9YzXhlxL77bALrAlVQuB
	cp8HMmBhlNi2VIv/kzDwmtlzFpzi4O3Afq/XDgDuM04j97THID/gjp+D98aug1SVX/ABzdecBxwxj
	4P1KcmKbkOaFkRiFTBFiGtYOpJgsnttTnfeY2NSFwc+yxwgnPqpCzzxTFCjRDLQx6LGvNsaMcOrF1
	AqyQED9A==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xfhgh-000uWL-1V;
	Mon, 21 Dec 2026 18:00:43 +0000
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
Subject: [PATCH v3 1/4] dt-bindings: vendor-prefixes: add FFalcon Technology
Date: Tue, 22 Dec 2026 01:59:39 +0800
Message-ID: <20261221175942.4-2-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221175942.4-1-emfox@debian.org>
References: <20261221175942.4-1-emfox@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_100047_966118_577CB67D 
X-CRM114-Status: UNSURE (   8.39  )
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

