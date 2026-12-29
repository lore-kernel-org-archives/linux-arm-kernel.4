Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5477606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 01:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TVQVUrcX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxXW1s/2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=udIsioWsvmO+LHxUHyiY+CjNhy/F9fUe4t4JVt0UACc=; b=TVQVUrcXEfIORz
	z0vQJyjkC88eAkEzfV7Kkd4hITeyCJXgn5BS9ZUXP7k97/toEgDMw5noDj7dMJM8z4o9ZtRQld6dF
	Bh9guIfPsCBfooSZvdMcMO/iiT4SAHNjD3/tYUWmYKPbZVNivPHQhOOszD2+SU/rJXDjqX7V+xNF5
	yLOXAfgNL2sG2ruBVozN3OkxFajn6i8fawmNUPlhe55lwm/uvkU+qZ+i+lXtAI7Sloj5p3QfsgJsc
	MhSc2cG0GTOPbtQwhvOU6mYoDqgGewHYtOZrrbX7PWN+grT31M8UFUJqBnNDLSOSD54KWUJWOGYX9
	tVjbU0QHANsMKHvMPjNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM4U-00000003Gqw-3d8y;
	Tue, 29 Dec 2026 01:32:14 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM4K-00000003GmD-0SRm
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 01:32:05 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3bbf7ca2ef8so2170261a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 17:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507923; x=1799112723; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udIsioWsvmO+LHxUHyiY+CjNhy/F9fUe4t4JVt0UACc=;
        b=oxXW1s/2OrvaNzxn2QxXV+atWHLVUgkFynttew0jPkE+gZrDkSBwC6WyynkH+9eCpB
         k93XWMB2r2XGN3o4la4SJiextbR3/eecvCGzO/kLiMVVAb9o0C7PtFQDp3MeeskG7x62
         Ml6HN1gs8/+Mxbwf7/c3BN8WHuHiCBcsbalsNBpdLQxQmm2pFDx43a5I2ics1IhZJCKb
         zQesKe3Rx9vX72WzNvc0OSCJw8ZF8XCJyaCOiM+eySXCQzMPnSVbWJruSF16gCs2k2SG
         ZEMlVuCp2BsR3vd3Fh5RpHNHRfREt+tmeqQu1a1xyGfhBGgg052gFVSSzWPYmG4KphBe
         6Psg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507923; x=1799112723;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=udIsioWsvmO+LHxUHyiY+CjNhy/F9fUe4t4JVt0UACc=;
        b=B+cgVuNZcbsaPAHmjvfsvmfJsBrcZckff19UGOmJUBp1zzOylQpbYvRvXnZQXqVN+/
         TWg55uUUKS4MdI5TqlEmC/1n9TE0kSui6UVoGbF6wdMaqQmvr5wUncrDt6Upv+JY1djI
         q4aJt8FCsni8lppp+1qJD8yUdxDtPpBUeE9cU6WgEsjilSyoYgieOQJeC2pOtRAeFeVC
         pfrMnMcb0zrZ5NqeOha7/iJHFOFGXraBmM81xbBRxrsb5rk1/MWIpsXRI6gmMrziboAx
         b6b4M68DVGSnRgZs3A4oKfvVSeCgouqDM8D23RnTgJ7/A7oooNBe5ukdX06UwPsiE4Ry
         Ui7w==
X-Forwarded-Encrypted: i=1; AL+hErHFPvb4F0h+ulaOwJUOBJnBG/cxUrxS9Hi+IADQh7/TmF2yUZUcAfn/bCrloEEi7vRrkz5+PNqYsGLfbIJxSRNa@lists.infradead.org
X-Gm-Message-State: AB4q+uGJDdhthe+FmjiiV8zkzpKdJHLzjDb8o1pq9ah2sjUuWTIzOZEi
	oHWAmOyVe2LQ6Ngccg2daWWtxeTgn9mc/z7lJqERYK8rBoUqD3nNkZsb
X-Gm-Gg: AZFdTZd6gtGmGbXDMUq7GPFG+3rLcMzdHDlnd61BV1/u2MQhWQuZXBmFgOq3P/w7qnY
	LwnW4XDme+0jKsg023Cbbi7kRfiDqPiRHsHnETxiJqTaKUrWrptoxxjVAizz5O7ZBlaNYgaLFhz
	anLWcADWgbFDys8HpZM/WGeC4wzv1y1dvwAgr+i/J0RMeJi/TIp542u1f4FLqIF5H3tOBtbwUEa
	XkVxzCtfUSkymuMuWtLQ9pOZSKSG1JYyrncDvTpX/URaf7oyWs6qSVniG7xSw8C56LPfRdcDZc8
	aksviwCVN3MuneB8krb2j2rdk+wCu5o9bkQqs9hU9sAoTH4LxV8dLjg9TZDO93LoddvDePN/sjc
	bjSl0U3TSeBL1kv2BNClnvv8hPvs7va7d8/QeeN87E+VUJvkySrEE+vg7Q6OdMz7ITTV1sGwz6c
	LICFnsloLz602Z7GxPHE/JpFCaYhAMzusPHyNDO2unwqDEnXBnt+hSchkU/HyzwYsk2J6PYHYGj
	nNjAnq9q8XA7R3JUfkGpdYxjSsPqqymoFTItcNd2P64tko5NWKUEu5FXCs3milcbkF/omwDZUVp
	KLiQ5d7X7+p8aMXvgZVO3WDeyWtf2jP89+1NOgfbtHYfbGLJwpvpNW+WtRcxZhJLg/jwpJNdIXD
	bc/yCXggYG+JwLZoGteuTBjwoJEYd5K/JoxcD8pg30Q==
X-Received: by 2002:a17:90b:3811:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3bbbb7d25aemr18065984a91.41.1798507922998;
        Mon, 28 Dec 2026 17:32:02 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm44145707a91.14.2026.12.28.17.32.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:32:02 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 17:31:39 -0800
Subject: [PATCH v2 1/5] firmware: qcom: make PAS get_rsc_table optional
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-mica-adsp-v2-1-4605bb83dce9@gmail.com>
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
In-Reply-To: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 linux-remoteproc@vger.kernel.org, Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5463; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=0a7BW1k2as088lW4wGdpln85CmPWVbuWEsQCbhkIqMw=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvH231ivo5Pw48Syo+PYsmfVuN2oe8+x9mrjlTsRJZ
 47T/k3CHaUsDGJcDLJiiiw7lT5/DcwovHxHuHEdzBxWJpAhDFycAjARf3FGhmt39s1c3jfDUSb9
 detUY/7Q8Ncuu17Nj+477eBRe1lceBUjw+2TOsdENWRSn7bs3ZsqsJq7NdQph+PatdbIE2b/+jh
 4uQE=
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_173204_162972_7F964F8A 
X-CRM114-Status: GOOD (  18.41  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Make qcom_pas_ops.get_rsc_table optional and add
qcom_pas_is_get_rsc_table_available to check for it.

The callback is NULL when the SCM backend is active and lacks
QCOM_SCM_PIL_PAS_GET_RSCTABLE support. Because arm-smmu-qcom uses
qcom_scm directly, export qcom_scm_is_pas_get_rsc_table_available for
arm-smmu-qcom.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/firmware/qcom/qcom_pas.c       | 15 +++++++++++++++
 drivers/firmware/qcom/qcom_pas.h       |  3 ++-
 drivers/firmware/qcom/qcom_scm.c       | 17 ++++++++++++++++-
 include/linux/firmware/qcom/qcom_pas.h |  1 +
 include/linux/firmware/qcom/qcom_scm.h |  1 +
 5 files changed, 35 insertions(+), 2 deletions(-)

diff --git a/drivers/firmware/qcom/qcom_pas.c b/drivers/firmware/qcom/qcom_pas.c
index 7fb3eae7cedd6..ebf3df9821e72 100644
--- a/drivers/firmware/qcom/qcom_pas.c
+++ b/drivers/firmware/qcom/qcom_pas.c
@@ -178,6 +178,8 @@ struct resource_table *qcom_pas_get_rsc_table(struct qcom_pas_context *ctx,
 		return ERR_PTR(-ENODEV);
 	if (!ctx)
 		return ERR_PTR(-EINVAL);
+	if (!ops_ptr->get_rsc_table)
+		return ERR_PTR(-EOPNOTSUPP);
 
 	return ops_ptr->get_rsc_table(ops_ptr->dev, ctx, input_rt,
 				      input_rt_size, output_rt_size);
@@ -327,6 +329,19 @@ bool qcom_pas_is_available(void)
 }
 EXPORT_SYMBOL_GPL(qcom_pas_is_available);
 
+/**
+ * qcom_pas_is_get_rsc_table_available() - Check if PAS resource table
+ *					   retrieval is available
+ *
+ * Return: true if qcom_pas_get_rsc_table() is supported by the active PAS
+ * backend, otherwise false.
+ */
+bool qcom_pas_is_get_rsc_table_available(void)
+{
+	return ops_ptr && ops_ptr->get_rsc_table;
+}
+EXPORT_SYMBOL_GPL(qcom_pas_is_get_rsc_table_available);
+
 void qcom_pas_ops_register(struct qcom_pas_ops *ops)
 {
 	if (!qcom_pas_is_available())
diff --git a/drivers/firmware/qcom/qcom_pas.h b/drivers/firmware/qcom/qcom_pas.h
index 481343669e1da..12d535fd32179 100644
--- a/drivers/firmware/qcom/qcom_pas.h
+++ b/drivers/firmware/qcom/qcom_pas.h
@@ -15,7 +15,8 @@ struct device;
  * @supported:			Peripheral supported callback.
  * @init_image:			Peripheral image initialization callback.
  * @mem_setup:			Peripheral memory setup callback.
- * @get_rsc_table:		Peripheral get resource table callback.
+ * @get_rsc_table:		Optional peripheral get resource table callback.
+ *				Backends that do not support it leave it unset.
  * @prepare_and_auth_reset:	Peripheral prepare firmware authentication and
  *				reset callback.
  * @auth_and_reset:		Peripheral firmware authentication and reset
diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index ee2d801892b0c..7771610401e6f 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -1014,7 +1014,7 @@ static struct qcom_pas_ops qcom_pas_ops_scm = {
 	.supported		= qcom_scm_pas_supported,
 	.init_image		= qcom_scm_pas_init_image,
 	.mem_setup		= qcom_scm_pas_mem_setup,
-	.get_rsc_table		= qcom_scm_pas_get_rsc_table,
+	.get_rsc_table		= NULL,
 	.auth_and_reset		= qcom_scm_pas_auth_and_reset,
 	.prepare_and_auth_reset	= qcom_scm_pas_prepare_and_auth_reset,
 	.set_remote_state	= qcom_scm_pas_set_remote_state,
@@ -1038,6 +1038,19 @@ static bool qcom_scm_is_pas_available(void)
 	return true;
 }
 
+/**
+ * qcom_scm_is_pas_get_rsc_table_available() - Check if PAS resource table
+ *					       retrieval is available via SCM
+ *
+ * Return: true if QCOM_SCM_PIL_PAS_GET_RSCTABLE is available, otherwise false.
+ */
+bool qcom_scm_is_pas_get_rsc_table_available(void)
+{
+	return __qcom_scm_is_call_available(__scm->dev, QCOM_SCM_SVC_PIL,
+					    QCOM_SCM_PIL_PAS_GET_RSCTABLE);
+}
+EXPORT_SYMBOL_GPL(qcom_scm_is_pas_get_rsc_table_available);
+
 static int __qcom_scm_pas_mss_reset(struct device *dev, bool reset)
 {
 	struct qcom_scm_desc desc = {
@@ -2846,6 +2859,8 @@ static int qcom_scm_probe(struct platform_device *pdev)
 
 	if (qcom_scm_is_pas_available()) {
 		qcom_pas_ops_scm.dev = scm->dev;
+		if (qcom_scm_is_pas_get_rsc_table_available())
+			qcom_pas_ops_scm.get_rsc_table = qcom_scm_pas_get_rsc_table;
 		qcom_pas_ops_register(&qcom_pas_ops_scm);
 	}
 
diff --git a/include/linux/firmware/qcom/qcom_pas.h b/include/linux/firmware/qcom/qcom_pas.h
index d80aa2b43def8..1d922826e612e 100644
--- a/include/linux/firmware/qcom/qcom_pas.h
+++ b/include/linux/firmware/qcom/qcom_pas.h
@@ -36,6 +36,7 @@ static inline void __iomem *qcom_pas_ctx_map(struct qcom_pas_context *ctx)
 }
 
 bool qcom_pas_is_available(void);
+bool qcom_pas_is_get_rsc_table_available(void);
 void qcom_pas_context_init(struct qcom_pas_context *ctx, struct device *dev,
 			   u32 pas_id, phys_addr_t mem_phys, size_t mem_size);
 struct qcom_pas_context *devm_qcom_pas_context_alloc(struct device *dev,
diff --git a/include/linux/firmware/qcom/qcom_scm.h b/include/linux/firmware/qcom/qcom_scm.h
index 48e627079e978..e1d08a062729a 100644
--- a/include/linux/firmware/qcom/qcom_scm.h
+++ b/include/linux/firmware/qcom/qcom_scm.h
@@ -60,6 +60,7 @@ enum qcom_scm_ice_cipher {
 #define QCOM_SCM_PERM_RWX (QCOM_SCM_PERM_RW | QCOM_SCM_PERM_EXEC)
 
 bool qcom_scm_is_available(void);
+bool qcom_scm_is_pas_get_rsc_table_available(void);
 
 int qcom_scm_set_cold_boot_addr(void *entry);
 int qcom_scm_set_warm_boot_addr(void *entry);

-- 
2.98.0.rc2.307.g244b56dba8-goog


