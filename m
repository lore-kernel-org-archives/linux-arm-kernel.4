Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E008606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 14:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qjqBeSDh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=l4r4rb45;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=dP3nyMea
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9zuQOoWA8zKi9ocw/SUO9Bx0qdRlKX/SSTjOEVS8N9E=; b=qjqBeSDh0g98Ly
	o+DpWDayKesuby44zSFKGkuaD2Qfo6SsLElcz76WxoyvDC4TouQALfHtMkOEr7MbmwEnkkNTRWL+E
	AbDRs4v1SJTRRGnu1QfrmurRMpeiQUH8nTof4tXks8c9eLLv13+33+6JvlaKbGwMFmULiMWfqjMuS
	8bJbljSCes4yMq/D5Sf5C7foeEbKj6YVyO34SHieRMg/ZO36lbbpF2vWq9KUS6iygStukpARWXKhr
	Qy7PzzC6B76VeXEyE78yos3R4Mo/PzwhXaDuuiKALvZvMA+u0wAA7zh0gt6WWok0jrtTOQM2dq38o
	3T4ZLrGaPZxO81gsqtCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYldd-0000000BnXq-0RwF;
	Wed, 02 Dec 2026 14:48:53 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYldb-0000000BnW3-0Pnc
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 14:48:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=CC:To:In-Reply-To:References:
	Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=9zuQOoWA8zKi9ocw/SUO9Bx0qdRlKX/SSTjOEVS8N9E=; b=l4r4rb45czntR7dTC6WJbD+/nx
	+kbmpQoJxBbFIS6zazSDyst+GfW9ZUx6JBYaiXoSsdLXN9J9oexpZhB03LCvTwbaeQV/genjzGVK2
	E3yqxw7X8Xyhogj6k3HEjFt8wOa3ymEBPcFMwJKNP38Wqy0i936g7l3nYzKeLUYinRSY5ofxikrgn
	lXZyoqVMJ/w7uYUEHMs9H3+WC0sYkb5mVr4vl4LZ4K+noi9+ewInpZixAykbCHfRmaje2O4YbkHQX
	L4p8rMz+SFUyInQiRz51vZtxyYm0vy3TECe/C5pyFG2g4sNzOuiERFnn4TuxkZHVn4lfMNF09CZI/
	3+oQvCEw==;
Received: from mail-norwayeastazon11013010.outbound.protection.outlook.com ([40.107.159.10] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYldW-0000000COFg-1TIj
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 14:48:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oTkbBRIFTazIp+e0seLm2e/EDTluZKEYI4HLFLm0D5Wticrv09fmwWLqLoaNZXw5++nPoXNQFcmT67ccNBGlO6csHk7NGMMrAFCih+N/Ln8kfC1VAGtAX9GEoK0ZdlQGVq3rN9rln5YjkGZx9xvfXDW9IWSA8rcJj0Fzo+xDA8zoMcI8a28mypXxycjUEpg+g3vm/vA/Xv10OINkNq4dAXPDmuC5RxV9gzecXHUIVCypi9ad2fuNluwxfn1LbMB3zNaZ7P94bGk5MQZpiJ/iXgaXmjk3RZzpMaFDuN2rE/9t4SSOcJFjpT1SOOPNJCioLBvsk99moFJ5oOKHjv+nYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9zuQOoWA8zKi9ocw/SUO9Bx0qdRlKX/SSTjOEVS8N9E=;
 b=xGpswOoYMp7xOIM8UWkO4SflzkwylnPN9QLnowweoxfIkienLsIsOmpw3YSRmEUXZay6sCgsBtxxMbJiQWysc/rQPmnf0tmGkmpv5+pUbrjwrq13ii69rXBRJn3B9Ldzuw3NkhNtgXCMkjNSwfuq+R84fSHDX2zTpRhsRAAly4DKEUb1Yrvc3lZVUHJbL1Bmv9HboFYwQaS1XRRDhIC8k5lAKWwObN/l1PGZvNeHclnHXewhIIhS2KS1EiPSeSLv9ZKsWIytlb3XOUlbwwhQT7s2M26GIm5Hs9pYU4OsquAd1I+ruFdJMoj19zLqSB+kgjsBlzQ2wPPOcH0zF5xPsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=pengutronix.de smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9zuQOoWA8zKi9ocw/SUO9Bx0qdRlKX/SSTjOEVS8N9E=;
 b=dP3nyMeaSwUtzIGH+7H8CHIcmJ9dczI75IPpS4KUZkx2YGrcUc0EkfPwK/NusIF/ynAEun5vvOWdEkBe0YqVVytjLbUpptlr1qaXBx4URETeq7WdBrtImnueqty6/wAlDav6dSaU3kgtzfkHFGPqmTTSN3dt+gbDF7zsKM105YqIH9HJ8OictxX2cNkhE/zNQignfXj+J4TmpHpjtRwIgncMId0a56LPhusYn0EmqY9YjBT5ux+JfZIf2Wmq72UY5IuSyG4CVQr6SdUGr82x6KsXVNDwu6DoHgrzjUMudIFwckaQr3k3FBHz/U97+nsCm5BBQJernQ1d0UwLWwJgUQ==
Received: from AS4P192CA0044.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:658::8)
 by GVXPR10MB8342.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:1e7::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:48:37 +0000
Received: from ZR1PEPF0000E463.eurprd04.prod.outlook.com
 (2603:10a6:20b:658:cafe::53) by AS4P192CA0044.outlook.office365.com
 (2603:10a6:20b:658::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 14:48:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 ZR1PEPF0000E463.mail.protection.outlook.com (10.167.241.56) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 14:48:37 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 15:49:43 +0100
Received: from localhost (10.48.87.127) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 15:48:36 +0100
From: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Date: Wed, 2 Dec 2026 15:48:21 +0100
Subject: [PATCH v23 5/6] remoteproc: stm32: Create sub-functions to request
 shutdown and release
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261202-rproc_tee_v23-b4-v23-5-bac8e36eb405@foss.st.com>
References: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
In-Reply-To: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
To: Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier
	<mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Fabien Dessenne
	<fabien.dessenne@foss.st.com>, Arnaud Pouliquen
	<arnaud.pouliquen@foss.st.com>, Philipp Zabel <p.zabel@pengutronix.de>
CC: <linux-remoteproc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>, "Jens
 Wiklander" <jenswi@kernel.org>, <op-tee@lists.trustedfirmware.org>
X-Mailer: b4 0.13.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E463:EE_|GVXPR10MB8342:EE_
X-MS-Office365-Filtering-Correlation-Id: 90d171d7-26ce-43e5-c15a-08df508358ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|22082099003|6133799003|18002099003|921020|56012099006|261028144727099003|261021121427099003|10067099003|261026121527099003|261022105027099003|261026140227099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: Ic6MQCREoWqfXj5htPZ0iFddDL8iwZ1dBfY3/WDp3IfAeehVBNPCqjzv1zncGSjcLK7xeL+2nTDLFmbQrw6S96aVTXEz2h8f+XqqeikFsKsZmPGKX9WzVVPo3DD5ajccJHiwpiXqNmuzR3+9H/mzNRltrIlEVZo+ruI20IZKBqkuPYLjNuGoYa5JSaMth3NrWfzne8no32RwWVW0I69E7hdP5SgTOIB57DDVxKmr2ichaG7cdZEsxp03Y7IdLP6IbTaiIuekrEfAPpWn9nzeiy5eOSyIS+4xzhNmrgjU/OM2YGZrtQK135AbUJQNXpmBqOxlMxa9wB4OWXhVtNJAyVGsomd/DWgMIgor0IWgBxByczlA5mop5kfIWTZAJZD8z1Ixq5uQNifiIkuj7cHKgw8gva4YZMO0mFGowaYq7K5FPM88hTKM0otPCH1aS5ZOfcR3zH9dtmwCRA23yQKkQnqiJEx9mCbFSjznWQYJFuuuchp3EImCErJnyPvoKKIExXlF6OzKtjnrPSrEn+skihnqAarASIr9gBjaww5OJpu3tySvv2kIFi3mudAmPTFC2Jb0s2im8nnmS4lJcFIQkbh2OB5EVglnzQOx4ZTiN6O5ZBVOf+ObDujWvncKcuuzMtlEhElCi/fR0+KzGbcJ+sO5Pi+KDjgl6xd93V5Z+aF7T6fBKloNaSLYEL9dbOED/YiWF93Le+Nd4u+MmCWCmxKvocf+yEsoKVBPYX3/pWxwPEW9K6knye3nhrvle94/
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(22082099003)(6133799003)(18002099003)(921020)(56012099006)(261028144727099003)(261021121427099003)(10067099003)(261026121527099003)(261022105027099003)(261026140227099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1CbrFYM8UBBbwd8Lq16Lj/CuOmuvhVsG9jSRw5jdiyOdLl34Lli4X2B1GXmsKIGyFMOsFJYKo7kLku495LDNeDKj0cLOjc8CDAA+PHbBwgrGAON7kC5TM5t6cp2m1o3NJRQ/PAypqWezyaVRlwIyhYm18oNVIIdVLpJ+RzTPzMaqYyRTbzg7im5Lfthl8hVztUXfqXWAdCj90FcBm/7YAZHlvUdWOJ7QcENHD/7unjYkMFbrtJ3syt4aZPC2am22cm7dKWqb2Ymv+g2YxZswLyuJfviBjpmABF9tKiJV50vD10iTxcN6UOyNK6BiHlzoPEa73fxu+EtwTGwwlDcvaT5QTUf6htcCEiAhnRFsHy4yX07FTrAiLrC41KIJG5AvX+pgmtMMuOAuHFKp7r9LC63qxZ0jFkNMQu9uqsnZseLceO8UJNYfvcqesZlUjxVW
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:48:37.3698
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 90d171d7-26ce-43e5-c15a-08df508358ff
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E463.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8342
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_144846_389750_F4A12A35 
X-CRM114-Status: GOOD (  16.22  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To prepare for the support of TEE remoteproc, create sub-functions
that can be used in both cases, with and without remoteproc TEE support.

Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
---
 drivers/remoteproc/stm32_rproc.c | 82 ++++++++++++++++++++++++----------------
 1 file changed, 49 insertions(+), 33 deletions(-)

diff --git a/drivers/remoteproc/stm32_rproc.c b/drivers/remoteproc/stm32_rproc.c
index b1d73ffc8a14..ca1feaab20dd 100644
--- a/drivers/remoteproc/stm32_rproc.c
+++ b/drivers/remoteproc/stm32_rproc.c
@@ -180,6 +180,52 @@ static int stm32_rproc_mbox_idx(struct rproc *rproc, const unsigned char *name)
 	return -EINVAL;
 }
 
+static void stm32_rproc_request_shutdown(struct rproc *rproc)
+{
+	struct stm32_rproc *ddata = rproc->priv;
+	int err, idx;
+
+	/* Request shutdown of the remote processor */
+	if (rproc->state != RPROC_OFFLINE && rproc->state != RPROC_CRASHED) {
+		idx = stm32_rproc_mbox_idx(rproc, STM32_MBX_SHUTDOWN);
+		if (idx >= 0 && ddata->mb[idx].chan) {
+			err = mbox_send_message(ddata->mb[idx].chan, "detach");
+			if (err < 0)
+				dev_warn(&rproc->dev, "warning: remote FW shutdown without ack\n");
+		}
+	}
+}
+
+static int stm32_rproc_release(struct rproc *rproc)
+{
+	struct stm32_rproc *ddata = rproc->priv;
+	int err = 0;
+
+	/* To allow platform Standby power mode, set remote proc Deep Sleep */
+	if (ddata->pdds.map) {
+		err = regmap_update_bits(ddata->pdds.map, ddata->pdds.reg,
+					 ddata->pdds.mask, 1);
+		if (err) {
+			dev_err(&rproc->dev, "failed to set pdds\n");
+			return err;
+		}
+	}
+
+	/* Update coprocessor state to OFF if available */
+	if (ddata->m4_state.map) {
+		err = regmap_update_bits(ddata->m4_state.map,
+					 ddata->m4_state.reg,
+					 ddata->m4_state.mask,
+					 M4_STATE_OFF);
+		if (err) {
+			dev_err(&rproc->dev, "failed to set copro state\n");
+			return err;
+		}
+	}
+
+	return 0;
+}
+
 static int stm32_rproc_prepare(struct rproc *rproc)
 {
 	struct device *dev = rproc->dev.parent;
@@ -481,17 +527,9 @@ static int stm32_rproc_detach(struct rproc *rproc)
 static int stm32_rproc_stop(struct rproc *rproc)
 {
 	struct stm32_rproc *ddata = rproc->priv;
-	int err, idx;
+	int err;
 
-	/* request shutdown of the remote processor */
-	if (rproc->state != RPROC_OFFLINE && rproc->state != RPROC_CRASHED) {
-		idx = stm32_rproc_mbox_idx(rproc, STM32_MBX_SHUTDOWN);
-		if (idx >= 0 && ddata->mb[idx].chan) {
-			err = mbox_send_message(ddata->mb[idx].chan, "detach");
-			if (err < 0)
-				dev_warn(&rproc->dev, "warning: remote FW shutdown without ack\n");
-		}
-	}
+	stm32_rproc_request_shutdown(rproc);
 
 	err = stm32_rproc_set_hold_boot(rproc, true);
 	if (err)
@@ -503,29 +541,7 @@ static int stm32_rproc_stop(struct rproc *rproc)
 		return err;
 	}
 
-	/* to allow platform Standby power mode, set remote proc Deep Sleep */
-	if (ddata->pdds.map) {
-		err = regmap_update_bits(ddata->pdds.map, ddata->pdds.reg,
-					 ddata->pdds.mask, 1);
-		if (err) {
-			dev_err(&rproc->dev, "failed to set pdds\n");
-			return err;
-		}
-	}
-
-	/* update coprocessor state to OFF if available */
-	if (ddata->m4_state.map) {
-		err = regmap_update_bits(ddata->m4_state.map,
-					 ddata->m4_state.reg,
-					 ddata->m4_state.mask,
-					 M4_STATE_OFF);
-		if (err) {
-			dev_err(&rproc->dev, "failed to set copro state\n");
-			return err;
-		}
-	}
-
-	return 0;
+	return stm32_rproc_release(rproc);
 }
 
 static void stm32_rproc_kick(struct rproc *rproc, int vqid)

-- 
2.43.0


