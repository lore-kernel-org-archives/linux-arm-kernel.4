Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77FC7606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qion3la0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YdzJJr7T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ga4lFHe5/rsufBr3VJvxwdvV+rnMgtwrUc2+Tw9zhPw=; b=Qion3la0Xk7qUI
	Y+/bztCiOx87E/951CxVlAmUBEsEcH8RInyFP9AQ3l32UW/KpOhyEtMXnpwm4j9mquVAkMB0bowF1
	Czhk4sKJpnfj3uRsYj49UecPHuq3kSOP/GSKZ6EJPzkULfqU2lX9MYqzpNiMONT6pEmhaDo8+bKZ2
	xFrahHn8BhYggO5Ef2xvg3ZB0jimyPffHeR3JQGYsg1RHag84egSkvMn86Nb9H39S0Lv2FIk+dsUT
	VSJnh7NSLSOVv0GOCpS/fNM0eiutI29YAMCvt5TtL8AwhXdrUydcv45bm+CIqJmaBiQ0YZoj++yla
	etb4DRPOTiVyDIXOuhZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxAz-00000009Q8f-3XkJ;
	Tue, 08 Dec 2026 15:32:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxAw-00000009Q6a-3yD6
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:32:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6566D60D94;
	Tue,  8 Dec 2026 15:32:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E0D81F0092B;
	Tue,  8 Dec 2026 15:32:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743938;
	bh=ga4lFHe5/rsufBr3VJvxwdvV+rnMgtwrUc2+Tw9zhPw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YdzJJr7TUdpByYGNUBrY1//uFmvjawSP+bpjgPOZjf51s3+L0EdTywPnZzgAbmcfe
	 O1uxvN/3Es8UriYoFKKTzvsqS1kDX6Zh4efsFDR03iIvqpekcjQD2hvDircHD3RpOw
	 MLm0ALvDSK5cm/CCmmOdmJ6m6atGZ0vy+d+WxnSgCwQHdTdV7pEarZnreti7w0XRHR
	 iRpurk9xnfY5WX+4izKe2Md/NDRuigJ5JONP31BA1qb75fR7sp8lOnadmJ406xHQOY
	 zL/DFefhdibFPKC4AiLs30P/tfffhpjSvSNLd2bBlMr7dSzBR5vkyGTwDoxFCOgmOt
	 EdmuJSc+XwJzQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Tony Lindgren <tony@atomide.com>,
	Haojian Zhuang <haojian.zhuang@linaro.org>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Linus Walleij <linusw@kernel.org>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v2 03/11] pinctrl: single: Protect group and function updates with pctldev->mutex
Date: Tue,  8 Dec 2026 15:30:17 +0000
Message-ID: <20261208153145.1241156-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208153145.1241156-1-lee@kernel.org>
References: <20261208153145.1241156-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pcs_parse_one_pinctrl_entry() and pcs_parse_bits_in_pinctrl_entry()
mutate pcs->pctl->pin_function_tree and pcs->pctl->pin_group_tree via
pcs_add_function(), pinctrl_generic_add_group(), and their removal
helpers while holding only the driver-private pcs->mutex.  However, the
pinctrl core debugfs readers and teardown paths traverse and modify
those radix trees under pctldev->mutex, leaving concurrent readers and
writers racing without a shared lock.

Acquire pcs->pctl->mutex instead of pcs->mutex in both parsing
functions so all generic group and function tree operations are
serialised against the pinctrl core.

Fixes: a4ab10860723 ("pinctrl: single: Fix group and function selector use")
Closes: https://sashiko.dev/#/bug/linux-e32b7426-4575-4354-a2fe-409cde3480ce
Cc: stable@vger.kernel.org
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Bartosz Golaszewski

 drivers/pinctrl/pinctrl-single.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-single.c b/drivers/pinctrl/pinctrl-single.c
index e351cdf50669..618f8fc6ee6c 100644
--- a/drivers/pinctrl/pinctrl-single.c
+++ b/drivers/pinctrl/pinctrl-single.c
@@ -1059,7 +1059,7 @@ static int pcs_parse_one_pinctrl_entry(struct pcs_device *pcs,
 	}
 
 	pgnames[0] = np->name;
-	mutex_lock(&pcs->mutex);
+	mutex_lock(&pcs->pctl->mutex);
 	fsel = pcs_add_function(pcs, &function, np->name, vals, found,
 				pgnames, 1);
 	if (fsel < 0) {
@@ -1102,7 +1102,7 @@ static int pcs_parse_one_pinctrl_entry(struct pcs_device *pcs,
 		devm_kfree(pcs->dev, function);
 		devm_kfree(pcs->dev, pgnames);
 	}
-	mutex_unlock(&pcs->mutex);
+	mutex_unlock(&pcs->pctl->mutex);
 
 	return 0;
 
@@ -1118,7 +1118,7 @@ static int pcs_parse_one_pinctrl_entry(struct pcs_device *pcs,
 	if (pinmux_generic_get_function(pcs->pctl, fsel)->data == function)
 		pinmux_generic_remove_function(pcs->pctl, fsel);
 free_pins:
-	mutex_unlock(&pcs->mutex);
+	mutex_unlock(&pcs->pctl->mutex);
 	devm_kfree(pcs->dev, pins);
 
 free_vals:
@@ -1229,7 +1229,7 @@ static int pcs_parse_bits_in_pinctrl_entry(struct pcs_device *pcs,
 	}
 
 	pgnames[0] = np->name;
-	mutex_lock(&pcs->mutex);
+	mutex_lock(&pcs->pctl->mutex);
 	fsel = pcs_add_function(pcs, &function, np->name, vals, found,
 				pgnames, 1);
 	if (fsel < 0) {
@@ -1254,7 +1254,7 @@ static int pcs_parse_bits_in_pinctrl_entry(struct pcs_device *pcs,
 		devm_kfree(pcs->dev, function);
 		devm_kfree(pcs->dev, pgnames);
 	}
-	mutex_unlock(&pcs->mutex);
+	mutex_unlock(&pcs->pctl->mutex);
 
 	return 0;
 
@@ -1263,7 +1263,7 @@ static int pcs_parse_bits_in_pinctrl_entry(struct pcs_device *pcs,
 	if (pinmux_generic_get_function(pcs->pctl, fsel)->data == function)
 		pinmux_generic_remove_function(pcs->pctl, fsel);
 free_pins:
-	mutex_unlock(&pcs->mutex);
+	mutex_unlock(&pcs->pctl->mutex);
 	devm_kfree(pcs->dev, pins);
 
 free_vals:
-- 
2.56.1.987.g2ec0ab4260-goog


