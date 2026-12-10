Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645EA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sn0k3UPW;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=cr6YBE+k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cr5HQh9X6GLWHKStVw33KVmrt4RVnhjEyqO76jKkuf8=; b=Sn0k3UPWSfjojZ
	Enlk0yNyM+2/OsiqcXTZl5Ac7sXUXTC+1FonqPEsIW8NE6Up3n50L6Al7mGt3Lt4WG/R+FtckuibQ
	/rig3aTeYcD/KmUxTVWmSO3zpMSydLKtX2SuvZngxXwODmuH0UyqEfK6Wn/4nCyoJYyEzo7WQXv26
	XJU4uuZxDew1euewFk+0aStjCabczRXv2wbzM6plZ8cG29HBl+WJ7siyM+0m/4BC23cpEDeMeZKAX
	9Le8anhJDzeQVlkOckHkzdLOgQ+DTvdqXeDBGYkDS8vdfBpR2poMJazlDZrN1P7o8YOgsbn3WkCpE
	tCKjkJcvcsXfMhweOx6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbal3-0000000EQYN-479K;
	Thu, 10 Dec 2026 09:48:13 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbal2-0000000EQXI-0OED
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:48:13 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CA19F1476;
	Thu, 10 Dec 2026 01:48:05 -0800 (PST)
Received: from [10.0.154.42] (e121487-lin.cambridge.arm.com [10.0.154.42])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B235B3F86F;
	Thu, 10 Dec 2026 01:48:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796896088; bh=TPTHdPPzYXwnxHIAIqd50zEKO0iMvL1xYt5TcKWFn1U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=cr6YBE+kchzCi6LYzLOuC0EHANVTq4pabLiOSC94jPMb5+Tb2ZdWzyKlCBDWcymU/
	 AjUF0Y1NaUSTNdv/kvGDm9Zaomuygc5Dvcq3yMcL+woBveEwYJIhFjoWpvl6mkv9pt
	 sQwnDIChicCeVE3iw97ewbOw2oKpY+/SP/Fx79Ws=
Message-ID: <99742d55-b9f1-433b-a9c9-c5eff3db8c10@arm.com>
Date: Thu, 10 Dec 2026 09:48:04 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 14/44] arm64: replace local_daif helpers
To: Ashok Raj <ashok.raj@oss.qualcomm.com>
Cc: linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com,
 will@kernel.org, mark.rutland@arm.com, lpieralisi@kernel.org,
 ruanjinjie@huawei.com, liaochang1@huawei.com, maz@kernel.org, kas@kernel.org
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-15-vladimir.murzin@arm.com>
 <axCOP3OxlHkylRcI@hu-ashoraj-lv.qualcomm.com>
 <590fd07e-e1c0-4988-9171-83edf2b08e72@arm.com>
 <axbwVbkYqnro1kYp@hu-ashoraj-lv.qualcomm.com>
Content-Language: en-GB
From: Vladimir Murzin <vladimir.murzin@arm.com>
In-Reply-To: <axbwVbkYqnro1kYp@hu-ashoraj-lv.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_014812_194125_7A4B6195 
X-CRM114-Status: GOOD (  12.63  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 17:43, Ashok Raj wrote:
> On Thu, Dec 03, 2026 at 03:36:02PM +0000, Vladimir Murzin wrote:
>> On 12/2/26 21:31, Ashok Raj wrote:
>>>>  int __kvm_vcpu_run(struct kvm_vcpu *vcpu)
>>>>  {
>>>> +	arm64_exc_hwstates_t hwstate;
>>>>  	int ret;
>>>>  
>>>> -	local_daif_mask();
>>>> +	hwstate = local_exceptions_save_mask(CRITICAL_CONTEXT);
>>>>  
>>>>  	/*
>>>>  	 * Having IRQs masked via PMR when entering the guest means the GIC
>>>> @@ -683,18 +685,18 @@ int __kvm_vcpu_run(struct kvm_vcpu *vcpu)
>>>>  	 * only way to get out will be via guest exceptions.
>>>>  	 * Naturally, we want to avoid this.
>>>>  	 *
>>>> -	 * local_daif_mask() already sets GIC_PRIO_PSR_I_SET, we just need a
>>>> -	 * dsb to ensure the redistributor is forwards EL2 IRQs to the CPU.
>>>> +	 * local_exceptions_save_mask(), via helpers, sets
>>>> +	 * GIC_PRIO_IRQON along with pmr_sync(), so we can be sure
>>>> +	 * that redistributor forwards EL2 IRQs to the CPU.
>>>>  	 */
>>>> -	pmr_sync();
>>> The comment seems to imply that the helper always sets PMR is IRQON, rather
>>> than implying that it always writes PMR and executes pmr_sync()?
>>>
>>> The comment seems to imply the helper is always setting PMR is IRQON
>>> But local_exceptions_save_mask() seems to pass force=false when the current PMR
>>> already matches the target; __arm64_update_exc_hwstate() and skips
>>> the PMR write and pmr_sync(). ?
>>>
>> Perhaps whole comment block need to be taking into context:
>>
>>  * "Having IRQs masked via PMR" implies PMR state is GIC_PRIO_IRQON

Correction: "masked via PMR" implies PMR state is *GIC_PRIO_IRQOFF*

>>  * "Naturally, we want to avoid this"
>>  * "local_exceptions_save_mask(), via helpers, sets GIC_PRIO_IRQON"
>>  * that implies that force flag in local_exceptions_save_mask() is true
>>  * To make sure it propagates to distributor we need pmr_sync(), yet...
>>  * ... __arm64_update_exc_hwstate() would already do pmr_sync() since PMR
>>    is GIC_PRIO_IRQON and force is true
>>  * Thus we do not need explicit pmr_sync()
>>  * Note that local_daif_mask() even has comment saying that it doesn't do
>>    synchronisation, that's the reason old code has to do it explicitly.
>>
>> Does is make it clear? Anything I can do to improve comment?
> This does make it super clear!.. 
> 

Great! Thanks for the update!

Vladimir


