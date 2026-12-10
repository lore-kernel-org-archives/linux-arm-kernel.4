Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29088606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 10:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kyndqdn2;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ePoK0pw+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=byeTbTRvtN4lChg+U02/V4b+Dn6uNmPzUHvDnn0PKAQ=; b=kyndqdn29bxlcw
	EFk5rfm/lKY0kN5BP+ZHjUfbgJ9OMkjxvmwyoRewIfH3nCgwD+JP3ucCATEWwNcsHW9yHVDCp6L96
	6Rg0VdukieGvFmD8xjsOF0DmHIvluN8IW0+gmjGxU4K4UELj3hqoT98GYxROFJFUmqWo9Tv4RlVEk
	Dtciy8ps9H6IEwOyAzmQU9aLCxDjWKNTckv9JkB4j7yCxSgmPfca3f+SbsbnBu22o4ZAwk95HFXYH
	ff18uKPRyJNV42L5iAbLa2fAdqeIYizGyuk8A9ApeoJDHgtbZzSFwZ1KDX1khJJfpT8RJmyRaCIxJ
	Megauxh+RfpwWq3wO8uQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbPC-0000000EYqH-2c7J;
	Thu, 10 Dec 2026 10:29:42 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbP9-0000000EYpj-3NoW
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 10:29:41 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8C6081476;
	Thu, 10 Dec 2026 02:29:35 -0800 (PST)
Received: from [10.0.154.42] (e121487-lin.cambridge.arm.com [10.0.154.42])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 524263F632;
	Thu, 10 Dec 2026 02:29:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796898578; bh=bKTjFxz+37xNR5pbESci6dz7rAQH0Z2NSCw0LWOEK2s=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ePoK0pw+Ei7Iro8p1PQV/XBKqAl6Xgj1jGWZ/k/flD04MFwtvcSxs4oz97AcmEcmq
	 YITvlu6Fxa6pqeFx4p0ArLr821ZMxvUIjY1zmxOip1T5aIxXrFJBdON+WOFHebXa4d
	 5c6H3knjApJqkM0r58fc1RogHT+FYBcHqU3yduCQ=
Message-ID: <2ab419b6-6867-4ee2-b8e1-528769966bae@arm.com>
Date: Thu, 10 Dec 2026 10:29:34 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 06/44] arm64: smp: Prefer hardware NMI over SDEI NMI
To: Ashok Raj <ashok.raj@oss.qualcomm.com>
Cc: Jinjie Ruan <ruanjinjie@huawei.com>,
 linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com,
 will@kernel.org, mark.rutland@arm.com, lpieralisi@kernel.org,
 liaochang1@huawei.com, maz@kernel.org, kas@kernel.org
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-7-vladimir.murzin@arm.com>
 <98742f45-9079-402d-8e22-51639b8af7ec@huawei.com>
 <d62b1534-9c06-4b8b-a08e-090a3a9ad155@arm.com>
 <axbyPmJcQVsBsXJ1@hu-ashoraj-lv.qualcomm.com>
Content-Language: en-GB
From: Vladimir Murzin <vladimir.murzin@arm.com>
In-Reply-To: <axbyPmJcQVsBsXJ1@hu-ashoraj-lv.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_022939_921228_86B3610A 
X-CRM114-Status: GOOD (  14.63  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 17:51, Ashok Raj wrote:
> On Thu, Dec 03, 2026 at 01:56:56PM +0000, Vladimir Murzin wrote:
>> On 12/2/26 06:11, Jinjie Ruan wrote:
>>> 在 2026/11/30 23:54, Vladimir Murzin 写道:
>>>> SDEI NMI is expected to be used when hardware-based NMI is either
>>>> unavailable or disabled. However, when both are available,
>>>> arch_trigger_cpumask_backtrace() still prefers SDEI NMI.
>>>>
>>>> Historically, we could not guarantee that an IPI was backed by a
>>>> hardware NMI, as the interrupt controller could lack NMI support or
>>>> refuse to configure the IPI as an NMI.
>>>>
>>>> Now that we can check whether an IPI is backed by a hardware NMI,
>>>> prefer it over SDEI NMI in arch_trigger_cpumask_backtrace().
>>>>
>>>> Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
>>>> ---
>>>>  arch/arm64/kernel/smp.c | 19 +++++++++++++++++--
>>>>  1 file changed, 17 insertions(+), 2 deletions(-)
>>>>
>>>> diff --git a/arch/arm64/kernel/smp.c b/arch/arm64/kernel/smp.c
>>>> index 7d4a31ee9a4c..9e5b4bcc6316 100644
>>>> --- a/arch/arm64/kernel/smp.c
>>>> +++ b/arch/arm64/kernel/smp.c
>>>> @@ -955,14 +955,29 @@ static void arm64_backtrace_ipi(cpumask_t *mask)
>>>>  	arm64_send_ipi(mask, IPI_CPU_BACKTRACE);
>>>>  }
>>>>  
>>>> +static bool arm64_nmi_trigger_cpumask_backtrace(const cpumask_t *mask, int exclude_cpu)
>>>> +{
>>>> +	if (!ipi_is_nmi(raw_smp_processor_id(), IPI_CPU_BACKTRACE))
>>>> +		return false;
>>> If ipi_is_nmi is true, it can be either a FEAT_NMI or a pseudo NMI,
>>> does what you call hardware NMI include pseudo-NMI?
>> Yes. By "hardware NMI" I mean anything that can make request_nmi()
>> succeed, which includes both FEAT_NMI and pseudo-NMI.
>>
>> IIUC, SDEI NMI is intended for systems where hardware NMI is
>> unavailable or disabled. If request_nmi() succeeds, for example
>> because pseudo-NMI is enabled, we prefer that path.
>>
> I read it maybe differently. 
> 
> Why can't SDEI_NMI superseed pesudo-NMI when present and enaabled? 
> in order of priority to pick preferred NMI path.
> 
> FEAT_NMI > SDEI_NMI > pseudo-NMI?
> 
> 

Well, it looks like pseudo-NMI+SDEI-NMI combo is uncommon in reality [1]:

 * users of SDEI-NMI do not enable pseudo-NMI
 * users of pseudo-NMI might be questioning why they got SDEI-NMI

so such combo unlikely be very well tested, people could discover bugs
at the most inappropriate time, say, when system has been behaving
unhealthy.

The same applies to FEAT_NMI+SDEI-NMI as well.

We do not mix FEAT_NMI and pseudo-NMI, so not having SDEI-NMI into mix
seems aligned with that.

[1] https://lore.kernel.org/linux-arm-kernel/20261203055916.44468-1-leeonion.muyu@gmail.com/

Cheers
Vladimir

> -- /ashok.raj ashok.raj@oss.qualcomm.com Qualcomm Inc
> 


