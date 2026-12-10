Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 681B4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qMVKQKdL;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=qEkkfz7+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EoGfr8vzbC0Ltjz5Sm27X+cqZogt4o4TcAtmWue5iVU=; b=qMVKQKdLSMGQ1m
	F+KwZOnfnkhNGhYxltkk0hVgF7aj5tWnvWGwUhGvenDukWaEyD/uJeaiP3ZuEQloMb+S16x/YAYep
	Bi/sVmVpkRXAzHPKHMJjcwfCNm5Rr34Qdt9gduaUbOOABHZ2Okv6R5Iql3s5IEO5jlY0hcCwkP+cL
	biHOMC7xdqz8TNHidwvjOzITncCl65ihpnj0QiEJ630u0BumQpgqHqANWX4Vg+bZ3QxE1zXvZzC4s
	3asEaJem9cIQedLItfI+L6tRchHjgLG0QCAql8ZuZFdKnJLbTCA/7Iy+ZWSfhJNu4YD/zpHIMo4QA
	6L7fPlIxkRTM3vnIpz6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdbV-0000000F6Mm-1t7m;
	Thu, 10 Dec 2026 12:50:33 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdbS-0000000F6Ka-0yXk
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:50:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=EoGfr8vzbC0Ltjz5Sm27X+cqZogt4o4TcAtmWue5iVU=; b=qEkkfz7+RWSDXGGq+J8yTWs+4Q
	5nJjkDGl4xI1s45OT541oR9cDI6CXPAogyCv8aE/xYkenq9upi/h5tssTgaY9K60h9L4hlZ7yH4u7
	cdyI0KcgdkMNqQJg5Qzlg5XyUYDoEWYbsZ3CFWiVPbGKCbmEb5bNYpClrYVXXml5XvnwvSTGi7Y/p
	BSHGwoKR4elFR/3BsUxnxGnYFy36BLmAB3sgDrdKbiKXjmIzdS3E1FQg++SIda3Efd4eaPP9u54V4
	cBF0Z1fBWgFTuEddWwsbRg/ZKLRXi6jOni2UDa2D7zMi4Ne9mXvsNtBnZhBkGa6cWVG29YPK9vGnZ
	VIakwOug==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbdbN-000Xcv-1z;
	Thu, 10 Dec 2026 12:50:26 +0000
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
Subject: [PATCH 2/4] dt-bindings: arm: mstar: add the M7642 and the FFALCON
Date: Thu, 10 Dec 2026 20:49:58 +0800
Message-ID: <20261210125000.7-3-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210125000.7-1-emfox@debian.org>
References: <20261210125000.7-1-emfox@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_045030_288544_DA521F9B 
X-CRM114-Status: UNSURE (   7.84  )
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

The m7642 is a TV SoC that MediaTek markets as the MT9652. The 65S535D
Pro is a 65 inch 4K television from FFALCON, the TCL FFALCON brand.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 Documentation/devicetree/bindings/arm/mstar/mstar.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mstar/mstar.yaml b/Documentation/devicetree/bindings/arm/mstar/mstar.yaml
index 937059fcc7b3..d9ec936ec66b 100644
--- a/Documentation/devicetree/bindings/arm/mstar/mstar.yaml
+++ b/Documentation/devicetree/bindings/arm/mstar/mstar.yaml
@@ -37,6 +37,12 @@ properties:
               - thingyjp,breadbee # thingy.jp BreadBee
           - const: mstar,infinity3
 
+      - description: m7642 boards (MediaTek MT9652)
+        items:
+          - enum:
+              - ffalcon,65s535d-pro # FFALCON 65S535D Pro
+          - const: mstar,m7642
+
       - description: mercury5 boards
         items:
           - enum:

