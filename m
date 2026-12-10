Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15259606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lbe8Qozb;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=fu9F8UyH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jRY4Y1fSy6s0Gp6x4MCWJi00S9NYfASlEhtlywsJK5Y=; b=lbe8QozbUL+Plu
	fyX9lgHL8sqBw85SgYe9dYxEM7bHphyK6OxVi8Aivp2A6NzPV/9raOS2bD+jkwuMlhd5z4alfyE9t
	6iK25EDlF+EGHnutt7wARV+k45+8YlA4EbhOdGECBMn24lBFIbwKHut4IB1VsOUgeY6+qFDFnuUba
	llzaiJZRnhOgQP8n1hFsR9yYlIjkHJM8lSmmZjykmcerGaHsC/7LjtXpnq9QFH94OTVpJh8wxTC1l
	6kK9KApH2R+t4+ZTazV/sumL+j1iayZyJya9KwVcDXyfguEabtIVKmZr1dsescgsMdnLipV6WWLiF
	voCTNUZGrGxz+jr9WN5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdaX-0000000F5uE-3SPP;
	Thu, 10 Dec 2026 12:49:33 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdaV-0000000F5tK-1P5v
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:49:32 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076b80d2;
	Thu, 10 Dec 2026 20:49:28 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: ben.horgan@arm.com
Cc: james.morse@arm.com,
	reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm_mpam: Fix potential per-CPU memory leak on probe failure
Date: Thu, 10 Dec 2026 20:49:27 +0800
Message-ID: <20261210124927.180571-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <135c870a-813e-4d61-98b0-388988a6fa4c@arm.com>
References: <20261124135843.2276437-1-liguangshuo@mail.sdu.edu.cn> <fb3fb17f-efc5-40db-8b03-99f57f2dcd16@arm.com> <135c870a-813e-4d61-98b0-388988a6fa4c@arm.com>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26000638203a1kunm49474d7b93766
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHRoaVh5OSx4aSRlLGEoZHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=fu9F8UyHNaRnfCp0TbYnqlmt+mkxjJhRnWs2kMwCytUm3lJ5kwiRSVWlkRq8EOScMpSAaMn31KW//ni+tV+jEb42DrzHaezKxufT2Uap7JwwRK4ON7HQyIpAEpIq3gvukXW07C4Xb1Og36ozJgxHI8tynfsOHM0YFSj68nqzNJM=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=jRY4Y1fSy6s0Gp6x4MCWJi00S9NYfASlEhtlywsJK5Y=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_044931_606955_BFE064C9 
X-CRM114-Status: UNSURE (   5.34  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben,

Thanks for catching that. I missed the case where MPAM is disabled
but the driver stays bound. The devres cleanup in v2 won't run then.

Would it work to keep explicit per-CPU cleanup for mpam_disable()
and use the same helper on probe failure and teardown, clearing the
pointer after freeing it? If that matches what you had in mind,
I'll send v3 and drop the stable Cc.

Thanks,
Guangshuo

