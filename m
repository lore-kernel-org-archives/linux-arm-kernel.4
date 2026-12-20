Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4441D606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 06:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EeLnOWPm;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=d+gbzrme
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VL4EfW0HhLygai5r5v4VdTbmGZcokzHXd+TdWVsbyOY=; b=EeLnOWPmkkZLdy22iG8bXFJBJV
	ezBeniTO0t4oLxUyvtaH2ag4NRb2WCcCjomhH4JEKpvQxxr+i391p/E6thwGV8YYTiqmGVZ/K9ANl
	i3dCiZIt2o1tHHFNnqagJzn4aA0Ta6oUeiSHHAs9emt6a3tGomXzBteuiU0xN5GxKReQiIzJgidJE
	A1QdgLhXTX25uRUHRl2NjBu0wm/ZIwEhwPbzk0VrqJUaUSC3LwFcfiGVWmMsalxk+IWT2LxvEioQF
	zoywX9Jx6jvmIhnNLOWmG53BglmdpXxND93NuHL9cZknZY//1Jfa4sIUMzm+OMy95Au09Fj0yGCdn
	zrwe89zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfA9J-00000005kEW-132f;
	Sun, 20 Dec 2026 06:12:01 +0000
Received: from out28-4.mail.aliyun.com ([115.124.28.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfA9G-00000005kBx-0PP0
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 06:11:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797747115; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=VL4EfW0HhLygai5r5v4VdTbmGZcokzHXd+TdWVsbyOY=;
	b=d+gbzrme1GzGjla+fQDDISWol0k/cfpIdwVdeo9epoGIZHZ3l5lz+LY8qYsaD4/0UsnPl8VPzvKepj82kHsDMhvvIIQCxz2J3ZZ+pXtNi6vntSIKrwJJcOevtS9KWuOBqiHoZ/u2DKcYQJEjvRYDyNCVMVwY7Q81V5KIhcZ+NIo=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.4259538|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00613575-0.000580316-0.993284;FP=3278324193543771860|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032056217;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kS0dp0Y_1797747112;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kS0dp0Y_1797747112 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 14:11:52 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Steen Hegelund <Steen.Hegelund@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com,
	Linus Walleij <linusw@kernel.org>
Cc: Liu Chao <liuc63@xiaopeng.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Lars Povlsen <lars.povlsen@microchip.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] pinctrl: microchip-sgpio: reject an ill-formed port range
Date: Sun, 20 Dec 2026 14:11:51 +0800
Message-ID: <20261220061151.1717174-1-liuc63@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_221158_494296_FC569066 
X-CRM114-Status: UNSURE (   8.82  )
X-CRM114-Notice: Please train this message.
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

microchip_sgpio_get_ports() validates every range it reads from the device
tree and then folds it into the mask of the ports:

    if (start > end || end >= SGPIO_BITS_PER_WORD) {
            dev_err(dev, "Ill-formed port-range [%d:%d]\n",
                    start, end);
    }
    priv->ports |= GENMASK(end, start);

The error is only reported. With end past the width of the word GENMASK()
shifts by more than the width of the operand, and the resulting mask no
longer describes any port of the device.

Reject the range instead of using it.

Fixes: 7e5ea974e61c ("pinctrl: pinctrl-microchip-sgpio: Add pinctrl driver for Microsemi Serial GPIO")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/pinctrl/pinctrl-microchip-sgpio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-microchip-sgpio.c b/drivers/pinctrl/pinctrl-microchip-sgpio.c
index aa0f7c809978..4c583eb7915d 100644
--- a/drivers/pinctrl/pinctrl-microchip-sgpio.c
+++ b/drivers/pinctrl/pinctrl-microchip-sgpio.c
@@ -627,6 +627,7 @@ static int microchip_sgpio_get_ports(struct sgpio_priv *priv)
 		if (start > end || end >= SGPIO_BITS_PER_WORD) {
 			dev_err(dev, "Ill-formed port-range [%d:%d]\n",
 				start, end);
+			return -EINVAL;
 		}
 		priv->ports |= GENMASK(end, start);
 	}
-- 
2.50.1


