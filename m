Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D8F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FeTNE+ul;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=B8zjHaTE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:Subject
	:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/Rx+bNSzzNuA8yaXaCrB6lUqaMRPqzdRsLF/z3FvEJM=; b=FeTNE+ul4PevpBiewB8RyE39o2
	ZlMYLAi+ntGSY675T/fvPQiqdsfbunTtYYk8stWVAGEPy/UEEELMk5jlfmeV2cwvtXGjjWZTw3xuf
	tJ8unj6UbKOM8PHMKUdEO8KBHh81nwj1qOp3fNYLYSRf1eXrnWhfOv0vbEr+/FH9kB6md9Ike733v
	WV9yJN7uelFhSDjltKdUZ7rbX/wLazOPJ5ZXEiOHikLD+xZlLoMnugGUt0vQPITPGMVOefpDZXK1R
	2Lt+J4w4FL/0ITKJgziE3dPhI0ZQnEyq6MSAkVCqPADVJwMioIH+XLSHLF/LEQ6gZltzCYyRE+q+B
	MP6KwRWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9LK-0000000GVaC-11Vi;
	Thu, 17 Dec 2026 11:08:14 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9LH-0000000GVZI-3tM5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:08:13 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id ECD6E1476;
	Thu, 17 Dec 2026 03:08:05 -0800 (PST)
Received: from [10.41.1.20] (unknown [10.41.1.20])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9945E3F86F;
	Thu, 17 Dec 2026 03:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797505688; bh=hVk2PS+RpS97OVH2y/1EuWUj2L2Ai58G1KFKUbeXmrU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=B8zjHaTEpm8vwTfmtIWRiDr9J0fjWWgQdIuVNiRQypgpsQvvwhxhS/B7EJG56DFA9
	 ZyZYZgeSSfTPWDr9Sa667ipijuxKJaf7Pv5LiaeesyiP4Mqovwc/aVBo5W3KT7r98s
	 hYDxdRpoFKARhskeM+OPzBPx5WfKgMYTS5n7wd3k=
Message-ID: <0ceebb21-9321-4e54-84ce-2c11dbc0cc01@arm.com>
Date: Thu, 17 Dec 2026 12:08:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 2/6] firmware: smccc: Add support for Live Firmware
 Activation (LFA)
To: Greg KH <gregkh@linuxfoundation.org>
References: <20261214150734.984329-1-andre.przywara@arm.com>
 <20261214150734.984329-3-andre.przywara@arm.com>
 <dc3ee02d-b6ba-47dd-975d-bbabd0ff690f@arm.com>
 <2026121506-state-pelvis-bf9d@gregkh>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <2026121506-state-pelvis-bf9d@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_030812_125717_F6210691 
X-CRM114-Status: GOOD (  18.06  )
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
Cc: Conor Dooley <conor+dt@kernel.org>, vsethi@nvidia.com, Salman Nabi <salman.nabi@arm.com>, Rob Herring <robh@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Jiangtian Feng <jiangtianfeng@linux.alibaba.com>, Varun Wadekar <vwadekar@nvidia.com>, linux-kernel@vger.kernel.org, Trilok Soni <trilokkumar.soni@oss.qualcomm.com>, devicetree@vger.kernel.org, Nirmoy Das <nirmoyd@nvidia.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-arm-kernel@lists.infradead.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Greg,

On 12/15/26 13:29, Greg KH wrote:
> On Tue, Dec 15, 2026 at 01:16:07PM +0100, Andre Przywara wrote:
>> Hi Greg,
>>
>> can I pique your interest in this new sysfs interface I am proposing, under
>> /sys/firmware? That's about an interface to trigger firmware updates without
>> a reboot, described in an Arm spec called "Live Firmware Activation" [1].
>> All we bascially need is a way for userland to trigger SMC calls to the
>> platform firmware, which handles the magic.
>>
>> I am mostly interested in a high level view whether this interface makes
>> sense, or if there is a better way to address this.
>> Some overview is in the commit message below here, also in the top comment
>> in the actual code, just a bit more below.
>>
>> Link for the whole series:
>> https://lore.kernel.org/linux-arm-kernel/20261214150734.984329-1-andre.przywara@arm.com/
>> [1] Spec: https://support.arm.com/documentation/den0147/latest/
> 
> Top posting?  Ick.

Yeah, sorry, didn't know where to put it else, really, because it's a 
top level question ;-)

> ANyway, no, I'm not looking at any new features until the new year, just
> resend it then please.

Fair enough, I will need to send something after -rc1 anyway.

> 
> And userspace shouldn't be triggering firmware loading, that way lies
> deadlocks and other nightmares, you need to prove our existing api and
> interface doesn't work properly for you today, in great detail why.

It's not about loading, that is done independently, with any of the 
existing mechanisms.
It's about triggering the "activation", so that the updated firmware 
actually restarts, and the changes become available immediately, without 
waiting for a reboot.
Yes, that sounds whacky, but would be really restricted to fixes, like 
CPU errata workaround or the like. And "firmware" is really wide here, 
so might include board controller firmware and such.

Anyway, happy to wait for January to rekindle this discussion then.

Thanks,
Andre


