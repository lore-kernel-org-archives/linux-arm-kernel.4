Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA4C606A689
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qQaY8FY+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=gpNo4urP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:Subject
	:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Fa4rDamzYah4E1Qikfl7qidzSfcenfmwGMeiB1B2m4A=; b=qQaY8FY+1YgKXhmYsGPNq5cm6q
	8i3Y0+BG98PkNvkvJ0lz4aWQ0lg4vNB7svs5GVgC0bvwyayB8KbCCq0LBkFtO2DmY2H1v+hqLw/RG
	pv8PX+GasaP9DiHXAOubLNbvmrinUV8uZpm5eq0PBqFdcoNj5hKChXiImEn41IiSRdLx2Y6BBCfMZ
	sV7W0PJvhJS54+7ch7w24W3CWcYuzUEGdjPqZ70BlkrXuRTO6QeNibWy17GrOjo6odg3ud6z9fZKU
	lCxlHzfZ4uPu0uxAoA2Wj5VFLIWainYHSOF+9FuLtpjYorgssp5iPVs/BZfVXoHGwQWIe015+nC6h
	3ZfzkFDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad3M-00000006owA-3xdn;
	Mon, 07 Dec 2026 18:03:08 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad3K-00000006ovh-0on0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:03:07 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E2A111476;
	Mon,  7 Dec 2026 10:03:01 -0800 (PST)
Received: from [10.57.32.51] (unknown [10.57.32.51])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1D7073F7B4;
	Mon,  7 Dec 2026 10:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796666584; bh=+CeOEeTajxO7yhGVdSwgeG6fi2L+w2EyQ2KVPp7cJDw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=gpNo4urP+YfXUVOY+59rdXoyrxqAJ+ePshxOnADyAQmO0h397tyIGapGSCnQMs4xc
	 aTUdfANv1WOGajt4E8zflF66usVq+Abc5jVTj5JbV3bZ2a+O8m8zhlskvD+yi+pBB8
	 aac27anJlBKpdhsJiqnDJJwC1WPxLV4p4yCoj8Zg=
Message-ID: <9c5636f9-859b-4d5a-99ae-d2e92bf072f4@arm.com>
Date: Mon, 7 Dec 2026 18:02:56 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] arm64: insn: fix sysreg encodings, simplify dependent
 code
To: Will Deacon <will@kernel.org>
References: <20261016164648.251258-1-ada.coupriediaz@arm.com>
 <awm_Mrhdl33J2kyK@willie-the-truck>
From: Ada Couprie Diaz <ada.coupriediaz@arm.com>
Content-Language: en-US, en-GB, fr
Organization: Arm Ltd.
In-Reply-To: <awm_Mrhdl33J2kyK@willie-the-truck>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_100306_279313_C51F5A73 
X-CRM114-Status: GOOD (  15.97  )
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
Cc: Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, Barry Song <baohua@kernel.org>, Vladimir Murzin <vladimir.murzin@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Lucas Wei <lucaswei@google.com>, Mark Brown <broonie@kernel.org>, Andre Przywara <andre.przywara@arm.com>, Tejun Heo <tj@kernel.org>, Oliver Upton <oupton@kernel.org>, Sascha Bischoff <Sascha.Bischoff@arm.com>, linux-arm-kernel@lists.infradead.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Will,

On 27/11/2026 17:34, Will Deacon wrote:
> Hi Ada,
>
> On Fri, Oct 16, 2026 at 05:46:44PM +0100, Ada Couprie Diaz wrote:
>> This is a follow-up to [0] which goes further than initially anticipated.
>> Indeed, after Vladimir's comment I checked what was going on
>> in more details and realized that the system register definitions had some
>> mistakes, were quite inconsistent and duplicated the sysreg definitions
>> in `arch/arm64/include/sysreg.h`.
>>
>> Thus this series takes the approach of re-using the encodings we already
>> define and depend on, and making easier to re-use if needed.
>> That meant I could also clean up unecessary operations and distinctions.
>>
>> This simplification _could_ be taken further by completely removing the
>> insn enum in favour of using the sysreg.h definitions directly,
>> but I figured it was useful to keep the enum for typing/argument hints.
>>
>> I was unsure of how to split this series, so patch 2 and 3 could reasonably
>> be squashed into patch 4 if that does not make the commit too unscrutable.
> This doesn't apply on top of arm64's for-next/sysregs branch. Please can
> you rebase it and post a new version, taking into account Vladimir's
> minor comments?
Sorry for the delay, I was away last week.
v2 is rebased on top of for-next/sysreg and includes the changes 
suggested by Vladimir,
it should be at 
https://lore.kernel.org/r/20261207175651.254449-1-ada.coupriediaz@arm.com .

I did not have any conflict applying to for-next/sysreg, so hopefully 
that was the correct branch ?
> Cheers,
>
> Will
Thanks,
Ada

