Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0144B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 11:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IbMxbowc;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hBDT3Zzq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jxMLgqZs/iJs2R6eZ+2WHoa5Cs2Dy71MEE0b1GXAtzA=; b=IbMxbowcDKXUin
	RJsOxtFFZmTm8ibYIS1RPahUpMIsqDCgGf9wqNoCR0Kb7/MtV7ehGxgs4/GLo3ADOrPEzunM+TytE
	erIxDYZHav6p5zdWOicPNGO+BOmXX7eoY/4tj1QR+jJB1m1ocMG7ZGMe4CClBEWWsc03fqXSuZ3j2
	OsyOIev0jvAifxrCgl/sY2GwarAyC13p9bUkg/2YU2RRfuUfjUS+TH3K5/dtcwRvHm5qEdpLgkn8W
	ag10lVUg4UmVxhCVRWI+VeqYQiS57nVFGPFpN3HkCivsdUKWLhwH6jA2QWxRwtvHfrUWu+62GlVL0
	KO6zxEnM7ELyMgND07RQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQIV-0000000AHXa-1Rbz;
	Tue, 15 Dec 2026 11:02:19 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQIS-0000000AHXE-3OCw
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 11:02:18 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 432E2143D;
	Tue, 15 Dec 2026 03:02:13 -0800 (PST)
Received: from [10.57.34.6] (unknown [10.57.34.6])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 246853F86F;
	Tue, 15 Dec 2026 03:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797332535; bh=M/4Wximbo0NEnMQi3JbpJ9FOIhFArERX9p5C06kTsHk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=hBDT3Zzq+IHn/aXVfmiGU0qreoFZPllf7+sc94yUjyi1O69xyqS5WTpwF6E1hWF93
	 mgkXl/Gc/95RW30yIKsMnMhhdevof3koh/eDJuVXB9uxCvZkXkgi+pHOaOkiDBb6w3
	 K8pBHTafGyJut+G0w8QA8lCt3ca3MkXPc2ExvzgY=
Message-ID: <b05cd9dd-f6c8-4b9d-937b-5d6d1765a14a@arm.com>
Date: Tue, 15 Dec 2026 11:02:12 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] coresight: tmc: Add support for Embedded Trace
 Streamer (ETS)
Content-Language: en-GB
To: James Clark <james.clark@linaro.org>, Eric Chan <ericchancf@google.com>
Cc: sashiko-bot@kernel.org, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, coresight@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Leo Yan <leo.yan@arm.com>, Mike Leach <mike.leach@arm.com>
References: <20261211191316.1122535-1-ericchancf@google.com>
 <20261211191316.1122535-3-ericchancf@google.com>
 <sashiko-outbox-264408@kernel.org>
 <18f065ab8afd178a.3137322e31362e3134372e313234.1f41ed.0000sendgmr@google.com>
 <41625f53-dc09-4eaa-9503-424e6fcf130a@linaro.org>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <41625f53-dc09-4eaa-9503-424e6fcf130a@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_030216_928247_B0E83B47 
X-CRM114-Status: GOOD (  17.20  )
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15/12/2026 10:46, James Clark wrote:
> 
> 
> On 12/12/2026 04:00, Eric Chan wrote:
>> On Fri, Dec 11, 2026 at 07:28:49PM +0000, sashiko-bot@kernel.org wrote:
>>> [Severity: Medium]
>>> Can tmc_shutdown() and tmc_disable_ets_sink() disable and disclaim the
>>> ETS device twice during kexec?
>>>
>>> tmc_shutdown() calls tmc_ets_disable_hw(), clearing the self-hosted
>>> claim tag while leaving csdev->mode as CS_MODE_SYSFS.  During arm64
>>> kexec, device_shutdown() runs before machine_shutdown() offlines
>>> secondary CPUs via coresight_dying_cpu() -> tmc_disable_ets_sink().
>>>
>>> tmc_disable_ets_sink() then calls tmc_ets_disable_hw() again, even if
>>> csdev->mode were already CS_MODE_DISABLED.  The second
>>> coresight_disclaim_device() hits dev_WARN_ONCE("External agent took
>>> claim tag") in coresight_disclaim_device_unlocked().
>>>
>>> Setting csdev->mode to CS_MODE_DISABLED in tmc_shutdown() and skipping
>>> the hardware disable in tmc_disable_ets_sink() when already disabled
>>> would avoid the double disclaim.
>>
>> Hi Suzuki, Leo, James,
>>
>> I verified this Sashiko report and it is a real issue during arm64
>> kexec: device_shutdown() -> tmc_shutdown() runs before
>> machine_shutdown() offlines secondary CPUs via coresight_dying_cpu().
>>
>> Fixing this cleanly for ETS requires both setting CS_MODE_DISABLED in
>> tmc_shutdown() (skipping the second hardware disable in
>> tmc_disable_ets_sink()) and tracking a shutdown flag in tmc_drvdata so
>> concurrent enables on still-online CPUs cannot re-enable the sink after
>> tmc_shutdown().
>>
>> While auditing this path, I noticed ETR appears to have the same
>> pre-existing issue in tmc_shutdown(), where subsequent CPU offline can
>> re-enter tmc_disable_etr_sink() (and tmc_update_etr_buffer() in perf
>> mode) after tmc_etr_disable_hw() has already disclaimed the device and
>> cleared drvdata->etr_buf.
>>
>> Would you prefer that I:
>> 1. Keep this series scoped to ETS only in v2 (fixing the shutdown path
>>     for ETS) and send a separate fix patch for ETR, or
>> 2. Include the ETR shutdown fix as a preceding patch in v2?
>>
>> Thanks,
>> Eric
> 
> I think because this is a pre-existing issue and it only happens when 
> kexec is used while a session is also active, it's not necessary to fix 
> now.
> 
> I wouldn't even fix the shutdown path for ETS, I'd just use the same 
> pattern as ETR and then both can be fixed at the same time later.

Ack

Suzuki

