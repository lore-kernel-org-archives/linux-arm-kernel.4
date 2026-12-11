Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26131606A684
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x5jCWYUz;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=IZRz1rg1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=l5OraI3rFoR0yOMuzSuVYsp9J2xCdE5xIlDInSrXvyg=; b=x5jCWYUzEGjMvN
	03JU64SFD6fbj2aPn2W2xbqFlvR28tiMUc89pD91PI/2BdXQZ24bfrNdy/1Nki3EesPacTdlOV6jN
	AVO484N+FzDVUIYrDC0+QJ6HI0FPPHGTOAfbuZO+9vAbqWzIgvrzIUoWHIQwGO68X5Lon3PzmRg1V
	94S+L6gszFbOCswqUkHiRVQe6J1VNd8wB7laIFcfnd/RpRuML5r0WN42KDip4H14ubxCtbrLMalQp
	oqvKlNhdigcdIRneQpJdWd+/y5yIHS/XDtQpIViLDuZMIncAZjezJePQXhg6vxBPXERxd8Lr2PvIH
	Ppmg8iUQuTwgOOjkgXcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc13M-00000000rYV-01xx;
	Fri, 11 Dec 2026 13:52:52 +0000
Received: from mail-westeuropeazon11010000.outbound.protection.outlook.com ([52.101.69.0] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc13A-00000000rOS-1blx
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:52:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YdOfxKhGtCKMM/20ROJN9RR8NVXxQQ8IYi7lQzVFuGhj+Nb53KlGd+BAFj6AtPSsMYVxdYR0ACDxWbHhZwqxmzcA3X+CCloU08I2JMGQwVq6uImJdG1wnz47FLQK032iLKvpVNDvJ5lXst2V4aQcq3XtdpLmdSDxPbrtBl0bgvRdJitMQBudr6+e2BWzd925zjwGVny2mLEl5EninqIqIbrHgDMjqPuhpHK1tI9kdFx77+qCrq7iZvEzJ/BC5SDSAwYJHfk5rqx7HJWxgEgv77tN5FgyKrVJrtrne6ynLPnp9mcaYQenAHEsiEQwOONCwpNYtQkUarZwoxONRgB8wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l5OraI3rFoR0yOMuzSuVYsp9J2xCdE5xIlDInSrXvyg=;
 b=Fd+TXF0d8RfjGdZV04nc15L8OcEJcTXeFUTjutxqZnuczibrHx+w8BaBfbPcdSrJAIz6C6esiHPl8wrt0zBy9fCxQFsD6PlSFo4rN1Dv7p4vvIezcwh2c8OOq6xIM0j2D7iuEugN67GYyAM8KcpC+Sz78MBuxe4yodnpZxWiXp0UU4miQL4piY8y5hnwMI/vnUKgPmY8LOfVjEyMRmBXjnMleVaX9RTqs1Co6I1cK0O2paJaQqlDFy+NNfSE0khPhCA4xKiYIMDrzW7Fy43eECn9KHSj70VRQkjvevtMv41Kqb/ieOkvmsq+4yvDgiqbqf0Z7pVkOI6XooJPejGnbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=st-md-mailman.stormreply.com
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l5OraI3rFoR0yOMuzSuVYsp9J2xCdE5xIlDInSrXvyg=;
 b=IZRz1rg1wcmZdu0Meup0EFbKMGLKR+DBupGv5uP2duyNBRhKrxlWhT/bHw9SzekPaEK0JhOBFI3vDvCjb0xlntAjqUpcRZ/FffYldWlcTii0Pk1yHtaWQr3OnVlchwgU29/R3LLI9Gmg8THtm7zp5PpLSCTC5IJgQaNgTxHcY7mUckweqvZBwWC3nfdoaMRBTO184DlCc/spYp0HSH+1D1xf3wf2dsoqobVmOYpLkfodWuQ8TYkoFwblEYUcqC2SbAsdYiT0lohEY3Wli4vTkAVB6SFDtxdFB6H5Xy4kOCoirXV1/+g2dRNUUfLT7TVltyU1+BYaxu9l6sJRDSvDSg==
Received: from DU2PR04CA0255.eurprd04.prod.outlook.com (2603:10a6:10:28e::20)
 by PA1PR10MB8972.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:448::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 13:52:05 +0000
Received: from DU2PEPF00028D09.eurprd03.prod.outlook.com
 (2603:10a6:10:28e:cafe::2) by DU2PR04CA0255.outlook.office365.com
 (2603:10a6:10:28e::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 13:52:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D09.mail.protection.outlook.com (10.167.242.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 13:52:05 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 14:53:16 +0100
Received: from localhost (10.48.87.127) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 14:52:04 +0100
From: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Date: Fri, 11 Dec 2026 14:51:55 +0100
Subject: [PATCH v24 5/6] remoteproc: stm32: Create sub-functions to request
 shutdown and release
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261211-rproc_tee_v23-b4-v24-5-d447103b16aa@foss.st.com>
References: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
In-Reply-To: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
To: Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier
	<mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Fabien Dessenne
	<fabien.dessenne@foss.st.com>, Arnaud Pouliquen
	<arnaud.pouliquen@foss.st.com>, Philipp Zabel <p.zabel@pengutronix.de>
CC: <linux-remoteproc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D09:EE_|PA1PR10MB8972:EE_
X-MS-Office365-Filtering-Correlation-Id: 22d18c59-9cca-4b38-fb80-08df578df0da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|36860700016|82310400026|23010399003|921020|10067099003|261028144727099003|261026140227099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|261022105027099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: uuol8Xk6HITKd9OjcT9OxVMK6/pf4UepvD1XyU+uRUHWROQwBtWFfiAYercAeUdO7ej/l1bFLGwaqTT8F1uH6rBgBUzY3qg1yWMYfemj8wBi2WoNw4FQkCkd8djL8XI+TmGGsc8j94kdlepylaBK+hwewLIuX1SAvjfkHJd2Bz8CcK0mro+Urhj8Rlz9YaytVf8vS/JMR0Q5HNLIztJTyj5eHRW65GT5Z4bYoBO7IuWPP2IGhz22tUnkio18U3pf9wMk3tKjzEqbRPCTZZZdDGkGLLnXUGILZ8FtgXN33dTngtkc/rEhN4ms6ow4dmSgXeJuQkmAk/MOsylz5QqldJhOBtWXJcGtjkzzQ0JVTAxkovmHyaexMQnO5mQTMnx5uulT8p8HpNVSQjf1qfiFj2T06TtsgfPku5YTxBw2JsUiMO07chmf859Qk/bEH0qP2bp0iayaHDsYPLOmRwyyx6FsD2RrL+0XXjMni1VziQOtN4BwQz5l33UI7P8R61jUDDDpbJld7pr73FXSapbyIrLSeuboV1mq7FAf7z+5/I2v3A+sZwDBvVmI+aVx0jRqPubYHsZ8rmAY2aeYCzEc9RdakvLWA6Ou6+0DC62Psdc77IpHnOr4T3biG4XhyUj/U169oVMHiACskgxBaO3JXMoLofTGwXbZeo03VPJonlnTP8B9TkOQOQaCmiB8A/caKfzbSbIfEHXfGnJ0+TvEIlVFUlgffRw6HsuQnpGUI0Fh3jR2hEoWqZ65fiTO9rk5
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(36860700016)(82310400026)(23010399003)(921020)(10067099003)(261028144727099003)(261026140227099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(261022105027099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: b8d47Ft/1bTWdBc89AOBxXe23J+loLmndTG/OnmaAQ4t8SF1leBDuCo9pyw5SbwWJEF0HEK2wRizOmBVoiyfxjspwfj1eJLmgqCQBkQ31vfNdbpdsSAZgbxrTLY7JUWpR5W5P91PJUIiWHY7xfTS035EnP1o9Lon6fns/ogd9oAwNKfG9lrWRqSynqaY5zB32k0aV7pzGK6JvRclRaVj5/eYM+kStML5zWGiF00qLTOE6ahi+Ted+5p2HeLgGKNM8cGhtTG3/qFkZ3qyeEI8WMkeThRRNppHldhTqC9byzpSPsTCc2k0Y0AmbxA9ef5PWgd7uykXTycnFdxjVxzRYb7juWdMeYq4i0WQTGvuQX0i7Opg+0LXuNTOOO2ot7DG3hz8FPHwGN2zvf1hIaZVGxQEiy+gOfQ/pRHdJYR3YhnlU6Yw6Z41hlEaTcLEHEfG
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:52:05.1666
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 22d18c59-9cca-4b38-fb80-08df578df0da
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D09.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8972
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_055240_500070_E0D0E547 
X-CRM114-Status: GOOD (  14.43  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 1443a4013d6c..6edf9a99e7d3 100644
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


