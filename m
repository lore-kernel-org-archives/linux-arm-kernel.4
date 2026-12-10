Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED20606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 07:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aKPvmtK+;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=sWRCS2Aw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:MIME-Version:Date:Message-ID:From:References:CC:To:
	Subject:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7npRElHN6G6+9hNibUt6ZEBvJRr1510f1VJW8bTeEj0=; b=aKPvmtK+WU5eZQ
	pN7+Sl4UP4uxmI6mOLzvJw2C7TwtpzMdCb7rY3WIs7eP1XSKs6TEVoj1+CwnFzetT5CCYiXeetZPZ
	SAZ1Ze2lN3QB0sqZcpoJ2OMQ0o51faTFvYgmJtObNS5R8jLTkeo4fax2Scbv/1ByiuZEyFjnhxnvQ
	u8UoawaogC8nHg3dLXrCzvFAyI/xG50ucrb912/1QRXX8zK/V0iVYbwVL1dwV5hz3leeNuBS8N3xP
	rJjosSN30X+75ZQLh0RErY5V9skHOAbKdxsbxEyq8tDdZcPHIxnHbSDANwNSPfj4XrO0/F/dcDqG1
	cJo6DDFBXffXDY5mvQ4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbYm7-0000000E3qe-08AP;
	Thu, 10 Dec 2026 07:41:11 +0000
Received: from canpmsgout04.his.huawei.com ([113.46.200.219])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbYm1-0000000E3pu-3zk2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 07:41:09 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=7npRElHN6G6+9hNibUt6ZEBvJRr1510f1VJW8bTeEj0=;
	b=sWRCS2AwCYeaFr1vmjprulc0TDj5M2k7yoJ0+UOiNUGGTg7kO59UZvddOqDPgbKcEvmmg0uw1
	FxRs++S6kYtZrmC2v5a8DMkbwfAus0uzOBN/JhGkEt/9XDmb64pZ+4wErEIL0T4UAkz2I2dO7Gw
	vjUcWM4+ki2ZsS0cal9ZvUg=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jlPjZ3XqGz1prLn;
	Thu, 10 Dec 2026 15:39:30 +0800 (CST)
Received: from whupemo200006.china.huawei.com (unknown [7.152.185.252])
	by mail.maildlp.com (Postfix) with ESMTPS id 3CF4240579;
	Thu, 10 Dec 2026 15:40:59 +0800 (CST)
Received: from [10.174.178.219] (10.174.178.219) by
 whupemo200006.china.huawei.com (7.152.185.252) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 15:40:57 +0800
Subject: Re: [PATCH v3 2/2] irqchip/gic-v5: Replace the dead linear IST ID cap
 with a build-time check
To: Lorenzo Pieralisi <lpieralisi@kernel.org>
CC: <linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <maz@kernel.org>, <tglx@kernel.org>,
	<radu@rendec.net>, <sascha.bischoff@arm.com>, <oupton@kernel.org>,
	<fuad.tabba@linux.dev>, <joey.gouly@arm.com>, <seiden@linux.ibm.com>,
	<suzuki.poulose@arm.com>, <wangzhigang17@huawei.com>
References: <20261208130904.643-1-yuzenghui@huawei.com>
 <20261208130904.643-3-yuzenghui@huawei.com> <axk42VnJmO_C7KY4@red-moon>
From: Zenghui Yu <yuzenghui@huawei.com>
Message-ID: <7a9e2b7a-9539-29be-7d51-41f0431b613f@huawei.com>
Date: Thu, 10 Dec 2026 15:40:56 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <axk42VnJmO_C7KY4@red-moon>
Content-Type: text/plain; charset="utf-8"
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemo200006.china.huawei.com (7.152.185.252)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_234106_674918_EB3E15B3 
X-CRM114-Status: GOOD (  21.66  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	NICE_REPLY_A,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lorenzo,

On 2026/12/9 19:17, Lorenzo Pieralisi wrote:
> On Tue, Dec 08, 2026 at 09:09:04PM +0800, Zenghui Yu wrote:
> > @@ -15,11 +14,22 @@
> >  #include <linux/irqchip/arm-gic-v5.h>
> >  
> >  /*
> > - * Hardcoded ID_BITS limit for systems supporting only a 1-level IST
> > - * table. Systems supporting only a 1-level IST table aren't expected
> > - * to require more than 2^12 LPIs. Tweak as required.
> > + * On hardware that only supports a 1-level IST, gicv5_irs_init_ist() asks for
> > + * at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID bits.
> > + * LPI_ID_BITS_LINEAR is the hardcoded LPI_ID_BITS limit for such systems, which
> > + * aren't expected to require more than 2^12 LPIs. MIN_LPI_ID_BITS is at most 14
> 
> You should not mentioned 2^12 because you are making the check generic on the
> macro value right ?
> 
> > + * as per the architecture, so currently the table is at most 256KB (with
> 
> Remove "currently" and I think you should also remove "at most 256KB" because
> that depends on the static defined value.
> 
> The current values belong to the commit log, the comment is there to stay
> and should be clear independently.
> 
> Make it generic and explain the reasoning behind it, that's it.
> 
> > + * 16-byte ISTEs).
> > + *
> > + * On hardware with 2-level IST support, it uses a linear table only when the
> 
> s/it uses/the driver opts into/
> 
> > + * whole ID space fits in one L2 table. The table is then at most 64KB.
> 
> "which is smaller than the size required in the linear table worst case scenario
> outline above".

Do you suggest something like:

/*
 * On hardware that only supports a 1-level IST, gicv5_irs_init_ist() asks for
 * at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID bits.
 * LPI_ID_BITS_LINEAR is the default LPI_ID_BITS for such systems, which aren't
 * expected to require too many LPIs. MIN_LPI_ID_BITS is at most 14 as per the
 * architecture.
 *
 * On hardware with 2-level IST support, the driver opts into a linear table
 * only when the whole ID space fits in one L2 table. The table is then at most
 * 64KB, which is smaller than the size required in the linear table worst case
 * scenario outlined above.
 */

Thanks,
Zenghui

