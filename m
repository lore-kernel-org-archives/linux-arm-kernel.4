Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D33606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 19:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NyB9Rft6;
	dkim=pass (2048-bit key, unprotected) header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=SVsnfyEd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HRYOEHOaYizGMfSvCu3P679WefoiPIA1MdL7d0o6LuQ=; b=NyB9Rft6kxCAGw
	HgcADEiPoPuEo4r6vxkS99z6PTsuAmibl2QACDDg6ZtGNMQfL2RS3FjVDLs1Eo8dZNLP+xTaeXdbb
	fsmVNZoa0XETkKmIpFGF5eOE89KTW5RNTXL1M+wyzELSnXZKPoAT1ho+jz9T1vsL79nJ/Rba5XC2D
	r6PjoUpYnYyn0ac634SZV+gimFgcO3vGsSWRX38thDP7jNR80R66LxtcRpaKF3q8fECAuV60AQJb6
	yyf7ADCRCljZ10i0FcqFXkSM44d84AAetL9NSxc3GzwQUfSpH0g4xOxIkLqtDnVRYgLeflGCir3ej
	5bitxWC9HxpGlb/f7xow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5tg-0000000BP9G-35cy;
	Tue, 22 Dec 2026 19:51:44 +0000
Received: from out-135.mta1.migadu.com ([2001:41d0:203:375::87] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5tY-0000000BP5P-2PZJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 19:51:37 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=lNWyqc/obH2+LKKBF877ZlsV0bIl1NnhpZQdKSaFoiE=;
 c=simple/simple; d=daika.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797969094; v=1; x=1798573894;
 b=SVsnfyEdmWGnvjvo9RMmIVXaXORX+ewYr0i1Oy9QikvUF4ysuq/sQB203TV5LnMETya4z6pN
 BVZx6PFzR9NewLOZJxUZhm4yGkGn/IAh7SuNLrTvgeoHBZF+8eIkEydhjWjG2s411his1dx62Kf
 JGI2uxys93XbX+c48whTrZ6Tjn9+rLTGRTcsGn4Ff2Vs96JpXmoORUfMGCf+bCAISjkBot/f2tD
 TvoQ6sCbK9iFN88K5wGLn6qdzIJ1wLNVFgbJ/tBV5xxXTS0BuxG/lJWPkhQgu7wsrRwIbVeltGd
 Rb0QfgwJVpuEISBr0Gkxm0wueW5FQUsQDCgys7nRvZ1jA==
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by mta12.migadu.com with ESMTPS id 07687ac3ef4bdd47;
	Tue, 22 Dec 2026 19:51:34 +0000
X-Mizu-Trace-ID: 07687ac3ef4bdd47
X-Migadu-Flow: FLOW_OUT
From: David Lishchyshen <david@daika.dev>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Cc: David Lishchyshen <david@daika.dev>,
	Conor Dooley <conor.dooley@microchip.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH v2 1/2] dt-bindings: arm: amlogic: add Xiaomi TV Stick 4K
Date: Tue, 22 Dec 2026 21:50:56 +0200
Message-ID: <20261222195107.440675-2-david@daika.dev>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222195107.440675-1-david@daika.dev>
References: <20261222195107.440675-1-david@daika.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_115136_751121_629D7AB1 
X-CRM114-Status: UNSURE (   7.78  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add compatible string for the Xiaomi TV Stick 4K (codename soul, model
MDZ-27-AA), based on the Amlogic Meson S4 S905Y4 SoC.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: David Lishchyshen <david@daika.dev>
---
 Documentation/devicetree/bindings/arm/amlogic.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/amlogic.yaml b/Documentation/devicetree/bindings/arm/amlogic.yaml
index 3c732230bfa13..3a7c488e38441 100644
--- a/Documentation/devicetree/bindings/arm/amlogic.yaml
+++ b/Documentation/devicetree/bindings/arm/amlogic.yaml
@@ -260,6 +260,7 @@ properties:
         items:
           - enum:
               - khadas,vim1s
+              - xiaomi,soul
           - const: amlogic,s905y4
           - const: amlogic,s4
 
-- 
2.98.0


