Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A9F5606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=33PQ4bYE;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=NO6/GM4M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zqhlEGkCQSLOQ6nKfDIunNeIh2opx2LSd9pH6uUymhw=; b=33PQ4bYEpHCF/Q
	4bqEzD5ki7AWTs2Ckr7y2PU3wyu3m170OTmkARIYom8bCFuErLA3mTZ6LIwSo13kZWfdpWhV7ZX4H
	DREgf5+/HfGe2NaOuvo+C7TqqvHfhoZsoNy8pIZQFh52aFRtnJ9W+CzsYwkn7gXyaL4RA7g+UOpAm
	n4pPS4xg9bp2ElywjirvNk7alXG1HPqSeU4O+QNwuyGODA/z44LxxKf2sbWku2DqCvxj8yosxjHsr
	uNO085Krm6WVfccDX6V/Ostr2Tr/YeGjZ7VBlkZUs+9fMHwRP+pEwG+9U+B+95PnX6dA2Zf1A6PBP
	+TXOB5wCsckobLSXlcdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXnx-00000005b0z-1m0A;
	Mon, 07 Dec 2026 12:26:53 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXnu-00000005az0-23DH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:26:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796646410; x=1828182410;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=o5HIaGeJ2xdRErSMFLv7eAJJQj/LtrhNk/H60mRcQb4=;
  b=NO6/GM4MMvhHVsd2w6AFM9FZKMt9v/ZdjP3exVDdLSp2f6m0aOK5tC7x
   Mk01OSenx8UiwO/fiA0HNLKc1cI+qFE4OD5RCLjqefxhDrtrjjgLJ5pg6
   /AC6ZNSJkT5MHMs3nlusNk7aYpnnrap5Bro+Jhpjl5lcuAB57+pgMK2uG
   CQ0ETHbOm88Xo1z++qk5pIuAPCz7A7tfNfE+znLtdZwgnMU7QxQ8WLlkN
   Q1WsOWrQ0nrSE6DU5Aoyu0Nb/hbuI3MxkbyYOCQTfoAq6043YV4ZwYq5g
   +5xbuiE30T+g/HufqcGrkBQKXyIAvbcB7CHNo/w0VgwI0pXaX3jMPVem3
   g==;
X-CSE-ConnectionGUID: cJ42VxWGQ6S5TJChYt7aHA==
X-CSE-MsgGUID: yUl91kHzR6GCSSbbGG6D6A==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; 
   d="scan'208";a="78476739"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 07 Dec 2026 05:26:49 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 7 Dec 2026 05:26:49 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex04.mchp-main.com
 (10.10.85.152) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Mon, 7 Dec 2026 05:26:46 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Date: Mon, 7 Dec 2026 13:26:17 +0100
Subject: [PATCH net-next 2/9] net: microchip: vcap: rate limit the messages
 of a full VCAP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261207-sparx5-l3-fib-tracking-v1-2-bb83dbbff918@microchip.com>
References: <20261207-sparx5-l3-fib-tracking-v1-0-bb83dbbff918@microchip.com>
In-Reply-To: <20261207-sparx5-l3-fib-tracking-v1-0-bb83dbbff918@microchip.com>
To: Steen Hegelund <Steen.Hegelund@microchip.com>, Daniel Machon
	<daniel.machon@microchip.com>, <UNGLinuxDriver@microchip.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
CC: <linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>,
	=?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
X-Mailer: b4 0.15-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_042650_560779_1B47940A 
X-CRM114-Status: GOOD (  10.17  )
X-Spam-Score: -4.7 (----)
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


