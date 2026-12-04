Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCE8606A339
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 05:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DfhusrNM;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=pvkpaNfA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5WjiVL3tK6JUI//qUyoqb++GS/UIuQ/Jfj8AFlVaV8s=; b=DfhusrNMHc1uHw
	eA7IhanRTeHBpE+22EOTAmdPYnX3jfm8JYvga6x17ehfjIeo1N7qBO2ftyGWBUR6lUJPoSoPepwau
	xnjI/4MnP/tqxxqYEC2ok9SolrXPUUdMTQrgR1a6rT38KUhAaVOPQ3aj+9ftMyev0UMzmVoo0MYYE
	Gkm4HCVwN2e8yP2Gwdfvh5KlQzbx/XCCn5NqWmPUGwdZTGAIsEWX5lu/u7iqu0ISPBQWyEpNlWsnA
	2RG7GuHWmkiKqHoEQ/YQTIcNggdl4c6TAlN+z4UrXsadeORq77wzauvCG3ikd7J34w/sLwenTGPt/
	2ks0OdOhQH1v0lMqv7WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZLUH-0000000GgBK-3Vtd;
	Fri, 04 Dec 2026 05:05:37 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZLTj-0000000Gg72-06p2
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 05:05:08 +0000
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id D3AFF20B716E;
	Thu,  3 Dec 2026 21:04:56 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com D3AFF20B716E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796360696;
	bh=5WjiVL3tK6JUI//qUyoqb++GS/UIuQ/Jfj8AFlVaV8s=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=pvkpaNfAFmmfNRVaWje17pk5X+auh06GparXn6uWmDOzYwReyHSPhqllvPrvfaTf2
	 USwlH6lVkC6lj5f0rFoyamuk525F4DvxIcZCdki2UkuhwAEe6ypHvf1EqO1uKCaGOG
	 0B5buTaNvQJsXzvwj6mAEnsHg+3HCGogg8rcGjvo=
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
To: ptsm@linux.microsoft.com,
	jassisinghbrar@gmail.com,
	michal.simek@amd.com,
	tanmay.shah@amd.com,
	saeed.nowshadi@amd.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	ssengar@linux.microsoft.com,
	tgopinath@linux.microsoft.com,
	srivatsa@csail.mit.edu,
	jay.buddhabhatti@amd.com,
	gregkh@linuxfoundation.org,
	radheys@amd.com
Subject: [PATCH v3 5/5] soc: xilinx: Remove redundant percpu IRQ disable
Date: Thu,  3 Dec 2026 21:04:53 -0800
Message-ID: <20261204050453.18005-6-ptsm@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261204050453.18005-1-ptsm@linux.microsoft.com>
References: <20261204050453.18005-1-ptsm@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_210507_060357_7018EF18 
X-CRM114-Status: UNSURE (   7.91  )
X-CRM114-Notice: Please train this message.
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

Removing the registered CPU hotplug state already invokes the teardown
callback on every online CPU disabling the SGI percpu interrupt. The
additional on_each_cpu() is redundant.

Remove xlnx_disable_percpu_irq() and its on_each_cpu() call.

Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
---
 drivers/soc/xilinx/xlnx_event_manager.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/soc/xilinx/xlnx_event_manager.c b/drivers/soc/xilinx/xlnx_event_manager.c
index e09a315b65a6..42ec6149d870 100644
--- a/drivers/soc/xilinx/xlnx_event_manager.c
+++ b/drivers/soc/xilinx/xlnx_event_manager.c
@@ -565,11 +565,6 @@ static int xlnx_event_cpuhp_down(unsigned int cpu)
 	return 0;
 }
 
-static void xlnx_disable_percpu_irq(void *data)
-{
-	disable_percpu_irq(virq_sgi);
-}
-
 static int xlnx_event_init_sgi(struct platform_device *pdev)
 {
 	int ret = 0;
@@ -626,8 +621,6 @@ static int xlnx_event_init_sgi(struct platform_device *pdev)
 
 static void xlnx_event_cleanup_sgi(struct platform_device *pdev)
 {
-	on_each_cpu(xlnx_disable_percpu_irq, NULL, 1);
-
 	irq_clear_status_flags(virq_sgi, IRQ_PER_CPU);
 	free_percpu_irq(virq_sgi, &dummy_cpu_number);
 	irq_dispose_mapping(virq_sgi);
-- 
2.49.0


