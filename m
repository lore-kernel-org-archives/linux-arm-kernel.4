Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1372A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 06:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=moPT9lZ/;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=YMaOBMiw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5xt89KRKySbHb2VG9y1NESy4R+RiqjNvoKsk9rYpBpM=; b=moPT9lZ/smpspr6Sf2X9BaH+7b
	Ahjt92MxlGSPFaIhoYiHrRWoCWbZ9DBSr/dKM7ZXPMz4yzE8rijVBRbYfTik2sIQSEE/W9GFdc/eg
	4pc7HdVU29hbLSlkObzJY+SvVetFYAy+2r0FgkBdhg2bxm+lh5wER17ZASXa+/fFbXPR0qEvdvQKu
	FtURJRqq/9enGPJUTHN62w8Tbuae0jOvkWU86FLz0C5jmtHdphGJtWDqEuWoRE96mrj9Xhup2GkTQ
	5s09olFPXLbM29gEqYck7b/8UoEQ+eivAb4UQiOAmGLhghbqOnq1MFbzJS6EhPNziKl4GLGcxpJtX
	QNCAn/Dg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfA96-00000005k8S-0NvE;
	Sun, 20 Dec 2026 06:11:48 +0000
Received: from out28-218.mail.aliyun.com ([115.124.28.218])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfA92-00000005k6z-20D6
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 06:11:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797747102; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=5xt89KRKySbHb2VG9y1NESy4R+RiqjNvoKsk9rYpBpM=;
	b=YMaOBMiw44Y0SZrPIS0qyjlxswPUvD8/QzXQCh66hW7AqsrU2EN4/45xlpllLVlBuInF5MVaIIehRJGs0MhFWDyWmNK2h4ZLQolkkJUD/9vb7Us4tmqgUSEMsjMDt19W9IrHUxmrR0j+zOmo0R1Ohg+fIIYfEFIK9CyrEOimSac=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.09085422|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00407674-0.00124947-0.994674;FP=17315198375742559911|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024148021;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kS0wNTr_1797747099;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kS0wNTr_1797747099 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 14:11:39 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Liu Chao <liuc63@xiaopeng.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pinctrl: ma35: check the pins of a group before building its maps
Date: Sun, 20 Dec 2026 14:11:38 +0800
Message-ID: <20261220061138.1715583-1-liuc63@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_221144_743887_7C097E33 
X-CRM114-Status: GOOD (  11.72  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ma35_pinctrl_dt_node_to_map_func() turns the pins of a group into
configuration maps:

    for (i = 0; i < grp->grp.npins; i++) {
            new_map[i].type = PIN_MAP_TYPE_CONFIGS_PIN;
            new_map[i].data.configs.group_or_pin =
                    pin_get_name(pctldev, grp->grp.pins[i]);

The pin numbers come from the device tree through the group parser and
are not checked against the pin space of the controller. pin_get_name()
returns NULL for a number that is not registered by this controller, and
the NULL is stored as the pin name of the config map. The pinctrl core
rejects such maps at registration time (pinconf_validate_map()), so the
state fails to register with a generic message instead of identifying
the bad pin. Validate the pins before the maps are built and report the
offending pin number.

Fixes: f805e356313b ("pinctrl: nuvoton: Add ma35d1 pinctrl and GPIO driver")
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/pinctrl/nuvoton/pinctrl-ma35.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pinctrl/nuvoton/pinctrl-ma35.c b/drivers/pinctrl/nuvoton/pinctrl-ma35.c
index dafa85c105a1..6e1102f9b486 100644
--- a/drivers/pinctrl/nuvoton/pinctrl-ma35.c
+++ b/drivers/pinctrl/nuvoton/pinctrl-ma35.c
@@ -201,6 +201,14 @@ static int ma35_pinctrl_dt_node_to_map_func(struct pinctrl_dev *pctldev,
 		return -EINVAL;
 	}
 
+	for (i = 0; i < grp->grp.npins; i++) {
+		if (!pin_get_name(pctldev, grp->grp.pins[i])) {
+			dev_err(npctl->dev, "pin %u of group %s has no name\n",
+				grp->grp.pins[i], np->name);
+			return -EINVAL;
+		}
+	}
+
 	map_num += grp->grp.npins;
 	new_map = kzalloc_objs(*new_map, map_num);
 	if (!new_map)
-- 
2.50.1


