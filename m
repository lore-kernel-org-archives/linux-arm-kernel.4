Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9571606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 02:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vVSFZnmf;
	dkim=pass (1024-bit key) header.d=hj-micro.com header.i=@hj-micro.com header.a=rsa-sha256 header.s=default header.b=NMQhMKWV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1RCciycrN4yR61XFheZogM0NSLykzhfb8LL16r1f/68=; b=vVSFZnmfkSi74I
	X/SHUO3sQmtswZklx6i3BPM67x+A5fRv2DFianmp/JMqLNWJh13MTESxmN6ystu3JvAWshcFA+J6H
	g5iIfNtC/LpTVRx54xYV8ASaAtwPIsPTe08TbP0HDChnNiIvHLSjaZiLhwBOzHefbDXnoXri5jV5o
	yjfgWbJHe041E7E0rU9eVVy8skLy8PVNL9bbKJ7Xx/xatt3+//y60y8Xq0OtbguDAeVQCTqdqMpwp
	VtEzwwknEMo9SGZljMsCKMsL339hePbE7QkK5fSjJ6Ei+wk6sT6qsMSS4YzlCIAr/GCpfXnnPXtMD
	DAMJ1XeqBS48aZVJApOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNu5-0000000134P-32T8;
	Fri, 18 Dec 2026 02:41:05 +0000
Received: from mail-m128171.netease.com ([103.209.128.171])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNu2-0000000132V-0LBL
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 02:41:04 +0000
Received: from 1clarkelill.hj-micro.com (unknown [122.224.241.34])
	by smtp.qiye.163.com (Hmail) with ESMTP id 715f2c3f9;
	Fri, 18 Dec 2026 10:40:56 +0800 (GMT+08:00)
From: Hongnan Li <clarke.li@hj-micro.com>
To: ben.horgan@arm.com
Cc: james.morse@arm.com,
	andre.przywara@arm.com,
	reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	srivathsa.rao@oss.qualcomm.com,
	jonathan.cameron@oss.qualcomm.com,
	gshan@redhat.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] arm_mpam: Share error IRQ actions among MSCs
Date: Fri, 18 Dec 2026 10:40:55 +0800
Message-ID: <20261218024055.3550-1-clarke.li@hj-micro.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <c7b274b1-1fe9-487e-aacc-9aeafb2ee8e2@arm.com>
References: <20261126020029.686144-1-clarke.li@hj-micro.com> <c7b274b1-1fe9-487e-aacc-9aeafb2ee8e2@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2870624a309d6kunm38f3165b57fd1
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQkgdVkNJTUhITkNITEJLSVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUlVSUlPVUlPSlVIT1lXWRYaDxIVHRRZQVlPS0hVQk
	JJTktVSktLVUpCS0JZBg++
DKIM-Signature: a=rsa-sha256;
	b=NMQhMKWVakImIvbOiqQ4JjvHevRdsMOhRP3ceTIISjOElEBJxAlqzkqAo2pUQG8fksNFcw9rhbnou/SycWiVpsnBzVWTtxtWCfefcfbbucGz1dpuJ025qTZ9OS4fSAHAvp5AfE5lLft1RqQCBKzdQv1yW9agyCyqoO57CQzCA/U=; s=default; c=relaxed/relaxed; d=hj-micro.com; v=1;
	bh=1RCciycrN4yR61XFheZogM0NSLykzhfb8LL16r1f/68=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_184102_806834_B9BF0224 
X-CRM114-Status: UNSURE (   8.49  )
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben,

Thanks for the reply, and for keeping the list in Cc.

> Do you have an existing platform that shares an error interrupt with
> more than 64 MSC?

Yes. Our arm64 server chip has 128 cache MSCs sharing one error
interrupt in hardware. With the unmodified driver on a kernel
based on v7.4-rc4, registration fails at the 65th MSC on the shared
error interrupt:

  mpam_msc.195: error -EBUSY: request_irq(58) ...
  mpam_enable_once: Failed to register irqs: -16
  mpam_disable: MPAM disabled due to Failed to enable.

With a test-only workaround we can see all 128 MSCs attached to the
same Linux IRQ in /proc/interrupts. So the >64 sharing is a real
configuration for us, not a theoretical case.

> Have you looked into changing the oneshot mask to a reference count
> and allowing more shared ONESHOT interrupts in general?

No, not yet. I will look into whether replacing the per-action oneshot
mask with a reference count is workable, and in particular whether it
can be done without changing the semantics for existing shared
ONESHOT users, and report back before taking either approach further.

Thanks,
Hongnan

