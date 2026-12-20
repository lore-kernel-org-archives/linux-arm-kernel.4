Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3047606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 06:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uisy9m6q;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=HOgbHwM5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gaZkFzOJjo2c6KjOtoPSGNPkPi2zx7PlD9plTJQWKEI=; b=uisy9m6qvD7+xMd8/4mFZL79Jj
	lz1M5GF4Fwu3+DcVY0xiaYhEhrBJBH2NU6qt4Xi0HeVoI/8Q7LImG5Vi5m2TeP5w3GF0ARHIXGfap
	oj0DVjwIOSx2YZjXDFDGDAjKDhOmQ8LuCA/W4zEFeRHq9Pax1UcleFa+LFfRTl/kxkYEwvtKQ/Afc
	ouDlZL2WsPN4ivedOIkYTki6yTO17pNX+SL76NihfKA8+WPN/BS9rT9ZxydDT6Of38bmGeorHuRZ9
	pX9r+cT43avONUgDVFOcEn7J9kpEs9z8PoLBmFx3aOYYp/QqmjWA8PQ+mPBsWwIlF1m2btdTujN4C
	Xw5PggWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfA8o-00000005k4H-1GTc;
	Sun, 20 Dec 2026 06:11:30 +0000
Received: from out28-5.mail.aliyun.com ([115.124.28.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfA8k-00000005k30-1pCk
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 06:11:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797747078; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=gaZkFzOJjo2c6KjOtoPSGNPkPi2zx7PlD9plTJQWKEI=;
	b=HOgbHwM57Vv4K9ZgGTQineoa5a5pZTeka/f63DBeopBVvJfqhmyYkoOQvGkDI8DuYRNOuix/EP3zCTLMMrlzAe9JZBvE8wdEnYbDTR/shKYK0YOjoZfB7fGdNpGD47qW0zY2nbgOEqxQcYD5Ed7Y1RBeDNrsXSdcjjwWd5EuRuc=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.08442447|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.0102101-0.00403812-0.985752;FP=16744094977222399719|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kS1cKdl_1797747076;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kS1cKdl_1797747076 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 14:11:16 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Liu Chao <liuc63@xiaopeng.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pinctrl: nomadik: do not build a map for a pin without a name
Date: Sun, 20 Dec 2026 14:11:16 +0800
Message-ID: <20261220061116.1712013-1-liuc63@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_221127_255224_BA83614A 
X-CRM114-Status: UNSURE (   9.03  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 0.4 (/)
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nmk_pinctrl_dt_subnode_to_map() looks up the name of every entry of the
pins property and stores the result in the map:

    of_property_for_each_string(np, "pins", prop, pin) {
            gpio_name = nmk_find_pin_name(pctldev, pin);

            ret = nmk_dt_add_map_configs(map, reserved_maps,
                                         num_maps,
                                         gpio_name, &configs, 1);

nmk_find_pin_name() returns NULL when the property does not name a pin
of this SoC, and that NULL is recorded as the pin name of the map. The
pinctrl core later rejects such a map in pinconf_validate_map() with a
generic 'no group/pin given' message, so the whole state fails to
register without identifying the offending pin. Fail the subnode early
with a descriptive error instead.

Fixes: e32af8894588 ("pinctrl/nomadik: add device tree support")
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/pinctrl/nomadik/pinctrl-nomadik.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/pinctrl/nomadik/pinctrl-nomadik.c b/drivers/pinctrl/nomadik/pinctrl-nomadik.c
index db0311b14132..fc927b14029b 100644
--- a/drivers/pinctrl/nomadik/pinctrl-nomadik.c
+++ b/drivers/pinctrl/nomadik/pinctrl-nomadik.c
@@ -795,6 +795,11 @@ static int nmk_pinctrl_dt_subnode_to_map(struct pinctrl_dev *pctldev,
 
 		of_property_for_each_string(np, "pins", prop, pin) {
 			gpio_name = nmk_find_pin_name(pctldev, pin);
+			if (!gpio_name) {
+				dev_err(pctldev->dev, "unknown pin %s\n", pin);
+				ret = -EINVAL;
+				goto exit;
+			}
 
 			ret = nmk_dt_add_map_configs(map, reserved_maps,
 						     num_maps,
-- 
2.50.1


