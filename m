Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDF3606A327
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y9YcW/AL;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=Y9Rfa7mE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SMzguQ+fo6cTy6Yv3khhft29+3Y5rryBlXhatTWZ52I=; b=y9YcW/ALw054Pz
	rysaff9OnRzuqez3p6htp5/0+2+SAkEmlGZwR/cFfW7U2uXKesPReZwS0z+Ilr6hZwPwS+n+Y9i7q
	ZPDJoKW+TZnl4+01t1FLn2vzINPOeHg02Z4sCvCOVtvjpYLxZdwpeERZ5zyLxpH0Jq58XZYBkVD7X
	FZf5O3e3zhBOSy+T0197MM41TvcjeBQ34yWRFk19k2zLtjQMNKE62m/Uhq88agZsuSXpiuzjehP0y
	/S3B8BYi/n14lcxLflaeqmAMxifrTJVA/a6nhHXXbVmOcu/eTK8WRai+xxzV42l4pYrkE3IkDNwOO
	NWuBZzqcsLf5zfLj0oGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4HT-00000001Qon-0fdv;
	Fri, 11 Dec 2026 17:19:39 +0000
Received: from mail11.truemail.it ([217.194.8.81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4HG-00000001Qf7-2fPA
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:19:29 +0000
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 0D999234D4;
	Fri, 11 Dec 2026 18:19:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009562;
	bh=SMzguQ+fo6cTy6Yv3khhft29+3Y5rryBlXhatTWZ52I=; h=From:To:Subject;
	b=Y9Rfa7mE9V9k7PoXxox/eil7G/nOBk777qrzK0VvGRjowkvSqs5VhTIfnMKJYbEUC
	 2WDS9T3iDonwRgvOyavXIYy6JVswaHQsH4an3GtlF5D3X7lHF+OkctGzDpTY47NTzL
	 lKCLuQGYMIwONocYNpmO/ElS+QaeK/J4R0tWuZ3L/2oTUNpy1rHjmwQaiitNJ7/OG2
	 tXOQFyA8dBNjcDNgdxYdXfI+FZYx/bI4fhyw0y42OrA1VjjCmDnSVOMfpno5AUB/oW
	 cdwjZBFlwlVtICTQbtU4wG/Paz8BINxK+gkR7N+cv6NHgLmyFtk/1NcrF+V+2FEcQi
	 m7Rjebio3NtEw==
From: Francesco Dolcini <francesco@dolcini.it>
To: Nishanth Menon <nm@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tero Kristo <kristo@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Francesco Dolcini <francesco.dolcini@toradex.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 8/8] arm64: dts: ti: k3-am62p-verdin: Add SODIMM_202 gpio-line-name
Date: Fri, 11 Dec 2026 18:17:43 +0100
Message-ID: <20261211171745.213077-9-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211171745.213077-1-francesco@dolcini.it>
References: <20261211171745.213077-1-francesco@dolcini.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_091926_846066_22C45693 
X-CRM114-Status: UNSURE (   9.20  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Francesco Dolcini <francesco.dolcini@toradex.com>

Add SODIMM_202 gpio-line-name (Verdin SPI_1_CS), the name the Verdin
iMX8M Plus and iMX95 already use for it.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi b/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi
index 10e1227ff873..9a22e47394f9 100644
--- a/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62p-verdin.dtsi
@@ -914,7 +914,7 @@ &main_gpio0 {
 		"SODIMM_58",
 		"SODIMM_60",
 		"SODIMM_62",
-		"",
+		"SODIMM_202",
 		"",
 		"",
 		"", /* 10 */
-- 
2.47.3


