Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E532C606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 17:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uJQdo1F2;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=OMORHVCc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jHLJ94+wdOJuf4CyuB1QsdVOon0R8YvT4vSV/buQxdk=; b=uJQdo1F2iO+tX8
	fFoiTyg+Zxzj4tPtEWe6kjN/Yxa/pxsFqHl4yaJveqDYuKaajAsABEPp0nOE/Popc2WPlp6uf+9bw
	oZ7W5tLt0l9AiDcCdRtBgB9uXSIYAwxGFapZtXgPV4uIxr4pzQdd/5/hpxIz7cLGDcSiTK1J3nHUw
	omxhAJNIw0OQ0aE7l3B7Dh5M2BO3wDk1zV1OSMap2TJ/ZS0MR13wXhKE9erqmo0qYlUfHZUvtmDXs
	QuYKDTNu6dZuSLWPH6ocV3zt2ISJ/8hitHctXt6y2ZFKLiLDvgLVsCaoLRIpBq4fLINdZtgHnYejb
	sA7DMMIij7+s2e+dFbEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXQ7-000000016FI-3WDF;
	Fri, 04 Dec 2026 17:50:10 +0000
Received: from mx3.molgen.mpg.de ([141.14.17.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXPt-000000016BM-2OoQ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:50:06 +0000
Received: from abreu (ip-095-090-245-113.vkd79.pools.vodafone-ip.de [95.90.245.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 733864C0011D99;
	Fri, 04 Dec 2026 18:48:30 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	David Virag <virag.david003@gmail.com>,
	Umer Uddin <umer.uddin@mentallysanemainliners.org>,
	linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: watchdog: samsung-wdt: Add Exynos7885 compatible
Date: Fri,  4 Dec 2026 18:48:10 +0100
Message-ID: <20261204174814.453359-2-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
References: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1796406512; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=jHLJ94+wdOJuf4CyuB1QsdVOon0R8YvT4vSV/buQxdk=; 
	b=OMORHVCcvA+pe6D2K3fQulohv9swTkUsgGby+GB5sNmxEtPVv3xO4hbCuzKANadN0FdTdrKLM5cv
	1TdS7ZKvO1fY1LPY6wSUbMyc/1k9ju/Ag9T/650LfT/C+MyfqwW8mrP+u4CDXpxuVV99+4vp9gO1mS
	Q1V6cSBqazG9CxBtAiOWdP0ahuG4nS23tUnqFM+Ly3NlZns8EUkPnDwLhhX9LOHXyGu3GFvXcbQDDV
	HhwiBEgoKMIOMWrju3IuoeyEJvULnjnebvBqm5bCaJkdOfanireik4vorlgE13chH77/cCFSw9LvLc
	/VWplB6XFbrOPah0+ZV+ZTawbG18YlxA==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_095000_900592_6589716C 
X-CRM114-Status: GOOD (  12.10  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the watchdog of the Exynos7885 SoC. It has a bus clock and a
separate source clock (OSCCLK) for the counter, and there is a single
instance, whose reset is masked through the PMU. So, like the
Exynos5515, it needs samsung,syscon-phandle but no samsung,cluster-index.

It is not compatible with samsung,exynos7-wdt: the PMU bits differ (24
instead of 23), and it has the second clock.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Prepared with Claude Code (claude-opus-5-5): vendor source lookup, the change, the commit message, the schema checks and the test runs on the SM-T510.

 Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
index 37d9fc9b68f47..15314824c0703 100644
--- a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
@@ -24,6 +24,7 @@ properties:
           - samsung,exynos5420-wdt                # for Exynos5420
           - samsung,exynos5515-wdt
           - samsung,exynos7-wdt                   # for Exynos7
+          - samsung,exynos7885-wdt
           - samsung,exynos850-wdt                 # for Exynos850
           - samsung,exynos8855-wdt
           - samsung,exynos990-wdt                 # for Exynos990
@@ -59,7 +60,7 @@ properties:
     $ref: /schemas/types.yaml#/definitions/phandle
     description:
       Phandle to the PMU system controller node (in case of Exynos5250,
-      Exynos5420, Exynos5515, Exynos7, Exynos850, Exynos8855, Exynos990 and gs101).
+      Exynos5420, Exynos5515, Exynos7, Exynos7885, Exynos850, Exynos8855, Exynos990 and gs101).
 
 required:
   - compatible
@@ -102,6 +103,7 @@ allOf:
           contains:
             enum:
               - samsung,exynos5515-wdt
+              - samsung,exynos7885-wdt
     then:
       properties:
         clocks:
-- 
2.54.0


