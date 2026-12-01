Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C4C606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 07:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SgW3h+BV;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=j9iWpUc4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5jSjUqryDdpGKs06MnFF2x3cG3ru58bGdRaqoZgur9w=; b=SgW3h+BVXoET3x
	V+dI6CwmOKAmIH/x0M+2hN1VsL49MlYJIya8reHpgzDhP+JsFnP4fu3R/LMMxLg/Ne79t9W3nIuwv
	zvBeTvAfzn6QPKYsKz9CI/ZLC3v4TCiHC1tCmytXHwVtNzgvAuLpTKSlrf93Y8ocIiTPIYhApZ6x5
	81DxSj2kwUM1alfoaMevCYPRlY3ylSOOyKh0r91/4J/ODzfRhtmSQDSLZJaXCDD7Yvg6chBF+HZAT
	7pKGcPLyLVgo0YM55ok1Hgfq9GNXnOQI3YXwU06Ek5p6sm6tGLuKd8NhTNyLMGTotWdJGS56E1Vzk
	zM3tLCxSJdA0Vj5Z7uqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIdc-00000006wmg-1hDj;
	Tue, 01 Dec 2026 07:50:56 +0000
Received: from cmccmta8.chinamobile.com ([111.22.67.151])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIdV-00000006wjc-1T1l
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 07:50:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=j9iWpUc4z1tgo+1jIWbcqsmaAzkNb6bpqIOOkO7WOOl1qd1gQa+Se5Wgs0/yCRP+jkShzL19X8Mzj
	 Gywt4/Uy/3ur4zVADjfk2kkm61Q47d5NRrEh5aGsaMFfufKWOX3gd2EFLkMnCPT5MmJY3fxPuEDUrB
	 mcW8ZZPBz/KDUy/A=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b0e7c4e884-c0453;
	Tue, 01 Dec 2026 15:50:39 +0800 (CST)
X-RM-TRANSID: 2ee26b0e7c4e884-c0453
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from DESKTOP-3K8GUTQ (unknown[223.108.79.97])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b0e7c4e30d-15c0c;
	Tue, 01 Dec 2026 15:50:39 +0800 (CST)
X-RM-TRANSID: 2ee96b0e7c4e30d-15c0c
From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>,
	Amelie Delaunay <amelie.delaunay@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dmaengine: stm32-dma: Fix runtime PM reference leak in pm_suspend
Date: Tue,  1 Dec 2026 15:50:37 +0800
Message-ID: <20261201075900.794-1-laixiangwu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261102104108.794-1-laixiangwu@cmss.chinamobile.com>
References: <20261102104108.794-1-laixiangwu@cmss.chinamobile.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_235049_957312_65180B6E 
X-CRM114-Status: UNSURE (   6.36  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Vinod,

A gentle ping on this patch, sent a month ago on Nov 2:

  dmaengine: stm32-dma: Fix runtime PM reference leak in pm_suspend
  https://lore.kernel.org/all/20261102104108.794-1-laixiangwu@cmss.chinamobile.com/

stm32_dma_pm_suspend() increments the runtime PM usage counter with
pm_runtime_resume_and_get(), but when a channel is still enabled it
returns -EBUSY without dropping the reference, so each failed suspend
attempt leaks one runtime PM reference and the device can never runtime
suspend afterwards.

The patch carries Reviewed-by from Amelie Delaunay (Nov 2) and
Frank Li (Nov 13).  The sister fix for stm32-mdma (34c8c2ea213a) has
already landed in mainline; could this one be queued as well?

Thanks,
Xiangwu Lai



