Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69598606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 21:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uk2JrhM3;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=gleNCOCh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lbh+7PtN/lq05UZn9XlSlwWSvgJPeCkUVXeCZoxcqXc=; b=uk2JrhM3X1JI6k
	iVRjDGUHY0O0PiQ0dEDztid/cREXFrLV1Hrqfr606ELgQHgS1JuaG4n/NbfFFBeswjhF0uEDOFKo3
	b8BapepkBEKl1x9n4fGvTvN8+XdtbvVOiNSBOXq5+ExIYylc4dqzfLqCVQbCD8dpNhCx3Rn06p4ls
	OiFcw9PMjhhLbrDoyyGqgCGhok4p4UOVGGXtWGnkfd0JHdGVH1+0Koox+2GKXRVQSFzIPSca+Hxd3
	9tI9a4GNdnPIz5ramwkr+PWOoDehfswEcW3Deh8dQRqbZV2hCXaFtBFqd2poW+X3O1U21UqWW8wrl
	eeY2Afz81ZbNBOwS8Ejg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDMq-00000008xKs-1YBS;
	Mon, 14 Dec 2026 21:13:56 +0000
Received: from mx3.molgen.mpg.de ([141.14.17.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDMn-00000008xKX-3DY0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 21:13:55 +0000
Received: from abreu (ip-095-090-243-030.vkd79.pools.vodafone-ip.de [95.90.243.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 8A7D44C5E4F564;
	Mon, 14 Dec 2026 22:12:54 +0100 (CET)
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
Subject: [PATCH v2 1/3] dt-bindings: watchdog: samsung-wdt: Add Exynos7885 compatible
Date: Mon, 14 Dec 2026 22:11:57 +0100
Message-ID: <20261214211201.1020786-4-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214211201.1020786-2-pmenzel@molgen.mpg.de>
References: <20261214211201.1020786-2-pmenzel@molgen.mpg.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1797282775; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=lbh+7PtN/lq05UZn9XlSlwWSvgJPeCkUVXeCZoxcqXc=; 
	b=gleNCOChw/m7UIQEv86Fj50gCUh0HjNIc5SilLAbI3IlEfDORiCklsmhu9xOfZyijMCtvPs/ZFc8
	WZ30X2nlcPY+ZaoJnL3gFKsoGM4gEKE9EZf0wdl6AyIJYVsfZlKV094+T9C8um7twa67a5ifQ4FYgK
	gChDceeRZe6lWGabSKhyEVKls470j7pKsxzKLQiPFXgZEzp+GICl7iSdT1t2swJsfp2KbTRevZ3Z1u
	Q6KZWMUQPVyIvljMSdSy4iqm2zQuz0Duhox5rswov5F41Fu2ZfRSJHN4a+ArgUHnlz64i0jz63qDHX
	pEw45Rw8bJfsAmQRB0SdxFaWn2DlFQTA==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_131353_954710_81829D54 
X-CRM114-Status: GOOD (  11.77  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the two watchdogs of the Exynos7885 SoC, WDT_CLUSTER0 at
0x10050000 and WDT_CLUSTER1 at 0x10060000. Each has a bus clock and a
separate source clock (OSCCLK) for the counter, and its reset is masked
through the PMU, with one bit per instance. So, like the Exynos850, it
needs samsung,syscon-phandle and samsung,cluster-index.

It is not compatible with samsung,exynos7-wdt, which has a single
watchdog, PMU bit 23 only and one clock.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Changes in v2:
    - Require samsung,cluster-index (0 or 1) instead of forbidding it: the
      SoC has a second watchdog (Sashiko).
    
    Prepared with Claude Code (claude-opus-5-5): vendor source lookup, the probe of the cluster 0 watchdog, the change, the commit message, the schema checks and the test runs on the SM-T510.

 .../devicetree/bindings/watchdog/samsung-wdt.yaml         | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
index 37d9fc9b68f47..bbffaa2bf011d 100644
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
@@ -52,14 +53,14 @@ properties:
     $ref: /schemas/types.yaml#/definitions/uint32
     enum: [0, 1, 2]
     description:
-      Index of CPU cluster on which watchdog is running (in case of Exynos850,
-      Exynos8855, Exynos990 or Google gs101).
+      Index of CPU cluster on which watchdog is running (in case of Exynos7885,
+      Exynos850, Exynos8855, Exynos990 or Google gs101).
 
   samsung,syscon-phandle:
     $ref: /schemas/types.yaml#/definitions/phandle
     description:
       Phandle to the PMU system controller node (in case of Exynos5250,
-      Exynos5420, Exynos5515, Exynos7, Exynos850, Exynos8855, Exynos990 and gs101).
+      Exynos5420, Exynos5515, Exynos7, Exynos7885, Exynos850, Exynos8855, Exynos990 and gs101).
 
 required:
   - compatible
@@ -76,6 +77,7 @@ allOf:
           contains:
             enum:
               - google,gs101-wdt
+              - samsung,exynos7885-wdt
               - samsung,exynos850-wdt
               - samsung,exynos8855-wdt
               - samsung,exynosautov9-wdt
-- 
2.54.0


