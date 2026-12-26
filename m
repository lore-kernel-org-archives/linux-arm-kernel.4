Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330BC606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 17:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dip3QxS1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CaqNTVab
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0i37mgEjf7olJF56xD62RdzhShsi5+uJrIGWTZ0QEe0=; b=dip3QxS11eb5QolrzmGJIly0pV
	llg0paWS1BlYJO3I+OD9JQQz7LXnw8UvdVSwaenlNoRYaQ1cLIWx5Y1vksU66ITzxm7iAIuNuBiQG
	v3KsBSx0KgfjWIysMSVo3FDlAf33fmhm+Iq5+M5Uy0wfJFw6lcclRSuukjk1/oyIkRZt+qje3WpKv
	Yh8yRmGxTWZLckvNruePOL5x2E87XqmQbBuycbSzdlT/cbLGhaYNgmUP09A7tBdyq/YyKQiQDZLRT
	MVnLJiv32ihSTJ2mNQIPNB1+OpZhiF8VpCU0+TOI5viZaL1Ew4HdpR7crCm8O0CRVoQDKylBXBX9N
	aRgruSgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhVSz-000000001kR-2OZY;
	Sat, 26 Dec 2026 17:22:01 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhVSv-000000001k3-2uhK
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 17:21:59 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so1870864a91.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 09:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305716; x=1798910516; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0i37mgEjf7olJF56xD62RdzhShsi5+uJrIGWTZ0QEe0=;
        b=CaqNTVabrVKsNijH9rSrHynb3OpIpWejDPnYyY4C8iHzocBYEhc1lsYtbC2yF9Nw2N
         HkqdXVENnQqzajJ13XKaQhy+0pUwuVy+W7APEi/vONlpHGrEkrKVKCxNKAagRHe4ZMIB
         NEKPpxC88YZuKhnHZPPHdPz0UlNVqwYsFg7Gz0T8yWQ6ri7jtvjspoT9Tuh6JKQz/75Y
         YhPdLNMqTuO7AHZ1qr5FdSV09Uvc8PQaeeTjJFIVm48U2aAjXYumGUBIahh52Ah0Ubvs
         swLXrSEkx/8h9EBUKmkHNCFzxckrJgzZ3MQ9FE1ZcFaXyDmiZvY5j4apuzXAM20AeAVC
         v4Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305716; x=1798910516;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0i37mgEjf7olJF56xD62RdzhShsi5+uJrIGWTZ0QEe0=;
        b=Fjedi1e0l0qQ44r077JPYroeIyCxoWk7fdsdMDiHcFGkGB0PLM0k77XYN7GnTU9UcJ
         iY5dxiwAl1PNHJw3hgX/rKiG4k9sMDqHYw+Yl8Vz63Ty5IEbibz8ZE+zjA/yPm4N+p57
         Z/4nEPicwM0od6TdGvd4gyOtmPQGy/yFHI0ZBGmpv3hNtYKb4hxk/L2J1NbNO0d/c5u4
         UPzzOwhvByHX53IbD78H+N0TKw2821sV1+rlIQz9j3omjQ2VBH+hcZeYlMHG/L2zFmMP
         2XS8evfokC2I3l1yyU1fGAx/S2IpPCRJzTXe+jR0HJe/940poBmKu9GkgFfgWTnqoXP1
         6P1A==
X-Forwarded-Encrypted: i=1; AL+hErFvg63fG8O+cy+CAfBHaWjJcN2CTfbCBc0eV4MkurzGa/BXLyVMswqmXNtXtOU1mlv6kQtyRBFcPpgKcMPqGyro@lists.infradead.org
X-Gm-Message-State: AB4q+uE5xXdDwN1qtqxWq+SqrUrNWuJTlhlz/hlXCp/9YzP8MusMYHsZ
	f7EiD3kHkgyk9Hy8/pc3rRpuKU/fhmYrw9il2FcCfgamyf01d3/frq8A
X-Gm-Gg: AZFdTZdwUT3jH9HQ2GGAufxcq1ejJ0D2hW0YDnzT4JiYxOGfMIarLRa9J3DusHFEpLU
	V/4qnkrBd8OiU2NhmtZCeay/z2rSRqqZDEd29PnzzY7Ka5UaFinvPPCmtR014UzYV2L5nRbKOWp
	apDqUWq7OBz21Zh1KTTziA2n8Fa/tOvMiAOBlo6CNG9PBvjHOi4r2jk81FdRMROVLaMOshGjZJH
	fOzlQtDeJMIvIkwok041PsMoNlME8x9IjAt0qIYRsNbksRGbYEUte3KN9IFmQDu6O3s3JZm7b6V
	s4t5cVh1HaJk6pZT2x6lTpeY0kg3/X0XDLsF137Du3iz8JLP44eE9vk4dG6z3370P0MiacZuWIX
	DFg66zda1oUw53RLK7dJSKW1eiZkA9jKePxRmQRNc1W3ThsNq/CEwXML8JiZI4yBR1N25hFBmSD
	8BtN/kEr88A/cGY1yYtM+uUZbRhgBvBITf9EQl+JlXffLroDcAO+39chNWF1JVpV2ibYrnkaN/d
	ljL3owXgH8n3Kr33E8DEbHXJrUzfdQj3Fw1Lifb/lrWCiEQcYxrXctHXJhnH5TVOw+5eJAn5NVl
	v2lbOXR5sXtsOgDUmMVGx8qOanGAyYXK7s/6MSL6II4zBHKs6X3DzXxlZZdCaIacNeXo3Ma1KOG
	nbL/KmrlZCu+/SrLH4xOHQd/TCbIdiJr/mQ1wQW2T+W1G55ViPxvMAnx9R0AX5Zy0OKTbFQ==
X-Received: by 2002:a17:90b:5101:b0:3ac:ffb8:1809 with SMTP id 98e67ed59e1d1-3bbbb7d3e49mr11184977a91.39.1798305716473;
        Sat, 26 Dec 2026 09:21:56 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce44d36f221sm8699389a12.15.2026.12.26.09.21.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:21:56 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: linux-pm@vger.kernel.org
Cc: Aryan Sinha <sinha.aryan03@gmail.com>,
	Nishanth Menon <nm@ti.com>,
	Tero Kristo <kristo@kernel.org>,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2] pmdomain: ti: fix device node leak in probe
Date: Sat, 26 Dec 2026 22:51:33 +0530
Message-ID: <20261226172147.4575-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_092157_838135_1C061BF4 
X-CRM114-Status: GOOD (  13.09  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

for_each_node_with_property() takes a reference on np each iteration
and drops it on the next one. The two allocation failure paths return
from inside the loop, so np is leaked.

Put np before returning fixes it.

Fixes: efa5c01cd7ee ("soc: ti: ti_sci_pm_domains: switch to use multiple genpds instead of one")
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---

Notes:
    v2:
      - v1 was not applying anymore after the devm_kzalloc_obj() conversion,
        so rebased it on next-20261221. Fix is same as before.
    v1: https://lore.kernel.org/all/20261001162755.50666-1-sinha.aryan03@gmail.com/

 drivers/pmdomain/ti/ti_sci_pm_domains.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/ti/ti_sci_pm_domains.c b/drivers/pmdomain/ti/ti_sci_pm_domains.c
index efff66bf6..101636b8e 100644
--- a/drivers/pmdomain/ti/ti_sci_pm_domains.c
+++ b/drivers/pmdomain/ti/ti_sci_pm_domains.c
@@ -272,14 +272,18 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 				}
 
 				pd = devm_kzalloc_obj(dev, *pd);
-				if (!pd)
+				if (!pd) {
+					of_node_put(np);
 					return -ENOMEM;
+				}
 
 				pd->pd.name = devm_kasprintf(dev, GFP_KERNEL,
 							     "pd:%d",
 							     args.args[0]);
-				if (!pd->pd.name)
+				if (!pd->pd.name) {
+					of_node_put(np);
 					return -ENOMEM;
+				}
 
 				pd->pd.power_off = ti_sci_pd_power_off;
 				pd->pd.power_on = ti_sci_pd_power_on;
-- 
2.46.0


