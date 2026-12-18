Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC391606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MB3Rldis;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=5zJPQu8W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GvOi5fXTYJh96QQJekAqjl4aymUF2VVIOg+K3SNF6GA=; b=MB3RldisXCgG2T
	TWalk1Ia9I2Ti/vxalH6qDyfZf7ezMPXr2fG0d96f3McZkCcV9rEtPnd4F9jOs8KTBjSvAQXJNUAE
	H04bnQiO6HmalgC8gqvD2nb6NmqDbQAhgCQDsok58TIxYY/NUQy1Nc+25LKJcTxOT3Pf9s48dDkYW
	kGQGabVok3napR0x48mPcF5dBakQzR1ic8Q7u1ns3W5EFHr+APfZ1qzVYaoXlmguddAs0YW6cPliS
	hyjI7F1XX4NRx5AUgBhArZWfBURMD40DZIvlFsZ1hYBd74Rmd36UOGM8hXtFxHjOaRDpYBaaKj4OT
	KEH7yebfiZMpkGngWTuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeU2Q-00000001lSY-3fyf;
	Fri, 18 Dec 2026 09:14:06 +0000
Received: from canpmsgout12.his.huawei.com ([113.46.200.227])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeU2M-00000001lQO-1eMw
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:14:06 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=GvOi5fXTYJh96QQJekAqjl4aymUF2VVIOg+K3SNF6GA=;
	b=5zJPQu8WnPlkp91KOOBOy1j4kAJQl1imG6BeOX/cxQZkxCjHDghCLLVRN+njJ7h/HuuWvLOUm
	KOS2/poFOfEjTHmdpkQZfUoFUVocSgyMcWbgh0QYAWwKuxLUNod+yp3Cmr38CuRUf4nLV3hPaHu
	1s0ebF2SKMJAshxp3m7QC04=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jrMNw1flhznTc0;
	Fri, 18 Dec 2026 17:12:16 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id C92ED40563;
	Fri, 18 Dec 2026 17:13:54 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 17:13:54 +0800
Message-ID: <ce83ebe7-2fcc-471b-aa64-d23f0d1c1b41@huawei.com>
Date: Fri, 18 Dec 2026 17:13:53 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 2/2] arm_mpam: Save and restore the MSC state
 across system sleep
To: Ping Li <leeonion.muyu@gmail.com>, Ben Horgan <ben.horgan@arm.com>
CC: James Morse <james.morse@arm.com>, Reinette Chatre
	<reinette.chatre@intel.com>, Fenghua Yu <fenghuay@nvidia.com>, Gavin Shan
	<gshan@redhat.com>, Jonathan Cameron <jic23@kernel.org>, Catalin Marinas
	<catalin.marinas@arm.com>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
References: <20261218085534.3024647-1-leeonion.muyu@gmail.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261218085534.3024647-1-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_011404_478829_7278CA6C 
X-CRM114-Status: GOOD (  17.41  )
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

⚠
*[ThunderAI | 批量停止] *已处理 25 封邮件后停止邮件处理：超出了 AI
服务提供商的速率限制或配额。请稍后重试。
⋮
×忽略


在 2026/12/18 16:55, Ping Li 写道:
> Hi Jinjie, Hi Ben,

Hi Ping.

> 
> On 26/11/2026 20:56, Jinjie Ruan wrote:
>> Save the state from the driver's system sleep callbacks, which run
>> while the MSC is still accessible, and restore it from the matching
>> resume callbacks; hibernation runs the same pair. The cpuhp
>> callbacks leave a suspended MSC alone, so the saved monitor state is
>> not overwritten by a second save as the secondary CPUs go offline.
> 
> This covers exactly the case I described: the MSCs accessible from the
> boot CPU cannot rely on the cpuhp callbacks to save and restore their
> state across system sleep. Using the PM callbacks, together with the
> pm_suspended checks to avoid the second cpuhp save/restore, looks good
> to me.

You are right, we also consider the boot cpu cannot offline issue, this
patch is also based on our similar needs.

> 
> The handling of monitor reads and configuration writes during system
> sleep also looks appropriate. From code review, I have no objections
> and the series fits my use case, so there is no need for a separate
> series from me.
> 
> I don't have a suitable environment for board-level suspend/resume
> testing in the near term. Once I have one, I'd be happy to run
> suspend/resume stress tests and check both configuration enforcement
> and monitor continuity.

I did some validation on QEMU using cold reset and Suspend-to-Disk, and
the functionality works as expected. Really looking forward to your
testing on real hardware—I'll also be running some related tests on
actual hardware soon.

> 
> Thanks for the patches, and Ben for pointing me at them.

Thank you for the attention and review of this patch.

Thanks,
Jinjie

> 
> Thanks,
> Ping


