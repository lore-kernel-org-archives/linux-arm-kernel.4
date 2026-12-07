Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A590606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 09:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BMmnPe9y;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=foTQNqm/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:MIME-Version:Date:Message-ID:From:References:CC:To:
	Subject:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xbBw9wqu5s+uuRE4KJXCjxwSNU7uMavapG+w70Ab5Aw=; b=BMmnPe9ySzq9Cu
	D/oHQmFfrc6tbAmaicvYmWRnCT73TOEblRfm9+o8UhxJ7fpKDf/UQeWAxsT8fEMADd7GXPrvL+mcY
	33p8dmBPowyKODkNJmCG3dyUbUk3zVBgGRAI+tNEL0Y/zVNMRXlicq9RBrtyzFy00K21b7fiJgCyT
	qPH/80Hs+7f0QEvnWz2PH5iICNYuGVErvjH2qvhll+kn/jbmsSFk3j7XCMNpHpvyhF/D1Q8yHhPWl
	i6f4U8RvTZEWrxmsQ7mhU4ypVshZNvNBBkWIEKDF9jWTeCYbM/Y60PmMRgK9scdMOFWesyjj0vdYD
	c1I9x6LW7HVN12qXJnUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUan-0000000520e-2GJU;
	Mon, 07 Dec 2026 09:01:05 +0000
Received: from canpmsgout11.his.huawei.com ([113.46.200.226])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUak-000000051zT-0iFM
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 09:01:04 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=xbBw9wqu5s+uuRE4KJXCjxwSNU7uMavapG+w70Ab5Aw=;
	b=foTQNqm/C/7I8R4gSOUJxfPGlUyS0AYi/0B8YLnFf6UaJAlN/EYVsbZ5nfzA80ZLJPaDw8eh2
	iXNSPEwhsA5JmjcvOPYbKbsI/lemGRvvZKY8LyVeSIr+7XnErl3m5u1YSuFDi4SxkiEyBKO4uZ3
	QRXfBGd7QgGtvhMiEDhtlbA=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jjbdC5PZwzKmSh;
	Mon,  7 Dec 2026 16:59:27 +0800 (CST)
Received: from whupemo200006.china.huawei.com (unknown [7.152.185.252])
	by mail.maildlp.com (Postfix) with ESMTPS id D85CB40563;
	Mon,  7 Dec 2026 17:00:55 +0800 (CST)
Received: from [10.174.178.219] (10.174.178.219) by
 whupemo200006.china.huawei.com (7.152.185.252) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 17:00:54 +0800
Subject: Re: [PATCH v2] irqchip/gic-v5: Replace the dead linear IST ID cap
 with a build-time check
To: <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
CC: <maz@kernel.org>, <lpieralisi@kernel.org>, <tglx@kernel.org>,
	<radu@rendec.net>, <wangzhigang17@huawei.com>
References: <20261207081554.404-1-yuzenghui@huawei.com>
From: Zenghui Yu <yuzenghui@huawei.com>
Message-ID: <fcfaf4eb-878c-8e01-07d0-3fa911adfbbf@huawei.com>
Date: Mon, 7 Dec 2026 17:00:49 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261207081554.404-1-yuzenghui@huawei.com>
Content-Type: text/plain; charset="utf-8"
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemo200006.china.huawei.com (7.152.185.252)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_010102_915821_201841CC 
X-CRM114-Status: GOOD (  24.02  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/7 16:15, Zenghui Yu wrote:
> gicv5_irs_init_ist_linear() has a cap intended to keep the linear IST
> within the kmalloc() limit. It is broken in two ways:
> 
> (a) It adds @istsz instead of subtracting it when computing the ID bits;
> 
> (b) and it only updates its local lpi_id_bits, so the caller keeps using
>     the original, uncapped value when publishing the LPI ID space
>     (gicv5_init_lpis()).
> 
> The branch is dead code, though.
> 
> On 1-level-only HW, lpi_id_bits is at most max(LPI_ID_BITS_LINEAR,
> MIN_LPI_ID_BITS). We currently choose LPI_ID_BITS_LINEAR as 12; and
> MIN_LPI_ID_BITS is at most 14 as per the architecture. A table with 14 LPI
> ID bits and 16-byte ISTEs is 256KB, while KMALLOC_MAX_SIZE is 4MB on arm64
> with 4K pages and larger with 16K/64K pages.
> 
> On 2-level-capable HW, a linear table is used only when the whole ID space
> fits in one L2 table. The table is then at most 64KB, which is far smaller
> than KMALLOC_MAX_SIZE.
> 
> Rather than fixing the dead code, remove the cap and add a build-time
> assertion: the maximum possible linear table, derived from
> GICV5_IRS_LINEAR_MAX_ID_BITS and the largest ISTE, must fit in
> KMALLOC_MAX_SIZE. This catches a future increase of LPI_ID_BITS_LINEAR or a
> page/MAX_ORDER configuration that would make the table too large.
> 
> Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
> ---
> 
> * From v1 [1]:
>   - merge the two comment blocks, so 14 is explained where it is introduced
>     (Lorenzo)
>   - for 2-level-capable HW: make it explicit that the linear table can not
>     be bigger than 64KB
> 
> [1] https://lore.kernel.org/20261204092042.1457-1-yuzenghui@huawei.com
> 
>  drivers/irqchip/irq-gic-v5-irs.c   | 46 ++++++++++++++++--------------
>  include/linux/irqchip/arm-gic-v5.h |  2 ++
>  2 files changed, 27 insertions(+), 21 deletions(-)
> 
> diff --git a/drivers/irqchip/irq-gic-v5-irs.c b/drivers/irqchip/irq-gic-v5-irs.c
> index ead76560ea08..4a58e8aada91 100644
> --- a/drivers/irqchip/irq-gic-v5-irs.c
> +++ b/drivers/irqchip/irq-gic-v5-irs.c
> @@ -7,7 +7,6 @@
>  
>  #include <linux/acpi.h>
>  #include <linux/kmemleak.h>
> -#include <linux/log2.h>
>  #include <linux/of.h>
>  #include <linux/of_address.h>
>  #include <linux/spinlock.h>

Oops... I just realized that it was based on the wrong tree (I've applied
Sascha's fixes series [1] locally). I'm sorry for that.

Should I wait for more review? Or resend it from the correct base now?

[1] https://lore.kernel.org/20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com

