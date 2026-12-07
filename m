Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBBAD606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nywhj9aV;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=qPuK0BTk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OlVnD8QJdMw/WKpvUMGAfDoC/EUXyJgAT3OpDlBqE6g=; b=Nywhj9aVfRWXcF
	ps5xIN0QFlC2HxTW04Qwr9Wf7XwIpKveeqYlupAkflaDlRHbCyffcfo+lfFZSiguhn2iiXKuNoRAD
	bVZHUcWaHr11mwwV/zhGfu1a2/dEt/LCKAZHzRNyNVDEqUIHq0YB7XNnnaIeaBb/2TGkVXOw3MJhQ
	zwQrVQcxEsZNFpiK42Df6JRSIC2A7X3vTbVdKRvLu6WoHFT9JC4xIn9F2HCocFms0wXsfN02N0MR+
	8Wx/pXUUttkFh9l5A3gnelFZUx8BsxL76ILFN3Oi+Zu077AJTZ22gfwifamkw1q2pnho6CfSOYxWZ
	IAlkqvSxa1HCUPbWcGqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXo4-00000005b5f-3RGE;
	Mon, 07 Dec 2026 12:27:00 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXnz-00000005b2K-2Qe9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:26:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796646415; x=1828182415;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=ePF29Tjt9CzRNzBsvM1NZq3iDNyt80hZBpFXLelX9hs=;
  b=qPuK0BTkd+HlMgnvMuzQtIjxfqG3maJqmVD+Gtku9J1M+gK9jnF5YT0i
   8NF41btAF8RUitAZ2EbELlqs0KvQrf0Pyi9oTClgPgw55Pyr7EVTe1g6L
   zAM8h+ENQUTk7LJXejocp36+rxo1eZBvdda/gl72+OYni7ZTPqw3rpox5
   quNxrkUbTDhs+dnjiAweq/TA7vdaywv1FGBtLlG8t9gyLjnkmG42vwScO
   AWrYndEJbD09klKxbMc8BVbLtHQpTIeMuaLc0uWIRV+KFKSge2y2uHuqd
   UlzQn6jcLBCowzIwbpIGyTeiJTrYzcaqmGWd6XFLV9UpeXG7b+bOzApZw
   Q==;
X-CSE-ConnectionGUID: iV9+ZGNgSN2QfRZnbuUqZQ==
X-CSE-MsgGUID: 1GitM2rpQlmXgM6UJJByZA==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; 
   d="scan'208";a="298964791"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:26:55 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 7 Dec 2026 05:26:54 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex04.mchp-main.com
 (10.10.85.152) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Mon, 7 Dec 2026 05:26:52 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Date: Mon, 7 Dec 2026 13:26:19 +0100
Subject: [PATCH net-next 4/9] net: microchip: vcap: make vcap actionset
 decoding type_id aware
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261207-sparx5-l3-fib-tracking-v1-4-bb83dbbff918@microchip.com>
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
X-CRM114-CacheID: sfid-20261207_042655_641703_5F24A488 
X-CRM114-Status: GOOD (  13.77  )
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

When reading a rule back from hardware, decoding has to identify which
actionset the rule was written as. The existing logic was only aware of
the actionset subword length, which cannot distinguish actionsets that
share a subword length but differ in their type_id field. The LPM VCAP
actionset model added in the preceding patch introduces this case:
ARP_PTR (type_id 0) and ARP_ENTRY (type_id 2) both occupy one subword
and differ only by type_id.

Decode the type_id field from the action stream with the field
iterator, at the offset the actionset model gives it, as the keyset
verification already does for the key stream, and compare it with the
type_id of the actionset.

The check also applies to the existing actionsets with a type field,
IS0 CLASSIFICATION and CLASS_REDUCED on sparx5 and lan969x, and IS1 S1
on lan966x. Encoding always writes the TYPE field of an actionset, in
vcap_add_type_actionfield(), so a rule read back carries the type_id it
was written with.

Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
---
 drivers/net/ethernet/microchip/vcap/vcap_api.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api.c b/drivers/net/ethernet/microchip/vcap/vcap_api.c
index 6563bd7187ab..7d512291df8c 100644
--- a/drivers/net/ethernet/microchip/vcap/vcap_api.c
+++ b/drivers/net/ethernet/microchip/vcap/vcap_api.c
@@ -1331,9 +1331,7 @@ static void vcap_rule_alloc_keyfield(struct vcap_rule_internal *ri,
 	list_add_tail(&field->ctrl.list, &ri->data.keyfields);
 }
 
-/* Read key data from a VCAP address and discover if there is a rule keyset
- * here
- */
+/* Check the type_id in an action stream against an actionset */
 static bool
 vcap_verify_actionstream_actionset(struct vcap_control *vctrl,
 				   enum vcap_type vt,
@@ -1341,8 +1339,11 @@ vcap_verify_actionstream_actionset(struct vcap_control *vctrl,
 				   enum vcap_actionfield_set actionset)
 {
 	const struct vcap_typegroup *tgt;
+	const struct vcap_field *typefld;
 	const struct vcap_field *fields;
+	struct vcap_stream_iter iter;
 	const struct vcap_set *info;
+	u8 value = 0;
 
 	if (vcap_actionfield_count(vctrl, vt, actionset) == 0)
 		return false;
@@ -1365,8 +1366,12 @@ vcap_verify_actionstream_actionset(struct vcap_control *vctrl,
 	if (!fields)
 		return false;
 
-	/* Later this will be expanded with a check of the type id */
-	return true;
+	typefld = &fields[VCAP_AF_TYPE];
+	vcap_iter_init(&iter, vctrl->vcaps[vt].act_width, tgt,
+		       typefld->offset);
+	vcap_decode_field(actionstream, &iter, typefld->width, &value);
+
+	return value == info->type_id;
 }
 
 /* Find the subword width of the action typegroup that matches the stream data

-- 
2.52.0


