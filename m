Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88EF6606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 03:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VS6CSsTx;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UQ64JEa2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=b2FsAz9ela2w4ehJ24QTTcdDzjGiKYDfRxCWp0nSTbE=; b=VS6CSsTxFrC+88pRRks7VI0M1f
	VpVBscGbDbWEfZ06laIW1Gkzu4D9zPFs+kalC+zqBfiEnuy0nHC2f7JUDyB9WknX5xZasgrkOnqHV
	Sm8QANMSwJkO6Qlz8cSU22v0QCniEXLArXsXggGKdDpJ21Vog1M3c8Xtx3Rc1E1qgha9/kwmGkp0j
	IzyuBSoF9Dl8acGJyuanwTx/jI+bGsyOIASGmVuzXQAUGzUD0XJkMfkDuF4jTnb+Tnntsvo8M5mcp
	HDpbMzu+L1sMTpaDoiCwSV5dQ17/sm5txgSjARwIWN0r1ETE0rW6+KT14R2oUnT8DGdRUCIkwulO9
	8jN+KOxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbL9-0000000A8M5-3X1r;
	Wed, 02 Dec 2026 03:49:07 +0000
Received: from m16.mail.163.com ([220.197.31.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbL6-0000000A8KZ-20gO
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 03:49:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=b2
	FsAz9ela2w4ehJ24QTTcdDzjGiKYDfRxCWp0nSTbE=; b=UQ64JEa2/O/ovu7xqT
	EnoRUlABLZXuwd4E/N2SuqRHvNvE3i+bmguadRdiMnhXqoCtcgexhgBKpiG6Vl8l
	w54+K3tduIjYWkU9/JFLoqJoq7s0jKHZCO2sRiqrLIYSDzZIki+iNPLaB8pqFDAw
	WuJ16OLAVQp9JI3f/7wUhW7xU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3X9_8lA9rLM0kMg--.39310S2;
	Wed, 02 Dec 2026 11:48:13 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: chleroy@kernel.org,
	richard.genoud@bootlin.com,
	claudiu.manoil@nxp.com,
	oss@buserror.net,
	roy.pledge@nxp.com
Cc: linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] soc: fsl: qbman: Free the FQ table when workqueue allocation fails
Date: Wed,  2 Dec 2026 11:48:11 +0800
Message-Id: <20261202034811.3988411-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3X9_8lA9rLM0kMg--.39310S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KrW5Gr1xtF4ruF4DJFy5Jwb_yoW8ZrWUpF
	WFvryYyry5tF1rCry7tr4vyF15GayfAryv9a97ua4Fvw18A3srJF43tFyjvFn2qrW8GF13
	tFWjyr95u3W5GwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0p_qXHDUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7R0DcWsPlP0O5AAA3l
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_194904_986654_38C4142F 
X-CRM114-Status: GOOD (  12.37  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fsl_qman_probe() allocates the FQ table. If workqueue allocation
fails, the probe returns without freeing the table, resulting in
a memory leak.

Introduce qman_free_fq_table() and call it on the workqueue
allocation failure path.

Fixes: c535e923bb97 ("soc/fsl: Introduce DPAA 1.x QMan device driver")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/soc/fsl/qbman/qman.c      | 7 +++++++
 drivers/soc/fsl/qbman/qman_ccsr.c | 4 +++-
 drivers/soc/fsl/qbman/qman_priv.h | 1 +
 3 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/fsl/qbman/qman.c b/drivers/soc/fsl/qbman/qman.c
index 9ddafcb18f1c..10c9fd9f98c1 100644
--- a/drivers/soc/fsl/qbman/qman.c
+++ b/drivers/soc/fsl/qbman/qman.c
@@ -1116,6 +1116,13 @@ int qman_alloc_fq_table(u32 _num_fqids)
 	return 0;
 }
 
+void qman_free_fq_table(void)
+{
+	vfree(fq_table);
+	fq_table = NULL;
+	num_fqids = 0;
+}
+
 static struct qman_fq *idx_to_fq(u32 idx)
 {
 	struct qman_fq *fq;
diff --git a/drivers/soc/fsl/qbman/qman_ccsr.c b/drivers/soc/fsl/qbman/qman_ccsr.c
index aa5348f4902f..f9f333c63c8c 100644
--- a/drivers/soc/fsl/qbman/qman_ccsr.c
+++ b/drivers/soc/fsl/qbman/qman_ccsr.c
@@ -861,8 +861,10 @@ static int fsl_qman_probe(struct platform_device *pdev)
 		return ret;
 
 	ret = qman_wq_alloc();
-	if (ret)
+	if (ret) {
+		qman_free_fq_table();
 		return ret;
+	}
 
 	__qman_probed = 1;
 
diff --git a/drivers/soc/fsl/qbman/qman_priv.h b/drivers/soc/fsl/qbman/qman_priv.h
index fd1cf543fb81..a3283bcef1ac 100644
--- a/drivers/soc/fsl/qbman/qman_priv.h
+++ b/drivers/soc/fsl/qbman/qman_priv.h
@@ -216,6 +216,7 @@ const struct qm_portal_config *qman_destroy_affine_portal(void);
 int qman_query_fq(struct qman_fq *fq, struct qm_fqd *fqd);
 
 int qman_alloc_fq_table(u32 num_fqids);
+void qman_free_fq_table(void);
 
 /*   QMan s/w corenet portal, low-level i/face	 */
 
-- 
2.25.1


