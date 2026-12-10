Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D5B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FU/OQZG8;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=IifTtL5G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/s0hHxldv3oopIOMdNJ2uRAqZPlwxl6kZfHofXBxfQU=; b=FU/OQZG8jWBkJF
	e0LD08stgjciopd4y94sPl2Jxjak+y5Fc6H/2qxSbIpYyKgtpLlRiQZYQC6DtDx331nmazfKIg7Hn
	3khVHgnGgOVDlttn7sp9HgpyrmlwXnb2vIXS3ifWMPffb1jGY6Bn7fticpXV4ixJ6xWn0Rf4lUPJP
	ds1FBA1sUETl2luYKyLDzw63ycdRR4092W9ge9BmpH4g+mDa9CYW4Q2QtwrSxPaW1JE7kV6DdA1d7
	kXuMlwv/eocw6HN4Un2n6J3ilDlXo2VMa7kCXm2L9srNhfwV/qLKIjzWPnQtFHuV4yWWBDCk5Ay6g
	GTopJsQowkLO4g1qKFQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbci0-0000000Eqoj-2Rh3;
	Thu, 10 Dec 2026 11:53:12 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbchu-0000000EqmU-3fTc
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:53:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=/s0hHxldv3oopIOMdNJ2uRAqZPlwxl6kZfHofXBxfQU=; b=IifTtL5Gd9ADcOBxdVm7uFld7b
	L9Sac8pD6Pk070XuXiWQeNFFYBgZ0sTbFhkYx9OEnd8qVPlOJATCX9zoD4UfniE1ivMUvN8TcrwJx
	VOGfnbKmnfoCoZ51xnfiegNPGjo/S+C82sJXVbC1Ydcem1bTIosK4taet7PeJdfiimn7cNu3Qmx7j
	faCASV60dWdxsK1lZG/DEH4IqoO8RelKnl3syrymEcrrFpbCVtfOiGTeIKOJ4MAz/8kOvcW7Bq0Th
	wHu9aQMyb84WGIJasn3QU2FfClOhPaV+Gfja9izUQ18l7wxdU/L8S5bvW2x5YFLbQtS23P/sg+Pds
	byrlGqBw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbchn-000Vki-1a;
	Thu, 10 Dec 2026 11:53:00 +0000
From: Emfox Zhou <emfox@debian.org>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-watchdog@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: watchdog: mstar,msc313e-wdt: add the M7642
Date: Thu, 10 Dec 2026 19:52:35 +0800
Message-ID: <20261210115236.7-2-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210115236.7-1-emfox@debian.org>
References: <20261210115236.7-1-emfox@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_035306_910944_DA8DB296 
X-CRM114-Status: UNSURE (   7.90  )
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

The M7642 watchdog is the same block as the MSC313e one: 0x00 loads the
counter, 0x10 and 0x14 are the two halves of the timeout, and it sits at
+0x6000 in both SoCs.  Add the compatible.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 .../devicetree/bindings/watchdog/mstar,msc313e-wdt.yaml          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/watchdog/mstar,msc313e-wdt.yaml b/Documentation/devicetree/bindings/watchdog/mstar,msc313e-wdt.yaml
index 33794711c594..67509adb8c2d 100644
--- a/Documentation/devicetree/bindings/watchdog/mstar,msc313e-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/mstar,msc313e-wdt.yaml
@@ -17,6 +17,7 @@ properties:
   compatible:
     enum:
       - mstar,msc313e-wdt
+      - mstar,m7642-wdt
 
   reg:
     maxItems: 1

