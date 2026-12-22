Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878F6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HerJQhWi;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=onsGOMno
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bWR6P/tP0w4+d9tr+jZY6nV3cX3jdXwSTXKHAzYV4ic=; b=HerJQhWi/d616Q
	Ssl+zGEbWr2CneauytletTfXV0wfFSZUOBhX1RwClAjBhbhf0DfZtKorLzVZ3O5wS7u8uqTvSFHxG
	PyvGuILrmfgmXDTJU50hX0yCiat8IKHrncFuD++QAYyqXQ66vG4/ZJmSR7YV5pCRI6gMixpYLci5j
	6BFjWQbqE8sT5qgMJHQoOCjQTTWgmcGGRbkrYYYWWveU+G/nmbVR6vnuJ399F3VsD+awuZ7fZ0hD/
	LXKvRHWQzRBfSkPHEtNCmQneU23aSZMxVdG3fUu4g3kI22fBwqTJ5zLJZxi1Ynde4eSBq9EgUOfSJ
	Q2roA0gqML423BLcKpfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6AO-0000000BRmJ-06kY;
	Tue, 22 Dec 2026 20:09:00 +0000
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6AG-0000000BRgH-14cY
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 20:08:54 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c56b64846dbso223499566b.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 12:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970130; x=1798574930; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bWR6P/tP0w4+d9tr+jZY6nV3cX3jdXwSTXKHAzYV4ic=;
        b=onsGOMnoStGYlEIPHkRTBAW6yG99K2mcpJBtVAWQINklOPEBR6fcMsDTUe7L85H+uA
         CJivbLgzOjszrMH+NWhgFvT80Og0cVdmUbvo9GXwp/qkawiEOBG8pKSAeDwfM4aQQQZk
         1m6GlkkXcKC+BHZpz8djd2ZpPRLuQ3wzCJhufU7rZc+ADgYXcAFEsFUsE9EbYC9ERXxI
         AP5ytwJ1tQpInNz1fId7DM3vNyIDnZVOaSFQODRSEDNy3tU8j180dIejdCQ77AGIuYTZ
         6lSzauL7Jctm7pqVYOvMjnG8sRsPFthdALXcYdAwNQ+MU6nmQTfdu+4kWdxBa/aVYzFO
         QQdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970130; x=1798574930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bWR6P/tP0w4+d9tr+jZY6nV3cX3jdXwSTXKHAzYV4ic=;
        b=HVdqJ8AYQZsdZtGwFNLBne52hVZksEhntSVlOWPucY57C4NianIZ+44ZE4xS1X3rI3
         95i9yGKIxvsKTNjW3YrI6shDKGgPFBpofzVGPHDttGdx0h4GvIWwSuWRPLGUMd+pNnRH
         Y17kwkXEfl7SIsRyVDrrRqo1SjHw/JluC4Jgh1W4DjTtwUXmuv/h8y0HImtDdUFrXsoE
         VydkGuvu+zIgdOWa95H4k4KnA2Y93PmpQSX0uxW9Ao+weDfSvmrRCTa3sB3QHcGQ9StA
         yChnFp/D1infpWFDHCNmsDsZijIQJ7y/yVVwZmk5nKhrLJGgu5LqSP2stkiuOoo5gFQc
         Mjvw==
X-Gm-Message-State: AB4q+uGCloPPpRXy+ahlAOJUqtZxmuGklSXwHu76uHrBUyQloB9C7BRE
	yPXxzwA4gYxnWvV5Fn01c0k5nwjxuJT/Y8DZbFc441g7zYEFKb76/yoJA0wmkayVV/0=
X-Gm-Gg: AZFdTZfCug4S+ohTVXFkr/BAlt41+Kk3Ixb/IxOOxGZ36gMXxaRI2sx/APt1xYPvmmL
	6ZiEUJ3dI5cSBItcEDiWKkClVwu0YWfPDNqMKsx1b/85wkvjOWOyMBVurvciL+/+HKQmdMM2V6E
	W12cQBqOetNEfGoLlublpGHw5c+atJCCkg9BS8Q+gsNp130f+vz3f5Sgs2JPKcThqRbW+NqThLv
	8o7BulyN5K/OvNs4WwaTziFsL+muHWXxXRlNu3C+1snhDZBJ0szps8aVSNypw9oKAmJxQBac2ta
	qohdGXfxTZNm/QVsUpNoCSPKj4ZQC6QhMPTYEITkLE6KFzlwAVTSEj+dq4p70kCZZhv/ccnBQQx
	9YboBLtqiUVKUbWeJ9098/zWh6V3Zh+T6uCknhMtg7zPpLY0cyGQ9T8/s9nI90JaO4pFszBLw9m
	cH44HxFIRofucve02yu59jp13af5ilGscVDPLzi8F+3KeiWoWlAZE+7bhBJ/fq89r6yOmVU/mZl
	yFDFg0lVSTrFav2FcUjX2G8FQpHWZ5w+/8LLvFSkWMVQyrJ9PgwaDH+R/xdYERG6b774gYxE1VT
	8qgX3IyTNbRrTD7jrpr4J/NJtmpo/S0vOjFKNxM1i3PVqM0jyAeidnEPsXxb+of1gKNrOJi6tNw
	9VK27z7CAbkou7+0LlhjN1jmM1lrcroF655O8lq0=
X-Received: by 2002:a17:906:a49d:b0:c59:e7dd:ab08 with SMTP id a640c23a62f3a-c59e7ddabc3mr234052466b.3.1797970130398;
        Tue, 22 Dec 2026 12:08:50 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:49 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 20:08:44 +0000
Subject: [PATCH 2/4] phy: phy-google-usb: fix UAF on probe failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-lga-usbphy-rpm-v1-2-e94f1ea817d5@linaro.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
In-Reply-To: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>, Naveen Kumar <mnkumar@google.com>, 
 Joy Chakraborty <joychakr@google.com>, Roy Luo <royluo@google.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
 linux-phy@lists.infradead.org, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_120852_329706_F00DE12A 
X-CRM114-Status: GOOD (  15.89  )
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

A failed google_usb_phy_probe() can leave concurrently probing PHY
consumers holding handles to freed gphy and gphy->insts memory, leading
to a use-after-free.

This is because google_usb_phy_probe() publishes the OF PHY provider
via devm_of_phy_provider_register() before calling
typec_switch_register(), which can fail. Without fw_devlink
serialization (e.g. fw_devlink=off or fw_devlink=permissive), a
consumer can acquire a struct phy handle in that window, and neither
of_phy_provider_unregister() nor phy_destroy() waits for existing
consumers to release their handles during devres rollback.

Register the Type-C orientation switch with a devm release action before
devm_of_phy_provider_register(), allowing google_usb_phy_remove() and
the sw pointer in struct google_usb_phy to be removed.

Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/phy-google-usb.c | 39 ++++++++++++++++++++-------------------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index b820b1e34ad9..102382a9bd13 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -165,7 +165,6 @@ struct google_usb_phy {
 	 * concurrent access to phy_state.
 	 */
 	struct mutex phy_mutex;
-	struct typec_switch_dev *sw;
 	enum typec_orientation orientation;
 	enum combo_phy_state phy_state;
 };
@@ -535,11 +534,17 @@ static int google_usb_phy_parse_resets(struct google_usb_phy *gphy)
 	return 0;
 }
 
+static void google_usb_phy_typec_switch_unregister(void *data)
+{
+	typec_switch_unregister(data);
+}
+
 static int google_usb_phy_probe(struct platform_device *pdev)
 {
 	struct typec_switch_desc sw_desc = { };
 	struct phy_provider *phy_provider;
 	struct device *dev = &pdev->dev;
+	struct typec_switch_dev *sw;
 	struct google_usb_phy *gphy;
 	u32 args[1];
 	int ret;
@@ -606,6 +611,20 @@ static int google_usb_phy_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	sw_desc.fwnode = dev_fwnode(dev);
+	sw_desc.drvdata = gphy;
+	sw_desc.name = fwnode_get_name(dev_fwnode(dev));
+	sw_desc.set = google_usb_set_orientation;
+
+	sw = typec_switch_register(dev, &sw_desc);
+	if (IS_ERR(sw))
+		return dev_err_probe(dev, PTR_ERR(sw),
+				     "failed to register typec switch\n");
+
+	ret = devm_add_action_or_reset(dev, google_usb_phy_typec_switch_unregister, sw);
+	if (ret)
+		return ret;
+
 	phy_provider = devm_of_phy_provider_register(dev, google_usb_phy_xlate);
 	if (IS_ERR(phy_provider))
 		return dev_err_probe(dev, PTR_ERR(phy_provider),
@@ -615,26 +634,9 @@ static int google_usb_phy_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	sw_desc.fwnode = dev_fwnode(dev);
-	sw_desc.drvdata = gphy;
-	sw_desc.name = fwnode_get_name(dev_fwnode(dev));
-	sw_desc.set = google_usb_set_orientation;
-
-	gphy->sw = typec_switch_register(dev, &sw_desc);
-	if (IS_ERR(gphy->sw))
-		return dev_err_probe(dev, PTR_ERR(gphy->sw),
-				     "failed to register typec switch\n");
-
 	return 0;
 }
 
-static void google_usb_phy_remove(struct platform_device *pdev)
-{
-	struct google_usb_phy *gphy = dev_get_drvdata(&pdev->dev);
-
-	typec_switch_unregister(gphy->sw);
-}
-
 static const struct of_device_id google_usb_phy_of_match[] = {
 	{
 		.compatible = "google,lga-usb-phy",
@@ -645,7 +647,6 @@ MODULE_DEVICE_TABLE(of, google_usb_phy_of_match);
 
 static struct platform_driver google_usb_phy = {
 	.probe	= google_usb_phy_probe,
-	.remove = google_usb_phy_remove,
 	.driver = {
 		.name		= "google-usb-phy",
 		.of_match_table	= google_usb_phy_of_match,

-- 
2.98.0.rc2.307.g244b56dba8-goog


