Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763FF606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 13:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MYtyEqqu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=PB2VK4RS;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MSz3E8uf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nSUDGW8KmOaC0hONVUDYe8XQDwoGcQl++rUDGYASG74=; b=MYtyEqquyVXXAz
	e1itlVz65mxxMZQNQCcT9Bo2WhyWXRT3Ed0WjnQPw64nGuKicCtExNKCWNxdD+q1YJfHTqsI/urIO
	dk3en6VGb6sWiAy/1MM7IKyjxnnghehXSHQe50oi7iVyqJXRxHrjk7+zARBj1NkH+L7GdofoQGPGE
	hZA/qZrNtdhxl7LqxwmsKLAjZ89n+wrxdskGDAbU+7FtCF1C5QPL3Az7ezmoCTi5iIeU2w7U32OtR
	wS+q0BO+ysFoYxSrIOtiDiVWe2hyp/5AAtYo3BPo7adCD8U6v2RsSRP0YUx6KG/7pYtEY6+shKiiH
	KY5j6zqfYBdJJE9fdeQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMYD-0000000DXfX-19q9;
	Wed, 23 Dec 2026 13:38:41 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMXQ-0000000DXFd-3Ruq
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:37:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=nSUDGW8KmOaC0hONVUDYe8XQDwoGcQl++rUDGYASG74=; b=PB2VK4RSEBGwHCLDhjaXAaPlOO
	5pKHxORvvtjTeFyDFTktU3syYTu7sXOd6+z+wGHoJgfZvwbH0MJca/rNQeXmRyiEG7ZeJ81h81GTP
	63ee9YH9Qaf6t8h/LQI4L0e+ZtZ1gTT6ZrqowFJn8Nq7iPasLYaZaejHboNRccBmJU/Kh7EMAmRGb
	eE5gqk8f7pPcgVcHB2qUkPjSesvQ3NyrKZfp7cNEAvyKzr0BurG8CzKazKn2Ab4S7f+AvLyrX70m2
	dEIzbV3zlnvyhP6rKc/yazVksZtTvo8bNM/Fi1wtzshF2TWag+kDVFBTvtM6v10uX9/GrP1qZM2Ey
	3Y1ZMAVg==;
Received: from foss.arm.com ([217.140.110.172])
	by desiato.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMXF-0000000CInI-2zoP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 13:37:44 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 36AEF152B;
	Wed, 23 Dec 2026 05:37:36 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0D6B23F85F;
	Wed, 23 Dec 2026 05:37:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033058; bh=s5fjdeODMORTNVTNkrhVfrUvp0vpp0h+0AdTIXwhb7U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=MSz3E8ufDUv5kiVHTDpfSNVAiodkOQkPloEWo8h8zkb8EUjvLuFi+Tyr8njY1gdlw
	 bhmpMt6Li2E/CENUSBDFh9g0Wpw4HnVVHryZDbnVKwtAFl4S7LyzqTEkT8GHleF/ve
	 p2Nw5bfTYCgtFOj0O1k0KuwswqLo11ofeOGHW0ac=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:37:00 +0000
Subject: [PATCH v4 16/20] coresight: trbe: Treat access not allowed stops
 as fatal
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-16-584bcc1bd974@arm.com>
References: <20261223-trbe_enable_disable_irq_handle_refactor-v4-0-584bcc1bd974@arm.com>
In-Reply-To: <20261223-trbe_enable_disable_irq_handle_refactor-v4-0-584bcc1bd974@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=2215;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=s5fjdeODMORTNVTNkrhVfrUvp0vpp0h+0AdTIXwhb7U=;
 b=TAlEZQhLeI0Be1P+KxwXdMhtpUNjuTeLA4P7i9/DNXIqwTpNhNg9d0mDwrvkU1L1sx/lsLUw0
 mNxW1/gmAuDBjXTM7pQBGU1kh7dBRm+ZJgHhjQQ/B9bKALu4Y3a/ddF
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_133742_359384_F96A3832 
X-CRM114-Status: GOOD (  11.43  )
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 712c24737859e11c8c184ae5a30896e0e5c0f4a3..e76daa01068bdb2c35853d1906a040e23508f12e 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -718,6 +718,21 @@ static enum trbe_fault_action trbe_get_fault_act(u64 trbsr)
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


