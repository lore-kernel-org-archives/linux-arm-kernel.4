Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175A3606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 02:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IDdUiT1N;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=1b2VEr+S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:MIME-Version:Date:Message-ID:From:References:CC:To:
	Subject:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RmkYZYx9Fmdapm+jMjUiEpk/CJjyCLETEpwGnG/RNBM=; b=IDdUiT1N1Oe/8p
	w3j93KW4sQK4+hDdh0N6Ex0QLlIUTW/PERDajTPPW7TNJkHwNWjtPqpb+CxyDK5etKm6qJOLYOJDY
	Aysj59vCxwcaz8tfdN0cwvXMeocpA90dH+m2KwDSVHacDU47fLfl0R2L8xwR1Qv/URAR8j9oAu6g1
	Ol0qw/ctk8yxFLN0CTF9AxTxYRtED0YqTjFR4PCQFVBWwU3TbdRJ/da9cIpW0TakqqNVsklSEMVzi
	ofCL+NnX5dUbsa6HDP1stBWWpTk1xOu1l3LTX1qIa1E8jriXuO+GYW7OOpl6huZQFRIAhRpZu6Dyc
	oLOhjXQFIzUNf5JZL6OA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDEv-00000006HiX-3kMQ;
	Tue, 01 Dec 2026 02:05:05 +0000
Received: from canpmsgout09.his.huawei.com ([113.46.200.224])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDEs-00000006HhP-0qwI
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 02:05:04 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=RmkYZYx9Fmdapm+jMjUiEpk/CJjyCLETEpwGnG/RNBM=;
	b=1b2VEr+SHMWD4t+bLJXU/W8rMNTqYiaWRso4tc1rhntyygw37MR7EVPFJY/j9k5OdStpumc8z
	CBNmCGOFmAReAOKe+Z9mirHczqj9/BXwmhXQaWCAfKL8VDPC6/PO7NG2+RdJ9IGTdHi6x/IHHru
	oJJV2iZ32esSwItrs2ZwV8o=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jdkj51f5Pz1cyRx;
	Tue,  1 Dec 2026 10:04:25 +0800 (CST)
Received: from whupemo200006.china.huawei.com (unknown [7.152.185.252])
	by mail.maildlp.com (Postfix) with ESMTPS id E60E74057A;
	Tue,  1 Dec 2026 10:04:52 +0800 (CST)
Received: from [10.174.178.219] (10.174.178.219) by
 whupemo200006.china.huawei.com (7.152.185.252) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 10:04:51 +0800
Subject: Re: [PATCH] ACPI/IORT: Use the correct ITS node in
 iort_pmsi_get_msi_info()
To: Lorenzo Pieralisi <lpieralisi@kernel.org>
CC: <catalin.marinas@arm.com>, <will@kernel.org>,
	<linux-acpi@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<guohanjun@huawei.com>, <sudeep.holla@kernel.org>, <rafael@kernel.org>,
	<lenb@kernel.org>, <wangzhigang17@huawei.com>
References: <20261130130445.1033-1-yuzenghui@huawei.com>
 <aw2ER2JRdG_HlXEv@red-moon>
From: Zenghui Yu <yuzenghui@huawei.com>
Message-ID: <f34909f7-5d2b-166f-6d03-1aae844fd535@huawei.com>
Date: Tue, 1 Dec 2026 10:04:50 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <aw2ER2JRdG_HlXEv@red-moon>
Content-Type: text/plain; charset="utf-8"
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 whupemo200006.china.huawei.com (7.152.185.252)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_180502_738253_D91DAF2C 
X-CRM114-Status: GOOD (  14.93  )
X-Spam-Score: -4.5 (----)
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/11/30 22:12, Lorenzo Pieralisi wrote:
> On Mon, Nov 30, 2026 at 09:04:45PM +0800, Zenghui Yu wrote:
> > The helper reads the ITS identifier from @node->node_data (the device's own
> > IORT node) instead of the ITS node. The value contains random bits, so
> > platform MSI setup can fail or program a wrong translate frame.
> >
> > Use @parent->node_data, as iort_msi_xlate() already does.
> >
> > Fixes: a97efa5ba594 ("irqchip/gic-v5: Add ACPI ITS probing")
> > Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
> > ---
> >  drivers/acpi/arm64/iort.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>

Thanks!

> 
> This must go to stable kernels, thank you for fixing it.
> 
> Can you resend it with a stable tag so that Catalin or Will can pick it
> up please (or Catalin/Will can add the tag on applying it - please) ?

I'll resend it.

Thanks,
Zenghui

