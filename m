Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3BE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iYiMvoJK;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aXyqniRr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/WRkvA90l9PUwkFq259AMoGgAlhGmZbdGLvjerPLha8=; b=iYiMvoJKAdyfql
	MSZYdEjuK1SJpdk9vK3HixNBcwPWeRmPDxD9s1TPPyno1vTKj8ZbQWVeewoPpMtjp0MaqsG/MkIwd
	Wu59TZETj8YF9BObruN+j77zXXJAzU/zNL0PqX8Tydng1fXQhH7JfNVjsfoEZX36eT20T3AHwvFPs
	kepLgDW8k89iTB9G9kNF+S+/znvBaCICsGC+S2mJBNMW0+GtNAbMR3zgnL5ClZTPd8q4k0Gwi+uVC
	G9iWu7VWU9WqkDjtonqBiYj7DqbOlrbe2YEHfOOnAk9q0/Hoq8sg7cic2cxs9/Wm2ufZ56BM4Hq7s
	SZRLmWVG/SexP2D1PpRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3ty-00000007FkZ-2zCi;
	Mon, 14 Dec 2026 11:07:30 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3ti-00000007Fff-0KNu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:07:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797246434;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/WRkvA90l9PUwkFq259AMoGgAlhGmZbdGLvjerPLha8=;
	b=aXyqniRrPAdS3aXGRByiq/R8FoJ0cUXv/ZzfCSubLa+ozgjYy43aEtF3sPCU6i8GEm7us4
	4iJQb0nGK4GYfwivOPscgKdanIssEQvolw6k8EmeBBUHflvm8vDoDuzmGRx7ELyjse8mO8
	1go6eAJlJxD3UC3kZrb24HAtV3F0JWM=
X-MC-Rep: binary re single
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-689-WzrXmN80MBW2Pwhf5AjacA-1; Mon, 14 Dec 2026 11:07:11 +0000
X-MC-Unique: WzrXmN80MBW2Pwhf5AjacA-1
X-Mimecast-MFC-AGG-ID: WzrXmN80MBW2Pwhf5AjacA_1797246430
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b574438300so1480434a91.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 03:07:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246430; x=1797851230;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/WRkvA90l9PUwkFq259AMoGgAlhGmZbdGLvjerPLha8=;
        b=tbbMfZapMi+AEYAVpnVVVjOQ/xzSbB39Va7ENgIz2RkNxxb6iuctvab10JJH+C8mPZ
         5Y7cjsVgOc0Q2nrhRw3CKNu1YkSbkexB/FJkJf6SGD0MMOUEbc4szLMUvm/nxa6GJNpL
         fzRpSGFRw+IwpPEF2RlbQJ7JNTEpcrDyqOrqao4N2qAT95bOmEr9XrJ134X/weUap5b6
         Q2kLCwyP7yor1yHAp7Dc/Q5ZTTjRCsrskJL8z5BuffLK2ggfelRd92vR0YMBVoBI7ieX
         pFDkydqomGvxWFjBNlC5gmmdRWXT+5Cu+J1LO9k8PbnK2lmkDsQYZjRIr/ai4rPP5gVu
         cpPQ==
X-Forwarded-Encrypted: i=1; AL+hErHL6JrHtl6vw1tIatxQxLO1sv+o0Yrt2PCzkvPceLIKox939H/RjWN3m3YPz8AXUpyd3t/vnDaC/Hw8PulVbHNK@lists.infradead.org
X-Gm-Message-State: AB4q+uGreV0Jd0ItrvWF/fapA8dP8MnYzEIk6ZujD3uHwuDaueLfnEkw
	U2nvJQ5WbV1LmkvCeM2BE8sCv9ivnV12jMfX6UwmJ491FksSXYl3wPZwBGimYwL7vMVn6yAGN+k
	pJH0jLTkL5+/eZDUe3AJnSBOPpej6KQ8oeqTNbjzNDfWL9KfvILdPLYXkQrbiwavAbGuJFzyPq1
	uK
X-Gm-Gg: AZFdTZc9KeiPF658XtqiE/3MzsHBtn3jgxM9JnacBh1Ki+MUc/bml0VSUsA9gOI54GF
	YNSf1DAY2bTz8orGgtGnPDr7IxOeZnnYW/ZLape8V83BgGW3mHUczOxa/ur69WS7r/pyqyIdNyv
	I2IZ5DE2NZrNi0x54oJylDiLbGhx4rScoVayvNC2LdZiSV3+tD7ljwsqt4Dif1MflKrpSIc5ue0
	GcUnCu8mrSHgTwN50RxB+D+MI2IOuk3EQfydi2xuZbk0VraABJKN8Bw6R10n7+qeuJ2X00h6kap
	qcsNgANYc01D9ASsFRlLkvAfRgaN6wzvWYW0yn/Wj3LI9UTctleZmEtVwU4zgf9zk5xmh+XrBMd
	X2sA31GmGH3qW+7yY5ZSOH3Ia56edCAurkoKpD6NymBjp2Z5TFwP2l+2lCU+33uC21UpC
X-Received: by 2002:a17:90b:39c7:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b8e05bb4c1mr5674212a91.15.1797246429896;
        Mon, 14 Dec 2026 03:07:09 -0800 (PST)
X-Received: by 2002:a17:90b:39c7:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b8e05bb4c1mr5674165a91.15.1797246429199;
        Mon, 14 Dec 2026 03:07:09 -0800 (PST)
Received: from [10.76.99.122] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b3edsm16773336a91.7.2026.12.14.03.07.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:07:08 -0800 (PST)
Message-ID: <df7380b9-2522-4300-9ea9-6b32088d71bf@redhat.com>
Date: Mon, 14 Dec 2026 16:37:03 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] arm64: kexec_file: add EFI zboot image loader
To: Mike Rapoport <rppt@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He
 <baoquan.he@linux.dev>, Pasha Tatashin <tatashin@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, Nick Terrell <terrelln@fb.com>,
 David Sterba <dsterba@suse.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-1-a2965470b6f1@redhat.com>
 <axrcNEq3lshrMbOR@kernel.org>
 <21d3e5f8-55c3-4c81-9df5-acfb5d21b239@redhat.com>
 <ax-yDleLBTnNRTEJ@kernel.org>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <ax-yDleLBTnNRTEJ@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: hQB8uV9nDIUi6FLcICHC9wnWzPod9nzmom7-GXj482g_1797246430
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_030714_400385_374532D6 
X-CRM114-Status: GOOD (  22.82  )
X-Spam-Score: -2.8 (--)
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

On 14/12/26 2:38 pm, Mike Rapoport wrote:
> On Mon, Dec 14, 2026 at 01:00:06PM +0530, Mukesh Pilaniya wrote:
>> Hi Mike,
>> Thanks for reviewing, please check inline comments.
>>
>> On 10/12/26 10:37 pm, Mike Rapoport wrote:
>>> Hu Mukesh,
>>>
>>>> diff --git a/kernel/Kconfig.kexec b/kernel/Kconfig.kexec
>>>> index b7e29e4d4ad0..5b08d6785ec4 100644
>>>> --- a/kernel/Kconfig.kexec
>>>> +++ b/kernel/Kconfig.kexec
>>>> @@ -111,6 +111,21 @@ config KEXEC_IMAGE_VERIFY_SIG
>>>>  config ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG
>>>>  	bool
>>>>  
>>>> +config KEXEC_ZBOOT
>>>> +	bool "Enable loading EFI zboot images with kexec_file_load() (ARM)"
>>>
>>> Does it have to be user visible option at all?
>>>
>>> And if yes, can you move it so it won't be between two bzimage
>>> configurations.
>>
>>
>> Placement fixed in v2 — KEXEC_ZBOOT is now after the
>> KEXEC_BZIMAGE_VERIFY_SIG
>> pair (kernel/Kconfig.kexec:123), no longer between
>> ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG and KEXEC_BZIMAGE_VERIFY_SIG.
> 
> Thanks!
>  
>> On visibility: I kept it as a prompted bool default y to match
>> KEXEC_IMAGE_VERIFY_SIG/KEXEC_BZIMAGE_VERIFY_SIG and to allow opt-out
>> of the decompressor selects. If you prefer it hidden, I can make it a
>> hidden bool with default y and have arch select it — please let me know
>> your preference and I'll respin.
> 
> I don't mind it visible, the question was rather why user would want to
> enable/disable this option and how much expertise they'd need to decide?
> 
Thanks for clarifying and thinking about it more, the honest
answer is that there isn't a strong reason for a user to say N.

Say Y: the host kexec'ing a distro zboot target; Without it
kexec_file_load() fails at probe with -ENOEXEC, so kdump can't load the
distro kernel.

Say N: only a custom-built kernel that knows it will only ever kexec a
raw Image. Even then it's marginal, on a normal defconfig ZLIB_INFLATE/
ZSTD_DECOMPRESS are already y via RD_GZIP/RD_ZSTD, so N saves just the
loader.

So the expertise needed for the common case is none; Y is always right
there, and I'll make the help say "If unsure, say Y" in v3.

Given that, IMHO the prompt doesn't buy much and I lean towards a
hidden bool default y if ARCH_SUPPORTS_KEXEC_ZBOOT.

>> Link to v2:
>> https://patch.msgid.link/20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com
> 
> Heh, this loops back here :)
> 
> But I see it in my inbox, just haven't got to it yet.
> 

-- 
Regards,
Mukesh Pilaniya


