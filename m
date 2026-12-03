Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B41606A680
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 01:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3c7ElVPP;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=QgZv77Pl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BHx+F2WZ2EKlza8A9HPuoZ7GzFV/mH9vH5Eh3CL3aD4=; b=3c7ElVPP7tJoVr
	OcQi9lhjvdqHPGlylbFLZjveslufWcY60LJoh+QQCYIXzsAkR3N70n7HROQwoMjymnpGJkzQvhAOD
	VramafrblxU4GeyReEyqK3zWAJnt08cnv/1SE1ddHgMm9EXphU1oA2/6nmPg9VCg62ZDeEeTtrnTD
	wCxmFtGUpYcS0xs+aNd/hy7Ucu/atfW7tLgo98BDGXKygYKyue1f+UPPsGO1HM1m494/ue3INn25G
	Da0IZlnuCp2/L7jDlPS4FgFLIoU2nZcXND6lY7aN+E4WvTlCveLqzS9Dd1eiWCrK68K35mjt6qWmU
	m1nWwemzSH3+6R7EhV0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvRP-0000000D7Pz-3y58;
	Thu, 03 Dec 2026 01:16:56 +0000
Received: from [113.46.200.216] (helo=canpmsgout01.his.huawei.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvRK-0000000D7Nx-3PeJ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 01:16:54 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=BHx+F2WZ2EKlza8A9HPuoZ7GzFV/mH9vH5Eh3CL3aD4=;
	b=QgZv77Plkvnk2K3TH2buzUTOdHn+43uD+Wzk10cWtFgEza59BGaXXu4fOSLSCFm4lOQlF+MuE
	pRTY5d6dOi24iKH+86RmeI5ikGxfFmS3YzcZWWAUyychq9L6fkmk4TpuuMDvZq+MSiCegO0HvJ6
	nYxzZVtTFyfXcYqjpt58FIM=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jfxWW5yCpz1T4my;
	Thu,  3 Dec 2026 09:15:19 +0800 (CST)
Received: from kwepemr500001.china.huawei.com (unknown [7.202.194.229])
	by mail.maildlp.com (Postfix) with ESMTPS id 8288440561;
	Thu,  3 Dec 2026 09:16:20 +0800 (CST)
Received: from [10.174.177.174] (10.174.177.174) by
 kwepemr500001.china.huawei.com (7.202.194.229) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Thu, 3 Dec 2026 09:16:19 +0800
Message-ID: <98a3a40f-6ba1-4990-8695-63440f8ac8d3@huawei.com>
Date: Thu, 3 Dec 2026 09:16:18 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/4] arm64: Add PUD THP support for DAX and pfnmap
To: Abhishek Shinde <abhshinde@nvidia.com>
CC: <akpm@linux-foundation.org>, <catalin.marinas@arm.com>,
	<dave.jiang@intel.com>, <david@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mm@kvack.org>,
	<ljs@kernel.org>, <mark.rutland@arm.com>, <peterx@redhat.com>,
	<ryan.roberts@arm.com>, <sunnanyong@huawei.com>,
	<wangkefeng.wang@huawei.com>, <will@kernel.org>
References: <20261117020237.4037980-1-tujinjiang@huawei.com>
 <20261202122347.1402285-1-abhshinde@nvidia.com>
From: Jinjiang Tu <tujinjiang@huawei.com>
In-Reply-To: <20261202122347.1402285-1-abhshinde@nvidia.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemr500001.china.huawei.com (7.202.194.229)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_171651_004230_393198A3 
X-CRM114-Status: UNSURE (   4.62  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 0.5 (/)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


在 2026/12/2 20:23, Abhishek Shinde 写道:
> Tested by applying the series on v7.4-rc2 with 4K pages, doing VFIO
> passthrough of NVIDIA GPUs with nvgrace-gpu-vfio-pci on GB200.
>
> Tested-by: Abhishek Shinde <abhshinde@nvidia.com>

Thanks for your test.


