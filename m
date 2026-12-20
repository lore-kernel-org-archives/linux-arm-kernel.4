Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AFF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 22:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=njaf0JJA;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=idN2HCWe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=02e97K73vMCzNvwu7g8EDVaDs5cW27E+3lXwmKYqKO8=; b=njaf0JJAcERHnx
	+2HtGmeg0dfFZr8fFxSzFmTS7oK7eZt/r8X4SBZV+7HxUotSNjtz/D38n8YCPbxr9hTJaA3GaQuVJ
	F6xx4ZXR+ubUy++malGcEUFQ20JEuQXmoKajuySrT4Gw5Ny0Gv0SlOAkGdi1kXtqL1CJYS7pGz0L5
	Cskq+8Yo+Lz0wGNU2dyBs1Z7ZNrq/4JXrs8vB8KYgZYRsoWgxw+yUz8JyYQr7S8/n5NJWKm8nHD61
	OfJL0jFVH0yIl1NMvkR8rbr0CINbq3g5zkCuoCvWI4g8mdl/8ASaIcq2acVOH21AFyXV5AHk+9QbH
	nNUx5Yyn3+0SLg+zkpug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPTA-00000006qOZ-23xL;
	Sun, 20 Dec 2026 22:33:32 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPT2-00000006qLJ-3h6A
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 22:33:26 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id C9DAC4494C;
	Mon, 21 Dec 2026 09:33:15 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797805995;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=02e97K73vMCzNvwu7g8EDVaDs5cW27E+3lXwmKYqKO8=;
	b=idN2HCWesozyjuaRCwICh1HWMJ3vU3LLZcsLccfpBfQaMMl3qof0CHhT7UjANfLf3Z0Kl+
	b9RsPYxDXhoxFbrlaCAQOGNJFGfvL0Ian+ceagcXzaJ1Cewy6W9Ge/+BecreCJhnYf09VL
	jmQ5xflCVwcYLB43TqB3wkxCzCC9NevxDWa6Qcm8u6drrnuDZkLAK04x6c6kZdZ4nJDLWf
	U3uwUySbMUS27t89lmjt5xB1TA+O4PhWYjY+q4x2Sgf5AQ+nl24Dv7wrhPxUnNsjXdnGMQ
	UT+Xf04XXNPUrQWZvlTfXrwoyW4GzDUaAHGuratMP1QJgIkLTBJ+EXeedZyvjA==
X-GPT-Reason: Legitimate personal/development traffic: a Linux
	kernel patch submission titled "[PATCH v4 3/8] usb: ohci-platform: Add Allwinner A733 support" sent
	by/from Alastair D'Silva <alastair@d-silva.org>, which is one of
	the listed personal mailboxes on d-silva.org, so the From domain
	matching the recipient domain is fully consistent. The body contains
	only technical content — matching the "allwinner,sun60i-a733-ohci" compatible
	string in ohci-platform — plus a Signed-off-by trailer, with
	no marketing copy, no credential or payment requests, and no urgency
	or scare tactics. No URLs are present at all, so there is no
	display-vs-target mismatch or shortener to evaluate; authentication
	results and Return-Path/Reply-To details are not shown, but nothing
	in the visible content suggests unsolicited marketing or phishing.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Vinicius Eduardo Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	=?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v4 3/8] usb: ohci-platform: Add Allwinner A733 support
Date: Mon, 21 Dec 2026 09:32:49 +1100
Message-ID: <20261220223254.3478569-4-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220223254.3478569-1-alastair@d-silva.org>
References: <20261220223254.3478569-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_143325_079531_6E4C1431 
X-CRM114-Status: GOOD (  11.06  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Match the standalone allwinner,sun60i-a733-ohci compatible in
ohci-platform so the Allwinner A733 OHCI controllers bind to this
driver.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/usb/host/ohci-platform.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/host/ohci-platform.c b/drivers/usb/host/ohci-platform.c
index c2a90a4ed793..8fbdc3598f2f 100644
--- a/drivers/usb/host/ohci-platform.c
+++ b/drivers/usb/host/ohci-platform.c
@@ -334,6 +334,7 @@ static int ohci_platform_restore(struct device *dev)
 #endif /* CONFIG_PM_SLEEP */
 
 static const struct of_device_id ohci_platform_ids[] = {
+	{ .compatible = "allwinner,sun60i-a733-ohci", },
 	{ .compatible = "generic-ohci", },
 	{ .compatible = "cavium,octeon-6335-ohci", },
 	{ .compatible = "ti,ohci-omap3", },
-- 
2.53.0


