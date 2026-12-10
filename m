Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B96606A334
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=01nXiI6J;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=G20md3MR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qu5HYP9e2neEOoMW3Qgc1Scv+NW3y8dXnW37medkZBw=; b=01nXiI6JWMZBIjSsb8VOdo99ZC
	MIvRfoX0X0uSPoqQRcdRRoBE2hLBmybSS3zfd+V26XEmfLepYtw+Vl49rAnwn9rVV9czm3OamtKsy
	hpAbsdCl22XBQ2TW2Czbl2acFt5t7E+wzMHk7UTQDq3I2MEhAozEsvXp489QBeT2fvbeuj4FDF9NB
	32yOE2SyRPHvqS/DdQW2JMNDfTbaBVJoEvNAigceCxWdDzXO1hOHmmgw5Bro1oy+avRd+CQpFtE1z
	X4IDmNkLYjCEleH75vz/rVQDvHlRJ/+takLN4UuCbACPd6j7uPrvvhYbw5GTwckPvnJSQ70Z6U9hv
	Sz8VsqeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbchw-0000000Eqmv-1tNE;
	Thu, 10 Dec 2026 11:53:08 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbchq-0000000Eqm2-0seU
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:53:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=qu5HYP9e2neEOoMW3Qgc1Scv+NW3y8dXnW37medkZBw=; b=G20md3MRayGQawaZjsejYfMRH3
	f9qaPB8TlS9T7rdFOkg776f48cDWr4FWOVGHRJQYCogv2QBy4kNbvAmYyMkGFPxddsvruKzy/cvAf
	yeW1G9+7hi4Koq3g7PMK+0LNDvSB7a+z32eApintFIOW4F/7ykn44gxYcKWNNvZi0a3Mz3h3P3F0s
	L8IL5FUz+KG37dgPBaHYj99QFMWzGebMM+OKMlMxIldNaRzTJS/04xd4TyE6KUOiprCX4ZKVWTFWU
	D/qx4SZKDD6wfz/XDY9cKVtPfU34483CjC2zKi6q7NSXOP9+/veb4Li4blFoSlvJMbclKteZAcHe5
	8+bAwvyQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbchf-000Vkc-0m;
	Thu, 10 Dec 2026 11:52:52 +0000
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
Subject: [PATCH v2 0/2] watchdog: mstar: msc313e: add the M7642
Date: Thu, 10 Dec 2026 19:52:34 +0800
Message-ID: <20261210115236.7-1-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_035302_834219_7F2A39F0 
X-CRM114-Status: GOOD (  10.72  )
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

v1 added a second driver for the M7642 watchdog.  Daniel pointed out that
it is the same block the MSC313e already uses, so v2 adds a compatible to
that driver instead.  The second patch has the register comparison and the
three things the M7642 needs on top of the existing driver.

Tested on the FFALCON 65S535D Pro (M7642, arm64) with 7.4-rc6: the driver
probes, wdctl reports a 30 second timeout, and opening /dev/watchdog
without feeding it reset the board about 30 seconds later.

Signed-off-by: Emfox Zhou <emfox@debian.org>

---
 .../bindings/watchdog/mstar,msc313e-wdt.yaml | 1 +
 drivers/watchdog/Kconfig                     | 1 +
 drivers/watchdog/msc313e_wdt.c               | 9 +++++++++
 3 files changed, 11 insertions(+)

Emfox Zhou (2):
  dt-bindings: watchdog: mstar,msc313e-wdt: add the M7642
  watchdog: msc313e: add support for the M7642

Changes in v2:
 - rewritten as M7642 support in msc313e_wdt.c instead of a second driver
 - the Kconfig dependency, nowayout and the identity strings as in the patch

Link: https://lore.kernel.org/all/20261210085155.7-1-emfox@debian.org/

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c

