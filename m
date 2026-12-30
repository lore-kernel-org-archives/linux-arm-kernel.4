Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33711606A688
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 22:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YcBVdvXt;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mJxtp1rg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mjip53Sxr9fWI16pXcW6d3SKB0+urHW+H36ywd2xx3Q=; b=YcBVdvXtfwL2M7
	WTQEYw8zk61zIZ3sKZYBm6MY6g6OI/DoL/uV+ZiyXOUbmPJ7//jShNQNB3ctcRI9Pz7K9MtVaxfOP
	1XcD2KrFWkwEmgkwBR4ExmERhYzhhATCE41qYHkvtKwkaApq6Cw+Qj2776r+lGTreOYX6PYVPXExT
	sT7o+G5SgYY6QybBn7btDjuf9cIA7tBXvyPEnpG7MeX74CrIPR4U9ZW6xC7YYL85ppDk/ebNpT+mU
	20ZrSx+omd44DAyAK3RjTzWpnsTzg/0AkptkjHRqVFnFyp1lbRlpDmqRsQ1TY8k/paF/BFd639gsj
	KrdDk1x6LRuBY2R3CQpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2Ca-00000006VGt-05Vv;
	Wed, 30 Dec 2026 22:31:24 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2C8-00000006Upv-3DyI
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 22:30:59 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bf48982fa0so511905e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 14:30:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669855; x=1799274655; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mjip53Sxr9fWI16pXcW6d3SKB0+urHW+H36ywd2xx3Q=;
        b=mJxtp1rgG/K8yiioBwcuAkx+vNh9iR67pwTWQqKh4Cl5Wt9StuDvtGQ17QJ6p70G1U
         aPWIJptxA8NQUL5o5J9wojhrBhKajv7QkoBW3a1ly8W1nF8YRNfE3+NhGOw2ymVePUcn
         QECQ6deUPLjQN1t5oGbwaoqaKeZsL5pd5DMZEOTt8Ge2yhvuJ3ZVf+VjCQkl2sdyvum7
         QsaEwfpH0/vUjOHwW3AENnyTDVlffrQc4Vnba/yy1iTQlaiMUVbpeJaj5u983WkMe2Dt
         DP9zkEqwoMBsTb1bDGMoOX4PlHM80Az1ERLYQG8ZxSB3cvpB60WAlL+LpRJWc5Jq9nN9
         OXHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669855; x=1799274655;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mjip53Sxr9fWI16pXcW6d3SKB0+urHW+H36ywd2xx3Q=;
        b=t2p+1v5rBt45UZwI7x+6eYdLP6yJUhs1u8tY5JBWPbVfHf+DxsTH1c2/9VBhLEXogg
         24O1PVxLxayc402k7m+6JPABGGMfHuYw1aNO6S3yZ0GjRSShaToaRk3oRXe0BvF0Nqxw
         QiPjc8wxxQA1T2AxMITzJew3DDsjMELfjdqOqBKf6CZDUPHYz9CrmahIlKqdp2Ja96b0
         bR3LdPlKJyaS4D8lpCyloLA4mIvHMGLDebdObKQ9NhE5w2LMYtylvORjSnMM12XEdOi0
         z9dyCqgmOCuD9vrhuFAPsOFmN1mTO/zkkF2gW/s3FkLNKegHMpIf4ZfKWcaZmtEYeTz9
         Bteg==
X-Forwarded-Encrypted: i=1; AL+hErGeh9qzfX3jQJemNRyzXp65AYeRrjYL5N3OYPJJ5d5hmfMpvjTmicF5Vd7azi/aV9nkhTMtrybqx/wTYPuzcpEN@lists.infradead.org
X-Gm-Message-State: AB4q+uHEBeSjNlHMKG6eWiTLusRCHs90peX+LMj2eOWjywgz8B2goWnM
	A47ZGftdo+ArBq0cC77NgsSTYCoxh8jQBzPmuDCTWTkot07V+kPB7SNHlSv0Oh+jJfg=
X-Gm-Gg: AZFdTZfozfdXDF/JPNYoJfkVivclfb6UWEfqEQaBcqT4V/WlYWs4U863J91WX29yAuK
	H4aIA7qluierMGs5e/oD8h0iTp6kJOMYxa0VHWjncgcfv3HNyhlKhlLUx4KgsnvKTwxMSxJF99z
	a8mAvbt9cnlApZwCq8Ma2ZcZ0c4o1DEhnC5gaEaa3yATy9+TZF7mkRJhQFUCrQMz8r2+ggBISyn
	Gv6ydOc2iDn/HecUcROiXvL/r11rfXj7l5KPwfukoacsb+fStjQYkRxxvizDPHNpS3m7EMNONw9
	mlzZz6kH+5pSSsxyOmt0iREEbW8J7xNPu11phOzEgxWHcSjjvcfQdvmzjsxqlrf6yuvg0uROjid
	1AlPRjLKEHdxdq3mzi9Yn4J1vCTaYvY4Je77B58gd0Z6qd+qk1skr3Vp6fDFKbEOL8cb9C5wts1
	N8HGMc9f22YDc4PlN08hUw7yDZo1aZQIYtg4HFwKo9DSw3O/cUfvUQjVg2+rZvv68KGXA69ivca
	6uT23p1dOBzHsArgNdb2mDdOBA9/GAm5BZ8rHklamuh3BqS3tuJD7kKT9LkwhlgiU6TU1xzJiof
	nNcJF45C5P7wFwQagr8tiNGvxvVgw1IqUCcGLmKWFxfGD2oWntJbvaZ75ypCbmHAksbHp4trzw/
	iDBPIWIFYxV0WtrY=
X-Received: by 2002:a05:600d:8492:b0:4bd:831c:e8d1 with SMTP id 5b1f17b1804b1-4bdcf8b7aa5mr305706925e9.26.1798669854949;
        Wed, 30 Dec 2026 14:30:54 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm735553525e9.7.2026.12.30.14.30.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:30:53 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:36 +0100
Subject: [PATCH v2 01/15] clk: unlink the registered clk from the consumers
 in clk_unregister()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-clk-ccf-range-fixups-v2-1-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1293; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=fK0N6Ds4EqHERrrW/D883ORZ/CcQKKYJ38OZw4RSvqY=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZJ1SZv3KnZ0i1UmVfROOH6mgUv3km9r9r0+tXc34
 9K86991lLIwiHExyIopstRwV4u/k9T6Mmu6zm2YOaxMIEMYuDgFYCLPzBn+ad3K/N2w9KDf2bei
 bAweb6wXnz++9C6T2x+BnDfnw1z0ihgZGk7IvOlpWdn03u4bj5Dk7VS3fZI59Z9zLmxcoBw7I/M
 KBwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143056_846359_A083510C 
X-CRM114-Status: GOOD (  13.90  )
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

The core keeps a list of the consumers of each clock, to combine their rate
ranges. The clk created by clk_register() is also in this list.

clk_unregister() frees this clk without removing it from the list. This is
harmless if the clock has no other consumer, since the list goes away too.
Otherwise, the list remains until the last clk_put(), and the next access
to it is a use-after-free. KASAN reports it in __clk_put() and
clk_set_rate_range().

Remove the clk from the list before it is freed.

Fixes: 8247470772be ("clk: Fix memory leak in clk_unregister()")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-278501@kernel.org
Cc: stable@vger.kernel.org
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4f6396725057..9ed58c088d02 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4698,6 +4698,8 @@ void clk_unregister(struct clk *clk)
 	if (clk->core->protect_count)
 		pr_warn("%s: unregistering protected clock: %s\n",
 					__func__, clk->core->name);
+
+	clk_core_unlink_consumer(clk);
 	clk_prepare_unlock();
 
 	kref_put(&clk->core->ref, __clk_release);

-- 
2.53.0


