Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB9BB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sHF4dqeH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCMOhCuR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0DfBa23iKlYdmEl3SiSgnN+fa2V4amzQsI/+rrvTCgQ=; b=sHF4dqeHIwfTGF
	p/J2KtXmXbsWabMNF/JZwcFaDKG+Jdwn82RZirQZVQJ45IBNrOlx7VVd3Cay9of+8W6s/B29bbu5i
	AXIFnJVek8u6gbo4f0wxcrA7zaPzosUopdS2FUhiKuiBWja9spAMBn/jrcKAO9mVFY7hPfVDpSBlj
	/lML3pKqkHzvi3wzjJlCPviNdewE/BG8LOJYbliGk6/P8S9dlfQWITl8iJNvkcilYlrvZn2rSbMWx
	SXn4q9ofpenV1kQrWpZH9cPnBO/BFEhxeJzzYfdmJ1lXNNI6SVU1EW8DEUbNznIMEVJFHue1EhpXn
	Woh0WJWN5fZHP55Wm0Wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgh0-0000000AqIq-2d8G;
	Wed, 02 Dec 2026 09:32:02 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYggz-0000000AqHy-0U59
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:32:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F0719621C8;
	Wed,  2 Dec 2026 09:31:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 441CA1F00927;
	Wed,  2 Dec 2026 09:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203919;
	bh=0DfBa23iKlYdmEl3SiSgnN+fa2V4amzQsI/+rrvTCgQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NCMOhCuRHD2v18H5xu4hQyCZJbBi5OO3tN6GaFUnqp9tVYXjdPWaowOcN3rQ4zpWb
	 9ItQsjvDgjy1T8LZs7amcpntQcx9JaTqqLrqb8IDllNigFKq16TYOfAnDSQqKeDGG5
	 p0SL1C9S1dle64xe+oT0zM0DPjOfJtSjF0NxEMnMRQm+iHlw7I8dLGRbAyRbWSyCEB
	 FDDa74TOb+eXKcMzOcBRnahsYCKuUpAmvORTtbg+R+otDF7jJQWH3yklNtTKtafAOR
	 +b3mmSKk0VHA6daQqB8PS5qGpPClcxsdx+7kPwhMQDyRRpp4xKE5LLEXml3koNzOmf
	 JdxiuSchgm/Pw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Dong Aisheng <aisheng.dong@nxp.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Jacky Bai <ping.bai@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	NXP S32 Linux Team <s32@nxp.com>,
	Linus Walleij <linusw@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Gary Bisson <gary.bisson@boundarydevices.com>,
	linux-gpio@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 04/12] pinctrl: imx: Propagate DT parsing errors in imx_pinctrl_probe_dt()
Date: Wed,  2 Dec 2026 09:29:58 +0000
Message-ID: <de2872a5a06de4bb480cbbc0b284f7327844f397.1796203691.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796203691.git.lee@kernel.org>
References: <cover.1796203691.git.lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

imx_pinctrl_parse_functions() inserts each group descriptor into
pctl->pin_group_tree before calling imx_pinctrl_parse_groups() and
ignores the return value of imx_pinctrl_parse_groups().  Likewise,
imx_pinctrl_probe_dt() ignores the return value of
imx_pinctrl_parse_functions().  If a device tree group node is malformed
or a memory allocation fails, partially initialised group descriptors
with NULL data pointers remain registered in the radix tree and cause a
NULL pointer dereference when the pinctrl core or debugfs accesses the
group.

Parse each group before inserting it into pctl->pin_group_tree and
propagate errors from imx_pinctrl_parse_groups() and
imx_pinctrl_parse_functions().  Return 0 when a function node has no
groups so boards with empty controller nodes continue to probe as
before.

Fixes: e566fc11ea76 ("pinctrl: imx: use generic pinctrl helpers for managing groups")
Closes: https://sashiko.dev/#/bug/linux-70c60bc4-5868-4c94-b1bb-7073f7a3316c
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/pinctrl/freescale/pinctrl-imx.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/pinctrl/freescale/pinctrl-imx.c b/drivers/pinctrl/freescale/pinctrl-imx.c
index 0a825f58448f..b1114dce3485 100644
--- a/drivers/pinctrl/freescale/pinctrl-imx.c
+++ b/drivers/pinctrl/freescale/pinctrl-imx.c
@@ -658,7 +658,7 @@ static int imx_pinctrl_parse_functions(struct device_node *np,
 	func->ngroups = of_get_child_count(np);
 	if (func->ngroups == 0) {
 		dev_info(ipctl->dev, "no groups defined in %pOF\n", np);
-		return -EINVAL;
+		return 0;
 	}
 
 	group_names = devm_kzalloc_objs(ipctl->dev, *group_names, func->ngroups);
@@ -679,6 +679,10 @@ static int imx_pinctrl_parse_functions(struct device_node *np,
 		if (!grp)
 			return -ENOMEM;
 
+		ret = imx_pinctrl_parse_groups(child, grp, ipctl, i++);
+		if (ret)
+			return ret;
+
 		mutex_lock(&ipctl->mutex);
 		/*
 		 * FIXME: This should use pinctrl_generic_add_group() and not
@@ -687,8 +691,6 @@ static int imx_pinctrl_parse_functions(struct device_node *np,
 		radix_tree_insert(&pctl->pin_group_tree,
 				  ipctl->group_index++, grp);
 		mutex_unlock(&ipctl->mutex);
-
-		imx_pinctrl_parse_groups(child, grp, ipctl, i++);
 	}
 
 	return 0;
@@ -718,7 +720,6 @@ static int imx_pinctrl_probe_dt(struct platform_device *pdev,
 				struct imx_pinctrl *ipctl)
 {
 	struct device_node *np = pdev->dev.of_node;
-	struct device_node *child;
 	struct pinctrl_dev *pctl = ipctl->pctl;
 	u32 nfuncs = 0;
 	u32 i = 0;
@@ -743,16 +744,21 @@ static int imx_pinctrl_probe_dt(struct platform_device *pdev,
 		pctl->num_groups = of_get_child_count(np);
 	} else {
 		pctl->num_groups = 0;
-		for_each_child_of_node(np, child)
+		for_each_child_of_node_scoped(np, child)
 			pctl->num_groups += of_get_child_count(child);
 	}
 
 	if (flat_funcs) {
-		imx_pinctrl_parse_functions(np, ipctl, 0);
+		return imx_pinctrl_parse_functions(np, ipctl, 0);
 	} else {
+		int ret;
+
 		i = 0;
-		for_each_child_of_node(np, child)
-			imx_pinctrl_parse_functions(child, ipctl, i++);
+		for_each_child_of_node_scoped(np, child) {
+			ret = imx_pinctrl_parse_functions(child, ipctl, i++);
+			if (ret)
+				return ret;
+		}
 	}
 
 	return 0;
-- 
2.56.1.911.g883d8bcb20-goog


