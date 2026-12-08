Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487AC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 13:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cDIkWdog;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ODy3HyeM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:MIME-Version:Date:Message-ID:From:References:CC:To:
	Subject:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dL9q3HaziSe9FbHQps8HA9s4YJWqcqPmIwrRWy4UF08=; b=cDIkWdogDBWydc
	p0L+SYRBWMrY0cd9BWsjD6NIVbsBL4pttApKgYBJ8ywZSuXDIp/8ZtUJ33WfFSh6VtW88iYWKk8pj
	4wcNGe5CCVwsPRcZGFtz8+l02reEZjeNSUuh9d8gUSkoIPzim0inHEQN6vs6b1t2LxTIYRb2JYw8S
	3yZiFxTLB7B/MweLVvt97MmVBqRKQFJYzqpMa5yUrOYVS3H/SIwLU4bFs/kkCc2KDrThmI3A3UemH
	QKOl22L4YpfIRuI5xWQ4yuW7ARwOA95n0BOydTypy1BehFFIj2Rsyxvh47GuX7R4umLtDAx2i8hI0
	47VY28JoEPD02iLuGLvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavDZ-000000094b3-1727;
	Tue, 08 Dec 2026 13:26:56 +0000
Received: from canpmsgout06.his.huawei.com ([113.46.200.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavDP-000000094Vy-00Wl
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 13:26:51 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=dL9q3HaziSe9FbHQps8HA9s4YJWqcqPmIwrRWy4UF08=;
	b=ODy3HyeMejr9cTs/bqJrU6rkrdLHLcZjUd6SbhK60V5NMixCxX3WwmIMMXbI359/J22RU0YeM
	/QqgwxwA5lxFBwQbXVD55skqrPEu8Zy89MBe2ap4hxYIL8tafz4ny9mrhQdYzWt+cDWOnpEa1cj
	iPwN1/BqkEN/zxb00MCUelc=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jkKTH2LsrzRhTn;
	Tue,  8 Dec 2026 21:25:07 +0800 (CST)
Received: from whupemo200006.china.huawei.com (unknown [7.152.185.252])
	by mail.maildlp.com (Postfix) with ESMTPS id BC1AD2017D;
	Tue,  8 Dec 2026 21:26:35 +0800 (CST)
Received: from [10.174.178.219] (10.174.178.219) by
 whupemo200006.china.huawei.com (7.152.185.252) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 21:26:34 +0800
Subject: Re: [PATCH v3 2/2] irqchip/gic-v5: Replace the dead linear IST ID cap
 with a build-time check
To: <linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: <maz@kernel.org>, <lpieralisi@kernel.org>, <tglx@kernel.org>,
	<radu@rendec.net>, <sascha.bischoff@arm.com>, <oupton@kernel.org>,
	<fuad.tabba@linux.dev>, <joey.gouly@arm.com>, <seiden@linux.ibm.com>,
	<suzuki.poulose@arm.com>, <wangzhigang17@huawei.com>
References: <20261208130904.643-1-yuzenghui@huawei.com>
 <20261208130904.643-3-yuzenghui@huawei.com>
From: Zenghui Yu <yuzenghui@huawei.com>
Message-ID: <cad2ab15-8059-41ef-8b4e-6f5ebb0f143c@huawei.com>
Date: Tue, 8 Dec 2026 21:26:33 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261208130904.643-3-yuzenghui@huawei.com>
Content-Type: text/plain; charset="utf-8"
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 whupemo200006.china.huawei.com (7.152.185.252)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_052648_329151_B7EB9272 
X-CRM114-Status: GOOD (  10.37  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	NICE_REPLY_A,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/8 21:09, Zenghui Yu wrote:
> @@ -317,9 +313,9 @@ static int __init gicv5_irs_init_ist(struct gicv5_irs_chip_data *irs_data)
>  	 * number of IDs.
>  	 *
>  	 * For 1-level tables, we should support a number of bits that
> -	 * is >= min_lpi_id_bits but cap it to LPI_ID_BITS_LINEAR lest
> -	 * the level 1-table gets too large and its memory allocation
> -	 * may fail.
> +	 * is >= min_lpi_id_bits but default to LPI_ID_BITS_LINEAR to keep
> +	 * the table small. The worst case is checked at build time, see
> +	 * GICV5_IRS_LINEAR_MAX_ID_BITS.

s/GICV5_IRS_LINEAR_MAX_ID_BITS/GICV5_LINEAR_IST_ID_BITS_MAX/

My hands clearly need a fixup...

