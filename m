Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE10606A333
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yug/7fZy;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AMmUb5CN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PH6tmJdK9rGURguUWg394TeeLGGVc2HCAaMjcynEdzs=; b=Yug/7fZy8SZPFm
	GiST+L8QNyCCQxIbobZqqam5DTNh2ifVpxW0MqoOMsfhqvUAxjksSek5com3UjgTTlusTYYF/xlfG
	yww4fWWEmZCt4R1X1+WGq31jN8P0SUB3aj7IldoiHncvscSZYZx2NjeiAzzhpvuKX30m5gibIx9jQ
	9AEKMR3w9QrYT1+qbrNIyJvkpET6U5SBb/FO3LCZktb+bvYXbfavsMlfaOQoOkzT3yLzno3Db08Ty
	5QGIXnUHoDjtC5UZuSLn4LYFOidrefiz8wcAWGtlsFCGrBkxXMtkDBI2rSU5nMFGjJwxDxLPZibiz
	u66C8a4jz4gKOjpabIBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQpk-0000000029M-3p0H;
	Fri, 04 Dec 2026 10:48:11 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQpg-0000000027x-3TX4
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:48:07 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-48e47347279so542007f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:48:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796381283; x=1796986083; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PH6tmJdK9rGURguUWg394TeeLGGVc2HCAaMjcynEdzs=;
        b=AMmUb5CNlrEO2DU2euY388sw/V9fFb4JCAVvhKpw7zZPXLyGkJ4xyQmZKVKArxbXV5
         bctKC9GCXye9YPq2/PhxaDpLK3FrP4RWkT1Fv9cU9DnzF/8gr3e6CAl0iEn965auwpe/
         GMWl4wQ3DMF9c/dWe1Hbkvk6n7y063bLs3JVeKLoQRM844AFW3S5lqaw6dHTJvgxhn2c
         m73lc1dnGxZa6CyEenJ0/Dl52qu7iJS/DkuDNC9PtuZXuciB2aRAtPEAThNDJtaPlbrI
         +mD4rhlX1wZE0CtQ0NwBmTfxGsvEhO42kaUqnNuk57k0fdFb9K3u3wUXXnqeRJEo082s
         6iwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381283; x=1796986083;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PH6tmJdK9rGURguUWg394TeeLGGVc2HCAaMjcynEdzs=;
        b=ZWXz59NulKuuFBLDr5Au2DaQ3JSt6tcNTMYEbD62ZUZoGUsPAln1Bl102UNkGZo5+x
         I5sESlCpjWaOsUjfHzyYP/QuoMeH3cWXtQMW9M7PFcozj411tykkmbDKN/Lsszn9VCKc
         Ofl7AySUbeGehcswbDlwFqDTq8T09CK58wF77SuF+A3R7HMMjZXjl03rhA5QAaji8nVf
         Rwh7Id8Qdkb9fpaBnWgykj/hIf5hxQitXCnl0UEI1TKmAPV1JJBAnPUHc3fFBypUDN0u
         GabN2Kl9D1AaO3G3Davs2aPjDAzgBdQCtLFrLOfh4GosUS3XaEqol+8kx8paSqj/G9Tn
         9FCA==
X-Forwarded-Encrypted: i=1; AL+hErFIR9X1nqXAUO52rvZ8fOA1gGG7Qq/wedmirxnTs5MFN/h4qiKY6mJx9ssxAUc80k0KLTu3M4q+BKVgGdZwCMU5@lists.infradead.org
X-Gm-Message-State: APuU4Z967JmHrqGzbjnkXrkt76wBESe18JdtQl/+pkDzYuN+daaKHZC6
	7ILIvM7bc5rtYdarWpG8vbV09PJMJzYs6b3x2qxX8K8AYqsIL9VwSPs695IycbDUcp4=
X-Gm-Gg: AZFdTZfNsTL/tujJPHTtD3wOUrv1RoNq2UdBDWlDqU/+q8aV7ZJtCAnoxgopuN7KOJC
	Ne3aU38HkU2v63PhG5BvIuoOfF/mh9LKVtmtt5f9+TnkloWNOxd18qBQTlRJk7ZI6tA2Pjn1o8S
	a6HGmcrL5um4Nt7CisMFRNszaDTsy03jvO+FmOhiLnFTSziT61cmMZS0/6fcPSXe2IpBKghE16k
	fsxeJAVW5H9+XyI5kHqDNbMGBlIx4JoFul2n39Qju+OLUXELMPE2PJAcv2LnsgzvDmPOITFlOZv
	1Ce/U58a2pdGH5K9dCLbFYdnv/V3Id2o1skD9kksF6WeGZszmYeVVqHKJ/Vl5KeZRi9cpwA+FYk
	mo6dg4OXUXVQEC9cJig8hlEzKdGIhAhqT63M+KodBIjEZefCBW4MHdGfiuaS/NSgm8N+Ph3g4Ou
	wwxYQAHeQg55Fkqo1qRGHgwDQbbzDWIzbNXZHHbZbVlLW6oECyNkWRJBOcmDKA2aLX8rHNUr1PZ
	MlDfQl7UBQa5vkEjEjX47aFf4BxZAenuBHR025fXwzm0aZ/8HxevSRaIqxZRI5VCoLvAPZcThsf
	DiKthO+6Dcpo3EsmrpXkRPzMi4ssfr51ZKug5aHAUQv85eVVI/hbqdk/ZdtFzsdp7i1+seY5FOd
	0bx8RbkgEiCvAHaUM
X-Received: by 2002:a05:6000:2612:b0:4ab:c3f8:9f65 with SMTP id ffacd0b85a97d-4d1e86121d4mr3319564f8f.26.1796381283066;
        Fri, 04 Dec 2026 02:48:03 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d17435e11fsm4720069f8f.51.2026.12.04.02.48.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:48:02 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Peng Fan <peng.fan@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 09/11] clk: imx: scu: Allow untainted use of driver_override
Date: Fri,  4 Dec 2026 11:47:27 +0100
Message-ID: <2c1764e0e6be26c67cb27cdea57a42072f45cd5a.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
References: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=866; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=Y6VOZUqTw+K0KBYZbH+gqEEZMnlfvl0Duc3lHhd/ogI=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrEppMRtuYD/NGb1kg64XUmP9m2CZyqucC4mQM9 OyYWiaprE6JATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxKaTAAKCRCPgPtYfRL+ Tn1PB/9y07dv6inIH0TwTyGxIkjsOhGBnQ8s8EEzVwbWE49pA0BZBs+QLcTyROE7yF3KujHoiXk fe7htYd77gzTz6cCMrCYilT9djCfghhZvzFmlCGtkk7MPGJFApnuPxcA6gMT7crNz+rukBGEn4f zP7Vss3MwjrV7ma2JhJ2/nJctF3cDuTw8PF8dcBbAOMVMDDYnnSWpXpVjEfaYPeq/cn5z219fZn POMvOOoFb93uYoMJumXNzlXgNMk+YRmGobdhsckvWy/ZuspPkc+mr6GlX71g3zOAGxmNu9CfLad j0cPM3tfdAtTpomGh51tc1EHynIdNCgmlUl8W9Fd7JDRFuVI
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_024806_157916_BDECD037 
X-CRM114-Status: GOOD (  14.67  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver makes use of device_set_driver_override and so should be
allowed to match via that driver_override. Note that the .probe()
function assumes that platform_data is set for the device to bind, so it
can very likely allow root to oops the kernel. This is not a regression
however.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/clk/imx/clk-scu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/imx/clk-scu.c b/drivers/clk/imx/clk-scu.c
index 0d034e206c6b..7622890d1124 100644
--- a/drivers/clk/imx/clk-scu.c
+++ b/drivers/clk/imx/clk-scu.c
@@ -626,6 +626,7 @@ static struct platform_driver imx_clk_scu_driver = {
 		.name = "imx-scu-clk",
 		.suppress_bind_attrs = true,
 		.pm = &imx_clk_scu_pm_ops,
+		.support_driver_override = true,
 	},
 	.probe = imx_clk_scu_probe,
 };
-- 
2.47.3


