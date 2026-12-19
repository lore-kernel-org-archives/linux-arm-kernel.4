Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A86606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 07:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k1URNsDg;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=rEiwPF8d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RWmeykbmD/Exg70DbskPdsCG5ktLEeJzrnflsXnXFV4=; b=k1URNsDgHe9Hx0PFeoapxSMyJU
	UQ08+/OJPvrUJ5/r5YxffyoHJ5Y666vZGJ/RE2UbC4h3owQ77MPHOlmnTPalEU1R0KowuVL31k1cD
	60fkr9S+twqVZ1Rx4J7IRPfA5gARbLisdN6Fz1f8waTpR8H2bQOXY32u9M93WNZ5+9yQ81lsFaOpj
	e7qfrRRP+3nTHa/Z80DCO3ZnpliSFzIJQoetxq/WeDAbMhopa7choymxXb1puBukaiKH5L50vX50v
	9IcV/EnZhYIQK6sUYT+wACQEAMElnLS3ehnxGSFGpl2yyKwVjbu0QUMI7RmnCWn0PnNy0q4lrCZmx
	L6EX35iA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xepEz-00000004Kge-267V;
	Sat, 19 Dec 2026 07:52:29 +0000
Received: from out28-99.mail.aliyun.com ([115.124.28.99])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xepEv-00000004KeU-28q0
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 07:52:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797666735; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=RWmeykbmD/Exg70DbskPdsCG5ktLEeJzrnflsXnXFV4=;
	b=rEiwPF8dFnBIJTsGLMEvJ0LO5avbJvo6wrRREsgxm0FNiG8NRHzPp4w8VtVg3MHFJ8zVDPIK2gjCRoJYbGS2YNARkqnMnBpja2WLlT9kxOmqj4epO+GU1oCQ85P2gUdLExYKRnjMMsoVTE4EGjb/j6dib0TslB6xKt05OE8MYnw=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.696177-0.0122956-0.291527;FP=10380776729856458392|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=11;RT=11;SR=0;TI=SMTPD_---.kRTQmH7_1797666732;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kRTQmH7_1797666732 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 15:52:13 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Peng Fan <peng.fan@nxp.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Lin Qiaojie <linqj@xiaopeng.com>
Subject: [PATCH] firmware: imx: sm-misc: bound the reset reason index from the firmware
Date: Sat, 19 Dec 2026 15:52:12 +0800
Message-ID: <20261219075212.1046407-1-liuc63@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_235226_887948_7045F577 
X-CRM114-Status: GOOD (  14.81  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

scmi_imx_misc_get_reason() prints the name of the reset reason that the
firmware reports:

    rst = (const char **)of_machine_get_match_data(allowlist);
    ...
    dev_info(&sdev->dev, "%s Boot reason: %s, origin: %d, errid: %d\n",
             system ? "SYS" : "LM", rst[boot.reason],

The reason is an eight bit value that comes from the secure firmware, and
the two tables behind the match data have 32 entries each, one per reason
that the SoC defines.  A reason value of 32 or above reads the name past
the end of the table, up to 224 entries beyond it.

Keep the size of the table next to the table itself, and report a reason
that does not fit as unknown.

Fixes: c17216c1a922 ("firmware: imx: sm-misc: Print boot/shutdown reasons")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/firmware/imx/sm-misc.c | 45 +++++++++++++++++++++++++++-------
 1 file changed, 36 insertions(+), 9 deletions(-)

diff --git a/drivers/firmware/imx/sm-misc.c b/drivers/firmware/imx/sm-misc.c
index fb8d7bdb5b08..af210cd238f0 100644
--- a/drivers/firmware/imx/sm-misc.c
+++ b/drivers/firmware/imx/sm-misc.c
@@ -34,10 +34,25 @@ static const char * const rst_imx94[] = {
 	"sm_err", "fusa_sreco", "pmic", "unused", "unused", "unused", "por",
 };
 
+struct rst_reason_map {
+	const char * const *names;
+	size_t count;
+};
+
+static const struct rst_reason_map rst_imx95_map = {
+	.names = rst_imx95,
+	.count = ARRAY_SIZE(rst_imx95),
+};
+
+static const struct rst_reason_map rst_imx94_map = {
+	.names = rst_imx94,
+	.count = ARRAY_SIZE(rst_imx94),
+};
+
 static const struct of_device_id allowlist[] = {
-	{ .compatible = "fsl,imx952", .data = rst_imx95 },
-	{ .compatible = "fsl,imx95", .data = rst_imx95 },
-	{ .compatible = "fsl,imx94", .data = rst_imx94 },
+	{ .compatible = "fsl,imx952", .data = &rst_imx95_map },
+	{ .compatible = "fsl,imx95", .data = &rst_imx95_map },
+	{ .compatible = "fsl,imx94", .data = &rst_imx94_map },
 	{ /* Sentinel */ }
 };
 
@@ -101,28 +116,38 @@ static void scmi_imx_misc_put(void *p)
 	debugfs_remove((struct dentry *)p);
 }
 
+static const char *rst_reason_name(const struct rst_reason_map *rst, u8 reason)
+{
+	if (reason >= rst->count)
+		return "unknown";
+
+	return rst->names[reason];
+}
+
 static int scmi_imx_misc_get_reason(struct scmi_device *sdev)
 {
 	struct scmi_imx_misc_reset_reason boot, shutdown;
-	const char **rst;
+	const struct rst_reason_map *rst;
 	bool system = true;
 	int ret;
 
 	if (!of_machine_device_match(allowlist))
 		return 0;
 
-	rst = (const char **)of_machine_get_match_data(allowlist);
+	rst = (const struct rst_reason_map *)of_machine_get_match_data(allowlist);
 
 	ret = imx_misc_ctrl_ops->misc_reset_reason(ph, system, &boot, &shutdown, NULL);
 	if (!ret) {
 		if (boot.valid)
 			dev_info(&sdev->dev, "%s Boot reason: %s, origin: %d, errid: %d\n",
-				 system ? "SYS" : "LM", rst[boot.reason],
+				 system ? "SYS" : "LM",
+				 rst_reason_name(rst, boot.reason),
 				 boot.orig_valid ? boot.origin : -1,
 				 boot.err_valid ? boot.errid : -1);
 		if (shutdown.valid)
 			dev_info(&sdev->dev, "%s shutdown reason: %s, origin: %d, errid: %d\n",
-				 system ? "SYS" : "LM", rst[shutdown.reason],
+				 system ? "SYS" : "LM",
+				 rst_reason_name(rst, shutdown.reason),
 				 shutdown.orig_valid ? shutdown.origin : -1,
 				 shutdown.err_valid ? shutdown.errid : -1);
 	} else {
@@ -134,12 +159,14 @@ static int scmi_imx_misc_get_reason(struct scmi_device *sdev)
 	if (!ret) {
 		if (boot.valid)
 			dev_info(&sdev->dev, "%s Boot reason: %s, origin: %d, errid: %d\n",
-				 system ? "SYS" : "LM", rst[boot.reason],
+				 system ? "SYS" : "LM",
+				 rst_reason_name(rst, boot.reason),
 				 boot.orig_valid ? boot.origin : -1,
 				 boot.err_valid ? boot.errid : -1);
 		if (shutdown.valid)
 			dev_info(&sdev->dev, "%s shutdown reason: %s, origin: %d, errid: %d\n",
-				 system ? "SYS" : "LM", rst[shutdown.reason],
+				 system ? "SYS" : "LM",
+				 rst_reason_name(rst, shutdown.reason),
 				 shutdown.orig_valid ? shutdown.origin : -1,
 				 shutdown.err_valid ? shutdown.errid : -1);
 	} else {
-- 
2.50.1


