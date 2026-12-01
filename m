Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EAA0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 02:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yskEIgyT;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=I0J1dpCk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BKPJSuHqmW6I4X80dHHUrlMX9XSx7GMbSWElgtz3wGk=; b=yskEIgyTVTbJhr
	4H/F/HQmqnLOk0WbpdTQhxQl4DPCfGoFILwn1Lv2bwQAiE1X8zBrxCXsDwdVN9fFPdLsFmSy1Sx7q
	rEQanV2Fdd+niS4K8HVruHGcjtPKVvEtpEHdo8bQMSfMnwsas7JLHHUNoLifB+3lncbwh4kfNVIGl
	RKcdoQrGYaGvHgWZseezbdBtAfLAUJq2iMlzYSV6h30KfpH+Gn6YRE8ZYqME6nfF9HV8s9bCJSdRK
	qzwU8EEQ/AlwfPtnV1eKpGbNuCbxlnHIqrNSKeIFzTplXFC1rgcoyKG7BAAAnC8qpoaxRxtPVkfZr
	FwcxOz6ar9L/XKTKKAqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDAp-00000006HLd-0gmj;
	Tue, 01 Dec 2026 02:00:51 +0000
Received: from cmccmta2.chinamobile.com ([111.22.67.135])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDA0-00000006HGc-49YO
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 02:00:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=I0J1dpCkV5sm3a2fXe2MeqUTrQSQf6aMbYMiRKVI7BDUZ3MF8qDU1Z2DJax/CX/+h9x+R+oFZ93nI
	 S6K7AJWmafLFkyAkNU0Vw6S1/vXlMl/f82RxTW+4Lt0D/+x0HraiZEPk3x2MGP6OYHEnrLzQtkknZf
	 3qLM8qspLODVE0Rg=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b0e2a16fb5-81592;
	Tue, 01 Dec 2026 09:59:53 +0800 (CST)
X-RM-TRANSID: 2ee76b0e2a16fb5-81592
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from Z04181456177947 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr08-12008 (RichMail) with SMTP id 2ee86b0e2a17a23-0a151;
	Tue, 01 Dec 2026 09:59:53 +0800 (CST)
X-RM-TRANSID: 2ee86b0e2a17a23-0a151
From: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] soc: dove: fix OF node leaks in dove_init_pmu()
Date: Tue,  1 Dec 2026 09:59:49 +0800
Message-ID: <20261201015950.949-1-zhaofeng2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261130033828.1607-1-zhaofeng2@cmss.chinamobile.com>
References: <20261130033828.1607-1-zhaofeng2@cmss.chinamobile.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_180001_556749_E09282D9 
X-CRM114-Status: GOOD (  11.49  )
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>

dove_init_pmu() takes two OF node references: np_pmu via
of_find_compatible_node() and domains_node via of_get_child_by_name().
On success np_pmu is transferred to the long-lived pmu_data
(pmu->of_node), but several paths leak references:

- missing domains node: np_pmu is leaked;
- pmu allocation failure: np_pmu and domains_node are leaked;
- of_iomap() failure: both are leaked (pmu is freed, dropping the
  only holder of the np_pmu reference);
- success: domains_node is never released after the child-node
  loop.

Drop the references on all these paths.  The np_pmu reference on the
success path stays with pmu->of_node, which lives for the lifetime
of the system.

Signed-off-by: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
---
v3: drop the Fixes tag per Andrew Lunn - this is a one-time
    __init-time leak of a few node references, not worth a stable
    backport.
v2: rework against current upstream master, which restructured the
    driver since v1 was written (kzalloc_obj(), scoped child-node
    iterator); the leaks themselves are unchanged.  Also fixes the
    odd trailing hunk Andrew noted in v1 - the of_node_put() is now
    a plain insertion before "return 0".

Verified against current upstream master.  Leak found by code
inspection (OF reference-counting audit of dove_init_pmu()).

 drivers/soc/dove/pmu.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

--- a/drivers/soc/dove/pmu.c
+++ b/drivers/soc/dove/pmu.c
@@ -383,12 +383,16 @@ int __init dove_init_pmu(void)
 	domains_node = of_get_child_by_name(np_pmu, "domains");
 	if (!domains_node) {
 		pr_err("%pOFn: failed to find domains sub-node\n", np_pmu);
+		of_node_put(np_pmu);
 		return 0;
 	}
 
 	pmu = kzalloc_obj(*pmu);
-	if (!pmu)
+	if (!pmu) {
+		of_node_put(domains_node);
+		of_node_put(np_pmu);
 		return -ENOMEM;
+	}
 
 	spin_lock_init(&pmu->lock);
 	pmu->of_node = np_pmu;
@@ -399,6 +404,8 @@ int __init dove_init_pmu(void)
 		iounmap(pmu->pmu_base);
 		iounmap(pmu->pmc_base);
 		kfree(pmu);
+		of_node_put(domains_node);
+		of_node_put(np_pmu);
 		return -ENOMEM;
 	}
 
@@ -450,5 +457,7 @@ int __init dove_init_pmu(void)
 			pr_err("dove_init_pmu_irq() failed: %d\n", ret);
 	}
 
+	of_node_put(domains_node);
+
 	return 0;
 }



