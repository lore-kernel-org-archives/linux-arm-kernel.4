Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86719606B7C1
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dZzuO+40;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tVj4eY1J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=u9DXGXPt7OUtuqU4ElkciLqgtaauf1hNvXdm58szPqE=; b=dZzuO+40MVqyXH
	kLIdNfJo4e05iNlOYRHe3Pa7D3eWR84F1YArMIffwfYpLFiufXwyZjWS52x9lcT4myW1NfQYF3CO/
	WcFNoiVhfir5y57HpE9L98HIeQdTDJ0IoAH/1sz1Y1Hgjqa+fhBvFAG5i2v+NTsDQUyvs6o5R4SFw
	ZMjh6cx4yD7eWj83KVidCyBK5dgECClm+eVvSBMLe6hM89PV3bOnv0+jPLlV6Hs9aCLGaZQXorDEa
	uNWjEgDlToJ6+DwaGLHmM4wl5s6j7E//UQb0jLV/gve1WEla9mGLWegOORLHVc4GX+0ZMFWNTu31S
	ajF/K/6fRMFvYl6l9UiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDxr-0000000HIKG-0rro;
	Thu, 17 Dec 2026 16:04:19 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDx6-0000000HHi8-1Zgs
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:03:34 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C01C3143D;
	Thu, 17 Dec 2026 08:03:23 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 99A3E3F632;
	Thu, 17 Dec 2026 08:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523406; bh=v5nVVbvcG09JHMtMIsaEUTaxbS7ZgIJxtfx9TF9cDqw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=tVj4eY1Jrj8GXz17VgKy97PI8J3QuwoXAKN2nEmM8OTTXP2xhsiUqEhQwSbMTK6yd
	 IQ0blllqQLefmLvxxFGT4pGaACmdhIQHShMhwbQ4rYn1auXfAXNmD5TE4Vy5bMjfXs
	 LoKnBAXQWAWDgRZhQW7WenbvFB+4on+LpIuDfZ6I=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 16:02:54 +0000
Subject: [PATCH v3 15/20] coresight: trbe: Treat access not allowed stops
 as fatal
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-15-5dd125dcbc15@arm.com>
References: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
In-Reply-To: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=2215;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=v5nVVbvcG09JHMtMIsaEUTaxbS7ZgIJxtfx9TF9cDqw=;
 b=ewY4VHiv0LBgeORME0yac0SdKjSWdNAeJfjhMUeFSnwZxmVXfGsoiQm4On4+u3gwfbsjDGRVL
 fCVK3jr4wUSCbSH2+69dkUc/kFp+86Hy+Q0DDnodKrhDEr6Ph9j0I+p
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_080332_509367_CF0A1C9B 
X-CRM114-Status: GOOD (  10.46  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Arm ARM (ARM DDI 0487 M.b), the rule R_RRCNN in "D6.11 UNPREDICTABLE
behavior" permits a buffer management event when the effective SCR_EL3
security state does not match the owning Security state. This can stop
collection with IRQ=1, S=1, EC=0 and BSC=0 while leaving the other
status fields unchanged.

With EA and WRAP clear, trbe_get_fault_act() currently returns SPURIOUS
for this status. The spurious handler re-enables TRBE without clearing
S, so collection can remain stopped. A retained WRAP indication can
instead cause the status to be treated as a normal buffer wrap.

Recognize this architecturally permitted stopped status as an access
not allowed error and return FATAL so the fatal handling reports
truncated trace. Check the syndrome before WRAP and do not exclude
TRG, since both fields are left unchanged by this stop. Check the saved
IRQ bit to preserve updates without a pending interrupt.

Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 0563bf0d5fa924ecca3af4b3f38711f5ad64ead1..ad6e8dcb4bb7e7c7a15af8b77cb94cb2a55ba6de 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -719,6 +719,21 @@ static enum trbe_fault_action trbe_get_fault_act(u64 trbsr)
 		goto out_fatal;
 	}
 
+	/*
+	 * If the Security state selected by the effective value of
+	 * SCR_EL3.{NSE, NS} differs from the owning Security state,
+	 * TRBE may stop trace collection with IRQ=1, S=1, EC=0 and
+	 * BSC=0 (Arm ARM DDI 0487 M.b, D6.11, rule R_RRCNN).
+	 *
+	 * In this case, BSC_NOT_STOPPED indicates "access not allowed".
+	 * Check this condition before handling a wrap.
+	 */
+	if (is_trbe_irq(trbsr) && !is_trbe_running(trbsr) &&
+	    ec == TRBSR_EL1_EC_OTHER && bsc == TRBSR_EL1_BSC_NOT_STOPPED) {
+		err_str = "Trace buffer access not allowed";
+		goto out_fatal;
+	}
+
 	if (is_trbe_wrap(trbsr))
 		return TRBE_FAULT_ACT_WRAP;
 

-- 
2.34.1


