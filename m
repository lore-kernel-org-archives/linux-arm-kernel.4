Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F87606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 09:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fGaI2ku+;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=CYVuPjJB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zqhlEGkCQSLOQ6nKfDIunNeIh2opx2LSd9pH6uUymhw=; b=fGaI2ku+74Unoy
	ujjX+GiP3DxcDdOJvR8S3wT4rW7BomocliIoQLuD/ROo99cnb/VEUwBXfFgStgkgo2QEm26VRufdu
	GJYF74IGz9d0zSUE45xzPRDaHi61NeTHpj05sQCYwOIq76T1WzOSD4u7KWvC+gEvwlfKjinly6wWO
	5V1664gVXqJe99y4nRTAz5u5egs/9UBJE6b2/nq/vMp6HG402yC7FdQ3xHEKZxPtaauGrPJy5eG/W
	3EDNs5dZN5nmOiXvSRPRQetfkeSY1CRaLi0nGr+44O6RVeuCat11SsjKf/vHNpDYV5kGbEiomJiwu
	HRWzpM/oAJTS4MEGNIug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOYm-00000009ymE-1ek4;
	Tue, 15 Dec 2026 09:11:00 +0000
Received: from esa.microchip.iphmx.com ([68.232.154.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOYg-00000009yhk-3X2C
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 09:10:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797325854; x=1828861854;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=o5HIaGeJ2xdRErSMFLv7eAJJQj/LtrhNk/H60mRcQb4=;
  b=CYVuPjJBXwsIVWkznu58Wl6eEIYlDuKVjSqUwSGZD67iT/OBhqFX/d+D
   0KlneqfGsAv4MSNDmsIBqNJ+KPFIfAE3bDyESbSkRDdApVppNUm49Ejmd
   5wpTLEp/W7aXds7KRebLjoVB85EqUSZQEJ0ngDLHjct9B1kXBcqvEDZQY
   vdFSMEnLSVF+Xwj8m0TKvD5k2ly8ayqL3Y0EXLVE4sSEp//zmKqJWWkiP
   K+uXZuETa6pqRqNit8uNBkSSs6hfLmOBsqk9DLwTsOfOUPmpak21MM9/A
   iVyeT/Li/oN2wSXDM+NZXLef2n84SQywyf3UpGIBZA0eh61om97i05MsB
   Q==;
X-CSE-ConnectionGUID: BL2CLqzWSumqGP5xq55Asw==
X-CSE-MsgGUID: d7PiZnBXTdCxvOZEI6f1ww==
X-IronPort-AV: E=Sophos;i="6.29,103,1794898800"; 
   d="scan'208";a="66916821"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 02:10:54 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.85.144) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Tue, 15 Dec 2026 02:10:54 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Tue, 15 Dec 2026 02:10:51 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Date: Tue, 15 Dec 2026 10:10:03 +0100
Subject: [PATCH net-next v3 02/10] net: microchip: vcap: rate limit the
 messages of a full VCAP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261215-sparx5-l3-fib-tracking-v3-2-5f6325333bea@microchip.com>
References: <20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea@microchip.com>
In-Reply-To: <20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea@microchip.com>
To: Steen Hegelund <Steen.Hegelund@microchip.com>, Daniel Machon
	<daniel.machon@microchip.com>, <UNGLinuxDriver@microchip.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Horatiu Vultur
	<horatiu.vultur@microchip.com>
CC: <linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>,
	=?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
X-Mailer: b4 0.15-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_011054_949248_1A782FF1 
X-CRM114-Status: UNSURE (   9.84  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -6.0 (------)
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a VCAP has no room for a new rule, vcap_rule_space() and
vcap_add_rule() each print an error. Rules from tc filters arrive at
the pace of an administrator or a script. The LPM VCAP added later in
this series also takes its rules from FIB events, which a routing
daemon learning routes from the network can produce in large bursts.
Once the LPM VCAP is full, each route in such a burst prints these
errors. Rate limit both messages.

Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
---
 drivers/net/ethernet/microchip/vcap/vcap_api.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api.c b/drivers/net/ethernet/microchip/vcap/vcap_api.c
index 4fed72509422..6563bd7187ab 100644
--- a/drivers/net/ethernet/microchip/vcap/vcap_api.c
+++ b/drivers/net/ethernet/microchip/vcap/vcap_api.c
@@ -1712,8 +1712,9 @@ EXPORT_SYMBOL_GPL(vcap_is_next_lookup);
 static int vcap_rule_space(struct vcap_admin *admin, int size)
 {
 	if (admin->last_used_addr - size < admin->first_valid_addr) {
-		pr_err("%s:%d: No room for rule size: %u, %u\n",
-		       __func__, __LINE__, size, admin->first_valid_addr);
+		pr_err_ratelimited("%s:%d: No room for rule size: %u, %u\n",
+				   __func__, __LINE__, size,
+				   admin->first_valid_addr);
 		return -ENOSPC;
 	}
 	return 0;
@@ -2339,8 +2340,8 @@ int vcap_add_rule(struct vcap_rule *rule)
 	vcap_rule_set_state(ri);
 	ret = vcap_insert_rule(ri, &move);
 	if (ret < 0) {
-		pr_err("%s:%d: could not insert rule in vcap list: %d\n",
-		       __func__, __LINE__, ret);
+		pr_err_ratelimited("%s:%d: could not insert rule in vcap list: %d\n",
+				   __func__, __LINE__, ret);
 		goto out;
 	}
 	vcap_move_rules(ri, &move);

-- 
2.52.0


