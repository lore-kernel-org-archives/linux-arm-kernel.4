Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B144606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 14:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j3M46+QP;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ocnFXvuk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=grLuh/T8cq6Z0TryIF2EPYIef7DdPFSz3WVuqaZLd+o=; b=j3M46+QPeSz1hp
	aUcGcEhJlCt5Kgq1xwzB9PCuzazjqpuoVo6WlKd1Bbse5KwIUTBiT1mnDbwaSxbQbYAn69RN7do7O
	uokttKX22ryxBeNbbb9TJW8W2RTSX75TtQ794C/1yo+6AJcc3DvYRJX7HvfIzSj/c7DsmtGDNxmp8
	yb0XyLOsD4ukv0Aarv5PK5i+7YaQVqM3cSPRTLo/Ryl6dqXOEDtdbbPft6bWgMBOi2eUUOyTFvGvk
	VJSd4RMQmFZhGaZrkMFEt2OCJPWQoUt3JEDeA+/fRq5UmoqPYtNZb3W6LoFcw8q8TTJmL4iwilXtL
	0voBzr8awEe7FBjLAsmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7Md-0000000EquK-0D8l;
	Thu, 03 Dec 2026 14:00:47 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7MW-0000000Eqtd-2Sr8
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 14:00:46 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DB531497;
	Thu,  3 Dec 2026 06:00:36 -0800 (PST)
Received: from [10.0.154.42] (e121487-lin.cambridge.arm.com [10.0.154.42])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id AE21A3F7D8;
	Thu,  3 Dec 2026 06:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796306439; bh=oK1wzZaAFqoZNttgjXbB3HVozmmxilM9XqSR120LlTo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ocnFXvukO5lEhJ7Uj3KiL4LiK0zHplzFZoa9x2tTTbG7tEBCbQ/tnU13n5WcNx57g
	 K/VB3+tub4XW7xqtA4fnoE7lVo74XnbmwlEHmqBxTi//j/yAN9aZPFEH3bRXdjozid
	 oR8Xkpo6ch7ig0K3O3hcQ6oB33FyreZjrkFJ+NYA=
Message-ID: <4ec0e6d9-41f5-4d52-83fa-a4fffde41227@arm.com>
Date: Thu, 3 Dec 2026 14:00:35 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 21/44] efi/runtime-wrappers: Permit architectures to
 override IRQ flags checks
To: Ashok Raj <ashok.raj@oss.qualcomm.com>
Cc: linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com,
 will@kernel.org, mark.rutland@arm.com, lpieralisi@kernel.org,
 ruanjinjie@huawei.com, liaochang1@huawei.com, maz@kernel.org, kas@kernel.org
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-22-vladimir.murzin@arm.com>
 <axCPAZm1kxz0nuOj@hu-ashoraj-lv.qualcomm.com>
Content-Language: en-GB
From: Vladimir Murzin <vladimir.murzin@arm.com>
In-Reply-To: <axCPAZm1kxz0nuOj@hu-ashoraj-lv.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_060044_706786_A5B978D9 
X-CRM114-Status: UNSURE (   8.77  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 21:34, Ashok Raj wrote:
> On Mon, Nov 30, 2026 at 03:54:43PM +0000, Vladimir Murzin wrote:
>> diff --git a/drivers/firmware/efi/runtime-wrappers.c b/drivers/firmware/efi/runtime-wrappers.c
>> index 20d63d028922..4b633132f707 100644
>> --- a/drivers/firmware/efi/runtime-wrappers.c
>> +++ b/drivers/firmware/efi/runtime-wrappers.c
>> @@ -151,6 +151,28 @@ static bool efi_rts_abandoned;
>>  #define arch_efi_restore_flags(state_flags)	local_irq_restore(state_flags)
>>  #endif
>>  
>> +#ifndef arch_efi_check_flags
>> +#define arch_efi_check_flags(state_flags, caller) 							\
>> +do {													\
>> +	unsigned long cur_flags, mismatch;								\
>> +													\
>> +	cur_flags = efi_call_virt_save_flags();								\
>> +													\
>> +	mismatch = (flags ^ cur_flags) & ARCH_EFI_IRQ_FLAGS_MASK;					\
> Should the above use state_flags instead of flags?
> 

Nice catch! Surely it works only because it used in context where
flags is defined, which also explains why build did not fail.

Thanks!
Vladimir

