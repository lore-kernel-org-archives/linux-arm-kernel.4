Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3515A606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 05:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dZ1PmR8K;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Ns48pfM3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZHJQt4tHC3igw7eEiBvfg3w69U2l3ulXIxg7aoMESL0=; b=dZ1PmR8K/HFX5nJeGd8pbFV807
	cdfbVYajmJSlUHl4H0aUI+6IAN1jbFs6EKJ9tm35igaEi7/b7GQRMqAw2u+HEwVznkWm9NKf8vMGR
	IZ85FHsXei6EM70ISvJcpTfrdp1KPsHwaPwPgbHSLBSfa8g9cERMnEATttlqYf1KapNaQ7Gp/8dfL
	GPfNZPZpBYPlpcYPq3vDNvM6axKt08VlrWbU41NiY44vNEfGFf14gpsiSTbpGa1rkxE6CaRGDkSAl
	nk4phFeA4qgPVJr1AjttFoOOhh24xXKUoEkLgzeRyR+Zu1nOsmOoZnxFSCXJ2avX06mJO76Y2wHci
	JHOR3H3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXswy-00000003CAL-1ncc;
	Mon, 30 Nov 2026 04:25:12 +0000
Received: from cmccmta6.chinamobile.com ([111.22.67.139])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsws-00000003C8w-2vgH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 04:25:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=Ns48pfM3XaNScUkxXui6lmJHPXgZmw7If4kOtSxmLfoVykKycznijTKo8kXQXIka/JeBJUomJ1KBv
	 IgZCx7wPzur3gAe6/ax45oWLfWKK4bLdpPvyLcJYYQ0MAahq7PQntIxKTX50POAkW8wMcQWJHkDlJ9
	 UqOmszRRHDYA1iBM=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b0cfa95eeb-74054;
	Mon, 30 Nov 2026 12:24:56 +0800 (CST)
X-RM-TRANSID: 2ee56b0cfa95eeb-74054
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from Z04181456177947 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b0cfa95eab-e6421;
	Mon, 30 Nov 2026 12:24:56 +0800 (CST)
X-RM-TRANSID: 2ee56b0cfa95eab-e6421
From: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
To: Li Yang <leoyang.li@nxp.com>
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	Roy Pledge <Roy.Pledge@nxp.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] soc: fsl: qbman: fix OF node leak in qbman_init_private_mem()
Date: Mon, 30 Nov 2026 12:24:53 +0800
Message-ID: <20261130042454.1862-1-zhaofeng2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.55.0.windows.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_202507_323296_376DF0A2 
X-CRM114-Status: GOOD (  10.55  )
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

qbman_init_private_mem() obtains a reference to the reserved-memory
node via of_parse_phandle() (falling back to
of_find_compatible_node()), but never releases it: the
of_reserved_mem_lookup() failure path, all the reg-property
insertion error paths and the successful return all leak the
reference.

Converge the failure paths on a common out_put label that drops the
reference, and let the successful path fall through to the same
cleanup.

Fixes: 42d0349784c7 ("soc/fsl/qbman: Add common routine for QBMan private allocations")
Signed-off-by: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
---
Verified against current upstream master.  Leak found by code
inspection (OF reference-counting audit of qbman_init_private_mem()).

 drivers/soc/fsl/qbman/dpaa_sys.c | 29 ++++++++++++++++++++---------
 1 file changed, 19 insertions(+), 10 deletions(-)

--- a/drivers/soc/fsl/qbman/dpaa_sys.c
+++ b/drivers/soc/fsl/qbman/dpaa_sys.c
@@ -39,7 +39,7 @@
 {
 	struct device_node *mem_node;
 	struct reserved_mem *rmem;
-	int err;
+	int err = 0;
 	__be32 *res_array;
 
 	mem_node = of_parse_phandle(dev->of_node, "memory-region", idx);
@@ -55,7 +55,8 @@
 	rmem = of_reserved_mem_lookup(mem_node);
 	if (!rmem) {
 		dev_err(dev, "of_reserved_mem_lookup() returned NULL\n");
-		return -ENODEV;
+		err = -ENODEV;
+		goto out_put;
 	}
 	*addr = rmem->base;
 	*size = rmem->size;
@@ -70,24 +71,32 @@
 		struct property *prop;
 
 		prop = devm_kzalloc_obj(dev, *prop);
-		if (!prop)
-			return -ENOMEM;
+		if (!prop) {
+			err = -ENOMEM;
+			goto out_put;
+		}
 		prop->value = res_array = devm_kzalloc(dev, sizeof(__be32) * 4,
 						       GFP_KERNEL);
-		if (!prop->value)
-			return -ENOMEM;
+		if (!prop->value) {
+			err = -ENOMEM;
+			goto out_put;
+		}
 		res_array[0] = cpu_to_be32(upper_32_bits(*addr));
 		res_array[1] = cpu_to_be32(lower_32_bits(*addr));
 		res_array[2] = cpu_to_be32(upper_32_bits(*size));
 		res_array[3] = cpu_to_be32(lower_32_bits(*size));
 		prop->length = sizeof(__be32) * 4;
 		prop->name = devm_kstrdup(dev, "reg", GFP_KERNEL);
-		if (!prop->name)
-			return -ENOMEM;
+		if (!prop->name) {
+			err = -ENOMEM;
+			goto out_put;
+		}
 		err = of_add_property(mem_node, prop);
 		if (err)
-			return err;
+			goto out_put;
 	}
 
-	return 0;
+out_put:
+	of_node_put(mem_node);
+	return err;
 }



