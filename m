Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC89606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pr2E6dfl;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=GpBggr1N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6fY//0wSzz2t9b5OYTQmuQoGmIveGdiIlo7RdoyXSMI=; b=pr2E6dflWo/PZ2
	EUff0qUqbsVbKGss7JaDTXUEiTPnpW8dF8eF01/1VDSsqhCx1k0AIxSCJ5a9QRMkDUOpZPwkNG2kh
	B3eQymXbvdJpf1tZeSUGJCLUa2hEplamIpXn9NytdiLIIZ+OlVwN2I1sYq/pqVdKt8R9C+4vCcRrn
	gt2095104pgBdtOdbgfm0u1VNi7+bu6UGWXm+UPZcF74dWkyL09XCLszZXbKQ8IHZ0L8VR/KDE3Kb
	SBCLmhuIgAr+leqoz9vmN6yFqvVoRl0CpgwGdJMeiqaZvikZTVc9c/PlOOo3mL7TyM6iC7PFR1DKR
	fO5NAtHyJAWIYKEnyq2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbclJ-0000000Es2L-0j9W;
	Thu, 10 Dec 2026 11:56:37 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbclE-0000000EryF-2rpz;
	Thu, 10 Dec 2026 11:56:33 +0000
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70758dd34;
	Thu, 10 Dec 2026 19:56:28 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: ulfh@kernel.org
Cc: sven@kernel.org,
	j@jannau.net,
	neal@gompa.dev,
	florian.fainelli@broadcom.com,
	ray.jui@broadcom.com,
	scott.branden@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	duje@dujemihanovic.xyz,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org
Subject: [PATCH 2/3] pmdomain: bcm: Unregister BCM2835 power domains on removal
Date: Thu, 10 Dec 2026 19:56:19 +0800
Message-Id: <20261210115620.123676-3-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210115620.123676-2-202300460064@mail.sdu.edu.cn>
References: <20261210115620.123676-2-202300460064@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25fcfe16403a2kunm8cd6c27a80843
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZH0oZVkxOShgfT01PHh8dTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=GpBggr1Na9LxL4RcUVP8JUmTdGoWHBDKjXoLmemMnEeoiF8vmZlfQaPmPSC2IFgDS+T+MNIfcWsm+uaLgd9zKpRp0vq0doiELas16o2SjYpgblsmuuk5SMSLrfApcCDUyNfkhd6S+vXnlqHsVEa3ziqDuUp9O51GGTmv+5PZie0=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=6fY//0wSzz2t9b5OYTQmuQoGmIveGdiIlo7RdoyXSMI=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_035632_955249_03882697 
X-CRM114-Status: GOOD (  13.42  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_LOCAL_DIGITS,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The OF provider refers to the power controller after its managed storage
is released. Remove the provider on its parent node, then remove
initialized domains in reverse order so children are detached before
their parents. Use the same ordering when probe fails.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: 670c672608a1 ("soc: bcm: bcm2835-pm: Add support for power domains under a new binding.")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pmdomain/bcm/bcm2835-power.c | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/drivers/pmdomain/bcm/bcm2835-power.c b/drivers/pmdomain/bcm/bcm2835-power.c
index 6fd48e34a68d..1e121d1b63b2 100644
--- a/drivers/pmdomain/bcm/bcm2835-power.c
+++ b/drivers/pmdomain/bcm/bcm2835-power.c
@@ -501,6 +501,7 @@ bcm2835_init_power_domain(struct bcm2835_power *power,
 {
 	struct device *dev = power->dev;
 	struct bcm2835_power_domain *dom = &power->domains[pd_xlate_index];
+	int ret;
 
 	dom->clk = devm_clk_get_optional(dev->parent, name);
 	if (IS_ERR(dom->clk))
@@ -516,7 +517,9 @@ bcm2835_init_power_domain(struct bcm2835_power *power,
 	dom->power = power;
 
 	/* XXX: on/off at boot? */
-	pm_genpd_init(&dom->base, NULL, true);
+	ret = pm_genpd_init(&dom->base, NULL, true);
+	if (ret)
+		return ret;
 
 	power->pd_xlate.domains[pd_xlate_index] = &dom->base;
 
@@ -602,6 +605,21 @@ static const char *const power_domain_names[] = {
 	[BCM2835_POWER_DOMAIN_HDMI] = "hdmi",
 };
 
+static void bcm2835_power_remove_domains(struct bcm2835_power *power)
+{
+	int i;
+
+	for (i = power->pd_xlate.num_domains - 1; i >= 0; i--)
+		if (power->pd_xlate.domains[i])
+			pm_genpd_remove(power->pd_xlate.domains[i]);
+}
+
+static void bcm2835_power_remove(struct platform_device *pdev)
+{
+	of_genpd_del_provider(pdev->dev.parent->of_node);
+	bcm2835_power_remove_domains(platform_get_drvdata(pdev));
+}
+
 static int bcm2835_power_probe(struct platform_device *pdev)
 {
 	struct bcm2835_pm *pm = dev_get_drvdata(pdev->dev.parent);
@@ -687,17 +705,13 @@ static int bcm2835_power_probe(struct platform_device *pdev)
 	return 0;
 
 fail:
-	for (i = 0; i < ARRAY_SIZE(power_domain_names); i++) {
-		struct generic_pm_domain *dom = &power->domains[i].base;
-
-		if (dom->name)
-			pm_genpd_remove(dom);
-	}
+	bcm2835_power_remove_domains(power);
 	return ret;
 }
 
 static struct platform_driver bcm2835_power_driver = {
 	.probe		= bcm2835_power_probe,
+	.remove		= bcm2835_power_remove,
 	.driver = {
 		.name =	"bcm2835-power",
 	},

