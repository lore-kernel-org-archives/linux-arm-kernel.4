Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 460CC606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 09:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zCuQ619S;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=LYfv+BK9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x73yzMLrVf0bdon0SKC2x/oVz8OvzLWX25NhhFMw+W4=; b=zCuQ619SshAQYq
	LBwgycRILhhjUg27ol7idHVWfmAEuv4PtWSNpXpuzOJmfJqo8X083mSXa50vqOlr5dDwr1BfdLXLh
	DcIhrFELgkz6XiF2V0DxzqWUS4GmswDeyjINvMS9LSVOMs5a//cFXxiPd6msQ6eWWPGHFAwzjxd3C
	dhAuK29Lr9qCV0mfcPAm7TljCeTgIKvc1PdsWH3FM43Im6+2nfRm1FYF/lL9ucCjNdI8NidB7aF1r
	afepK+NM8TtZLVGisBu0ZArhgQRHPsx8uTHhFrXYte9eupc7Mq8PnCCkhR0RJgaQ9OkNlZ4Cdy5u8
	TKJpigXNd4n3HOaVz0bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOYy-00000009z0K-1pJ9;
	Tue, 15 Dec 2026 09:11:12 +0000
Received: from esa.microchip.iphmx.com ([68.232.154.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOYp-00000009yqB-0ZTw
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 09:11:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797325863; x=1828861863;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=Z164sbnTsPPAlcFFmhz2SRkTPBUPlmlafADkFRuiVm4=;
  b=LYfv+BK9LMsJrxIVJvI113F03uvULW387A1Bl0ULffJb5NbUF1wvPByc
   JT3Ty3n2IOTOG3IQyIGF6FkE91GMsT+F9CiU2cB10xGE7wWnEijUf77iA
   xPna+ONAEHXFkR530AhwqODqqm50DDGxd+VNaP3V2OgActbAzp9snpKGX
   Al+keDSwHFfLGM/DbokuILptOpNJegZRSiWEF0oEoEfgSZdevKHTGDRje
   Q8CEP0VzRoLbVzZgseTKjc4oJf5BAHDcDtDtJzMH6QX9E6dZPr69UXBOj
   dPout3klSBHbsJ6KJo/jTIZZJaRk6M5L+XdGf9pLHuz+KP55ARN9PIlSX
   g==;
X-CSE-ConnectionGUID: kG3cfbIbTqW9hGlvUAHSkA==
X-CSE-MsgGUID: /6qJkJfoSHK4PaCUwwH3rA==
X-IronPort-AV: E=Sophos;i="6.29,103,1794898800"; 
   d="scan'208";a="234935277"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 02:11:02 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.87.72) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 15 Dec 2026 02:11:02 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Tue, 15 Dec 2026 02:10:59 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Date: Tue, 15 Dec 2026 10:10:06 +0100
Subject: [PATCH net-next v3 05/10] net: microchip: vcap: make vcap
 actionset decoding type_id aware
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261215-sparx5-l3-fib-tracking-v3-5-5f6325333bea@microchip.com>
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
X-CRM114-CacheID: sfid-20261215_011103_419028_D3264009 
X-CRM114-Status: GOOD (  13.24  )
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
index 0df468d1223b..a72d787ae3c8 100644
--- a/drivers/net/ethernet/microchip/vcap/vcap_api.c
+++ b/drivers/net/ethernet/microchip/vcap/vcap_api.c
@@ -1324,9 +1324,7 @@ static void vcap_rule_alloc_keyfield(struct vcap_rule_internal *ri,
 	list_add_tail(&field->ctrl.list, &ri->data.keyfields);
 }
 
-/* Read key data from a VCAP address and discover if there is a rule keyset
- * here
- */
+/* Check the type_id in an action stream against an actionset */
 static bool
 vcap_verify_actionstream_actionset(struct vcap_control *vctrl,
 				   enum vcap_type vt,
@@ -1334,8 +1332,11 @@ vcap_verify_actionstream_actionset(struct vcap_control *vctrl,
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
@@ -1358,8 +1359,12 @@ vcap_verify_actionstream_actionset(struct vcap_control *vctrl,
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


