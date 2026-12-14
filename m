Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960B6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u/a3Lk3S;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=UANg5mIO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=szHQj+NS2St2WswDv7ypCgVXelu37fUu8RgpYMKsFts=; b=u/a3Lk3SKDQJli
	T357KbL9LKpDR74H4ImUFnllwaymMd7yIBhzj69rabRF3X6r0sHLyYfce/RniBDxCBtAEvL1fzBQP
	LuYmt+VSxs1HdWOPOZ6GpoEOT+XXCFw25GWk7oBbaZ7ciJMGruTPOUYJvQHDdsZfyvi3KdTsct1bT
	rO8MEOfCjQLYi9TdNqpm38fXGdpBLYVHVdhlPz9MNMYefVOh9gbvIe2/6JDT+pu9u7kIQ9Rvbt6ZU
	cPhAbV9cp1XPYE86LidEpDCoUnsRBvt0VERB5X87cTKbjqECwJSGWf6YOxNmNrFUEb5ZQ+aG6c2Wq
	uHZ0ECzqfNKl4aM40csQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6dE-00000007lZh-2pnN;
	Mon, 14 Dec 2026 14:02:24 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6dC-00000007lZM-3Za4
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:02:24 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 42B0C143D;
	Mon, 14 Dec 2026 06:02:19 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.92.49])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4DF223F632;
	Mon, 14 Dec 2026 06:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797256941; bh=ENLvWo/p7tkEv2HiXtWPTs1C+Pg7vuz/px5dDompWyo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=UANg5mIOcuygKd+pUelTZgxfl74OI9rHp6OLprqVJhxs7c4HOKolHdhg4P7l97xC0
	 SSzJsJ1G9as5Qr0FobV//PWoA6LOtOVK+oX3zqUg+qPHX9vdzYmk9CP51c7L8/MKep
	 SR0jVFSjZePXlT0N0lgihcWQ6Yp5YWFdthZKvV94=
Message-ID: <ff25b6b2-f11b-42ee-9ab9-ee997a8682ad@arm.com>
Date: Mon, 14 Dec 2026 14:02:17 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [PATCH v2] arm_mpam: Fix potential per-CPU memory leak on probe
 failure
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: james.morse@arm.com, reinette.chatre@intel.com, fenghuay@nvidia.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261124135843.2276437-1-liguangshuo@mail.sdu.edu.cn>
 <fb3fb17f-efc5-40db-8b03-99f57f2dcd16@arm.com>
 <135c870a-813e-4d61-98b0-388988a6fa4c@arm.com>
 <20261210124927.180571-1-liguangshuo@mail.sdu.edu.cn>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261210124927.180571-1-liguangshuo@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_060222_934741_592A7724 
X-CRM114-Status: GOOD (  12.09  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Guangshuo,

On 10/12/2026 12:49, Guangshuo Li wrote:
> Hi Ben,
> 
> Thanks for catching that. I missed the case where MPAM is disabled
> but the driver stays bound. The devres cleanup in v2 won't run then.
> 
> Would it work to keep explicit per-CPU cleanup for mpam_disable()
> and use the same helper on probe failure and teardown, clearing the
> pointer after freeing it? If that matches what you had in mind,
> I'll send v3 and drop the stable Cc.

I think you could see if we can get [1] reverted and so can use devm_free_percpu() in the mpam_disable() case. This
could be a two patch series, the revert and then the MPAM patch.

[1] https://lore.kernel.org/all/20251111144104.910241-2-andriy.shevchenko@linux.intel.com/

Thanks,

Ben


> 
> Thanks,
> Guangshuo


