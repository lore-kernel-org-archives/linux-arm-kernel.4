Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3EE606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 14:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UmVDnK4D;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=TqEd5jo1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=muASbcrwD1Jh339+lLtC8jROXYrHRBpr2o/ChdbKFt0=; b=UmVDnK4DhnoDIz
	3szE1NUlmLxD4BP82eFd+I/z0bBUVGgksOccddVEuSMhrSYyk4Qwo0u5Lcoj32MMQz1/alA2fpPrj
	olk/fwRkhV6embaizrTLNuc43U7Xqoit97mBLk6ny8Nks9tP8A4sOiVpzvu5YMp3yIPMvHDsxevTS
	KgY4e2ygFzOVI1Y9OLvYioV6W/+UpbJjTbF/Xz6WOWV0f8NCud/bqNN1YVTuNX7Z4z8R2FbYGT30m
	tI40lVGPiL1AmhFR8RAulNOwU4HMiiWpKQShvHDiGegEAVucP8LhPLMquonnq8Sr3ieykY56cvzUu
	xhLJeWZsazJ6Ilaky9BQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhT6t-0000000HWUS-2ddG;
	Sat, 26 Dec 2026 14:51:03 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhT6p-0000000HWSz-1rDp
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 14:51:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=muASbcrwD1Jh339+lLtC8jROXYrHRBpr2o/ChdbKFt0=; b=TqEd5jo1msHsai0qVFnt+sDOMV
	NW8x+o2z8LkTrxfyvGsAblVrZXAFddPql+qzkXeBAOBonfTvZCU2gHVXsSIu52QWMTLXABcOevsXd
	ywcBla0hD4j04XUebPgz7w4oLyGONXC5JW8iNRwNQKhJVQbT2xY1367GJUZJN5JMEm22rl9nPERZj
	gXfBt/Czk8TlHnmbriD0dn0UCvb16ji7x8RemnQ4eickVqGB1HheSCmqnC4bPm5nkJ7JRaZXUkArs
	fmNC+JP1/60wctO64K0u4fIjwrq7j3T5pJShnG/VqrSUPgBPfp8u/qfCV52apFxmLkW6rWAoW/rrn
	gME4knOg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xhT6k-004jCb-08;
	Sat, 26 Dec 2026 14:50:54 +0000
From: Emfox Zhou <emfox@debian.org>
To: Arnd Bergmann <arnd@arndb.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	soc@lists.linux.dev,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v4 3/5] watchdog: msc313e: allow building on ARCH_MSTAR
Date: Sat, 26 Dec 2026 22:50:02 +0800
Message-ID: <20261226145004.5-4-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226145004.5-1-emfox@debian.org>
References: <20261226145004.5-1-emfox@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_065059_962279_344D6DFC 
X-CRM114-Status: GOOD (  10.80  )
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

The M7642 uses ARCH_MSTAR while the MSC313e watchdog driver only allowed ARCH_MSTARV7. Allow ARCH_MSTAR so the existing M7642 watchdog node can bind.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 drivers/watchdog/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
index 9123f72b2fae..c56bba8d8329 100644
--- a/drivers/watchdog/Kconfig
+++ b/drivers/watchdog/Kconfig
@@ -1150,7 +1150,7 @@ config VISCONTI_WATCHDOG
 
 config MSC313E_WATCHDOG
 	tristate "MStar MSC313e watchdog"
-	depends on ARCH_MSTARV7 || COMPILE_TEST
+	depends on ARCH_MSTARV7 || ARCH_MSTAR || COMPILE_TEST
 	select WATCHDOG_CORE
 	help
 	  Say Y here to include support for the Watchdog timer embedded

