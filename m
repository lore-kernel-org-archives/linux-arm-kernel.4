Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C8D606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BL1GoaAH;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aJhbLCxo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MZoq75uIviMS/uvvKd+iScOr7MW+Vp2dkfN+Gzzd3tE=; b=BL1GoaAHNoP+/m
	AEcmzqLHNHVayDU6dOXyHDcJhdl2YyKG5wKYbZTTx4ndksH4y8KygHTVEXBG27Ka7tetnAZIf3fXn
	P4NXAdFMIQ4kWLuTHZdusMGsizBVS425MJSyeOalvkq1D+ekmDUZgKHeUcMI/26dIJM1ZUneZoPgh
	dvac8tBxWIjyiKJAanxegaG692LzuoVWk4KHCOnUugEWg/Kis6tISCDufVufgaLPoMeXSMijpY3CB
	yeSFy5MxRqozqN6hqKwLw6c5kavQPU1XxyMF6XNXru+z0RUrfLoMzCoO+zAGCPZb62vH0gyiCT9MK
	wPEYF1CHEmqrzl6MWBtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkW2-0000000CyGA-0qgL;
	Wed, 16 Dec 2026 08:37:38 +0000
Received: from out-242.mta1.migadu.com ([2001:41d0:203:375::f2] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkVy-0000000CyFL-0dXM
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:37:36 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=XYIeME+Yw0o0kbLCyjAfAUB9tNBFzG5GWNqcATYWTtA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797410251; v=1; x=1798015051;
 b=aJhbLCxoCKUiKBZlX3URuSjRdLbXgMUsnm+fXkuwSLEoXXFw8lAAfuaOIsiF1eMidg2Gi9Hd
 sKU89lht2uMMO/VlG1VyAcM9CxuOMjb80L3b3mrQFyE/HjYHVcI9fAt609YzSWbnBCsxhFRL+Wi
 Fq4RaNBHjvS1Gew9wMxkyCpI=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 85fbae40607bdecd;
	Wed, 16 Dec 2026 08:37:31 +0000
X-Mizu-Trace-ID: 85fbae40607bdecd
X-Migadu-Flow: FLOW_OUT
Message-ID: <69a037b4-95ac-40fa-8f63-1f9e6b2b82ba@linux.dev>
Date: Wed, 16 Dec 2026 00:37:24 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [External] Re: [PATCH v9 00/20] Add Counter delegation ISA
 extension support
To: yunhui cui <cuiyunhui@bytedance.com>, Paul Walmsley <pjw@kernel.org>
Cc: patchwork-bot+linux-riscv@kernel.org, linux-riscv@lists.infradead.org,
 will@kernel.org, acme@kernel.org, anup@brainfault.org, irogers@google.com,
 robh@kernel.org, mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org,
 james.clark@linaro.org, namhyung@kernel.org,
 linux-arm-kernel@lists.infradead.org, conor@kernel.org,
 linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
 <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
 <1a89bc07-b216-4a0b-90cb-2d3275d8a451@linux.dev>
 <b1c518a0-837b-27fd-78e4-875360d4a9ff@kernel.org>
 <4ea46c9f-8b54-4d53-925a-ca541548366d@linux.dev>
 <CAEEQ3w=LcsYmOX-NRdj-_ximD+TpQzMb2+1iwTbDkGDDu=Swrw@mail.gmail.com>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <CAEEQ3w=LcsYmOX-NRdj-_ximD+TpQzMb2+1iwTbDkGDDu=Swrw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_003734_756969_CFE138E7 
X-CRM114-Status: GOOD (  20.70  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/14/26 5:32 AM, yunhui cui wrote:
> Hi Atish,
>
> On Mon, Dec 14, 2026 at 5:24 PM Atish Patra <atish.patra@linux.dev> wrote:
>>
>> On 12/11/26 7:40 PM, Paul Walmsley wrote:
>>> Hi Atish,
>>>
>>> On Fri, 11 Dec 2026, Atish Patra wrote:
>>>
>>>> Hi Paul,
>>>> I have sent a v10 based on riscv/for-next that you can apply directly after
>>>> dropping the existing patches.
>>>> If it is too much hassle, please let me know. I can send the fix commits for
>>>> appropriate original commits that
>>>> you can squash as well. Please let me know whatever you prefer.
>>>>
>>>> Thanks for rebase and queuing the patches!
>>> Thank you for updating the series so quickly.  I went ahead and replaced
>>> the rebased v9 with your v10 in riscv/for-next.
>>>
>> Thanks. Sashiko found couple of minor regression against mainline this time
>> due to previous rebase errors. I will send a separate fix for that. If
>> you can squash
>> it, that would be great.
>>
>> The other sashiko review comment/proposed fixes are new corner case bugs
>> that I will
>> send a separate series that can be merged later.
>>
> Thanks for the update and for working on the fixes.
>
> Sashiko review:
> https://sashiko.dev/#/patchset/20261211-counter_delegation-v10-0-f1cf3eba83ab%40meta.com
>
> Some of these are real functional issues, including:
>
> - Patches 6/10 and 8/10: with perf_user_access=2, a cycles event can be
> assigned to hpmcounter3 and advertised as readable from userspace,
> but reading it causes SIGILL.
Yes. I am working on all the functional fixes and will try to send it 
tomorrow.

> ...
>
> Personally, I'd suggest sending a v11 incorporating the functional
> fixes along with the rebase corrections, so the complete series can
> be reviewed and tested together before it is sent upstream.

IMO, these are just fixes and can go in separately. Some of them exist 
mainline while some present in v10.
I could group together the fixes based on various esoteric use cases 
Sashiko comes up
so that it would be easier to review and we can land everything before 
7.5 release.
If squashed into the v11, it would be just lost in the big series.

But I would go with whatever Paul prefers as I suggested in the other 
thread.

> Thanks,
> Yunhui
>
>
>>> - Paul

