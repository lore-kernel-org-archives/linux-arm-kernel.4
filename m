Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78407606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oynF4/V0;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=COjHxkz9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TAZ0mX4pPL6Orr2Dx58zhd08HHT+WdsmA6fxxFnZf7I=; b=oynF4/V0SE4Glw
	YSvQMOcAT/vfx2s0px+JSEwy5Z6gAGNY1lSaioXaUzMQb7YpQn0M2dneVdix/VY/TqlhSJio+/Qgw
	rqW/hBpOaGwd0ssd8Yojf8Nps+o/UMR+tTywTkCYQ02vdfdfUY0qcSeMz6celShk61kqo1Myhbfwv
	2mnmqdw/HNIxLSToJG5sOaTQ4vfw0vkD22eWAaGAkUKrDXbUyx9NB12JgQi8Xl0vg8kDc40hNpEka
	ydDHeb0VEezET/HABHOGqExY5+3uo41ykECAlqkpOvzH9oOFFm8z9CY9Zxl2BVpW8ieRZgID7H591
	vYjMqCmR+T1XdUefMjVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayR5-00000009iK2-30g0;
	Tue, 08 Dec 2026 16:53:03 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayQl-00000009iBI-3p1S
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:52:50 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 43BDD1575;
	Tue,  8 Dec 2026 08:52:40 -0800 (PST)
Received: from [10.2.212.8] (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id AF3B13F86F;
	Tue,  8 Dec 2026 08:52:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796748763; bh=qIyaXF53Y7LzLF2jA5rX82Tkuf537Rz7Knf6tFHTF9E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=COjHxkz94ZtBiq5+hpYMwCkk/qLa4HnFjrWZvi/LevR/UaV4t08UlvPv/5PkCOZCa
	 1vdKHNV0GJG2Mfo0IA4IDsf9GsWbLOykbNQz0ojRPnrWG5MWlhpZEOrpdRbo3Y7+pj
	 2fkz7hmpj8cCptDlmijeQEejzCPdmT6qinDE2PB4=
Message-ID: <2f70c83c-b009-4c55-a021-c0a31ef02057@arm.com>
Date: Tue, 8 Dec 2026 16:52:40 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm_mpam: make the mon_sel_lock guard return -EIO
To: Ping Li <leeonion.muyu@gmail.com>, james.morse@arm.com
Cc: sashal@kernel.org, andre.przywara@arm.com, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, reinette.chatre@intel.com,
 fenghuay@nvidia.com
References: <20261022062335.758832-1-leeonion.muyu@gmail.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261022062335.758832-1-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_085246_239177_0003F1B9 
X-CRM114-Status: UNSURE (   7.30  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ping,

On 22/10/2026 07:23, Ping Li wrote:
> The mon_sel_lock guard class reports -EBUSY when the lock cannot be
> taken, but every other failure path of mpam_mon_sel_lock() returns
> -EIO.
> 
> Encode the error with ERR_PTR(-EIO) in the guard class, so that
> ACQUIRE_ERR() reports -EIO as well.
> 
> Suggested-by: Ben Horgan <ben.horgan@arm.com>
> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>

I've passed this patch on to the arm64 maintainers and asked them to pick it up. [1] I've reworded
the commit message to include a possible user visible effect where resctrl treats unknown errors as
success on monitor read.

[1] https://lore.kernel.org/linux-arm-kernel/20261208163130.1840164-1-ben.horgan@arm.com/

Thanks,

Ben

