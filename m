Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD74606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 00:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tm91h7bT;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=skw+Jy5H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Subject:CC:To:MIME-Version:From:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G+md4gbKZUiawMMzOOIIB0vqCBb47A7L4VlaJQrrWDw=; b=Tm91h7bT0VWlzZ
	2pg5TQx1zsy83mMeSLKRUuOE3OlutplurdQInUwxljsH2hBhMojGaGnuYjRHA6B7UiTX5e/iM4vtD
	9/OQJs1rN12mmuAT6kkW+qzgJrPmAyRR9qmma940rb4sr0I9WuXtCvse9c3lRbDXCDFBzkD486Ejs
	SqOvKoYy2z9ru16X8lebLUdDG8ZtqFrKtDKDscwsUA9Eeokpl4Y06JobqNi9PE2E8xh08Og6vWrO5
	2VQuv4ShO4QyeFiwqUKDf5Yir+4wOYYsupziTtNfICbQRsyRqzQyesgjeuf6qDGRSKFNRbN+YqhTp
	zQY6PBdNWB7DRBrw5gWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4St-00000006jAt-24jE;
	Thu, 31 Dec 2026 00:56:23 +0000
Received: from [113.46.200.223] (helo=canpmsgout08.his.huawei.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4Sq-00000006j9w-1RT1
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 00:56:23 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=G+md4gbKZUiawMMzOOIIB0vqCBb47A7L4VlaJQrrWDw=;
	b=skw+Jy5HIEcArlR6AbSnlmT5GsoUF0l+MumD9yyD1h8fdxQOUkdyH9/iH4YYs3YJa51W1TqYB
	2mSUU+78D+ccOt4h82s++k1j9CFCT9nXE80gh5AslchRWqQIrBqo5R/xM4vyT4EVcUSucgDvXPJ
	M7uhGiDVBmRAu2qGVFAtxpg=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4k07kD0pQMzmV86;
	Thu, 31 Dec 2026 08:54:12 +0800 (CST)
Received: from kwepemk200006.china.huawei.com (unknown [7.202.194.72])
	by mail.maildlp.com (Postfix) with ESMTPS id 6990E40596;
	Thu, 31 Dec 2026 08:56:00 +0800 (CST)
Received: from [10.67.112.178] (10.67.112.178) by
 kwepemk200006.china.huawei.com (7.202.194.72) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 31 Dec 2026 08:55:59 +0800
Message-ID: <6B35A81F.3070906@hisilicon.com>
Date: Thu, 31 Dec 2026 08:55:59 +0800
From: Wei Xu <xuwei5@hisilicon.com>
User-Agent: Mozilla/5.0 (Windows NT 6.3; WOW64; rv:24.0) Gecko/20100101 Thunderbird/24.2.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>
CC: Lee Jones <lee@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Guodong Xu
	<guodong.xu@linux.dev>, <mfd@lists.linux.dev>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 00/12] arm64: dts: hisilicon: DT warning fixes
References: <20261111-dtbs-hisi-v1-0-6c9f5f80716c@kernel.org>	<6B0934D3.3020302@hisilicon.com> <CAL_JsqJ361PdokW76ZSACZKWYTYJ2_yLYTqu7Cx2iWDXAKyFUg@mail.gmail.com>
In-Reply-To: <CAL_JsqJ361PdokW76ZSACZKWYTYJ2_yLYTqu7Cx2iWDXAKyFUg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200006.china.huawei.com (7.202.194.72)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_165620_568217_AAA7829B 
X-CRM114-Status: UNSURE (   9.53  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.1 (----)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rob,

On 2026/12/31 3:41, Rob Herring wrote:
> On Fri, Nov 27, 2026 at 1:44 AM Wei Xu <xuwei5@hisilicon.com> wrote:
>>
>> Hi Rob,
>>
>> On 2026/11/12 3:40, Rob Herring (Arm) wrote:
>>> Another batch of DT schema warning fixes for HiSilicon platforms. This
>>> fixes most of the remaining warnings on HiSilicon platforms.
>>>
>>> It's best if the whole series is taken together.
>>>
>>> Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
>>
>> Thanks!
>> Series applied except the patch 02.
>> Maybe I will send the PR in the next cycle since the patch 03 depends on patch 02.
> 
> Sigh. This should have gone into 7.5. Without patch 2 it just causes
> some warnings, but it's still far fewer than without the series. And
> IIRC, Lee picked up #2, so when everything is merged there aren't new
> warnings.

Yes, sorry I did not include it this cycle.
I'll send the PR after the rc1 release.

Best Regards,
Wei

> 
> Rob
> 
> .
> 

