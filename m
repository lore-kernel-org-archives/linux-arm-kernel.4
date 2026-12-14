Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B629606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lwxSpKjp;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=JMnflVxO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nR0zDKs54RMNDwc++/K3J169O9LvJdjTqS+lgGk/J8M=; b=lwxSpKjpURXVDG
	q8QbjwTJakkE1ZwwQsDnqYQJNT7UCGCchdtKlmMrGIRm4uVsf47FSGGJerD8Cr0VoddpiQCgC28c4
	YQoB1eYIyb43Ju5RLB4+AwUs+Imz0u53g6IIU3eqLpZFb582gl0Yvq1emi0uaN914F44gb0ER5VD2
	RGKMm6jd9BBjPhy65l1TDFz9n95uQmOnByqbdcGeOKkJ1j4gm66NJK0wxGWh+LDRL+Ol60qsVUyiy
	D5P7nHNgTljeWbgCjkk0CMHKwTY9G4QPZhDpMQ7fdzGgRKUr5kDs5cJpbFn8MjX1Sq0raw49UyXza
	LbWopODrqMUwpRXUo4Dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3WE-000000078zI-3Tw6;
	Mon, 14 Dec 2026 10:42:58 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3WA-000000078xw-37N1
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:42:57 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 27E64143D;
	Mon, 14 Dec 2026 02:42:49 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.92.49])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0BD313F86F;
	Mon, 14 Dec 2026 02:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797244971; bh=f/v0PJ0foHG6LnivYCgHIV8A8n255sNsQ/j5HeYC+Qc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=JMnflVxOWpgj1v2JIRtxKymSyNT6neFgt3ZCy26yijCHOJVAnkGSwtvbrQ2OF5qy8
	 36ZR5OoCTW6EdgqElNmePSwRSNHxKtV8E6u7/zm0JvjJoMqDo6PgzW21nVeFgkS871
	 2YQ1UGyotshAdfz79MX61mfjYgakjc46iG4ak3qk=
Message-ID: <5b965479-1461-484d-a92e-7d1a8e10a9f3@arm.com>
Date: Mon, 14 Dec 2026 10:42:45 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [PATCH RFC v1 0/6] arm_mpam,resctrl: expose MPAM MBW_MAX hard
 limit
To: Fenghua Yu <fenghuay@nvidia.com>,
 Reinette Chatre <reinette.chatre@intel.com>, Tony Luck
 <tony.luck@intel.com>, James Morse <james.morse@arm.com>,
 Will Deacon <will@kernel.org>, Dave Martin <Dave.Martin@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Shaopeng Tan <tan.shaopeng@fujitsu.com>, Chen Yu <yu.c.chen@intel.com>,
 Babu Moger <babu.moger@amd.com>, Drew Fustini <fustini@kernel.org>,
 Vikram Sethi <vsethi@nvidia.com>, Shanker Donthineni
 <sdonthineni@nvidia.com>, Newton Liu <newtonl@nvidia.com>,
 Richard Cheng <icheng@nvidia.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261109212937.1409570-1-fenghuay@nvidia.com>
 <10d97df6-ccfc-4025-9773-0ebe7421cbaf@arm.com>
 <f9fd7a4c-392f-41ae-b4ee-def859f4ab86@nvidia.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <f9fd7a4c-392f-41ae-b4ee-def859f4ab86@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_024254_900741_70F4345B 
X-CRM114-Status: GOOD (  14.54  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fenghua,

On 09/12/2026 00:29, Fenghua Yu wrote:
> Hi, Ben,
> 
> On 11/17/26 05:43, Ben Horgan wrote:
>> Hi Fenghua,
>>
>> On 09/11/2026 21:29, Fenghua Yu wrote:
>>> This series exposes the ARM MPAM MBW_MAX HARDLIM bit through resctrl.
>>> The MBA schemata line sets the maximum bandwidth. HARDLIM selects
>>> whether that maximum is a hard limit. It is a per-domain 0/1 value, not
>>> another percentage, so it is a separate control on the MBA resource
>>> rather than a second bandwidth percentage.
>>>
>>> MPAMF_MBW_IDR.MAX_LIM reports how the implementation encodes that limit.
>>> When the probed value is 0, this kernel treats HARDLIM as read/write.
>>> When MAX_LIM is nonzero, or the platform has no hard-limit control, the
>>> schemata line is omitted.
>>>
>>> The line follows the MSC, the same way the bandwidth line does. A cache
>>> MSC uses cache ids:
>>>
>>>            MB:1=100;2=100
>>>     MB_MAXHLM:1=0;2=0
>>>
>>> A memory-level MSC uses NUMA node ids:
>>>
>>>            MB_NODE:0=100;1=100
>>>     MB_MAXHLM_NODE:0=0;1=0
>>>
>>> Please advise if "MB_MAXHLM" on cache ids and "MB_MAXHLM_NODE" on
>>> NUMA ids meet the new naming conventions.
>>
>> It doesn't look to match the naming convention to me.
>>
>> I was expecting: <resource_type>_<scope>_<control>_<control_param>.
>>
> 
> So is hardlimit name on numa node "MB_NODE_MAXHLM" OK for you?

To fit that pattern it would need an underscore between the MAX and the HLM.

I wonder if using 'HARD' rather than 'HLM' makes the meaning of the configuration clearer. What do you think?

Thanks,

Ben

> 
>> Reinette asked you your view on this here:
>> https://lore.kernel.org/all/e13cf2e7-3956-4069-ac43-c65e874c6109@intel.com/
>>
> I will add boolean type for hardlimit in RFC v2.
> 
> [SNIP]
> 
> Thanks.
> 
> -Fenghua


