Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8555A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 07:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2dt24mL6;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VoZEdO3F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WDP5NBqJdb27N/Xho2FLJWtQlwoOhdG+hDWtQBtQiQg=; b=2dt24mL6Q20iWT
	KXANy3I9YuX5q0irlOGA19Dnhim66pwg1eO385N7sK4bvSIoCsbmUlfm4inIAvXcwNk2Y5AyGV1X+
	/a++5uVGhj5zEWpd7mdL7ZJ/fY+cwbxodWKjBxfsrX+jdnee54QaASgljm7dP5ztUmJVVQF1TuxSE
	/PkSG7WBlepBUGMDd31g014CLCpMZ0VYjjcmmw+aVWsXe37BvVNI7vInsDZ2mhvDO9f1MqMIiMTCq
	Oi33Ah+KujI8uStyF+56kmdYJglVPNx/pgRG/CKBeRDWGO7FZLdEr6OrFduqFNrstDDYkyRbFL2DZ
	piPukk6soDkVsUGXbrFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuwk-0000000HWZs-2V7z;
	Fri, 11 Dec 2026 07:21:38 +0000
Received: from out-19.mta1.migadu.com ([2001:41d0:203:375::13] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuwg-0000000HWWh-2vXN
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 07:21:36 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=E7GfxTJgcye98zKklsO2jmOWd8Yf5oKCm4U3MPLf8i4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796973692; v=1; x=1797578492;
 b=VoZEdO3FjGAxVyQXS+eYxhajjk7k8NFrh3vlRR4lVLKTRmG2l9GQneGXBO0A7n54whNWqYai
 pP+0YhL8xOopUo2Zc7V28dyggaEv4g9yXty1u29UHeg7MwRAauyZuV9j01gLHTC/Py7nwktRhh3
 +e7mBNVeGvHt2RVG6Xra2Np4=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id ff050886e6aeaf9b;
	Fri, 11 Dec 2026 07:21:32 +0000
X-Mizu-Trace-ID: ff050886e6aeaf9b
X-Migadu-Flow: FLOW_OUT
Message-ID: <0f5989ae-1f0a-4652-bc06-55593f88b6f9@linux.dev>
Date: Thu, 10 Dec 2026 23:21:23 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [External] Re: [PATCH] drivers/perf: riscv: Fix crash after PMU
 driver unbind/rebind
To: yunhui cui <cuiyunhui@bytedance.com>,
 Yicong Yang <yang.yicong@picoheart.com>
Cc: anup@brainfault.org, will@kernel.org, mark.rutland@arm.com,
 pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
 thecharlesjenkins@gmail.com, linux-riscv@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261210055041.60488-1-cuiyunhui@bytedance.com>
 <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com>
 <CAEEQ3w=HcSCqMh478WXYYc5YmmLPkx1QY-DJiYgi_4=1Sr8Avw@mail.gmail.com>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <CAEEQ3w=HcSCqMh478WXYYc5YmmLPkx1QY-DJiYgi_4=1Sr8Avw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_232134_886093_8A246E48 
X-CRM114-Status: GOOD (  15.80  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/10/26 7:46 PM, yunhui cui wrote:
> Hi Yicong,
>
> On Thu, Dec 10, 2026 at 4:44 PM Yicong Yang <yang.yicong@picoheart.com> wrote:
>> On 2026/12/10 13:50, Yunhui Cui wrote:
>>> After unbinding the riscv-pmu-sbi driver and attempting to bind it again
>>> through sysfs, a subsequent perf_event_open() dereferences NULL in
>>> pmu_sbi_ctr_get_width().
>>>
>>> The built-in driver initializes a single PMU at boot and has no remove
>>> callback. Unbinding therefore leaves the original PMU registered.
>>> Rebinding fails with -EEXIST, and the probe failure path frees and clears
>>> the global pmu_ctr_list still used by the original PMU.
>>>
>>> CPU PMU drivers generally do not need manual binding or unbinding. Set
>>> suppress_bind_attrs to disable these sysfs interfaces.
>>>
>>> Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU extension")
>>> Cc: stable@vger.kernel.org
>>> Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
>>> ---
>>>   drivers/perf/riscv_pmu_sbi.c | 1 +
>>>   1 file changed, 1 insertion(+)
>>>
>>> --- a/drivers/perf/riscv_pmu_sbi.c
>>> +++ b/drivers/perf/riscv_pmu_sbi.c
>>> @@ -1587,6 +1587,7 @@
>>>        .probe          = pmu_sbi_device_probe,
>>>        .driver         = {
>>>                .name   = RISCV_PMU_SBI_PDEV_NAME,
>>> +             .suppress_bind_attrs = true,
>> reason for not fixing the legacy driver as well? the
>> issue also exists there.
> In my opinion, the legacy driver may be cleaned up separately later.

I think it's time to remove the legacy driver altogether. It was added 
because there
were not many platforms supporting hpmcounter at that time.

I think there are enough boards available now-a-days in RISC-V that I 
doubt if legacy
driver gets used at all. I am all for deleting it completely.

I will take a stab at it once the counter delegation series is merged in 
7.5 unless someone
objects to it.

> Thanks,
> Yunhui
>
>> thanks.

