Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DBD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DnxqD0PV;
	dkim=pass (2048-bit key) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=FEfOE3zx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:In-Reply-To:Mime-Version:Message-Id:From:Date:
	Subject:References:Cc:To:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=je4VsYmrRgZ+012U79a1kUQ1SOjBGHZ0v+2ZiJI1PG4=; b=DnxqD0PVlMCGoUAH6EhjOl2HGj
	y0EGLX9DTkD1OXHe2IPFFXS13V0/f8kF8z4hj/Qr83KVNEUG6opLRfDeqBUhoFSLaMw8YA6JSdzO4
	fRs/BWVCwAqLOSNYwr4dEbyrDrzKg7tJPSPwURXPjXmLk8qnOSNnZGHrqAMy1YU++1VSOd8VJt/w0
	j/A81aSTdfWV/0BKC8v3qmD9MAhkLCdQ7SIriC7kTtrX+hRp/qTHCxAq0ajmGqtF5dAeJBivXU6z8
	JrctvSV9Ta/MgbgTiRz1HNpb4f7FN/EchljCIhyni/0Hlp8MY2bpsDbVDW3+3nYdAKZDFkaBu57jK
	ZAtanCZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0YI-00000006VCS-0blv;
	Mon, 14 Dec 2026 07:32:54 +0000
Received: from va-2-27.ptr.blmpb.com ([209.127.231.27])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0Y4-00000006V3G-2UHL
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:32:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1797233551; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=je4VsYmrRgZ+012U79a1kUQ1SOjBGHZ0v+2ZiJI1PG4=;
 b=FEfOE3zxiqnn1vlR1mQ201uAmOxXg+8/UuSDLFAt887L+EbBiyliS+pimS3xOo6tLqxrFT
 Rc8/lTXWMqdLQYoWNxqmVjuSkPwwc1h6jp4w/jnrYRTGzpwWcQKwDvVrQOjw0YpyRuglfc
 FWompF1DQJc7wRnYNwZwgIO8cjYgaTDoQHEY7uqBCcImTNORsvnvcc/a+E6acwoUo3lx+y
 GYx1+KqAYo/gc4jP51vvmkVkaaXOiEpN8RGBT1smfHDE1Ns1aYO7HLsSNiNxW7SAdTUYL2
 6GHI/bJPnvqVKLkUYu4KLl2Y8EBwuQ2lnRCwLN9xOGhKTxtxG+x2PVwAGzzGMw==
To: "yunhui cui" <cuiyunhui@bytedance.com>, 
	"Atish Patra" <atish.patra@linux.dev>
Cc: <yang.yicong@picoheart.com>, <anup@brainfault.org>, <will@kernel.org>, 
	<mark.rutland@arm.com>, <pjw@kernel.org>, <palmer@dabbelt.com>, 
	<aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <thecharlesjenkins@gmail.com>, 
	<linux-riscv@lists.infradead.org>, 
	<linux-arm-kernel@lists.infradead.org>, 
	<linux-perf-users@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>
X-Original-From: Yicong Yang <yang.yicong@picoheart.com>
References: <20261210055041.60488-1-cuiyunhui@bytedance.com> <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com> <CAEEQ3w=HcSCqMh478WXYYc5YmmLPkx1QY-DJiYgi_4=1Sr8Avw@mail.gmail.com> <0f5989ae-1f0a-4652-bc06-55593f88b6f9@linux.dev> <CAEEQ3wm6+BDXFVJFQ2rP7VNHuZrouwPY5_z17_kLNBQ95mFd8Q@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] drivers/perf: riscv: Fix crash after PMU driver unbind/rebind
Date: Mon, 14 Dec 2026 15:32:26 +0800
Received: from [172.16.155.39] ([120.234.49.250]) by smtp.feishu.cn with ESMTPS; Mon, 14 Dec 2026 15:32:28 +0800
X-Lms-Return-Path: <lba+26b1f9b8d+16522a+lists.infradead.org+yang.yicong@picoheart.com>
From: "Yicong Yang" <yang.yicong@picoheart.com>
Message-Id: <39eaf56a-c2ce-4a77-9421-c8a8196f630f@picoheart.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
User-Agent: Mozilla Thunderbird
In-Reply-To: <CAEEQ3wm6+BDXFVJFQ2rP7VNHuZrouwPY5_z17_kLNBQ95mFd8Q@mail.gmail.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Content-Language: en-US
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_233240_955972_E231F40A 
X-CRM114-Status: GOOD (  14.45  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/11 15:25, yunhui cui wrote:
> Hi Atish,
>=20
> On Fri, Dec 11, 2026 at 3:21=E2=80=AFPM Atish Patra <atish.patra@linux.de=
v> wrote:
>>
>>
>> On 12/10/26 7:46 PM, yunhui cui wrote:
>>> Hi Yicong,
>>>
>>> On Thu, Dec 10, 2026 at 4:44=E2=80=AFPM Yicong Yang <yang.yicong@picohe=
art.com> wrote:
>>>> On 2026/12/10 13:50, Yunhui Cui wrote:
>>>>> After unbinding the riscv-pmu-sbi driver and attempting to bind it ag=
ain
>>>>> through sysfs, a subsequent perf_event_open() dereferences NULL in
>>>>> pmu_sbi_ctr_get_width().
>>>>>
>>>>> The built-in driver initializes a single PMU at boot and has no remov=
e
>>>>> callback. Unbinding therefore leaves the original PMU registered.
>>>>> Rebinding fails with -EEXIST, and the probe failure path frees and cl=
ears
>>>>> the global pmu_ctr_list still used by the original PMU.
>>>>>
>>>>> CPU PMU drivers generally do not need manual binding or unbinding. Se=
t
>>>>> suppress_bind_attrs to disable these sysfs interfaces.
>>>>>
>>>>> Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI P=
MU extension")
>>>>> Cc: stable@vger.kernel.org
>>>>> Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
>>>>> ---
>>>>>   drivers/perf/riscv_pmu_sbi.c | 1 +
>>>>>   1 file changed, 1 insertion(+)
>>>>>
>>>>> --- a/drivers/perf/riscv_pmu_sbi.c
>>>>> +++ b/drivers/perf/riscv_pmu_sbi.c
>>>>> @@ -1587,6 +1587,7 @@
>>>>>        .probe          =3D pmu_sbi_device_probe,
>>>>>        .driver         =3D {
>>>>>                .name   =3D RISCV_PMU_SBI_PDEV_NAME,
>>>>> +             .suppress_bind_attrs =3D true,
>>>> reason for not fixing the legacy driver as well? the
>>>> issue also exists there.
>>> In my opinion, the legacy driver may be cleaned up separately later.
>>
>> I think it's time to remove the legacy driver altogether. It was added
>> because there
>> were not many platforms supporting hpmcounter at that time.
>=20
> Agreed, that is what I meant as well.
>=20

fine but it's two different questions. we still need to get the legacy
driver fixed and backport to the stable branches as it's a real issue
that could crash the system, no matter we'll remove the support or not
in next cycle.

so please send a separated fix for the legacy driver.

thanks.

