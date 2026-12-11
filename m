Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2D9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 01:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0xFHhic0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TDwH4TpY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d2DugLdABRRmIN+Go+QBGIWPXmnfSbMYjb5qsfflB0o=; b=0xFHhic0XQvGLx
	vi//XYIY/ApGgHDnW5HZj+ESdS59Q0mqmI+Hp+qcV3uLdoutliZv13GIZKpxP17z1INSDCuawp9Y9
	rFuYW272kvzBTSt9pFzIRfucuoYt45kSQAhgq66BXAkve0dCr8m/VTxehreQJ98T20VovjJksz6H1
	WFbkHjXfp1QnsCef85mLhYxurTg1kI4XIs50eNYWHFwZv/rIDKMILHliap0x/ol5SPNYiJK6Qgk4U
	Zw84pvri6+wqj3GmGE+KgRkj+iIrwG0E5his1z8kPAn9HqzuOZQA5pkbkPEMJKmloBOXpcgHa524E
	WMa2mt2AJu01YEQf/A5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpl0-0000000H2NR-02wk;
	Fri, 11 Dec 2026 01:49:10 +0000
Received: from mail-dl1-x1232.google.com ([2607:f8b0:4864:20::1232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpku-0000000H2IC-1DKU
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 01:49:06 +0000
Received: by mail-dl1-x1232.google.com with SMTP id a92af1059eb24-1b546061d58so1041057c88.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 17:49:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953743; x=1797558543; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d2DugLdABRRmIN+Go+QBGIWPXmnfSbMYjb5qsfflB0o=;
        b=TDwH4TpYJdjPLOWGFj4fA7ro8oIvhNqQJwe++JM2c4ruwYNS7lSKocpHTz3FTcm5og
         viwbR9E0epERP+aV7FSj0ieD3G6m8vUWVs/Hb8ZQtNQexPNI2T/me8WohsU+oF6EUYqB
         ZMDnm7G/u4uhwewz0uf9LhQwcJE/emWZjXB7w5BYQzHFrStoDzgomhaRa2uQYPqax3l4
         3td6FQFmgIBk0qpaJ7Wky11aFp80OEe/N6/LnEoJeUUY6gqfzLNwRXjRq3AVq4jojsUY
         N+VRDcCjBQoZq/AXqZrboBx52tM576UpXHURQXHj1ECe0KR793yiVvkn7CddfmN5Q8qe
         QUQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953743; x=1797558543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d2DugLdABRRmIN+Go+QBGIWPXmnfSbMYjb5qsfflB0o=;
        b=cEfhXaXfo3HM1PmNfgqdkP+Mg1yHsTz7wnehc/Q0c3+5+o1fJusQ+a9dWT1GKAYhXQ
         bE25/ZjUZxkBpdalIQiqrzN9Q76kP5QPcFh5VNFK6REk9BjpZ7KFQTbyVWyqgJOyzelq
         tCUtH6Tc4eKSCCVhkjcM0KG8MN8JBRw532z0sqy+J6q9gCOPPQ8G7Ul/HHgwDqNY+/4j
         HZFVnU5j0Xs7zBbcMqnPDaWdRbHYrtg8ZWVDAyScE+KFG0vJYQQc47Hfkm1GmKE1PkQC
         GtYjhMwpgNE4vbje+p/RjblpxeY7hTrCCf+RN6ncLcgzf1sOnm7eKcgznogzK0j1UICR
         dPow==
X-Gm-Message-State: APuU4Z8a5JiGEEH9Ml6zqm6TZGu0xHeSz8V6tH0FB617cgjxEbeIMlXx
	oaHnfBfTvGendnyErzlyk2g8+o6GFSvpf2kVsfWFPiyg7599AVp7bBMs
X-Gm-Gg: AZFdTZfzJccVent0BqSLpXwQsIOdxUliP5RKQPVplmwQqF2Ec8HqwcYz6SNIdlwFyG/
	x1eB+b89V1BxHaSF0zkKHOAx+rGYGW2EhuQHTH0aHlK3Z51l9m4TkFAKdJYobD/Azg+i0jD8gLT
	oDdhuRK+Qj604srEPxj2z+t+1KKnVTLiT3gOKBlOWQOcr47Sbm6rx/yPXo9mxiulxMok0EOD5Jt
	Ajj3N2DhFs/AGxXMM6UWcBYW5HAAhEijqM6jSr0VNzY+bbfVDiSernzHG+WTHjBVP+5g+4PznqP
	GwudL8S0qf1UbN3InyIO/zxFUgT/sf2xuadh4WjR1qaT69iw2xGFwV6jweRHK6dPgL4oZFlZtYC
	8dIrjm8Q0JAE1tGtLsBzgDfjQD+x6VK+UehLng973XKazGZOuUOA7Ar+AXMyoh/OR1zvt8+AG9l
	2y36R7vQHoA2ymk/uALtMEGA+5x7PfdRF04FzBISan2enQQ5WrjfBVZjh0xhp/albyW/Lq6JK4K
	VoXUv421E5r0xYpiaRDrcelhT/HaWiDZPRjMWs6wCEX2KH0JF4AmeT4D9V5VDNt8XssshbuElQo
	eI5j1va14Sg8v2v8XpGYsAv+y1nCc/CMokLsJonldh1FL2xdBXvI9fYFcQ==
X-Received: by 2002:a05:7022:b157:20b0:1b5:c3a5:3e6 with SMTP id a92af1059eb24-1b614ce95e3mr1258584c88.0.1796953743338;
        Thu, 10 Dec 2026 17:49:03 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c27e80sm393283c88.10.2026.12.10.17.49.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:03 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	netdev@vger.kernel.org
Subject: [PATCH net 2/3] net: airoha: autoremove offload provider device links on consumer unbind
Date: Thu, 10 Dec 2026 17:48:51 -0800
Message-ID: <20261211014852.2956651-3-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211014852.2956651-1-yyh94306@gmail.com>
References: <20261211014852.2956651-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_174904_492421_9B2B9EF1 
X-CRM114-Status: GOOD (  11.64  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

airoha_npu_get() and airoha_ppe_get_dev() create managed device links
between an Ethernet or Wi-Fi offload consumer and the NPU/PPE provider
(for example during mt76 PCI probe or lazily from Ethernet
airoha_ppe_setup_tc_block_cb()). Using DL_FLAG_AUTOREMOVE_SUPPLIER
keeps the managed consumer dependency alive after consumer probe
failure or unbind until the supplier itself unbinds.

Use DL_FLAG_AUTOREMOVE_CONSUMER so the driver core tears down each link
automatically whenever the consumer unbinds or fails to probe.

Fixes: 23290c7bc190 ("net: airoha: Introduce Airoha NPU support")
Fixes: f45fc18b6de0 ("net: airoha: Add airoha_ppe_dev struct definition")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_npu.c | 2 +-
 drivers/net/ethernet/airoha/airoha_ppe.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index 41e3d0d19..2aea420bc 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -630,7 +630,7 @@ struct airoha_npu *airoha_npu_get(struct device *dev)
 		goto error_module_put;
 	}
 
-	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_SUPPLIER)) {
+	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_CONSUMER)) {
 		dev_err(&pdev->dev,
 			"failed to create device link to consumer %s\n",
 			dev_name(dev));
diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ethernet/airoha/airoha_ppe.c
index f5369c457..43542ce73 100644
--- a/drivers/net/ethernet/airoha/airoha_ppe.c
+++ b/drivers/net/ethernet/airoha/airoha_ppe.c
@@ -1565,7 +1565,7 @@ struct airoha_ppe_dev *airoha_ppe_get_dev(struct device *dev)
 	if (!eth)
 		goto error_module_put;
 
-	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_SUPPLIER)) {
+	if (!device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_CONSUMER)) {
 		dev_err(&pdev->dev,
 			"failed to create device link to consumer %s\n",
 			dev_name(dev));
-- 
2.43.0


