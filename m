Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E124606A322
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 01:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MmVcGIt0;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d0TFDAWO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XGFTSd83bkKvF0P9aNf8K+bov5Tb/oa3VibBEWaC/Gs=; b=MmVcGIt0kKUiSs
	9lZbn4yAYnOLoDz2yJGBTDaj5u4Khl55GkgC5E7rOORKUK7twTVSTxz5d1h/ys76sbhUGJdnW1Uqm
	m6PR95RghzbCOj3bSpo1C7d76A2zDvnJ3wflA42Qz+9+R2FI6gkAobhabCSPTcnL5i/ZTr1RH5LWW
	CKTwyG3Syw5xQc6t3FDNJzAtYZQwIMPC9ixMeZoTWoRZA1h00OH7uZsrRLU2t1cf8V/zEqdvkdt9T
	nhbj3YZr5oMsWiOBAB0bV6zA6xO2Dc5uUQUuOGmeoIh1M24wAqwZw9KXL2f7eCQsQ62TK6NUDCb9E
	nxRe2J+ldYNZCiM/p3+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNsO-00000004MXO-0WjU;
	Mon, 07 Dec 2026 01:50:48 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNsH-00000004MQB-3j0b
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 01:50:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608241;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XGFTSd83bkKvF0P9aNf8K+bov5Tb/oa3VibBEWaC/Gs=;
	b=d0TFDAWOJ8aFshcB3IiBYPptUwW4TKWuNhBFzlfJ2Rb7DibAst0k03vN6a3mYOqigOcyPN
	0JCZS5mkfweMXd1M1nbjDAJFVn/CxPwSMby39lg2y3aZrGDSR+6Vjp8O8FwNzpeRs0qcrW
	80Aq8JSzr8+9QIk9rHRmLjgQacTn0Eo=
X-MC-Rep: binary re single
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-279-yfwUUXrvNAis6iVKm38ngA-1; Mon, 7 Dec 2026 01:50:39 +0000
X-MC-Unique: yfwUUXrvNAis6iVKm38ngA-1
X-Mimecast-MFC-AGG-ID: yfwUUXrvNAis6iVKm38ngA_1796608239
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9308eafb465so668991385a.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 17:50:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608239; x=1797213039;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XGFTSd83bkKvF0P9aNf8K+bov5Tb/oa3VibBEWaC/Gs=;
        b=xwLoUqROz37Z7So+TMEewRSsnooozybk621ph1Vi/HC2nOwAI2R+TcIQRrppcmG1x/
         Imw+HvvcbSGkCHj6nU84HIUF+JEv0/QB54djn8wlHFyuaTxu56cFKU3J99Wih++4tebt
         Ejgw/Y017MXAlRO0hFC43TnbRaUdPnemySEfGh4uvGDG0BNV033X3pwxoK1GgmmzWxT4
         Dlev2qPWPHjWosZ+IIgoYNyXh4Y8pQIJrDhfsMFYVerZ0A5xaRIOkE3o/Ncrdh/P4Se1
         vsaMvdPblBtSEGyG4D03VIkFKPO6LMhxsHRafbS00tDW8Zq5wOnhee1GlbU3FJ4kw3++
         IXPw==
X-Forwarded-Encrypted: i=1; AL+hErGsgCNov4d4GtdDDfkABJjKuuvAboiVZaQeoJ/aXq0Rh0Pj/BTXTEVKjIDlrv9zj9mUB/1H7JfNi82K1R7aR+B9@lists.infradead.org
X-Gm-Message-State: APuU4Z9ksC9K5bujtdTKxCRDOJV0lVAZNoLz+bpcwAuUtTGF+AnD0iaw
	HA/upfUEHL5zlPRjTe1jGEiuBfawuU6A+DRdh7D+jFYTHalXNcVkJ94NOnQGmdO12vgXdzQR7H7
	2+1yI6f6Ku7ZZ4Y5xmQpIxrAMAENeYFnkYQuE8ti2hlwY3IUCYTYhJHWqrApa3+jtnM3E2vbkzg
	AU
X-Gm-Gg: AZFdTZfcaeaE7R8lrEVRXkhLjB2VpG+ejfav5P7RrkkuJ3oZXJT6X6ABLwp2/3Fnxlf
	nyvdN0uJ4Ar8HdMyjSdDLNsOyDY/cSHG0y+xC8p3wMHaNXWvP9+fczsgrmCBfOVDu5bFqmYcE3+
	ZIkkBY/lFoZoY+D5RzecFyi8Ec8CB6YR4haxpC7D9bV9KiXWlPFTW/NAKsyDMQh7RoFKsdeHEnV
	JCmjdduM5u3hOPaPm4nu2FBSXDxwbyqvndYJAfSl6U5dbLxKepD3/7G+3oyOCJE8nSsojlm+HXy
	6/ms1Uj3r/+CtXtZ6IAMu3HqrM4dZGq6+AKmvp6PlQ9o5O07z5Xfi6Cx4HaAhrYuxue1CG7Qbn+
	bFTefDm19Y/jZCuLyvRJ25UjeTZodfyK3PVyumirbTn/OtVVcOey1FRVRzIviNL4ctigKHyfRZb
	m9ZyBVQSZQoNZWiBwrpaUZ97bUTpTFY7K4sz3grrL40HnHxzN9x0hMdvUE
X-Received: by 2002:a05:620a:1330:b0:93e:c12c:fbba with SMTP id af79cd13be357-94a82f283e8mr1411792985a.71.1796608238592;
        Sun, 06 Dec 2026 17:50:38 -0800 (PST)
X-Received: by 2002:a05:620a:1330:b0:93e:c12c:fbba with SMTP id af79cd13be357-94a82f283e8mr1411789785a.71.1796608238046;
        Sun, 06 Dec 2026 17:50:38 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:37 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:36 -0500
Subject: [PATCH v4 3/9] interconnect: allow sync_state to be called for any
 device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-clk-sync-state-v4-3-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Maxime Ripard <mripard@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1865; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=ssxml4z9AFw9OW1Xb24UdjP0MBOdP1Zmnnk6jU2+2rE=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK5OCl1y+Nz+c1tviq8/EB6olMQp+fuL+MJXEmuXz
 +mOXyW1tqOUhUGMi0FWTJFlSa5RQUTqKtt7dzRZYOawMoEMYeDiFICJpC5gZPhYvHBuLK+tNN8f
 rod/2q5dXnj3/+wWl6YFiVqpfx1WTfBmZOjmKOMVKY1kWSCSdOzE7r2bZqa+kzT1WbgrZH7XhgV
 OJYwA
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Lf0KFOu1G5r5ARzHaCcg7vEVcqmqNkkRqHoWivF2-mI_1796608239
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_175042_012908_8C48F2FD 
X-CRM114-Status: GOOD (  15.06  )
X-Spam-Score: -3.8 (---)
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A single device node can be a provider for several kinds of resources
(clocks, power domains, interconnects, ...) at once, but the driver
core only allows a single sync_state callback per device. In preparation
for allowing a shared sync_state callback to be installed, let's update
icc_sync_state() so that it can be called for devices that are not
interconnect providers. In that case, icc_sync_state() will return
early.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/interconnect/core.c | 28 +++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
index 802f07e806d5..88b9f5552587 100644
--- a/drivers/interconnect/core.c
+++ b/drivers/interconnect/core.c
@@ -1253,12 +1253,30 @@ void icc_sync_state(struct device *dev)
 	struct icc_node *n;
 	static int count;
 
-	count++;
-
-	if (count < providers_count)
-		return;
-
 	mutex_lock(&icc_lock);
+
+	/*
+	 * icc_sync_state() may be called for any device, including ones that
+	 * are not interconnect providers. This happens when a device provides
+	 * several kinds of resources (clocks, power domains, interconnects,
+	 * ...) and a shared sync_state callback is used for all of them. Only
+	 * count devices that are actually registered interconnect providers,
+	 * otherwise unrelated devices would bump the counter and flip the
+	 * interconnect framework into its synced state too early.
+	 */
+	list_for_each_entry(p, &icc_providers, provider_list)
+		if (p->dev == dev)
+			goto found;
+
+	mutex_unlock(&icc_lock);
+	return;
+
+found:
+	if (++count < providers_count) {
+		mutex_unlock(&icc_lock);
+		return;
+	}
+
 	mutex_lock(&icc_bw_lock);
 	synced_state = true;
 	list_for_each_entry(p, &icc_providers, provider_list) {

-- 
2.56.1


