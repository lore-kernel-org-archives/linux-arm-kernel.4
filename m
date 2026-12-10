Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA5A606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ttxPrio1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=br9m86Yt;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rV3iNCfi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KDK/bcCDI5YqSL6M7wFXKcjKnfvcop/yZ/V42QSS7pU=; b=ttxPrio1vhNW/u
	om7zsTgJynblNv1TvQv9mXlqgDIQzeo8mUD48e6QLJSSLZVJU3Rb70NAR2dXMCSctCA5U+BqQVwPG
	j2cndbhANhOIrmZKtvP3wDEgBHGX28XqjUoJS/kpnyoJaasjEAQSGJktH/+FiyWX9PQ0F9HGmi1oD
	UP7GTUUiOI2u7rCkhQy6i/HtoGLab2TeDq/svQ7WQtgG7nXTyauGAbHwozoY8F1nwlREOMAV6hEGE
	Y7c19WByjGE31H1rqJ0UAmG7d0t3sMcR03S9z4GwCX+lOw8/Wn75m+GapMhLVADIQgkpcOjB6MA+j
	oaDnIJtVmAQfCu55gC7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbemV-0000000FPXl-3pBR;
	Thu, 10 Dec 2026 14:05:59 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbemP-0000000FPLR-1Ug9
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 10 Dec 2026 14:05:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=KDK/bcCDI5YqSL6M7wFXKcjKnfvcop/yZ/V42QSS7pU=; b=br9m86YtflEC8QubhSp5NQjhup
	Qhp9w7CUtvAZd78FOFbb02REsQ5XElBtphRG7uCJmqqmYjlWOBa/Ir6HoQF86D5LdYNcZ3k8vuYxB
	d6knAoNm1DAauwpi14pcMozmcDlb+5rMHM6eucl1Bcg8f/CwVTP3IZ0H80+S2/kPz4+lWCb7CgM3O
	4Y/THW1SKAVLC4/oKlW73ssfSEjbSniv1dL6f5BLw6Wbq2TYFgc/9cPhoO2DmyUFHTvIelT5OT6Rc
	IavfwAcun+jYheXFtopg2bOuODt/Njf2G0l63bkcwySMqWK9mOeuAV08oLtRAXH2TzqYarAlYsVam
	REQQlI4A==;
Received: from smtpout-03.galae.net ([185.246.85.4])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbemJ-00000001j6u-3N23
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:05:49 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 894534E41954;
	Thu, 10 Dec 2026 14:05:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5C006604ED;
	Thu, 10 Dec 2026 14:05:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EDACC11ED125E;
	Thu, 10 Dec 2026 15:05:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796911540; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=KDK/bcCDI5YqSL6M7wFXKcjKnfvcop/yZ/V42QSS7pU=;
	b=rV3iNCfiqUiXT82fEZFF2CTOKZUH2aoPh1mLzkOwv9QK9AwugEe79TpZMparcfaW4zYWMb
	WIZfiNDJX4OVIADXPJPR6ydMbp4Gkf70eeq/PVH59oFSzkwk9y13RXKtcVsaV8Ko6Vv+34
	oGh2XmgFWkNTz/Ez6A0gNBfXI31xwDm4OteONiDQBKRrZpeTclOUYDEiaAM+Kwqj7GDThK
	gzLIiJNc+dBoYYjfIhxt32kh/iHweQudELZexWe5WMtMBjwW7WWz40r7Cv5DUPVCIWUzye
	qaJe42ptCUMy3O0+HrHU/oQmfb0WPgUp5vsPuUs14+DRIxH1F/KkondfsuGJ1A==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>
Cc: linux-acpi@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	acpica-devel@lists.linux.dev,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v10 4/4] clk: Search clocks of ACPI device with its companion device
Date: Thu, 10 Dec 2026 15:04:56 +0100
Message-ID: <20261210140456.147872-5-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210140456.147872-1-paul.cercueil@bootlin.com>
References: <20261210140456.147872-1-paul.cercueil@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_140548_025520_FE22F965 
X-CRM114-Status: GOOD (  20.81  )
X-Spam-Score: -0.2 (/)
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

If the device passed as argument to clk_get() has a companion ACPI
device, use it to search the clocks, if we can't find the clock using
the regular path.

The argument for this, is that ACPI clocks are registered to clkdev
using the companion ACPI device's name, before the regular device object
is created.

Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

v10:
- Move code to clk_find_hw_dev() and pass the alt_dev_id to clk_find().
- Prevent ACPI clock #0 being returned when requesting the other ACPI
  clocks.

v9:
- Search for the ACPI clock *before* the regular path. As we now search
  the clock with the ACPI companion device only if its name differs, we
  won't be shadowing an entry with the same con_id provided elsewhere.
  This makes sure that we respect the precedence of an entry's dev_id
  over con_id.
- Only use the ACPI companion's name to find the hw_clk, then create
  the clock using the regular device name.

v8: Reword commit message

v7:
- Search for the ACPI clock after the regular path.
- Do not recurse with the ACPI device, as we want to create the clk with
  the regular device and not the ACPI companion device.
- Only search clocks with the ACPI companion device if its name differs
  from the main device

v6: New patch
---
 drivers/clk/clkdev.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clkdev.c b/drivers/clk/clkdev.c
index edb0deb07107..7d6c1cfea03f 100644
--- a/drivers/clk/clkdev.c
+++ b/drivers/clk/clkdev.c
@@ -6,6 +6,7 @@
  *
  * Helper for the clk API to assist looking up a struct clk.
  */
+#include <linux/acpi.h>
 #include <linux/module.h>
 #include <linux/kernel.h>
 #include <linux/device.h>
@@ -37,6 +38,7 @@ static DEFINE_MUTEX(clocks_mutex);
 static struct clk_lookup *clk_find(const char *dev_id, const char *alt_dev_id,
 				   const char *con_id)
 {
+	bool acpi_clock = con_id && strstarts(con_id, "acpi-clk");
 	struct clk_lookup *p, *cl = NULL;
 	int match, best_found = 0, best_possible = 0;
 
@@ -63,6 +65,12 @@ static struct clk_lookup *clk_find(const char *dev_id, const char *alt_dev_id,
 			if (!con_id || strcmp(p->con_id, con_id))
 				continue;
 			match += 2;
+		} else if (acpi_clock) {
+			/*
+			 * ACPI clock #0 always use a wildcard con_id, avoid
+			 * returning it when requesting the other ACPI clocks.
+			 */
+			continue;
 		}
 
 		if (match > best_found) {
@@ -78,11 +86,18 @@ static struct clk_lookup *clk_find(const char *dev_id, const char *alt_dev_id,
 
 struct clk_hw *clk_find_hw_dev(struct device *dev, const char *dev_id, const char *con_id)
 {
-	struct clk_lookup *cl;
 	struct clk_hw *hw = ERR_PTR(-ENOENT);
+	const char *alt_dev_id = NULL;
+	struct clk_lookup *cl;
+
+	if (dev && has_acpi_companion(dev)) {
+		alt_dev_id = acpi_dev_name(ACPI_COMPANION(dev));
+		if (!strcmp(dev_id, alt_dev_id))
+			alt_dev_id = NULL;
+	}
 
 	mutex_lock(&clocks_mutex);
-	cl = clk_find(dev_id, NULL, con_id);
+	cl = clk_find(dev_id, alt_dev_id, con_id);
 	if (cl)
 		hw = cl->clk_hw;
 	mutex_unlock(&clocks_mutex);
-- 
2.47.3


