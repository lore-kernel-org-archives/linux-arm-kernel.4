Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF2C606A6AA
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 15:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5Dzt61Ux;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=nyl.ro header.i=@nyl.ro header.a=rsa-sha256 header.s=default header.b=tPNJL6z9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gKmsRkTnkulJ9u2Vvqx1nPAFcTZ5fIXRkygF3sjtAfg=; b=5Dzt61UxHTueaM
	Vb02+eCLO79yDG5ei/DDtFzu7iOzdGVuglCXKed0PTBj/sqvlEGfgq3sOGv/GvwgPEFc8aOv+rmHh
	CxZjs8aomoDdE0ba8doADFucjie7UUbMilcEgfdLnGdhN4RBJ8bFuied+BWF8pVbTBRjlsYArsK2Z
	7yBshXNpTokjYVt7ouiBEe9SGFxVS/FL5aIjwkjvKtvCpGk2HVO1ScoEOHhbdqv2aY+FWdy0idFX1
	AsNNxtx2W3xYnc7v8eWpHY2xWkEBioPgl6wXRLCZ8USRZmBch2FkkiA8XnL80zcPPAqpZySyUPbE0
	aaC3jSe6TaOwT+2Wa94g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkPe-0000000FKTC-1gcO;
	Thu, 24 Dec 2026 15:07:26 +0000
Received: from nyl.ro ([81.180.250.69])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkPc-0000000FKS0-2BTw
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 15:07:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nyl.ro;
	s=default; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=gKmsRkTnkulJ9u2Vvqx1nPAFcTZ5fIXRkygF3sjtAfg=; b=tPNJL6z9zIlsFXoUA7hJ5+C7ym
	J6e026/jjHwCU8kjYpQp51wITmdBh1G+0Uh7mIEOYJVa5HSnXdP2o6fPEaeX7pD8SdeZ34P6x9kHr
	H00QuZ6iU5HmTOP2+Iy8en/7j3/9xA5LCP/YP6K08nepO0OJt9mkupxUCN5RPA/oRwijV+foreyzU
	y7Ymp2puNsFHiCvjckdZW3hWU5OfzZoNPKQzJlV3XHBv/Gch4TGUiI2OvPcl6gIEyK0qNPyb+uE/1
	7wpaeQnD3w9gueavfnN3OHXITKwF6I28fVQyfQlKQhyoLnrtEdUJ/pZWjfjzyB5F0Bwn7PlJHii9V
	d/HAJI5Q==;
Received: from [82.76.49.101] (port=54990 helo=arch-legion)
	by srv.nyl.ro with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <me@nyl.ro>)
	id 1xgkPb-0000000C5PV-4Ap1;
	Thu, 24 Dec 2026 17:07:22 +0200
From: Nitescu Ion Laurentiu <me@nyl.ro>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Tomasz Figa <tomasz.figa@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nitescu Ion Laurentiu <me@nyl.ro>
Subject: [PATCH 1/6] dt-bindings: arm: samsung: add Exynos2400 and Galaxy S24 (e1s)
Date: Thu, 24 Dec 2026 17:06:46 +0200
Message-ID: <949198be008452dfc94595f9cbbf461a6dedd9b5.1798121855.git.me@nyl.ro>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798121855.git.me@nyl.ro>
References: <cover.1798121855.git.me@nyl.ro>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - srv.nyl.ro
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - nyl.ro
X-Get-Message-Sender-Via: srv.nyl.ro: authenticated_id: me@nyl.ro
X-Authenticated-Sender: srv.nyl.ro: me@nyl.ro
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_070724_730624_6D119889 
X-CRM114-Status: UNSURE (   3.50  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the Samsung Exynos2400 SoC and the Galaxy S24 (SM-S921B, e1s)
board compatible strings.

Signed-off-by: Nitescu Ion Laurentiu <me@nyl.ro>
---
 .../devicetree/bindings/arm/samsung/samsung-boards.yaml     | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml b/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
index 40ccfa7fa0ba..88b7507c01cb 100644
--- a/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
+++ b/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
@@ -45,6 +45,12 @@ properties:
               - samsung,g0s                     # Samsung Galaxy S22+ (SM-S906B)
           - const: samsung,exynos2200
 
+      - description: Exynos2400 based boards
+        items:
+          - enum:
+              - samsung,e1s                     # Samsung Galaxy S24 (SM-S921B)
+          - const: samsung,exynos2400
+
       - description: Exynos3250 based boards
         items:
           - enum:
-- 
2.56.1


