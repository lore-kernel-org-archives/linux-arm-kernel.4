Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D53606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 22:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=idCZqd7y;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GlTDVcB1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=m08tK2zVrcRR+LLeiy0vBj3MlX4fChOXk3FVLx2XaaI=; b=idCZqd7yS75/fz
	SetCh6/JX0/5KXZslo1KyqpVZx3NvndfFzXACOV+i4FlCzXsEZqm70XpFFrjHhgqUlbMGah1ejlQW
	hnxn5nMZAnlfXI0LF9ByXCwXV396KmyzbrwmsAovEN/PPEDM/9NsRCG3venOMLClNtgnb08ELInmm
	5i6Mt5Rs/UYlsE7dzxTPtZoRwSJBOVHs9Yp1N9TDnOqlK26VORFRiDBWpsDuWl/EhzqHpAXkmlJZv
	ds1+ItVik0KwGUjWKmTcqHU+wtlJkWXPXQ1Dtbjnquf1lMri/No9BxYe7ZblifmgafPPuU3UER5/6
	1fI4R0etbrbdd5EV2vGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2E9-00000006XGf-1fhn;
	Wed, 30 Dec 2026 22:33:01 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2CX-00000006VDf-3TH7
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 22:31:23 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4f157907a7dso2767599f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 14:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669880; x=1799274680; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m08tK2zVrcRR+LLeiy0vBj3MlX4fChOXk3FVLx2XaaI=;
        b=GlTDVcB16YwSsFWEgPp+3s8FRl/5VYjGBMORdrOu5m1SULnr1N0vkwTNIppvo6tojq
         +yIQ31uoPvbchEic18hfRyP4t97YiQ5ZBBpj+WCICPnVDQ9srxioM0UO7K8vZKmPJlpA
         91Af9IzQt/cI0Dh75K+qo23Y1x+x+wnkLjFXfdsvV25XJQcwasY16UwWt4qz1WhoesZT
         KS351w+8e5slSsi80dYtYlftxg1mZosU30QvQkYVq228RUqAPTsi0As/jJlEug6aFILH
         k81xfnCKEXSLflu7kddfhl5RNtk7fnaNiI9GZQmGSsKFcDddIJRjji7qesD5Fpa6zg5n
         6Ugg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669880; x=1799274680;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m08tK2zVrcRR+LLeiy0vBj3MlX4fChOXk3FVLx2XaaI=;
        b=oStlF9PkLQr5df6UrPuuR2zz6Cap7fJxqB/2e5KJQpU8NvJS52BTI6j5WzX5nBH1Lj
         ShaeG3W+3Z8DbeymS8FGSe0cQWTMSMH1EjC+AWFixUOBWruxXFTtIfcvuNcQyDbw4Vmz
         tGeyh/H0qIZ54BmUoLSTCaByiKKv75zuI5A2ieAYG8348r6LTcSiqcG26uDp/wu08hFW
         gmpKz3K8Ts7Xm+i9HKxlYT+xC+hgR07Kk/NpB5+BVtynfh9OPU6N05sQ6da5XY63qez6
         jpFd64JCb9bFTuPkCYaztTpyEiCqbW6JVUJSEyZkkII6cXEBtvnV5DQ1CVSEaGG5qCQU
         3rrg==
X-Forwarded-Encrypted: i=1; AL+hErGfQWpS3i7RS0/SfKB5232Wvoh4/SovjgxyVdNPuJJloWF/1BBsv6wP/jPnAr+h4NirNoXo5FEZEu5bMgeJvka3@lists.infradead.org
X-Gm-Message-State: AB4q+uEO/R0SD2gdfopMOJaOeBFtL9A3uaxJko0rqqHX1TocsfWn6aSx
	YW1KbAAUM6zrUm7JkBA86XLWT22FAArER2FXtWSjih5+EIkK+RRhhfdv3tFNOm+3yAc=
X-Gm-Gg: AZFdTZdCZ4WKu818VPKfQb+Hzq6XTXyB8sWaUtBSPCXrqvQ8Bzo8Iqo9scPxanERaMi
	KAPDMs0bGKrV7Tm4tR2dYDT05uLQcM7EMuX40t1ad+Kx/UBxbE8VfijXldSWkWAyOamdnay/tCM
	BtFPA96aPicWTaKQstt10hy/m6FRyGx/1gY9NtlB8nhWAiUr6MSVHyvklDhXJfJUcaDyFqUddCA
	VVrLpiXx58u6JrD5cadDagnonKMLQABgCsmrhAftAsC9ZCC5NH4ViQxrVrjT5B8zAVKBC12hiuT
	+Bgtf9RJDE7PTpvDLuippi7habtN6t6nNM6EuVgfsvwmWwLkXoD7rn2otQJPreFm0euom9JZLWA
	czEHWpmggkurdHY6MnMSPqwU2xImxgMmhRNjd6hqvZ5oIiBCBUlSm8H71QZUCbVpwecm0fOWG9D
	+csSmcQHbEqmVfUhuV2GFC/WzQ/r1gZLlR5oMJyUYmIkR3t3YgZ3hUfAKk/xwuKbY48oDznIWl8
	xduB3fgJNuGkQRF/r+iLtjPdeCGEZJlL4MXgERFsD7WQqU4sLudIOTQ9GKMdKwAR8Kej2jMQrbC
	Dz/UHuT8392vYlj1RMWHuU4jFokkpnBZmMTGobsh73IFSnbtKQIfxZztVM4+7i+DC84HdA==
X-Received: by 2002:a5d:5d82:0:b0:4ef:9595:62bb with SMTP id ffacd0b85a97d-4f00def14f7mr46356051f8f.32.1798669880316;
        Wed, 30 Dec 2026 14:31:20 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm56762549f8f.48.2026.12.30.14.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:19 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:50 +0100
Subject: [PATCH v2 15/15] clk: warn when a child keeps its unregistered
 parent
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-clk-ccf-range-fixups-v2-15-bfa55375deb0@baylibre.com>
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
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1033; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=UspSywDX+cfRLGEQlM+eNjln4odrP6oXjcoImTUDV5E=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVITt8erqScvjN0o/40jc/mPJ/+3HAuKNMps/Paln
 +XQ26w3HaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZiImD4jw0U14c+X6sKe9sVy
 F911ehO0IOXntYIgyzkHJZkPnRDT28PIMKVpy+2JiVHPNdcdkpz0je+x2FINq75u6wMn3N6bmy9
 4wwcA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143121_953707_3B370431 
X-CRM114-Status: GOOD (  13.47  )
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

clk_unregister() moves the children of the clock to the orphan list with
clk_core_set_parent_nolock(). This can fail, for example when the child is
protected, and the error is ignored. The child then keeps a pointer to a
parent that is about to be freed.

Give a warning when this happens.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 032de2731408..c5e4be1f8910 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4780,7 +4780,9 @@ void clk_unregister(struct clk *clk)
 		/* Reparent all children to the orphan list. */
 		hlist_for_each_entry_safe(child, t, &clk->core->children,
 					  child_node)
-			clk_core_set_parent_nolock(child, NULL);
+			if (clk_core_set_parent_nolock(child, NULL))
+				pr_warn("%s: %s still has %s as parent\n",
+					__func__, child->name, clk->core->name);
 	}
 
 	clk_core_evict_parent_cache(clk->core);

-- 
2.53.0


