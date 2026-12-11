Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF978606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 09:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XYj8x0aj;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kCdp4aZb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:MIME-Version:Date:Message-ID:From:References:CC:To:
	Subject:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BWPKJcfvXcWXIMOsl7hdw94aMjn7wPhGlVD+W8cuHx4=; b=XYj8x0ajchcXJR
	xwZgDgzd6CQm14tXDAf2orLeMNZkEbowkaPpa9RvEOv4no8G5ce9ddtRd1jrn/LxhUOKT0cfX4FpG
	0McKRLQVcyNsUjZnEOXO5URCANRru0fwFtXHXu09tbJMhz4EZ+o0mLneUN35CHNfgXCXUlsOOWAin
	YWfxulfVI6IauYFg72CSFRpAcKQ0/bhkV/4LRX567ZsCIw7LpoM9v8zfuRe+mGTLW/2c2tKnBgrBW
	MZGdOE0M0nvAn+VZDhfDRiyS+4MgwACauIhIsyPvkievEPh2UGKRbXHVKEdfAnAcG9Vvlau1MuwTA
	A5oYaEOpaniKkteIM98w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwys-00000000F7S-2Va5;
	Fri, 11 Dec 2026 09:31:58 +0000
Received: from canpmsgout05.his.huawei.com ([113.46.200.220])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwye-00000000F3f-21F4
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 09:31:56 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=BWPKJcfvXcWXIMOsl7hdw94aMjn7wPhGlVD+W8cuHx4=;
	b=kCdp4aZbPnUQCT5VY0EcyYrwAEn2sqw6kKLe1lbEoj4R/SVlkerwTaX7BGvD+VjpeLUA0MqjU
	ecGnsypAsrjYigG6nkD73aAnzQaSFsIr0KN3Ron15yzYHIDscIFC62OybukObMfyoXVFpws49vF
	ixUJyQMzWJgd7n9acNaWf0c=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jm46Y1pznz12LFf;
	Fri, 11 Dec 2026 17:29:57 +0800 (CST)
Received: from dggpemr500003.china.huawei.com (unknown [7.185.36.129])
	by mail.maildlp.com (Postfix) with ESMTPS id AB3714056E;
	Fri, 11 Dec 2026 17:31:37 +0800 (CST)
Received: from whupemq500014.china.huawei.com (7.152.184.187) by
 dggpemr500003.china.huawei.com (7.185.36.129) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 17:31:37 +0800
Received: from [10.174.178.219] (10.174.178.219) by
 whupemq500014.china.huawei.com (7.152.184.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 17:31:35 +0800
Subject: Re: [PATCH v2] KVM: arm64: gic-v5: Limit IRS_IDR2.ID_BITS to 16 bits
To: Fuad Tabba <fuad.tabba@linux.dev>
CC: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	<kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, Sascha Bischoff <sascha.bischoff@arm.com>,
	Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>, Catalin Marinas
	<catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Fuad Tabba
	<tabba@google.com>
References: <20261202100559.1607674-1-fuad.tabba@linux.dev>
From: Zenghui Yu <yuzenghui@huawei.com>
Message-ID: <7bde0fb2-5072-748e-20df-bfbf2f9ff17b@huawei.com>
Date: Fri, 11 Dec 2026 17:31:34 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261202100559.1607674-1-fuad.tabba@linux.dev>
Content-Type: text/plain; charset="utf-8"
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemq500014.china.huawei.com (7.152.184.187)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_013145_016739_F678A14D 
X-CRM114-Status: UNSURE (   8.28  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -3.8 (---)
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	NICE_REPLY_A,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/2 18:05, Fuad Tabba wrote:
> KVM limits a GICv5 guest to 16 ID bits, but a userspace write to
> IRS_IDR2 accepts an ID_BITS as large as the host IRS's. Without
> two-level IST support in the host IRS, KVM backs the guest's LPI IST
> with a single kzalloc(), which warns and fails once the IST is larger
> than KMALLOC_MAX_SIZE.
> 
> Reject more than 16 ID bits. Userspace writes to IRS_IDR2 are new in
> this cycle, so no release has them.
> 
> Fixes: 71091136d1452 ("KVM: arm64: gic-v5: Handle userspace accesses to IRS MMIO region")
> Suggested-by: Sascha Bischoff <sascha.bischoff@arm.com>
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>

Reviewed-by: Zenghui Yu <yuzenghui@huawei.com>

Thanks,
Zenghui

