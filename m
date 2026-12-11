Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9915606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xG0fsZjq;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=ZkhjXtYD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3Ep7+nbcCioROLSuATvBWtgxaMYDeWMfnb7h63WfeHU=; b=xG0fsZjqqtC3mi
	KMt2IhccHlJPVdCSX0R6F1nKWPj0TLaWtprV2dixwbES9spoesoceWItDjYCnq9k49WZzvia/0a5c
	yK8aEJKvyKV5Z9ZdeErkWMf4PI2XPpOykWmbTyKJpceOJKRSJ5YrDGlKR9oAQnTsk7ds8VnDfSpWf
	KwE+zAIfYKqzEzWAJqk6BJW0qAfR6scX0/tHZ5WSA1YW7Yd25jYcYrp3Ueww90gBMC2GtW5L4LS1r
	jcmVccLqT3S9WL4xiZIMX6NDU/obdTSIKapNsFSLBWMI8YYqxrt6/snys79dvaESdsW5lt5Edmo/+
	/R7DAF6dKcXs626Jxr4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4HS-00000001QnW-2IVY;
	Fri, 11 Dec 2026 17:19:38 +0000
Received: from mail11.truemail.it ([2001:4b7e:0:8::81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4HG-00000001Qez-1XTb
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:19:28 +0000
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id BBBEB234CE;
	Fri, 11 Dec 2026 18:19:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009560;
	bh=3Ep7+nbcCioROLSuATvBWtgxaMYDeWMfnb7h63WfeHU=; h=From:To:Subject;
	b=ZkhjXtYDgB7Odq6gd9N5oH0VXrQZMkkD0QdvcILwcBWl2fK7+qytSyGFW94D73uLJ
	 pKl5rkyvHm3EmIFyVJB9fIEr+bprMMRcXOfO5JnuWJ7LLoMfMiA/w6W8sPJXJIRKGI
	 EROQSP9zG5MrbTY5OD/gkyB7UJCAwVDEvGJkNcfI4cztNOwc7bMHOrdnEtmb4c4RWb
	 nHJr/jhbOCY0QRzyJ65ZYIlEqr8LTdXvuAyIlFvYxt5+BrOuw7e13gxfAb2KhcKzha
	 WDgIsGvUjFdIzngR2LFWghccETGhujba72opx/FNeLM/pdKvEjDGCpwLx7bVYqyEFv
	 ymwRQemc+bvng==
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
Subject: [PATCH v1 5/8] arm64: dts: ti: k3-am62/am62p-verdin-ivy: Drop unused mux.h include
Date: Fri, 11 Dec 2026 18:17:40 +0100
Message-ID: <20261211171745.213077-6-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211171745.213077-1-francesco@dolcini.it>
References: <20261211171745.213077-1-francesco@dolcini.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_091926_570790_B7DF1A95 
X-CRM114-Status: UNSURE (   8.05  )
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

None of the Ivy carrier files uses the MUX_IDLE_* constants from
dt-bindings/mux/mux.h.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/ti/k3-am62-verdin-ivy.dtsi  | 1 -
 arch/arm64/boot/dts/ti/k3-am62p-verdin-ivy.dtsi | 1 -
 2 files changed, 2 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-am62-verdin-ivy.dtsi b/arch/arm64/boot/dts/ti/k3-am62-verdin-ivy.dtsi
index 1995b69a63d5..93a7e87d4da8 100644
--- a/arch/arm64/boot/dts/ti/k3-am62-verdin-ivy.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62-verdin-ivy.dtsi
@@ -8,7 +8,6 @@
  * https://www.toradex.com/products/carrier-board/ivy-carrier-board
  */
 
-#include <dt-bindings/mux/mux.h>
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/net/ti-dp83867.h>
 
diff --git a/arch/arm64/boot/dts/ti/k3-am62p-verdin-ivy.dtsi b/arch/arm64/boot/dts/ti/k3-am62p-verdin-ivy.dtsi
index 04f13edcb166..3c7901189637 100644
--- a/arch/arm64/boot/dts/ti/k3-am62p-verdin-ivy.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62p-verdin-ivy.dtsi
@@ -8,7 +8,6 @@
  * https://www.toradex.com/products/carrier-board/ivy-carrier-board
  */
 
-#include <dt-bindings/mux/mux.h>
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/net/ti-dp83867.h>
 
-- 
2.47.3


